# typed: strong

module ContextDev
  module Models
    module Webhooks
      class DeliveryListAttemptsResponse < ContextDev::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              ContextDev::Models::Webhooks::DeliveryListAttemptsResponse,
              ContextDev::Internal::AnyHash
            )
          end

        # Delivery attempts on this page.
        sig { returns(T::Array[ContextDev::Webhooks::Attempt]) }
        attr_accessor :data

        # Whether more results are available after this page.
        sig { returns(T::Boolean) }
        attr_accessor :has_more

        # Pass as `cursor` to fetch the next page. `null` on the last page.
        sig { returns(T.nilable(String)) }
        attr_accessor :next_cursor

        # Unique ID of this request, also in `X-Request-Id`. Include it when contacting
        # support.
        sig { returns(String) }
        attr_accessor :request_id

        # Credits this request used and your remaining balance.
        sig do
          returns(
            T.nilable(
              ContextDev::Models::Webhooks::DeliveryListAttemptsResponse::KeyMetadata
            )
          )
        end
        attr_reader :key_metadata

        sig do
          params(
            key_metadata:
              ContextDev::Models::Webhooks::DeliveryListAttemptsResponse::KeyMetadata::OrHash
          ).void
        end
        attr_writer :key_metadata

        sig do
          params(
            data: T::Array[ContextDev::Webhooks::Attempt::OrHash],
            has_more: T::Boolean,
            next_cursor: T.nilable(String),
            request_id: String,
            key_metadata:
              ContextDev::Models::Webhooks::DeliveryListAttemptsResponse::KeyMetadata::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          # Delivery attempts on this page.
          data:,
          # Whether more results are available after this page.
          has_more:,
          # Pass as `cursor` to fetch the next page. `null` on the last page.
          next_cursor:,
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
              data: T::Array[ContextDev::Webhooks::Attempt],
              has_more: T::Boolean,
              next_cursor: T.nilable(String),
              request_id: String,
              key_metadata:
                ContextDev::Models::Webhooks::DeliveryListAttemptsResponse::KeyMetadata
            }
          )
        end
        def to_hash
        end

        class KeyMetadata < ContextDev::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                ContextDev::Models::Webhooks::DeliveryListAttemptsResponse::KeyMetadata,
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
