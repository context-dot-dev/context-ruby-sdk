# typed: strong

module ContextDev
  module Models
    class IndustryRetrieveNaicsResponse < ContextDev::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            ContextDev::Models::IndustryRetrieveNaicsResponse,
            ContextDev::Internal::AnyHash
          )
        end

      # Unique ID of this request, also in `X-Request-Id`. Include it when contacting
      # support.
      sig { returns(String) }
      attr_accessor :request_id

      # NAICS codes for the company.
      sig do
        returns(
          T.nilable(
            T::Array[ContextDev::Models::IndustryRetrieveNaicsResponse::Code]
          )
        )
      end
      attr_reader :codes

      sig do
        params(
          codes:
            T::Array[
              ContextDev::Models::IndustryRetrieveNaicsResponse::Code::OrHash
            ]
        ).void
      end
      attr_writer :codes

      # Domain of the company.
      sig { returns(T.nilable(String)) }
      attr_reader :domain

      sig { params(domain: String).void }
      attr_writer :domain

      # Credits this request used and your remaining balance.
      sig do
        returns(
          T.nilable(
            ContextDev::Models::IndustryRetrieveNaicsResponse::KeyMetadata
          )
        )
      end
      attr_reader :key_metadata

      sig do
        params(
          key_metadata:
            ContextDev::Models::IndustryRetrieveNaicsResponse::KeyMetadata::OrHash
        ).void
      end
      attr_writer :key_metadata

      # `true` when time ran out, so only the results that finished are included.
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :partial

      sig { params(partial: T::Boolean).void }
      attr_writer :partial

      # Always `ok` on success.
      sig { returns(T.nilable(String)) }
      attr_reader :status

      sig { params(status: String).void }
      attr_writer :status

      # Always `naics`.
      sig { returns(T.nilable(String)) }
      attr_reader :type

      sig { params(type: String).void }
      attr_writer :type

      sig do
        params(
          request_id: String,
          codes:
            T::Array[
              ContextDev::Models::IndustryRetrieveNaicsResponse::Code::OrHash
            ],
          domain: String,
          key_metadata:
            ContextDev::Models::IndustryRetrieveNaicsResponse::KeyMetadata::OrHash,
          partial: T::Boolean,
          status: String,
          type: String
        ).returns(T.attached_class)
      end
      def self.new(
        # Unique ID of this request, also in `X-Request-Id`. Include it when contacting
        # support.
        request_id:,
        # NAICS codes for the company.
        codes: nil,
        # Domain of the company.
        domain: nil,
        # Credits this request used and your remaining balance.
        key_metadata: nil,
        # `true` when time ran out, so only the results that finished are included.
        partial: nil,
        # Always `ok` on success.
        status: nil,
        # Always `naics`.
        type: nil
      )
      end

      sig do
        override.returns(
          {
            request_id: String,
            codes:
              T::Array[ContextDev::Models::IndustryRetrieveNaicsResponse::Code],
            domain: String,
            key_metadata:
              ContextDev::Models::IndustryRetrieveNaicsResponse::KeyMetadata,
            partial: T::Boolean,
            status: String,
            type: String
          }
        )
      end
      def to_hash
      end

      class Code < ContextDev::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              ContextDev::Models::IndustryRetrieveNaicsResponse::Code,
              ContextDev::Internal::AnyHash
            )
          end

        # NAICS code.
        sig { returns(String) }
        attr_accessor :code

        # How well this code fits the company.
        sig do
          returns(
            ContextDev::Models::IndustryRetrieveNaicsResponse::Code::Confidence::TaggedSymbol
          )
        end
        attr_accessor :confidence

        # Title of the NAICS code.
        sig { returns(String) }
        attr_accessor :name

        sig do
          params(
            code: String,
            confidence:
              ContextDev::Models::IndustryRetrieveNaicsResponse::Code::Confidence::OrSymbol,
            name: String
          ).returns(T.attached_class)
        end
        def self.new(
          # NAICS code.
          code:,
          # How well this code fits the company.
          confidence:,
          # Title of the NAICS code.
          name:
        )
        end

        sig do
          override.returns(
            {
              code: String,
              confidence:
                ContextDev::Models::IndustryRetrieveNaicsResponse::Code::Confidence::TaggedSymbol,
              name: String
            }
          )
        end
        def to_hash
        end

        # How well this code fits the company.
        module Confidence
          extend ContextDev::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                ContextDev::Models::IndustryRetrieveNaicsResponse::Code::Confidence
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          HIGH =
            T.let(
              :high,
              ContextDev::Models::IndustryRetrieveNaicsResponse::Code::Confidence::TaggedSymbol
            )
          MEDIUM =
            T.let(
              :medium,
              ContextDev::Models::IndustryRetrieveNaicsResponse::Code::Confidence::TaggedSymbol
            )
          LOW =
            T.let(
              :low,
              ContextDev::Models::IndustryRetrieveNaicsResponse::Code::Confidence::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                ContextDev::Models::IndustryRetrieveNaicsResponse::Code::Confidence::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end
      end

      class KeyMetadata < ContextDev::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              ContextDev::Models::IndustryRetrieveNaicsResponse::KeyMetadata,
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
