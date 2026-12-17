# typed: strong

module ContextDev
  module Models
    class UtilityPrefetchParams < ContextDev::Internal::Type::BaseModel
      extend ContextDev::Internal::Type::RequestParameters::Converter
      include ContextDev::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(
            ContextDev::UtilityPrefetchParams,
            ContextDev::Internal::AnyHash
          )
        end

      # Domain or work email to prefetch. Provide exactly one.
      sig do
        returns(
          T.any(
            ContextDev::UtilityPrefetchParams::Identifier::UtilityPrefetchDomainIdentifier,
            ContextDev::UtilityPrefetchParams::Identifier::UtilityPrefetchEmailIdentifier
          )
        )
      end
      attr_accessor :identifier

      # What to prefetch. `brand` covers everything `POST /brand` returns; `styleguide`
      # covers only the styleguide.
      sig { returns(ContextDev::UtilityPrefetchParams::Type::OrSymbol) }
      attr_accessor :type

      # IDs of access policies to apply. A URL must pass all of them. Access policies
      # must be enabled for your organization.
      sig { returns(T.nilable(T::Array[String])) }
      attr_reader :policies

      sig { params(policies: T::Array[String]).void }
      attr_writer :policies

      # Labels for this request. Filter usage and logs by them in the dashboard or with
      # `GET /org/logs`.
      sig { returns(T.nilable(T::Array[String])) }
      attr_reader :tags

      sig { params(tags: T::Array[String]).void }
      attr_writer :tags

      # Time limit for the request. It fails with 408 when time runs out.
      sig { returns(T.nilable(ContextDev::UtilityPrefetchParams::TimeoutOpts)) }
      attr_reader :timeout_opts

      sig do
        params(
          timeout_opts: ContextDev::UtilityPrefetchParams::TimeoutOpts::OrHash
        ).void
      end
      attr_writer :timeout_opts

      sig do
        params(
          identifier:
            T.any(
              ContextDev::UtilityPrefetchParams::Identifier::UtilityPrefetchDomainIdentifier::OrHash,
              ContextDev::UtilityPrefetchParams::Identifier::UtilityPrefetchEmailIdentifier::OrHash
            ),
          type: ContextDev::UtilityPrefetchParams::Type::OrSymbol,
          policies: T::Array[String],
          tags: T::Array[String],
          timeout_opts: ContextDev::UtilityPrefetchParams::TimeoutOpts::OrHash,
          request_options: ContextDev::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        # Domain or work email to prefetch. Provide exactly one.
        identifier:,
        # What to prefetch. `brand` covers everything `POST /brand` returns; `styleguide`
        # covers only the styleguide.
        type:,
        # IDs of access policies to apply. A URL must pass all of them. Access policies
        # must be enabled for your organization.
        policies: nil,
        # Labels for this request. Filter usage and logs by them in the dashboard or with
        # `GET /org/logs`.
        tags: nil,
        # Time limit for the request. It fails with 408 when time runs out.
        timeout_opts: nil,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            identifier:
              T.any(
                ContextDev::UtilityPrefetchParams::Identifier::UtilityPrefetchDomainIdentifier,
                ContextDev::UtilityPrefetchParams::Identifier::UtilityPrefetchEmailIdentifier
              ),
            type: ContextDev::UtilityPrefetchParams::Type::OrSymbol,
            policies: T::Array[String],
            tags: T::Array[String],
            timeout_opts: ContextDev::UtilityPrefetchParams::TimeoutOpts,
            request_options: ContextDev::RequestOptions
          }
        )
      end
      def to_hash
      end

      # Domain or work email to prefetch. Provide exactly one.
      module Identifier
        extend ContextDev::Internal::Type::Union

        Variants =
          T.type_alias do
            T.any(
              ContextDev::UtilityPrefetchParams::Identifier::UtilityPrefetchDomainIdentifier,
              ContextDev::UtilityPrefetchParams::Identifier::UtilityPrefetchEmailIdentifier
            )
          end

        class UtilityPrefetchDomainIdentifier < ContextDev::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                ContextDev::UtilityPrefetchParams::Identifier::UtilityPrefetchDomainIdentifier,
                ContextDev::Internal::AnyHash
              )
            end

          # Domain to prefetch, such as `stripe.com`.
          sig { returns(String) }
          attr_accessor :domain

          # Prefetch by domain.
          sig { params(domain: String).returns(T.attached_class) }
          def self.new(
            # Domain to prefetch, such as `stripe.com`.
            domain:
          )
          end

          sig { override.returns({ domain: String }) }
          def to_hash
          end
        end

        class UtilityPrefetchEmailIdentifier < ContextDev::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                ContextDev::UtilityPrefetchParams::Identifier::UtilityPrefetchEmailIdentifier,
                ContextDev::Internal::AnyHash
              )
            end

          # Work email whose domain to prefetch. Free and disposable email providers
          # return 422.
          sig { returns(String) }
          attr_accessor :email

          # Prefetch by work email. Context.dev uses the email's domain.
          sig { params(email: String).returns(T.attached_class) }
          def self.new(
            # Work email whose domain to prefetch. Free and disposable email providers
            # return 422.
            email:
          )
          end

          sig { override.returns({ email: String }) }
          def to_hash
          end
        end

        sig do
          override.returns(
            T::Array[ContextDev::UtilityPrefetchParams::Identifier::Variants]
          )
        end
        def self.variants
        end
      end

      # What to prefetch. `brand` covers everything `POST /brand` returns; `styleguide`
      # covers only the styleguide.
      module Type
        extend ContextDev::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, ContextDev::UtilityPrefetchParams::Type)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        BRAND =
          T.let(:brand, ContextDev::UtilityPrefetchParams::Type::TaggedSymbol)
        STYLEGUIDE =
          T.let(
            :styleguide,
            ContextDev::UtilityPrefetchParams::Type::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[ContextDev::UtilityPrefetchParams::Type::TaggedSymbol]
          )
        end
        def self.values
        end
      end

      class TimeoutOpts < ContextDev::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              ContextDev::UtilityPrefetchParams::TimeoutOpts,
              ContextDev::Internal::AnyHash
            )
          end

        # Time limit in milliseconds.
        sig { returns(Integer) }
        attr_accessor :milliseconds

        # Only `fail` is supported: the request returns 408 at the deadline.
        sig do
          returns(
            T.nilable(
              ContextDev::UtilityPrefetchParams::TimeoutOpts::Behavior::OrSymbol
            )
          )
        end
        attr_reader :behavior

        sig do
          params(
            behavior:
              ContextDev::UtilityPrefetchParams::TimeoutOpts::Behavior::OrSymbol
          ).void
        end
        attr_writer :behavior

        # Time limit for the request. It fails with 408 when time runs out.
        sig do
          params(
            milliseconds: Integer,
            behavior:
              ContextDev::UtilityPrefetchParams::TimeoutOpts::Behavior::OrSymbol
          ).returns(T.attached_class)
        end
        def self.new(
          # Time limit in milliseconds.
          milliseconds:,
          # Only `fail` is supported: the request returns 408 at the deadline.
          behavior: nil
        )
        end

        sig do
          override.returns(
            {
              milliseconds: Integer,
              behavior:
                ContextDev::UtilityPrefetchParams::TimeoutOpts::Behavior::OrSymbol
            }
          )
        end
        def to_hash
        end

        # Only `fail` is supported: the request returns 408 at the deadline.
        module Behavior
          extend ContextDev::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                ContextDev::UtilityPrefetchParams::TimeoutOpts::Behavior
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          FAIL =
            T.let(
              :fail,
              ContextDev::UtilityPrefetchParams::TimeoutOpts::Behavior::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                ContextDev::UtilityPrefetchParams::TimeoutOpts::Behavior::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end
      end
    end
  end
end
