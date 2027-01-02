# typed: strong

module ContextDev
  module Models
    class AgentPreviewResponse < ContextDev::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            ContextDev::Models::AgentPreviewResponse,
            ContextDev::Internal::AnyHash
          )
        end

      # Maximum credits for the proposed output, effort and result limit, capped by
      # `max_credits` if set. Actual usage can be lower.
      sig { returns(Integer) }
      attr_accessor :credit_ceiling

      sig { returns(ContextDev::Models::AgentPreviewResponse::Output) }
      attr_reader :output

      sig do
        params(
          output: ContextDev::Models::AgentPreviewResponse::Output::OrHash
        ).void
      end
      attr_writer :output

      sig { returns(Integer) }
      attr_accessor :planned_results

      # Unique ID of this request, also in `X-Request-Id`. Include it when contacting
      # support.
      sig { returns(String) }
      attr_accessor :request_id

      sig do
        returns(T.nilable(ContextDev::Models::AgentPreviewResponse::FollowUp))
      end
      attr_reader :follow_up

      sig do
        params(
          follow_up: ContextDev::Models::AgentPreviewResponse::FollowUp::OrHash
        ).void
      end
      attr_writer :follow_up

      # Credits this request used and your remaining balance.
      sig do
        returns(
          T.nilable(ContextDev::Models::AgentPreviewResponse::KeyMetadata)
        )
      end
      attr_reader :key_metadata

      sig do
        params(
          key_metadata:
            ContextDev::Models::AgentPreviewResponse::KeyMetadata::OrHash
        ).void
      end
      attr_writer :key_metadata

      sig do
        params(
          credit_ceiling: Integer,
          output: ContextDev::Models::AgentPreviewResponse::Output::OrHash,
          planned_results: Integer,
          request_id: String,
          follow_up: ContextDev::Models::AgentPreviewResponse::FollowUp::OrHash,
          key_metadata:
            ContextDev::Models::AgentPreviewResponse::KeyMetadata::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        # Maximum credits for the proposed output, effort and result limit, capped by
        # `max_credits` if set. Actual usage can be lower.
        credit_ceiling:,
        output:,
        planned_results:,
        # Unique ID of this request, also in `X-Request-Id`. Include it when contacting
        # support.
        request_id:,
        follow_up: nil,
        # Credits this request used and your remaining balance.
        key_metadata: nil
      )
      end

      sig do
        override.returns(
          {
            credit_ceiling: Integer,
            output: ContextDev::Models::AgentPreviewResponse::Output,
            planned_results: Integer,
            request_id: String,
            follow_up: ContextDev::Models::AgentPreviewResponse::FollowUp,
            key_metadata: ContextDev::Models::AgentPreviewResponse::KeyMetadata
          }
        )
      end
      def to_hash
      end

      class Output < ContextDev::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              ContextDev::Models::AgentPreviewResponse::Output,
              ContextDev::Internal::AnyHash
            )
          end

        sig { returns(T.nilable(Integer)) }
        attr_accessor :count

        sig { returns(T.nilable(String)) }
        attr_accessor :entity

        sig do
          returns(
            T::Array[ContextDev::Models::AgentPreviewResponse::Output::Field]
          )
        end
        attr_accessor :fields

        sig do
          returns(
            ContextDev::Models::AgentPreviewResponse::Output::Type::TaggedSymbol
          )
        end
        attr_accessor :type

        # JSON Schema for one result, omitted for prose. Inferred schemas include every
        # field in each result. Unknown values are null where the schema allows it.
        sig { returns(T.nilable(T::Hash[Symbol, T.anything])) }
        attr_reader :schema

        sig { params(schema: T::Hash[Symbol, T.anything]).void }
        attr_writer :schema

        sig do
          params(
            count: T.nilable(Integer),
            entity: T.nilable(String),
            fields:
              T::Array[
                ContextDev::Models::AgentPreviewResponse::Output::Field::OrHash
              ],
            type:
              ContextDev::Models::AgentPreviewResponse::Output::Type::OrSymbol,
            schema: T::Hash[Symbol, T.anything]
          ).returns(T.attached_class)
        end
        def self.new(
          count:,
          entity:,
          fields:,
          type:,
          # JSON Schema for one result, omitted for prose. Inferred schemas include every
          # field in each result. Unknown values are null where the schema allows it.
          schema: nil
        )
        end

        sig do
          override.returns(
            {
              count: T.nilable(Integer),
              entity: T.nilable(String),
              fields:
                T::Array[
                  ContextDev::Models::AgentPreviewResponse::Output::Field
                ],
              type:
                ContextDev::Models::AgentPreviewResponse::Output::Type::TaggedSymbol,
              schema: T::Hash[Symbol, T.anything]
            }
          )
        end
        def to_hash
        end

        class Field < ContextDev::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                ContextDev::Models::AgentPreviewResponse::Output::Field,
                ContextDev::Internal::AnyHash
              )
            end

          sig { returns(T.nilable(String)) }
          attr_accessor :description

          sig { returns(String) }
          attr_accessor :name

          # The matching phrase in the task, if present.
          sig { returns(T.nilable(String)) }
          attr_accessor :phrase

          sig { returns(T::Boolean) }
          attr_accessor :required

          sig { returns(String) }
          attr_accessor :type

          sig do
            params(
              description: T.nilable(String),
              name: String,
              phrase: T.nilable(String),
              required: T::Boolean,
              type: String
            ).returns(T.attached_class)
          end
          def self.new(
            description:,
            name:,
            # The matching phrase in the task, if present.
            phrase:,
            required:,
            type:
          )
          end

          sig do
            override.returns(
              {
                description: T.nilable(String),
                name: String,
                phrase: T.nilable(String),
                required: T::Boolean,
                type: String
              }
            )
          end
          def to_hash
          end
        end

        module Type
          extend ContextDev::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                ContextDev::Models::AgentPreviewResponse::Output::Type
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          ANSWER =
            T.let(
              :answer,
              ContextDev::Models::AgentPreviewResponse::Output::Type::TaggedSymbol
            )
          LIST =
            T.let(
              :list,
              ContextDev::Models::AgentPreviewResponse::Output::Type::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                ContextDev::Models::AgentPreviewResponse::Output::Type::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end
      end

      class FollowUp < ContextDev::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              ContextDev::Models::AgentPreviewResponse::FollowUp,
              ContextDev::Internal::AnyHash
            )
          end

        sig do
          returns(
            ContextDev::Models::AgentPreviewResponse::FollowUp::Action::TaggedSymbol
          )
        end
        attr_accessor :action

        sig { returns(String) }
        attr_accessor :run_id

        sig do
          params(
            action:
              ContextDev::Models::AgentPreviewResponse::FollowUp::Action::OrSymbol,
            run_id: String
          ).returns(T.attached_class)
        end
        def self.new(action:, run_id:)
        end

        sig do
          override.returns(
            {
              action:
                ContextDev::Models::AgentPreviewResponse::FollowUp::Action::TaggedSymbol,
              run_id: String
            }
          )
        end
        def to_hash
        end

        module Action
          extend ContextDev::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                ContextDev::Models::AgentPreviewResponse::FollowUp::Action
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          ANSWER =
            T.let(
              :answer,
              ContextDev::Models::AgentPreviewResponse::FollowUp::Action::TaggedSymbol
            )
          EXPAND =
            T.let(
              :expand,
              ContextDev::Models::AgentPreviewResponse::FollowUp::Action::TaggedSymbol
            )
          ENRICH =
            T.let(
              :enrich,
              ContextDev::Models::AgentPreviewResponse::FollowUp::Action::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                ContextDev::Models::AgentPreviewResponse::FollowUp::Action::TaggedSymbol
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
              ContextDev::Models::AgentPreviewResponse::KeyMetadata,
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
