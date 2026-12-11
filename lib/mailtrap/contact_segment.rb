# frozen_string_literal: true

module Mailtrap
  # Data Transfer Object for Contact Segment
  # @attr_reader id [Integer] The contact segment ID
  # @attr_reader name [String] The contact segment name
  # @attr_reader conditions [Array<Array<Hash>>] Groups of conditions, each condition
  #   +{ name:, operator:, value: }+. A contact matches when it matches every condition of at least
  #   one group. See the API docs for the fields, operators and values
  # @attr_reader created_at [String] The creation timestamp (ISO 8601)
  # @attr_reader updated_at [String] The last update timestamp (ISO 8601)
  # @attr_reader stats [Hash, nil] Contact counts (+contacts_count+, +subscribed_contacts_count+);
  #   set only by {ContactSegmentsAPI#get}
  ContactSegment = Struct.new(
    :id,
    :name,
    :conditions,
    :created_at,
    :updated_at,
    :stats,
    keyword_init: true
  )

  # Response from listing contact segments (paginated)
  # @attr_reader data [Array<ContactSegment>] Page of contact segments, oldest first
  # @attr_reader pagination [Hash] Page-token pagination metadata
  #   (+token+, +prev_token+, +next_token+, +first_url+, +prev_url+, +current_url+, +next_url+)
  ContactSegmentsListResponse = Struct.new(
    :data,
    :pagination,
    keyword_init: true
  )
end
