# frozen_string_literal: true

require_relative 'base_api'
require_relative 'contact'

module Mailtrap
  class ContactsAPI
    include BaseAPI

    self.supported_options = %i[email fields list_ids subscription_topics]
    self.response_class = Contact

    # Lists the account's contacts, one page at a time. Only the filters you give are sent, and a
    # contact must match all of them. Pass +pagination[:next_token]+ as +token+, with the same filters
    # and +per_page+, to get the next page. It is +nil+ once a page has fewer contacts than +per_page+;
    # a full page always gets one, so the page after it can be empty. The contacts come without
    # subscription topics (+subscription_topics+ is +nil+); {#get} returns them.
    # @param list_id [Integer, nil] Only contacts in this contact list
    # @param segment_id [Integer, nil] Only contacts that match this contact segment, unsubscribed ones included
    # @param status [String, nil] Only contacts with this status (+subscribed+ or +unsubscribed+)
    # @param email [String, nil] Only contacts whose email contains this value (case-insensitive)
    # @param per_page [Integer, nil] Number of contacts per page (max 50, default 25)
    # @param token [String, nil] Cursor from the previous page's +pagination[:next_token]+
    # @return [ContactsListResponse] The page of contacts and pagination metadata
    # @!macro api_errors
    def list(list_id: nil, segment_id: nil, status: nil, email: nil, per_page: nil, token: nil) # rubocop:disable Metrics/ParameterLists
      query_params = { list_id:, segment_id:, status:, email:, per_page:, token: }.compact

      response = client.get(base_path, query_params)

      ContactsListResponse.new(
        data: Array(response[:data]).map { |item| build_entity(item, response_class) },
        pagination: response[:pagination]
      )
    end

    # Retrieves a specific contact
    # @param contact_id [String] The contact identifier, which can be either a UUID or an email address
    # @return [Contact] Contact object
    # @!macro api_errors
    def get(contact_id)
      base_get(contact_id)
    end

    # Creates a new contact
    # @param [Hash] options The parameters to create
    # @option options [String] :email The contact's email address
    # @option options [Hash] :fields The contact's fields
    # @option options [Array<Integer>] :list_ids The contact's list IDs
    # @option options [Array<Hash>] :subscription_topics Subscription topic preferences,
    #   see {#upsert}
    # @return [Contact] Created contact object
    # @!macro api_errors
    # @raise [ArgumentError] If invalid options are provided
    # @raise [Mailtrap::Error] With a 503 when the contact was saved but its subscription topic
    #   preferences were not; send them again with {#upsert}
    def create(options)
      base_create(options)
    end

    # Deletes a contact
    # @param contact_id [String] The contact ID
    # @return nil
    # @!macro api_errors
    def delete(contact_id)
      base_delete(contact_id)
    end

    # Updates an existing contact or creates a new one if it doesn't exist
    # @param contact_id [String] The contact ID or email address
    # @param [Hash] options The parameters to update
    # @option options [String] :email The contact's email address
    # @option options [Hash] :fields The contact's fields
    # @option options [Boolean] :unsubscribed Whether to unsubscribe the contact
    # @option options [Array<Hash>] :subscription_topics Subscription topic preferences to set, each
    #   +{ subscription_topic_id:, domain_id:, status: }+ with +status+ +subscribed+ or +unsubscribed+
    #   and +domain_id+ the sending domain it applies to; preferences left out keep their status.
    #   Fails with a validation error on an account without subscription topics
    # @return [Contact] Updated contact object
    # @!macro api_errors
    # @raise [ArgumentError] If invalid options are provided
    # @raise [Mailtrap::Error] With a 503 when the contact was saved but its subscription topic
    #   preferences were not; send them again in an update of the contact
    def upsert(contact_id, options)
      base_update(contact_id, options, %i[email fields unsubscribed subscription_topics])
    end

    # Adds a contact to specified lists
    # @param contact_id [String] The contact ID or email address
    # @param contact_list_ids [Array<Integer>] Array of list IDs to add the contact to
    # @return [Contact] Updated contact object
    # @!macro api_errors
    def add_to_lists(contact_id, contact_list_ids = [])
      update_lists(contact_id, list_ids_included: contact_list_ids)
    end

    # Removes a contact from specified lists
    # @param contact_id [String] The contact ID or email address
    # @param contact_list_ids [Array<Integer>] Array of list IDs to remove the contact from
    # @return [Contact] Updated contact object
    # @!macro api_errors
    def remove_from_lists(contact_id, contact_list_ids = [])
      update_lists(contact_id, list_ids_excluded: contact_list_ids)
    end

    private

    def update_lists(contact_id, options)
      base_update(contact_id, options, %i[list_ids_included list_ids_excluded])
    end

    def wrap_request(options)
      { contact: options }
    end

    def handle_response(response)
      response_class.new response[:data].slice(*response_class.members).merge(action: response[:action])
    end

    def base_path
      "/api/accounts/#{account_id}/contacts"
    end
  end
end
