# frozen_string_literal: true

require_relative 'base_api'
require_relative 'contact_segment'

module Mailtrap
  class ContactSegmentsAPI
    include BaseAPI

    self.supported_options = %i[name conditions]

    self.response_class = ContactSegment

    # Lists the account's contact segments, oldest first, one page at a time; without contact counts.
    # Pass +pagination[:next_token]+ with the same +per_page+ to get the next page.
    # @param per_page [Integer, nil] Number of segments per page (max 100, default 50)
    # @param token [Integer, nil] Page number to retrieve (page-token pagination, default 1)
    # @return [ContactSegmentsListResponse] The page of segments and pagination metadata
    # @!macro api_errors
    def list(per_page: nil, token: nil)
      query_params = {}
      query_params[:per_page] = per_page unless per_page.nil?
      query_params[:token] = token unless token.nil?

      response = client.get(base_path, query_params)

      ContactSegmentsListResponse.new(
        data: Array(response[:data]).map { |item| build_entity(item, response_class) },
        pagination: response[:pagination]
      )
    end

    # Retrieves a contact segment with its contact counts in +stats+
    # @param segment_id [Integer] The contact segment ID
    # @return [ContactSegment] Contact segment object
    # @!macro api_errors
    def get(segment_id)
      base_get(segment_id)
    end

    # Creates a contact segment
    # @param [Hash] options The parameters to create
    # @option options [String] :name The contact segment name, unique in the account (required)
    # @option options [Array<Array<Hash>>] :conditions Groups of conditions, each condition
    #   +{ name:, operator:, value: }+; see the API docs for the fields, operators and values.
    #   Left out, the segment has no conditions
    # @return [ContactSegment] Created contact segment object
    # @!macro api_errors
    # @raise [ArgumentError] If invalid options are provided
    def create(options)
      base_create(options)
    end

    # Updates a contact segment. Only the options you give are sent; the others stay as they are.
    # @param segment_id [Integer] The contact segment ID
    # @param [Hash] options The parameters to update
    # @option options [String] :name The contact segment name, unique in the account
    # @option options [Array<Array<Hash>>] :conditions Replaces all conditions, see {#create};
    #   +[]+ removes them
    # @return [ContactSegment] Updated contact segment object
    # @!macro api_errors
    # @raise [ArgumentError] If invalid options are provided
    def update(segment_id, options)
      base_update(segment_id, options)
    end

    # Deletes a contact segment
    # @param segment_id [Integer] The contact segment ID
    # @return nil
    # @!macro api_errors
    # @raise [Mailtrap::Error] While a campaign that uses the segment is scheduled or sending
    def delete(segment_id)
      base_delete(segment_id)
    end

    private

    def base_path
      "/api/accounts/#{account_id}/contacts/segments"
    end

    def handle_response(response)
      build_entity(response[:data], response_class)
    end
  end
end
