# frozen_string_literal: true

require 'spec_helper'

RSpec.describe Mailtrap::Contact do
  subject(:contact) { described_class.new(attributes) }

  let(:attributes) do
    {
      id: '123',
      email: 'test@example.com',
      fields: { name: 'Test User' },
      list_ids: [1, 2],
      status: 'subscribed',
      created_at: 1_700_000_000,
      updated_at: 1_700_000_100,
      subscription_topics: [{ subscription_topic_id: 12, domain_id: 4321, status: 'unsubscribed' }]
    }
  end

  it 'creates a contact with all attributes' do
    expect(contact).to have_attributes(attributes)
  end

  describe '#newly_created?' do
    it { is_expected.to be_newly_created }

    context "when action is 'created'" do
      let(:attributes) { super().merge(action: 'created') }

      it { is_expected.to be_newly_created }
    end

    context "when action is 'updated'" do
      let(:attributes) { super().merge(action: 'updated') }

      it { is_expected.not_to be_newly_created }
    end
  end

  describe Mailtrap::ContactsListResponse do
    subject(:response) { described_class.new(data: [contact], pagination: { next_token: 'WzE3NDI5MDY5OTkxMjNd' }) }

    let(:contact) { Mailtrap::Contact.new(id: '123') }

    it 'exposes the page and its pagination' do
      expect(response).to have_attributes(data: [contact], pagination: { next_token: 'WzE3NDI5MDY5OTkxMjNd' })
    end
  end
end
