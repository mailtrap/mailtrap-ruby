# frozen_string_literal: true

RSpec.describe Mailtrap::ContactSegmentsAPI do
  subject(:contact_segments_api) { described_class.new('1111111', Mailtrap::Client.new(api_key: 'correct-api-key')) }

  let(:base_url) { 'https://mailtrap.io/api/accounts/1111111/contacts/segments' }
  let(:json_headers) { { 'Content-Type' => 'application/json' } }
  let(:conditions) do
    [
      [
        { name: 'fields.company', operator: 'ci_contain', value: 'acme' },
        { name: 'email', operator: 'ends_with', value: '@acme.com' }
      ],
      [
        {
          name: 'contact_events',
          operator: 'nested_contain',
          value: [
            { name: 'event_type', operator: 'equal', value: 'open' },
            { name: 'campaign_id', operator: 'optional_equal', value: nil },
            { name: 'created_at', operator: 'within_last_day', value: 30 }
          ]
        }
      ]
    ]
  end
  let(:segment_attributes) do
    {
      id: 12,
      name: 'Engaged Acme customers',
      conditions:,
      created_at: '2026-11-20T10:15:30.123Z',
      updated_at: '2026-11-21T08:02:11.456Z'
    }
  end

  describe '#list' do
    it 'returns a paginated list of ContactSegment objects' do
      empty_segment = {
        id: 13,
        name: 'Spring sale audience',
        conditions: [],
        created_at: '2026-11-21T09:40:05.789Z',
        updated_at: '2026-11-21T09:40:05.789Z'
      }
      pagination = {
        token: 1,
        prev_token: nil,
        next_token: nil,
        first_url: 'https://mailtrap.io/api/contacts/segments?token=1',
        prev_url: nil,
        current_url: 'https://mailtrap.io/api/contacts/segments?token=1',
        next_url: nil
      }
      stub = stub_request(:get, base_url)
             .to_return(
               status: 200,
               body: { data: [segment_attributes, empty_segment], pagination: }.to_json,
               headers: json_headers
             )

      response = contact_segments_api.list
      expect(stub).to have_been_requested
      expect(response).to be_a(Mailtrap::ContactSegmentsListResponse)
      expect(response.data).to contain_exactly(
        Mailtrap::ContactSegment.new(segment_attributes),
        Mailtrap::ContactSegment.new(empty_segment)
      )
      expect(response.pagination).to eq(pagination)
    end

    it 'passes pagination params' do
      stub = stub_request(:get, base_url)
             .with(query: { per_page: '20', token: '2' })
             .to_return(
               status: 200,
               body: { data: [segment_attributes], pagination: { token: 2, prev_token: 1, next_token: nil } }.to_json,
               headers: json_headers
             )

      response = contact_segments_api.list(per_page: 20, token: 2)
      expect(stub).to have_been_requested
      expect(response.pagination).to include(token: 2, prev_token: 1)
    end

    it 'raises error when api key is incorrect' do
      stub_request(:get, base_url)
        .to_return(status: 401, body: { error: 'Incorrect API token' }.to_json, headers: json_headers)

      expect { contact_segments_api.list }.to raise_error(Mailtrap::AuthorizationError, /Incorrect API token/)
    end
  end

  describe '#get' do
    it 'returns the segment with its contact counts' do
      stats = { contacts_count: 340, subscribed_contacts_count: 310 }
      stub_request(:get, "#{base_url}/12")
        .to_return(status: 200, body: { data: segment_attributes.merge(stats:) }.to_json, headers: json_headers)

      response = contact_segments_api.get(12)
      expect(response).to be_a(Mailtrap::ContactSegment)
      expect(response).to have_attributes(segment_attributes.merge(stats:))
    end

    it 'raises error when the segment does not exist' do
      stub_request(:get, "#{base_url}/999")
        .to_return(status: 404, body: { error: 'Not Found' }.to_json, headers: json_headers)

      expect { contact_segments_api.get(999) }.to raise_error(Mailtrap::Error, /Not Found/)
    end
  end

  describe '#create' do
    it 'creates a segment with conditions' do
      created = segment_attributes.merge(updated_at: '2026-11-20T10:15:30.123Z')
      stub = stub_request(:post, base_url)
             .with(body: { name: 'Engaged Acme customers', conditions: }.to_json)
             .to_return(status: 201, body: { data: created }.to_json, headers: json_headers)

      response = contact_segments_api.create(name: 'Engaged Acme customers', conditions:)
      expect(stub).to have_been_requested
      expect(response).to be_a(Mailtrap::ContactSegment)
      expect(response).to have_attributes(created.merge(stats: nil))
    end

    it 'leaves conditions out of the body when they are not given' do
      stub = stub_request(:post, base_url)
             .with(body: { name: 'Spring sale audience' }.to_json)
             .to_return(
               status: 201,
               body: { data: segment_attributes.merge(id: 13, name: 'Spring sale audience', conditions: []) }.to_json,
               headers: json_headers
             )

      response = contact_segments_api.create(name: 'Spring sale audience')
      expect(stub).to have_been_requested
      expect(response).to have_attributes(id: 13, conditions: [])
    end

    it 'raises error when the conditions are invalid' do
      invalid_conditions = [[{ name: 'email', operator: 'greater_than', value: 'acme' }]]
      stub_request(:post, base_url)
        .with(body: { name: 'Acme', conditions: invalid_conditions }.to_json)
        .to_return(
          status: 422,
          body: { errors: { conditions: ['group 1, condition 1: operator is not allowed for this field'] } }.to_json,
          headers: json_headers
        )

      expect { contact_segments_api.create(name: 'Acme', conditions: invalid_conditions) }
        .to raise_error(Mailtrap::Error, /group 1, condition 1: operator is not allowed for this field/)
    end

    it 'raises error when options are invalid' do
      expect { contact_segments_api.create(name: 'Acme', filters: []) }
        .to raise_error(ArgumentError, /invalid options are given/)
    end
  end

  describe '#update' do
    it 'sends only the name when conditions are not given' do
      updated = segment_attributes.merge(name: 'Acme customers', updated_at: '2026-11-22T14:05:47.302Z')
      stub = stub_request(:patch, "#{base_url}/12")
             .with(body: { name: 'Acme customers' }.to_json)
             .to_return(status: 200, body: { data: updated }.to_json, headers: json_headers)

      response = contact_segments_api.update(12, name: 'Acme customers')
      expect(stub).to have_been_requested
      expect(response).to be_a(Mailtrap::ContactSegment)
      expect(response).to have_attributes(name: 'Acme customers', conditions:)
    end

    it 'sends empty conditions to remove them' do
      cleared = segment_attributes.merge(conditions: [])
      stub = stub_request(:patch, "#{base_url}/12")
             .with(body: '{"conditions":[]}')
             .to_return(status: 200, body: { data: cleared }.to_json, headers: json_headers)

      response = contact_segments_api.update(12, conditions: [])
      expect(stub).to have_been_requested
      expect(response).to have_attributes(name: 'Engaged Acme customers', conditions: [])
    end

    it 'raises error when the name is taken' do
      stub_request(:patch, "#{base_url}/12")
        .with(body: { name: 'Spring sale audience' }.to_json)
        .to_return(status: 422, body: { errors: { name: ['has already been taken'] } }.to_json, headers: json_headers)

      expect { contact_segments_api.update(12, name: 'Spring sale audience') }
        .to raise_error(Mailtrap::Error, /has already been taken/)
    end

    it 'raises error when the segment does not exist' do
      stub_request(:patch, "#{base_url}/999")
        .with(body: { name: 'Acme customers' }.to_json)
        .to_return(status: 404, body: { error: 'Not Found' }.to_json, headers: json_headers)

      expect { contact_segments_api.update(999, name: 'Acme customers') }.to raise_error(Mailtrap::Error, /Not Found/)
    end

    it 'raises error when options are invalid' do
      expect { contact_segments_api.update(12, stats: {}) }
        .to raise_error(ArgumentError, /invalid options are given/)
    end
  end

  describe '#delete' do
    it 'deletes a segment' do
      stub = stub_request(:delete, "#{base_url}/12").to_return(status: 204)

      expect(contact_segments_api.delete(12)).to be_nil
      expect(stub).to have_been_requested
    end

    it 'raises error while a campaign uses the segment' do
      stub_request(:delete, "#{base_url}/12")
        .to_return(
          status: 422,
          body: { errors: { base: ['There must be no ongoing email campaigns using this contact segment.'] } }.to_json,
          headers: json_headers
        )

      expect { contact_segments_api.delete(12) }
        .to raise_error(Mailtrap::Error, /no ongoing email campaigns using this contact segment/)
    end

    it 'raises error when the segment does not exist' do
      stub_request(:delete, "#{base_url}/999")
        .to_return(status: 404, body: { error: 'Not Found' }.to_json, headers: json_headers)

      expect { contact_segments_api.delete(999) }.to raise_error(Mailtrap::Error, /Not Found/)
    end
  end
end
