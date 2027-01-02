# frozen_string_literal: true

module ContextDev
  module Models
    # @see ContextDev::Resources::Agent#events
    #
    # @see ContextDev::Resources::Agent#events_streaming
    class AgentEventsParams < ContextDev::Internal::Type::BaseModel
      extend ContextDev::Internal::Type::RequestParameters::Converter
      include ContextDev::Internal::Type::RequestParameters

      # @!attribute run_id
      #   ID of the run.
      #
      #   @return [String]
      required :run_id, String

      # @!attribute cursor
      #   Fetch activity after this event in the requested order.
      #
      #   @return [String, nil]
      optional :cursor, String

      # @!attribute limit
      #   Maximum events per page. A stream can send multiple pages.
      #
      #   @return [Integer, nil]
      optional :limit, Integer

      # @!attribute order
      #   Use desc for newest first. Streams use asc.
      #
      #   @return [Symbol, ContextDev::Models::AgentEventsParams::Order, nil]
      optional :order, enum: -> { ContextDev::AgentEventsParams::Order }

      # @!attribute last_event_id
      #   Resume a stream after the last event you processed. This header takes precedence
      #   over `cursor` when streaming.
      #
      #   @return [String, nil]
      optional :last_event_id, String

      # @!method initialize(run_id:, cursor: nil, limit: nil, order: nil, last_event_id: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {ContextDev::Models::AgentEventsParams} for more details.
      #
      #   @param run_id [String] ID of the run.
      #
      #   @param cursor [String] Fetch activity after this event in the requested order.
      #
      #   @param limit [Integer] Maximum events per page. A stream can send multiple pages.
      #
      #   @param order [Symbol, ContextDev::Models::AgentEventsParams::Order] Use desc for newest first. Streams use asc.
      #
      #   @param last_event_id [String] Resume a stream after the last event you processed. This header takes precedence
      #
      #   @param request_options [ContextDev::RequestOptions, Hash{Symbol=>Object}]

      # Use desc for newest first. Streams use asc.
      module Order
        extend ContextDev::Internal::Type::Enum

        ASC = :asc
        DESC = :desc

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
