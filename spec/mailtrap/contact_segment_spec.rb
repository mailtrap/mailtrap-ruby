# frozen_string_literal: true

RSpec.describe Mailtrap::ContactSegment do
  describe '#initialize' do
    subject(:segment) { described_class.new(attributes) }

    let(:attributes) do
      {
        id: 12,
        name: 'Engaged Acme customers',
        conditions: [[{ name: 'email', operator: 'ends_with', value: '@acme.com' }]],
        created_at: '2026-11-20T10:15:30.123Z',
        updated_at: '2026-11-21T08:02:11.456Z',
        stats: { contacts_count: 340, subscribed_contacts_count: 310 }
      }
    end

    it 'creates a contact segment with all attributes' do
      expect(segment).to have_attributes(attributes)
    end
  end

  describe Mailtrap::ContactSegmentsListResponse do
    subject(:response) { described_class.new(data: [segment], pagination: { token: 1 }) }

    let(:segment) { Mailtrap::ContactSegment.new(id: 12) }

    it 'exposes the page and its pagination' do
      expect(response).to have_attributes(data: [segment], pagination: { token: 1 })
    end
  end
end
