# typed: strong

module ContextDev
  module Models
    class AgentCreateParams < ContextDev::Internal::Type::BaseModel
      extend ContextDev::Internal::Type::RequestParameters::Converter
      include ContextDev::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(ContextDev::AgentCreateParams, ContextDev::Internal::AnyHash)
        end

      # What to find or answer, in plain language, up to 10,000 characters.
      sig { returns(String) }
      attr_accessor :task

      # How much work goes into each result. Choose `fast` for speed and lower cost or
      # `max` for deeper research.
      sig do
        returns(T.nilable(ContextDev::AgentCreateParams::Effort::OrSymbol))
      end
      attr_reader :effort

      sig do
        params(effort: ContextDev::AgentCreateParams::Effort::OrSymbol).void
      end
      attr_writer :effort

      # Continue a finished run in this workspace. Ask a question, find more matches or
      # enrich each prior result.
      sig { returns(T.nilable(ContextDev::AgentCreateParams::FollowUp)) }
      attr_reader :follow_up

      sig do
        params(follow_up: ContextDev::AgentCreateParams::FollowUp::OrHash).void
      end
      attr_writer :follow_up

      # Research each supplied name, URL or flat object independently, in order. Provide
      # up to 100 subjects, 4 KiB each and 64 KiB total. Omit output.count.
      sig do
        returns(
          T.nilable(T::Array[ContextDev::AgentCreateParams::Input::Variants])
        )
      end
      attr_reader :inputs

      sig do
        params(
          inputs: T::Array[ContextDev::AgentCreateParams::Input::Variants]
        ).void
      end
      attr_writer :inputs

      # Maximum credits for the run. Each verified result costs at least one credit. If
      # this cap stops the run before it finishes, its status is `incomplete`.
      sig { returns(T.nilable(Integer)) }
      attr_reader :max_credits

      sig { params(max_credits: Integer).void }
      attr_writer :max_credits

      # Choose an answer or list and define the fields of each result. Omit to infer
      # from the task. A count or entity implies a list.
      sig { returns(T.nilable(ContextDev::AgentCreateParams::Output)) }
      attr_reader :output

      sig { params(output: ContextDev::AgentCreateParams::Output::OrHash).void }
      attr_writer :output

      # IDs of access policies to apply to every page the run reads. Access policies
      # must be enabled for your organization.
      sig { returns(T.nilable(T::Array[String])) }
      attr_reader :policies

      sig { params(policies: T::Array[String]).void }
      attr_writer :policies

      # Tags to store on the run. Filter `GET /agent` by them later.
      sig { returns(T.nilable(T::Array[String])) }
      attr_reader :tags

      sig { params(tags: T::Array[String]).void }
      attr_writer :tags

      # Where to send an event when the run ends. Omit `retry` for a single attempt.
      sig { returns(T.nilable(ContextDev::AgentCreateParams::Webhook)) }
      attr_reader :webhook

      sig do
        params(webhook: ContextDev::AgentCreateParams::Webhook::OrHash).void
      end
      attr_writer :webhook

      # Use a unique nonblank key for each run. To retry, send the same request with the
      # same nonblank key you sent originally. Reusing the key with a different body
      # returns `409`. If the original `Idempotency-Key` is missing, empty or
      # whitespace-only, deduplication is disabled and a retry may create a second
      # billable run.
      sig { returns(T.nilable(String)) }
      attr_reader :idempotency_key

      sig { params(idempotency_key: String).void }
      attr_writer :idempotency_key

      sig do
        params(
          task: String,
          effort: ContextDev::AgentCreateParams::Effort::OrSymbol,
          follow_up: ContextDev::AgentCreateParams::FollowUp::OrHash,
          inputs: T::Array[ContextDev::AgentCreateParams::Input::Variants],
          max_credits: Integer,
          output: ContextDev::AgentCreateParams::Output::OrHash,
          policies: T::Array[String],
          tags: T::Array[String],
          webhook: ContextDev::AgentCreateParams::Webhook::OrHash,
          idempotency_key: String,
          request_options: ContextDev::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        # What to find or answer, in plain language, up to 10,000 characters.
        task:,
        # How much work goes into each result. Choose `fast` for speed and lower cost or
        # `max` for deeper research.
        effort: nil,
        # Continue a finished run in this workspace. Ask a question, find more matches or
        # enrich each prior result.
        follow_up: nil,
        # Research each supplied name, URL or flat object independently, in order. Provide
        # up to 100 subjects, 4 KiB each and 64 KiB total. Omit output.count.
        inputs: nil,
        # Maximum credits for the run. Each verified result costs at least one credit. If
        # this cap stops the run before it finishes, its status is `incomplete`.
        max_credits: nil,
        # Choose an answer or list and define the fields of each result. Omit to infer
        # from the task. A count or entity implies a list.
        output: nil,
        # IDs of access policies to apply to every page the run reads. Access policies
        # must be enabled for your organization.
        policies: nil,
        # Tags to store on the run. Filter `GET /agent` by them later.
        tags: nil,
        # Where to send an event when the run ends. Omit `retry` for a single attempt.
        webhook: nil,
        # Use a unique nonblank key for each run. To retry, send the same request with the
        # same nonblank key you sent originally. Reusing the key with a different body
        # returns `409`. If the original `Idempotency-Key` is missing, empty or
        # whitespace-only, deduplication is disabled and a retry may create a second
        # billable run.
        idempotency_key: nil,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            task: String,
            effort: ContextDev::AgentCreateParams::Effort::OrSymbol,
            follow_up: ContextDev::AgentCreateParams::FollowUp,
            inputs: T::Array[ContextDev::AgentCreateParams::Input::Variants],
            max_credits: Integer,
            output: ContextDev::AgentCreateParams::Output,
            policies: T::Array[String],
            tags: T::Array[String],
            webhook: ContextDev::AgentCreateParams::Webhook,
            idempotency_key: String,
            request_options: ContextDev::RequestOptions
          }
        )
      end
      def to_hash
      end

      # How much work goes into each result. Choose `fast` for speed and lower cost or
      # `max` for deeper research.
      module Effort
        extend ContextDev::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias { T.all(Symbol, ContextDev::AgentCreateParams::Effort) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        FAST = T.let(:fast, ContextDev::AgentCreateParams::Effort::TaggedSymbol)
        ULTRA =
          T.let(:ultra, ContextDev::AgentCreateParams::Effort::TaggedSymbol)
        MAX = T.let(:max, ContextDev::AgentCreateParams::Effort::TaggedSymbol)

        sig do
          override.returns(
            T::Array[ContextDev::AgentCreateParams::Effort::TaggedSymbol]
          )
        end
        def self.values
        end
      end

      class FollowUp < ContextDev::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              ContextDev::AgentCreateParams::FollowUp,
              ContextDev::Internal::AnyHash
            )
          end

        # Finished run in this organization with verified results. Each follow-up starts a
        # new run with an independent spending limit.
        sig { returns(String) }
        attr_accessor :run_id

        # Inferred by default. Ask one question, expand a discovery list with additional
        # matches, or enrich every previous row. Enriching more than 50 rows requires
        # max_credits.
        sig do
          returns(
            T.nilable(ContextDev::AgentCreateParams::FollowUp::Action::OrSymbol)
          )
        end
        attr_reader :action

        sig do
          params(
            action: ContextDev::AgentCreateParams::FollowUp::Action::OrSymbol
          ).void
        end
        attr_writer :action

        # Continue a finished run in this workspace. Ask a question, find more matches or
        # enrich each prior result.
        sig do
          params(
            run_id: String,
            action: ContextDev::AgentCreateParams::FollowUp::Action::OrSymbol
          ).returns(T.attached_class)
        end
        def self.new(
          # Finished run in this organization with verified results. Each follow-up starts a
          # new run with an independent spending limit.
          run_id:,
          # Inferred by default. Ask one question, expand a discovery list with additional
          # matches, or enrich every previous row. Enriching more than 50 rows requires
          # max_credits.
          action: nil
        )
        end

        sig do
          override.returns(
            {
              run_id: String,
              action: ContextDev::AgentCreateParams::FollowUp::Action::OrSymbol
            }
          )
        end
        def to_hash
        end

        # Inferred by default. Ask one question, expand a discovery list with additional
        # matches, or enrich every previous row. Enriching more than 50 rows requires
        # max_credits.
        module Action
          extend ContextDev::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, ContextDev::AgentCreateParams::FollowUp::Action)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          ANSWER =
            T.let(
              :answer,
              ContextDev::AgentCreateParams::FollowUp::Action::TaggedSymbol
            )
          EXPAND =
            T.let(
              :expand,
              ContextDev::AgentCreateParams::FollowUp::Action::TaggedSymbol
            )
          ENRICH =
            T.let(
              :enrich,
              ContextDev::AgentCreateParams::FollowUp::Action::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                ContextDev::AgentCreateParams::FollowUp::Action::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end
      end

      module Input
        extend ContextDev::Internal::Type::Union

        Variants =
          T.type_alias do
            T.any(
              String,
              T::Hash[
                Symbol,
                T.nilable(
                  ContextDev::AgentCreateParams::Input::UnionMember1::Variants
                )
              ]
            )
          end

        module UnionMember1
          extend ContextDev::Internal::Type::Union

          Variants = T.type_alias { T.any(String, Float, T::Boolean) }

          sig do
            override.returns(
              T::Array[
                ContextDev::AgentCreateParams::Input::UnionMember1::Variants
              ]
            )
          end
          def self.variants
          end
        end

        sig do
          override.returns(
            T::Array[ContextDev::AgentCreateParams::Input::Variants]
          )
        end
        def self.variants
        end

        UnionMember1Map =
          T.let(
            ContextDev::Internal::Type::HashOf[
              union: ContextDev::AgentCreateParams::Input::UnionMember1,
              nil?: true
            ],
            ContextDev::Internal::Type::Converter
          )
      end

      class Output < ContextDev::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              ContextDev::AgentCreateParams::Output,
              ContextDev::Internal::AnyHash
            )
          end

        # Number of distinct matches to discover. A short run returns incomplete. Without
        # a requested count, complete lists use an estimated limit (1000 if unknown) and
        # other lists default to 10. These limits are ceilings, not targets.
        sig { returns(T.nilable(Integer)) }
        attr_reader :count

        sig { params(count: Integer).void }
        attr_writer :count

        # The subject of one list row. Pass the entity from preview to keep the same
        # grouping. Use company for one row per organization.
        sig { returns(T.nilable(String)) }
        attr_reader :entity

        sig { params(entity: String).void }
        attr_writer :entity

        # JSON Schema for one result’s `data`. Use a top-level object even for lists.
        # Explicit answer and list runs without a schema return Markdown.
        sig { returns(T.nilable(T::Hash[Symbol, T.anything])) }
        attr_reader :schema

        sig { params(schema: T::Hash[Symbol, T.anything]).void }
        attr_writer :schema

        # Defaults to `auto`, which infers the output and fields from the task. Set
        # `answer` for one response or `list` for separate records.
        sig do
          returns(
            T.nilable(ContextDev::AgentCreateParams::Output::Type::OrSymbol)
          )
        end
        attr_reader :type

        sig do
          params(
            type: ContextDev::AgentCreateParams::Output::Type::OrSymbol
          ).void
        end
        attr_writer :type

        # Choose an answer or list and define the fields of each result. Omit to infer
        # from the task. A count or entity implies a list.
        sig do
          params(
            count: Integer,
            entity: String,
            schema: T::Hash[Symbol, T.anything],
            type: ContextDev::AgentCreateParams::Output::Type::OrSymbol
          ).returns(T.attached_class)
        end
        def self.new(
          # Number of distinct matches to discover. A short run returns incomplete. Without
          # a requested count, complete lists use an estimated limit (1000 if unknown) and
          # other lists default to 10. These limits are ceilings, not targets.
          count: nil,
          # The subject of one list row. Pass the entity from preview to keep the same
          # grouping. Use company for one row per organization.
          entity: nil,
          # JSON Schema for one result’s `data`. Use a top-level object even for lists.
          # Explicit answer and list runs without a schema return Markdown.
          schema: nil,
          # Defaults to `auto`, which infers the output and fields from the task. Set
          # `answer` for one response or `list` for separate records.
          type: nil
        )
        end

        sig do
          override.returns(
            {
              count: Integer,
              entity: String,
              schema: T::Hash[Symbol, T.anything],
              type: ContextDev::AgentCreateParams::Output::Type::OrSymbol
            }
          )
        end
        def to_hash
        end

        # Defaults to `auto`, which infers the output and fields from the task. Set
        # `answer` for one response or `list` for separate records.
        module Type
          extend ContextDev::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, ContextDev::AgentCreateParams::Output::Type)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          AUTO =
            T.let(
              :auto,
              ContextDev::AgentCreateParams::Output::Type::TaggedSymbol
            )
          ANSWER =
            T.let(
              :answer,
              ContextDev::AgentCreateParams::Output::Type::TaggedSymbol
            )
          LIST =
            T.let(
              :list,
              ContextDev::AgentCreateParams::Output::Type::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                ContextDev::AgentCreateParams::Output::Type::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end
      end

      class Webhook < ContextDev::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              ContextDev::AgentCreateParams::Webhook,
              ContextDev::Internal::AnyHash
            )
          end

        # Public HTTP or HTTPS URL that receives one event when the run ends.
        sig { returns(String) }
        attr_accessor :url

        # Automatic retry settings. Pass `{}` for the default schedule.
        sig do
          returns(T.nilable(ContextDev::AgentCreateParams::Webhook::Retry))
        end
        attr_reader :retry_

        sig do
          params(
            retry_: ContextDev::AgentCreateParams::Webhook::Retry::OrHash
          ).void
        end
        attr_writer :retry_

        # Where to send an event when the run ends. Omit `retry` for a single attempt.
        sig do
          params(
            url: String,
            retry_: ContextDev::AgentCreateParams::Webhook::Retry::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          # Public HTTP or HTTPS URL that receives one event when the run ends.
          url:,
          # Automatic retry settings. Pass `{}` for the default schedule.
          retry_: nil
        )
        end

        sig do
          override.returns(
            {
              url: String,
              retry_: ContextDev::AgentCreateParams::Webhook::Retry
            }
          )
        end
        def to_hash
        end

        class Retry < ContextDev::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                ContextDev::AgentCreateParams::Webhook::Retry,
                ContextDev::Internal::AnyHash
              )
            end

          # Delay before each automatic retry, in seconds, up to 72 hours in total. `[]`
          # turns automatic retries off.
          sig { returns(T.nilable(T::Array[Integer])) }
          attr_reader :delays_seconds

          sig { params(delays_seconds: T::Array[Integer]).void }
          attr_writer :delays_seconds

          # Automatic retry settings. Pass `{}` for the default schedule.
          sig do
            params(delays_seconds: T::Array[Integer]).returns(T.attached_class)
          end
          def self.new(
            # Delay before each automatic retry, in seconds, up to 72 hours in total. `[]`
            # turns automatic retries off.
            delays_seconds: nil
          )
          end

          sig { override.returns({ delays_seconds: T::Array[Integer] }) }
          def to_hash
          end
        end
      end
    end
  end
end
