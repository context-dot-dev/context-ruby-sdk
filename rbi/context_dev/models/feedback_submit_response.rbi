# typed: strong

module ContextDev
  module Models
    class FeedbackSubmitResponse < ContextDev::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            ContextDev::Models::FeedbackSubmitResponse,
            ContextDev::Internal::AnyHash
          )
        end

      # `true` when you already reported this `request_id`. `feedback_id` is then the
      # original ID.
      sig { returns(T::Boolean) }
      attr_accessor :already_submitted

      # Unique ID of the feedback.
      sig { returns(String) }
      attr_accessor :feedback_id

      # Unique ID of this request, also in `X-Request-Id`. Include it when contacting
      # support.
      sig { returns(String) }
      attr_accessor :request_id

      # Credits this request used and your remaining balance.
      sig do
        returns(
          T.nilable(ContextDev::Models::FeedbackSubmitResponse::KeyMetadata)
        )
      end
      attr_reader :key_metadata

      sig do
        params(
          key_metadata:
            ContextDev::Models::FeedbackSubmitResponse::KeyMetadata::OrHash
        ).void
      end
      attr_writer :key_metadata

      sig do
        params(
          already_submitted: T::Boolean,
          feedback_id: String,
          request_id: String,
          key_metadata:
            ContextDev::Models::FeedbackSubmitResponse::KeyMetadata::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        # `true` when you already reported this `request_id`. `feedback_id` is then the
        # original ID.
        already_submitted:,
        # Unique ID of the feedback.
        feedback_id:,
        # Unique ID of this request, also in `X-Request-Id`. Include it when contacting
        # support.
        request_id:,
        # Credits this request used and your remaining balance.
        key_metadata: nil
      )
      end

      sig do
        override.returns(
          {
            already_submitted: T::Boolean,
            feedback_id: String,
            request_id: String,
            key_metadata:
              ContextDev::Models::FeedbackSubmitResponse::KeyMetadata
          }
        )
      end
      def to_hash
      end

      class KeyMetadata < ContextDev::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              ContextDev::Models::FeedbackSubmitResponse::KeyMetadata,
              ContextDev::Internal::AnyHash
            )
          end

        # Credits charged for this request.
        sig { returns(Integer) }
        attr_accessor :credits_consumed

        # Credits your organization has left after this request.
        sig { returns(Integer) }
        attr_accessor :credits_remaining

        # True when this request ran above the normal concurrency limit at 2× the usual
        # credit cost.
        sig { returns(T.nilable(T::Boolean)) }
        attr_reader :burst

        sig { params(burst: T::Boolean).void }
        attr_writer :burst

        # Credits this request used and your remaining balance.
        sig do
          params(
            credits_consumed: Integer,
            credits_remaining: Integer,
            burst: T::Boolean
          ).returns(T.attached_class)
        end
        def self.new(
          # Credits charged for this request.
          credits_consumed:,
          # Credits your organization has left after this request.
          credits_remaining:,
          # True when this request ran above the normal concurrency limit at 2× the usual
          # credit cost.
          burst: nil
        )
        end

        sig do
          override.returns(
            {
              credits_consumed: Integer,
              credits_remaining: Integer,
              burst: T::Boolean
            }
          )
        end
        def to_hash
        end
      end
    end
  end
end
