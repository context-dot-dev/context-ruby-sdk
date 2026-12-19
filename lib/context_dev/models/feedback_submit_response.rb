# frozen_string_literal: true

module ContextDev
  module Models
    # @see ContextDev::Resources::Feedback#submit
    class FeedbackSubmitResponse < ContextDev::Internal::Type::BaseModel
      # @!attribute already_submitted
      #   `true` when you already reported this `request_id`. `feedback_id` is then the
      #   original ID.
      #
      #   @return [Boolean]
      required :already_submitted, ContextDev::Internal::Type::Boolean

      # @!attribute feedback_id
      #   Unique ID of the feedback.
      #
      #   @return [String]
      required :feedback_id, String

      # @!attribute request_id
      #   Unique ID of this request, also in `X-Request-Id`. Include it when contacting
      #   support.
      #
      #   @return [String]
      required :request_id, String

      # @!attribute key_metadata
      #   Credits this request used and your remaining balance.
      #
      #   @return [ContextDev::Models::FeedbackSubmitResponse::KeyMetadata, nil]
      optional :key_metadata, -> { ContextDev::Models::FeedbackSubmitResponse::KeyMetadata }

      # @!method initialize(already_submitted:, feedback_id:, request_id:, key_metadata: nil)
      #   Some parameter documentations has been truncated, see
      #   {ContextDev::Models::FeedbackSubmitResponse} for more details.
      #
      #   @param already_submitted [Boolean] `true` when you already reported this `request_id`. `feedback_id` is then the or
      #
      #   @param feedback_id [String] Unique ID of the feedback.
      #
      #   @param request_id [String] Unique ID of this request, also in `X-Request-Id`. Include it when contacting su
      #
      #   @param key_metadata [ContextDev::Models::FeedbackSubmitResponse::KeyMetadata] Credits this request used and your remaining balance.

      # @see ContextDev::Models::FeedbackSubmitResponse#key_metadata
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
        #   {ContextDev::Models::FeedbackSubmitResponse::KeyMetadata} for more details.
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
