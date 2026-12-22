# frozen_string_literal: true

module Mailtrap
  # Data Transfer Object for Contact
  # @see https://api-docs.mailtrap.io/docs/mailtrap-api-docs/220a54e31e5ca-contact
  # @attr_reader id [String] The contact ID
  # @attr_reader email [String] The contact's email address
  # @attr_reader fields [Hash] Object of fields with merge tags
  # @attr_reader list_ids [Array<Integer>] Array of list IDs
  # @attr_reader status [String] The contact status (subscribed/unsubscribed)
  # @attr_reader created_at [Integer] The creation timestamp
  # @attr_reader updated_at [Integer] The last update timestamp
  # @attr_reader subscription_topics [Array<Hash>, nil] The contact's subscription topic preferences,
  #   each +{ subscription_topic_id:, domain_id:, status: }+ with +status+ +subscribed+ or +unsubscribed+;
  #   empty when the account has no live topics. +nil+ when subscription topics are not available for the account,
  #   or when the preferences could not be read (retry then)
  Contact = Struct.new(
    :id,
    :email,
    :fields,
    :list_ids,
    :status,
    :created_at,
    :updated_at,
    :subscription_topics,
    keyword_init: true
  ) do
    def initialize(options)
      @action = options[:action]
      super(options.except(:action))
    end

    # @return [Boolean] Whether the contact was newly created. Only meaningful for {ContactsAPI#create} and
    #   {ContactsAPI#upsert} results; contacts from {ContactsAPI#get} and {ContactsAPI#list} always return +true+
    def newly_created?
      @action != 'updated'
    end
  end

  # Response from listing contacts (paginated)
  # @attr_reader data [Array<Contact>] Page of contacts. The list leaves out subscription topics, so
  #   +subscription_topics+ is always +nil+ here; {ContactsAPI#get} returns them
  # @attr_reader pagination [Hash] Cursor pagination metadata
  #   (+token+, +prev_token+, +next_token+, +first_url+, +prev_url+, +current_url+, +next_url+).
  #   The tokens are opaque cursor strings, not page numbers. +next_token+ is +nil+ once a page has fewer
  #   contacts than +per_page+; a full page always gets one, so the page after it can be empty.
  #   +prev_token+ and +prev_url+ are always +nil+
  ContactsListResponse = Struct.new(
    :data,
    :pagination,
    keyword_init: true
  )
end
