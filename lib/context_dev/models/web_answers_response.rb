# frozen_string_literal: true

module ContextDev
  module Models
    # @see ContextDev::Resources::Web#answers
    class WebAnswersResponse < ContextDev::Internal::Type::BaseModel
      # @!attribute json_content
      #   The answer, in the shape of `json_format`.
      #
      #   @return [Hash{Symbol=>Object}]
      required :json_content, ContextDev::Internal::Type::HashOf[ContextDev::Internal::Type::Unknown]

      # @!attribute request_id
      #   Unique ID of this request, also in `X-Request-Id`. Include it when contacting
      #   support.
      #
      #   @return [String]
      required :request_id, String

      # @!attribute sources
      #   URLs of the pages and company or person records read for the answer, then URLs
      #   cited in it.
      #
      #   @return [Array<String>]
      required :sources, ContextDev::Internal::Type::ArrayOf[String]

      # @!attribute key_metadata
      #   Credits this request used and your remaining balance.
      #
      #   @return [ContextDev::Models::WebAnswersResponse::KeyMetadata, nil]
      optional :key_metadata, -> { ContextDev::Models::WebAnswersResponse::KeyMetadata }

      # @!attribute partial
      #   `true` when the answer is incomplete: time ran out, or a list item has no
      #   researched values.
      #
      #   @return [Boolean, nil]
      optional :partial, ContextDev::Internal::Type::Boolean

      # @!method initialize(json_content:, request_id:, sources:, key_metadata: nil, partial: nil)
      #   Some parameter documentations has been truncated, see
      #   {ContextDev::Models::WebAnswersResponse} for more details.
      #
      #   @param json_content [Hash{Symbol=>Object}] The answer, in the shape of `json_format`.
      #
      #   @param request_id [String] Unique ID of this request, also in `X-Request-Id`. Include it when contacting su
      #
      #   @param sources [Array<String>] URLs of the pages and company or person records read for the answer, then URLs c
      #
      #   @param key_metadata [ContextDev::Models::WebAnswersResponse::KeyMetadata] Credits this request used and your remaining balance.
      #
      #   @param partial [Boolean] `true` when the answer is incomplete: time ran out, or a list item has no resear

      # @see ContextDev::Models::WebAnswersResponse#key_metadata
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
        #   {ContextDev::Models::WebAnswersResponse::KeyMetadata} for more details.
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
