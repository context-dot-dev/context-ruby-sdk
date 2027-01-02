# frozen_string_literal: true

module ContextDev
  module Models
    # @see ContextDev::Resources::Agent#events
    #
    # @see ContextDev::Resources::Agent#events_streaming
    class AgentEventsResponse < ContextDev::Internal::Type::BaseModel
      # @!attribute data
      #
      #   @return [Array<ContextDev::Models::AgentEvent::UnionMember0, ContextDev::Models::AgentEvent::UnionMember1, ContextDev::Models::AgentEvent::UnionMember2, ContextDev::Models::AgentEvent::UnionMember3, ContextDev::Models::AgentEvent::UnionMember4, ContextDev::Models::AgentEvent::UnionMember5, ContextDev::Models::AgentEvent::UnionMember6, ContextDev::Models::AgentEvent::UnionMember7, ContextDev::Models::AgentEvent::UnionMember8, ContextDev::Models::AgentEvent::UnionMember9>]
      required :data, -> { ContextDev::Internal::Type::ArrayOf[union: ContextDev::AgentEvent] }

      # @!attribute has_more
      #
      #   @return [Boolean]
      required :has_more, ContextDev::Internal::Type::Boolean

      # @!attribute next_cursor
      #
      #   @return [String, nil]
      required :next_cursor, String, nil?: true

      # @!attribute request_id
      #   Unique ID of this request, also in `X-Request-Id`. Include it when contacting
      #   support.
      #
      #   @return [String]
      required :request_id, String

      # @!attribute key_metadata
      #   Credits this request used and your remaining balance.
      #
      #   @return [ContextDev::Models::AgentEventsResponse::KeyMetadata, nil]
      optional :key_metadata, -> { ContextDev::Models::AgentEventsResponse::KeyMetadata }

      # @!method initialize(data:, has_more:, next_cursor:, request_id:, key_metadata: nil)
      #   Some parameter documentations has been truncated, see
      #   {ContextDev::Models::AgentEventsResponse} for more details.
      #
      #   @param data [Array<ContextDev::Models::AgentEvent::UnionMember0, ContextDev::Models::AgentEvent::UnionMember1, ContextDev::Models::AgentEvent::UnionMember2, ContextDev::Models::AgentEvent::UnionMember3, ContextDev::Models::AgentEvent::UnionMember4, ContextDev::Models::AgentEvent::UnionMember5, ContextDev::Models::AgentEvent::UnionMember6, ContextDev::Models::AgentEvent::UnionMember7, ContextDev::Models::AgentEvent::UnionMember8, ContextDev::Models::AgentEvent::UnionMember9>]
      #
      #   @param has_more [Boolean]
      #
      #   @param next_cursor [String, nil]
      #
      #   @param request_id [String] Unique ID of this request, also in `X-Request-Id`. Include it when contacting su
      #
      #   @param key_metadata [ContextDev::Models::AgentEventsResponse::KeyMetadata] Credits this request used and your remaining balance.

      # @see ContextDev::Models::AgentEventsResponse#key_metadata
      class KeyMetadata < ContextDev::Internal::Type::BaseModel
        # @!attribute credits_consumed
        #   Credits charged for this request.
        #
        #   @return [Integer]
        required :credits_consumed, Integer

        # @!attribute credits_remaining
        #   Credits your organization has left after this request.
        #
        #   @return [Integer]
        required :credits_remaining, Integer

        # @!attribute burst
        #   True when this request ran above the normal concurrency limit at 2× the usual
        #   credit cost.
        #
        #   @return [Boolean, nil]
        optional :burst, ContextDev::Internal::Type::Boolean

        # @!method initialize(credits_consumed:, credits_remaining:, burst: nil)
        #   Some parameter documentations has been truncated, see
        #   {ContextDev::Models::AgentEventsResponse::KeyMetadata} for more details.
        #
        #   Credits this request used and your remaining balance.
        #
        #   @param credits_consumed [Integer] Credits charged for this request.
        #
        #   @param credits_remaining [Integer] Credits your organization has left after this request.
        #
        #   @param burst [Boolean] True when this request ran above the normal concurrency limit at 2× the usual cr
      end
    end
  end
end
