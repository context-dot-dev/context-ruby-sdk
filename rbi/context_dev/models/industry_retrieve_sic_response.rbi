# typed: strong

module ContextDev
  module Models
    class IndustryRetrieveSicResponse < ContextDev::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            ContextDev::Models::IndustryRetrieveSicResponse,
            ContextDev::Internal::AnyHash
          )
        end

      # Unique ID of this request, also in `X-Request-Id`. Include it when contacting
      # support.
      sig { returns(String) }
      attr_accessor :request_id

      # SIC list used for this result.
      sig do
        returns(
          T.nilable(
            ContextDev::Models::IndustryRetrieveSicResponse::Classification::TaggedSymbol
          )
        )
      end
      attr_reader :classification

      sig do
        params(
          classification:
            ContextDev::Models::IndustryRetrieveSicResponse::Classification::OrSymbol
        ).void
      end
      attr_writer :classification

      # SIC codes for the company.
      sig do
        returns(
          T.nilable(
            T::Array[ContextDev::Models::IndustryRetrieveSicResponse::Code]
          )
        )
      end
      attr_reader :codes

      sig do
        params(
          codes:
            T::Array[
              ContextDev::Models::IndustryRetrieveSicResponse::Code::OrHash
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
            ContextDev::Models::IndustryRetrieveSicResponse::KeyMetadata
          )
        )
      end
      attr_reader :key_metadata

      sig do
        params(
          key_metadata:
            ContextDev::Models::IndustryRetrieveSicResponse::KeyMetadata::OrHash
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

      # Always `sic`.
      sig { returns(T.nilable(String)) }
      attr_reader :type

      sig { params(type: String).void }
      attr_writer :type

      sig do
        params(
          request_id: String,
          classification:
            ContextDev::Models::IndustryRetrieveSicResponse::Classification::OrSymbol,
          codes:
            T::Array[
              ContextDev::Models::IndustryRetrieveSicResponse::Code::OrHash
            ],
          domain: String,
          key_metadata:
            ContextDev::Models::IndustryRetrieveSicResponse::KeyMetadata::OrHash,
          partial: T::Boolean,
          status: String,
          type: String
        ).returns(T.attached_class)
      end
      def self.new(
        # Unique ID of this request, also in `X-Request-Id`. Include it when contacting
        # support.
        request_id:,
        # SIC list used for this result.
        classification: nil,
        # SIC codes for the company.
        codes: nil,
        # Domain of the company.
        domain: nil,
        # Credits this request used and your remaining balance.
        key_metadata: nil,
        # `true` when time ran out, so only the results that finished are included.
        partial: nil,
        # Always `ok` on success.
        status: nil,
        # Always `sic`.
        type: nil
      )
      end

      sig do
        override.returns(
          {
            request_id: String,
            classification:
              ContextDev::Models::IndustryRetrieveSicResponse::Classification::TaggedSymbol,
            codes:
              T::Array[ContextDev::Models::IndustryRetrieveSicResponse::Code],
            domain: String,
            key_metadata:
              ContextDev::Models::IndustryRetrieveSicResponse::KeyMetadata,
            partial: T::Boolean,
            status: String,
            type: String
          }
        )
      end
      def to_hash
      end

      # SIC list used for this result.
      module Classification
        extend ContextDev::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(
              Symbol,
              ContextDev::Models::IndustryRetrieveSicResponse::Classification
            )
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        ORIGINAL_SIC =
          T.let(
            :original_sic,
            ContextDev::Models::IndustryRetrieveSicResponse::Classification::TaggedSymbol
          )
        LATEST_SEC =
          T.let(
            :latest_sec,
            ContextDev::Models::IndustryRetrieveSicResponse::Classification::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[
              ContextDev::Models::IndustryRetrieveSicResponse::Classification::TaggedSymbol
            ]
          )
        end
        def self.values
        end
      end

      class Code < ContextDev::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              ContextDev::Models::IndustryRetrieveSicResponse::Code,
              ContextDev::Internal::AnyHash
            )
          end

        # Four-digit SIC code.
        sig { returns(String) }
        attr_accessor :code

        # How well this code fits the company.
        sig do
          returns(
            ContextDev::Models::IndustryRetrieveSicResponse::Code::Confidence::TaggedSymbol
          )
        end
        attr_accessor :confidence

        # Title of the SIC code.
        sig { returns(String) }
        attr_accessor :name

        # Two-digit major group, from the first two digits of the code. Only with
        # `original_sic`.
        sig { returns(T.nilable(String)) }
        attr_reader :major_group

        sig { params(major_group: String).void }
        attr_writer :major_group

        # Name of the major group. Only with `original_sic`.
        sig { returns(T.nilable(String)) }
        attr_reader :major_group_name

        sig { params(major_group_name: String).void }
        attr_writer :major_group_name

        # SEC office that reviews filings under this code. Only with `latest_sec`.
        sig { returns(T.nilable(String)) }
        attr_reader :office

        sig { params(office: String).void }
        attr_writer :office

        sig do
          params(
            code: String,
            confidence:
              ContextDev::Models::IndustryRetrieveSicResponse::Code::Confidence::OrSymbol,
            name: String,
            major_group: String,
            major_group_name: String,
            office: String
          ).returns(T.attached_class)
        end
        def self.new(
          # Four-digit SIC code.
          code:,
          # How well this code fits the company.
          confidence:,
          # Title of the SIC code.
          name:,
          # Two-digit major group, from the first two digits of the code. Only with
          # `original_sic`.
          major_group: nil,
          # Name of the major group. Only with `original_sic`.
          major_group_name: nil,
          # SEC office that reviews filings under this code. Only with `latest_sec`.
          office: nil
        )
        end

        sig do
          override.returns(
            {
              code: String,
              confidence:
                ContextDev::Models::IndustryRetrieveSicResponse::Code::Confidence::TaggedSymbol,
              name: String,
              major_group: String,
              major_group_name: String,
              office: String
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
                ContextDev::Models::IndustryRetrieveSicResponse::Code::Confidence
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          HIGH =
            T.let(
              :high,
              ContextDev::Models::IndustryRetrieveSicResponse::Code::Confidence::TaggedSymbol
            )
          MEDIUM =
            T.let(
              :medium,
              ContextDev::Models::IndustryRetrieveSicResponse::Code::Confidence::TaggedSymbol
            )
          LOW =
            T.let(
              :low,
              ContextDev::Models::IndustryRetrieveSicResponse::Code::Confidence::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                ContextDev::Models::IndustryRetrieveSicResponse::Code::Confidence::TaggedSymbol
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
              ContextDev::Models::IndustryRetrieveSicResponse::KeyMetadata,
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
