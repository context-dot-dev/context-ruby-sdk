# frozen_string_literal: true

module ContextDev
  module Models
    # @see ContextDev::Resources::Web#map_urls
    class WebMapURLsResponse < ContextDev::Internal::Type::BaseModel
      # @!attribute cache_metadata
      #   Cache status of this response.
      #
      #   @return [ContextDev::Models::WebMapURLsResponse::CacheMetadata]
      required :cache_metadata, -> { ContextDev::Models::WebMapURLsResponse::CacheMetadata }

      # @!attribute domain
      #   Normalized domain that was mapped.
      #
      #   @return [String]
      required :domain, String

      # @!attribute request_id
      #   Unique ID of this request, also in `X-Request-Id`. Include it when contacting
      #   support.
      #
      #   @return [String]
      required :request_id, String

      # @!attribute success
      #   Always `true` on success.
      #
      #   @return [Boolean, ContextDev::Models::WebMapURLsResponse::Success]
      required :success, enum: -> { ContextDev::Models::WebMapURLsResponse::Success }

      # @!attribute urls
      #   URLs found on the domain, with page metadata when available.
      #
      #   @return [Array<ContextDev::Models::WebMapURLsResponse::URL>]
      required :urls, -> { ContextDev::Internal::Type::ArrayOf[ContextDev::Models::WebMapURLsResponse::URL] }

      # @!attribute key_metadata
      #   Credits this request used and your remaining balance.
      #
      #   @return [ContextDev::Models::WebMapURLsResponse::KeyMetadata, nil]
      optional :key_metadata, -> { ContextDev::Models::WebMapURLsResponse::KeyMetadata }

      # @!attribute partial
      #   `true` when time ran out with `return-partial`, so only the results that
      #   finished are included.
      #
      #   @return [Boolean, nil]
      optional :partial, ContextDev::Internal::Type::Boolean

      # @!method initialize(cache_metadata:, domain:, request_id:, success:, urls:, key_metadata: nil, partial: nil)
      #   Some parameter documentations has been truncated, see
      #   {ContextDev::Models::WebMapURLsResponse} for more details.
      #
      #   @param cache_metadata [ContextDev::Models::WebMapURLsResponse::CacheMetadata] Cache status of this response.
      #
      #   @param domain [String] Normalized domain that was mapped.
      #
      #   @param request_id [String] Unique ID of this request, also in `X-Request-Id`. Include it when contacting su
      #
      #   @param success [Boolean, ContextDev::Models::WebMapURLsResponse::Success] Always `true` on success.
      #
      #   @param urls [Array<ContextDev::Models::WebMapURLsResponse::URL>] URLs found on the domain, with page metadata when available.
      #
      #   @param key_metadata [ContextDev::Models::WebMapURLsResponse::KeyMetadata] Credits this request used and your remaining balance.
      #
      #   @param partial [Boolean] `true` when time ran out with `return-partial`, so only the results that finishe

      # @see ContextDev::Models::WebMapURLsResponse#cache_metadata
      class CacheMetadata < ContextDev::Internal::Type::BaseModel
        # @!attribute age_ms
        #   Age of the cached data, in milliseconds. `0` for `miss` and `zdr`.
        #
        #   @return [Integer]
        required :age_ms, Integer

        # @!attribute status
        #   `hit` when served from cache, `miss` when fetched fresh, `zdr` when zero data
        #   retention bypassed the cache.
        #
        #   @return [Symbol, ContextDev::Models::WebMapURLsResponse::CacheMetadata::Status]
        required :status, enum: -> { ContextDev::Models::WebMapURLsResponse::CacheMetadata::Status }

        # @!method initialize(age_ms:, status:)
        #   Some parameter documentations has been truncated, see
        #   {ContextDev::Models::WebMapURLsResponse::CacheMetadata} for more details.
        #
        #   Cache status of this response.
        #
        #   @param age_ms [Integer] Age of the cached data, in milliseconds. `0` for `miss` and `zdr`.
        #
        #   @param status [Symbol, ContextDev::Models::WebMapURLsResponse::CacheMetadata::Status] `hit` when served from cache, `miss` when fetched fresh, `zdr` when zero data re

        # `hit` when served from cache, `miss` when fetched fresh, `zdr` when zero data
        # retention bypassed the cache.
        #
        # @see ContextDev::Models::WebMapURLsResponse::CacheMetadata#status
        module Status
          extend ContextDev::Internal::Type::Enum

          HIT = :hit
          MISS = :miss
          ZDR = :zdr

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end

      # Always `true` on success.
      #
      # @see ContextDev::Models::WebMapURLsResponse#success
      module Success
        extend ContextDev::Internal::Type::Enum

        TRUE = true

        # @!method self.values
        #   @return [Array<Boolean>]
      end

      class URL < ContextDev::Internal::Type::BaseModel
        # @!attribute url
        #   Page URL.
        #
        #   @return [String]
        required :url, String

        # @!attribute description
        #   Page description, when available.
        #
        #   @return [String, nil]
        optional :description, String

        # @!attribute keywords
        #   Keywords from the page's `keywords` meta tag.
        #
        #   @return [Array<String>, nil]
        optional :keywords, ContextDev::Internal::Type::ArrayOf[String]

        # @!attribute language
        #   Page language, when available.
        #
        #   @return [String, nil]
        optional :language, String

        # @!attribute title
        #   Page title, when available.
        #
        #   @return [String, nil]
        optional :title, String

        # @!method initialize(url:, description: nil, keywords: nil, language: nil, title: nil)
        #   @param url [String] Page URL.
        #
        #   @param description [String] Page description, when available.
        #
        #   @param keywords [Array<String>] Keywords from the page's `keywords` meta tag.
        #
        #   @param language [String] Page language, when available.
        #
        #   @param title [String] Page title, when available.
      end

      # @see ContextDev::Models::WebMapURLsResponse#key_metadata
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
        #   {ContextDev::Models::WebMapURLsResponse::KeyMetadata} for more details.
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
