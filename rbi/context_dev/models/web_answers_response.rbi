# typed: strong

module ContextDev
  module Models
    class WebAnswersResponse < ContextDev::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            ContextDev::Models::WebAnswersResponse,
            ContextDev::Internal::AnyHash
          )
        end

      # The answer, in the shape of `json_format`.
      sig { returns(T::Hash[Symbol, T.anything]) }
      attr_accessor :json_content

      # Unique ID of this request, also in `X-Request-Id`. Include it when contacting
      # support.
      sig { returns(String) }
      attr_accessor :request_id

      # URLs of the pages and company or person records read for the answer, then URLs
      # cited in it.
      sig { returns(T::Array[String]) }
      attr_accessor :sources

      # Credits this request used and your remaining balance.
      sig do
        returns(T.nilable(ContextDev::Models::WebAnswersResponse::KeyMetadata))
      end
      attr_reader :key_metadata

      sig do
        params(
          key_metadata:
            ContextDev::Models::WebAnswersResponse::KeyMetadata::OrHash
        ).void
      end
      attr_writer :key_metadata

      # `true` when the answer is incomplete: time ran out, or a list item has no
      # researched values.
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :partial

      sig { params(partial: T::Boolean).void }
      attr_writer :partial

      sig do
        params(
          json_content: T::Hash[Symbol, T.anything],
          request_id: String,
          sources: T::Array[String],
          key_metadata:
            ContextDev::Models::WebAnswersResponse::KeyMetadata::OrHash,
          partial: T::Boolean
        ).returns(T.attached_class)
      end
      def self.new(
        # The answer, in the shape of `json_format`.
        json_content:,
        # Unique ID of this request, also in `X-Request-Id`. Include it when contacting
        # support.
        request_id:,
        # URLs of the pages and company or person records read for the answer, then URLs
        # cited in it.
        sources:,
        # Credits this request used and your remaining balance.
        key_metadata: nil,
        # `true` when the answer is incomplete: time ran out, or a list item has no
        # researched values.
        partial: nil
      )
      end

      sig do
        override.returns(
          {
            json_content: T::Hash[Symbol, T.anything],
            request_id: String,
            sources: T::Array[String],
            key_metadata: ContextDev::Models::WebAnswersResponse::KeyMetadata,
            partial: T::Boolean
          }
        )
      end
      def to_hash
      end

      class KeyMetadata < ContextDev::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              ContextDev::Models::WebAnswersResponse::KeyMetadata,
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
