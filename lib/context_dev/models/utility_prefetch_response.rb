# frozen_string_literal: true

module ContextDev
  module Models
    # @see ContextDev::Resources::Utility#prefetch
    class UtilityPrefetchResponse < ContextDev::Internal::Type::BaseModel
      # @!attribute request_id
      #   Unique ID of this request, also in `X-Request-Id`. Include it when contacting
      #   support.
      #
      #   @return [String]
      required :request_id, String

      # @!attribute domain
      #   Domain queued for prefetching.
      #
      #   @return [String, nil]
      optional :domain, String

      # @!attribute key_metadata
      #   Credits this request used and your remaining balance.
      #
      #   @return [ContextDev::Models::UtilityPrefetchResponse::KeyMetadata, nil]
      optional :key_metadata, -> { ContextDev::Models::UtilityPrefetchResponse::KeyMetadata }

      # @!attribute message
      #   Human-readable confirmation.
      #
      #   @return [String, nil]
      optional :message, String

      # @!attribute status
      #   Always `ok` on success.
      #
      #   @return [String, nil]
      optional :status, String

      # @!attribute type
      #   Data type that was queued, from the request.
      #
      #   @return [Symbol, ContextDev::Models::UtilityPrefetchResponse::Type, nil]
      optional :type, enum: -> { ContextDev::Models::UtilityPrefetchResponse::Type }

      # @!method initialize(request_id:, domain: nil, key_metadata: nil, message: nil, status: nil, type: nil)
      #   Some parameter documentations has been truncated, see
      #   {ContextDev::Models::UtilityPrefetchResponse} for more details.
      #
      #   @param request_id [String] Unique ID of this request, also in `X-Request-Id`. Include it when contacting su
      #
      #   @param domain [String] Domain queued for prefetching.
      #
      #   @param key_metadata [ContextDev::Models::UtilityPrefetchResponse::KeyMetadata] Credits this request used and your remaining balance.
      #
      #   @param message [String] Human-readable confirmation.
      #
      #   @param status [String] Always `ok` on success.
      #
      #   @param type [Symbol, ContextDev::Models::UtilityPrefetchResponse::Type] Data type that was queued, from the request.

      # @see ContextDev::Models::UtilityPrefetchResponse#key_metadata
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
        #   {ContextDev::Models::UtilityPrefetchResponse::KeyMetadata} for more details.
        #
        #   Credits this request used and your remaining balance.
        #
        #   @param credits_consumed [Integer] Credits charged for this request.
        #
        #   @param credits_remaining [Integer] Credits your organization has left after this request.
        #
        #   @param burst [Boolean] True when this request ran above the normal concurrency limit at 2× the usual cr
      end

      # Data type that was queued, from the request.
      #
      # @see ContextDev::Models::UtilityPrefetchResponse#type
      module Type
        extend ContextDev::Internal::Type::Enum

        BRAND = :brand
        STYLEGUIDE = :styleguide

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
