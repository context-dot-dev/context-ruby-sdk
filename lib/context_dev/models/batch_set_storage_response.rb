# frozen_string_literal: true

module ContextDev
  module Models
    # @see ContextDev::Resources::Batch#set_storage
    class BatchSetStorageResponse < ContextDev::Internal::Type::BaseModel
      # @!attribute request_id
      #   Unique ID of this request, also in `X-Request-Id`. Include it when contacting
      #   support.
      #
      #   @return [String]
      required :request_id, String

      # @!attribute storage
      #   Amazon S3 destination for batch results. Allow the Context.dev delivery role to
      #   use `s3:PutObject` on the prefix only when `aws:PrincipalTag/organization_id`
      #   equals your Context.dev organization ID. Results remain available from
      #   `GET /batch/{batch_id}/results` even if an upload fails.
      #
      #   @return [ContextDev::Models::Storage]
      required :storage, -> { ContextDev::Storage }

      # @!attribute key_metadata
      #   Credits this request used and your remaining balance.
      #
      #   @return [ContextDev::Models::BatchSetStorageResponse::KeyMetadata, nil]
      optional :key_metadata, -> { ContextDev::Models::BatchSetStorageResponse::KeyMetadata }

      # @!method initialize(request_id:, storage:, key_metadata: nil)
      #   Some parameter documentations has been truncated, see
      #   {ContextDev::Models::BatchSetStorageResponse} for more details.
      #
      #   @param request_id [String] Unique ID of this request, also in `X-Request-Id`. Include it when contacting su
      #
      #   @param storage [ContextDev::Models::Storage] Amazon S3 destination for batch results. Allow the Context.dev delivery role to
      #
      #   @param key_metadata [ContextDev::Models::BatchSetStorageResponse::KeyMetadata] Credits this request used and your remaining balance.

      # @see ContextDev::Models::BatchSetStorageResponse#key_metadata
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
        #   {ContextDev::Models::BatchSetStorageResponse::KeyMetadata} for more details.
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
