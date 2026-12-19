# typed: strong

module ContextDev
  module Models
    module Webhooks
      class DeliveryRetryResponse < ContextDev::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              ContextDev::Models::Webhooks::DeliveryRetryResponse,
              ContextDev::Internal::AnyHash
            )
          end

        # Unique ID of the delivery.
        sig { returns(String) }
        attr_accessor :id

        # Unique ID of this request, also in `X-Request-Id`. Include it when contacting
        # support.
        sig { returns(String) }
        attr_accessor :request_id

        # Credits this request used and your remaining balance.
        sig do
          returns(
            T.nilable(
              ContextDev::Models::Webhooks::DeliveryRetryResponse::KeyMetadata
            )
          )
        end
        attr_reader :key_metadata

        sig do
          params(
            key_metadata:
              ContextDev::Models::Webhooks::DeliveryRetryResponse::KeyMetadata::OrHash
          ).void
        end
        attr_writer :key_metadata

        sig do
          params(
            id: String,
            request_id: String,
            key_metadata:
              ContextDev::Models::Webhooks::DeliveryRetryResponse::KeyMetadata::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          # Unique ID of the delivery.
          id:,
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
              id: String,
              request_id: String,
              key_metadata:
                ContextDev::Models::Webhooks::DeliveryRetryResponse::KeyMetadata
            }
          )
        end
        def to_hash
        end

        class KeyMetadata < ContextDev::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                ContextDev::Models::Webhooks::DeliveryRetryResponse::KeyMetadata,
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
end
