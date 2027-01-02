# frozen_string_literal: true

module ContextDev
  module Models
    # @see ContextDev::Resources::Agent#retrieve
    class AgentRetrieveParams < ContextDev::Internal::Type::BaseModel
      extend ContextDev::Internal::Type::RequestParameters::Converter
      include ContextDev::Internal::Type::RequestParameters

      # @!attribute run_id
      #   ID of the run.
      #
      #   @return [String]
      required :run_id, String

      # @!attribute cursor
      #   `next_cursor` from an earlier response, to get only the results after it. Omit
      #   to start from the first result.
      #
      #   @return [String, nil]
      optional :cursor, String

      # @!attribute include_inputs
      #   Include the original subjects to edit or repeat this run.
      #
      #   @return [Boolean, nil]
      optional :include_inputs, ContextDev::Internal::Type::Boolean

      # @!attribute include_schema
      #   Include the original output schema for a structured run.
      #
      #   @return [Boolean, nil]
      optional :include_schema, ContextDev::Internal::Type::Boolean

      # @!attribute limit
      #   Maximum number of results to return.
      #
      #   @return [Integer, nil]
      optional :limit, Integer

      # @!method initialize(run_id:, cursor: nil, include_inputs: nil, include_schema: nil, limit: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {ContextDev::Models::AgentRetrieveParams} for more details.
      #
      #   @param run_id [String] ID of the run.
      #
      #   @param cursor [String] `next_cursor` from an earlier response, to get only the results after it. Omit t
      #
      #   @param include_inputs [Boolean] Include the original subjects to edit or repeat this run.
      #
      #   @param include_schema [Boolean] Include the original output schema for a structured run.
      #
      #   @param limit [Integer] Maximum number of results to return.
      #
      #   @param request_options [ContextDev::RequestOptions, Hash{Symbol=>Object}]
    end
  end
end
