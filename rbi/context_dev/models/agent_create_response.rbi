# typed: strong

module ContextDev
  module Models
    class AgentCreateResponse < ContextDev::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            ContextDev::Models::AgentCreateResponse,
            ContextDev::Internal::AnyHash
          )
        end

      # Unique ID of the run.
      sig { returns(String) }
      attr_accessor :id

      # When the run reached a final status. `null` until then.
      sig { returns(T.nilable(Time)) }
      attr_accessor :completed_at

      # When the run was created.
      sig { returns(Time) }
      attr_accessor :created_at

      sig do
        returns(ContextDev::Models::AgentCreateResponse::Effort::TaggedSymbol)
      end
      attr_accessor :effort

      # Why the run failed. `null` unless `status` is `failed`.
      sig do
        returns(T.nilable(ContextDev::Models::AgentCreateResponse::Failure))
      end
      attr_reader :failure

      sig do
        params(
          failure:
            T.nilable(ContextDev::Models::AgentCreateResponse::Failure::OrHash)
        ).void
      end
      attr_writer :failure

      # The workflow has not resolved the output yet. Check run status for cancellation
      # or planning failure.
      sig { returns(ContextDev::Models::AgentCreateResponse::Output::Variants) }
      attr_accessor :output

      sig { returns(ContextDev::Models::AgentCreateResponse::Progress) }
      attr_reader :progress

      sig do
        params(
          progress: ContextDev::Models::AgentCreateResponse::Progress::OrHash
        ).void
      end
      attr_writer :progress

      # Unique ID of this request, also in `X-Request-Id`. Include it when contacting
      # support.
      sig { returns(String) }
      attr_accessor :request_id

      # `queued` and `running` are in progress, and `cancelling` is stopping.
      # `completed` finished, `incomplete` ran out of credits or fell short of the
      # requested count, and `cancelled` and `failed` ended early. A run keeps its
      # results however it ends.
      sig do
        returns(ContextDev::Models::AgentCreateResponse::Status::TaggedSymbol)
      end
      attr_accessor :status

      # Tags set when the run was started.
      sig { returns(T::Array[String]) }
      attr_accessor :tags

      # The task as submitted.
      sig { returns(String) }
      attr_accessor :task

      sig { returns(ContextDev::Models::AgentCreateResponse::Usage) }
      attr_reader :usage

      sig do
        params(
          usage: ContextDev::Models::AgentCreateResponse::Usage::OrHash
        ).void
      end
      attr_writer :usage

      sig do
        returns(T.nilable(ContextDev::Models::AgentCreateResponse::FollowUp))
      end
      attr_reader :follow_up

      sig do
        params(
          follow_up: ContextDev::Models::AgentCreateResponse::FollowUp::OrHash
        ).void
      end
      attr_writer :follow_up

      # For incomplete runs, `credit_limit` means the credit cap or available balance
      # stopped the run. `insufficient_results` means the agent could not find enough
      # supported matches for the requested list size.
      sig do
        returns(
          T.nilable(
            ContextDev::Models::AgentCreateResponse::IncompleteReason::TaggedSymbol
          )
        )
      end
      attr_reader :incomplete_reason

      sig do
        params(
          incomplete_reason:
            ContextDev::Models::AgentCreateResponse::IncompleteReason::OrSymbol
        ).void
      end
      attr_writer :incomplete_reason

      # Number of subjects supplied by the caller.
      sig { returns(T.nilable(Integer)) }
      attr_reader :input_count

      sig { params(input_count: Integer).void }
      attr_writer :input_count

      # Credits this request used and your remaining balance.
      sig do
        returns(T.nilable(ContextDev::Models::AgentCreateResponse::KeyMetadata))
      end
      attr_reader :key_metadata

      sig do
        params(
          key_metadata:
            ContextDev::Models::AgentCreateResponse::KeyMetadata::OrHash
        ).void
      end
      attr_writer :key_metadata

      # Secret for verifying `X-Context-Signature` on this run's webhook. Returned only
      # here and only when a webhook is set, so store it.
      sig { returns(T.nilable(String)) }
      attr_reader :webhook_secret

      sig { params(webhook_secret: String).void }
      attr_writer :webhook_secret

      sig do
        params(
          id: String,
          completed_at: T.nilable(Time),
          created_at: Time,
          effort: ContextDev::Models::AgentCreateResponse::Effort::OrSymbol,
          failure:
            T.nilable(ContextDev::Models::AgentCreateResponse::Failure::OrHash),
          output:
            T.any(
              ContextDev::Models::AgentCreateResponse::Output::Auto::OrHash,
              ContextDev::Models::AgentCreateResponse::Output::Answer::OrHash,
              ContextDev::Models::AgentCreateResponse::Output::List::OrHash
            ),
          progress: ContextDev::Models::AgentCreateResponse::Progress::OrHash,
          request_id: String,
          status: ContextDev::Models::AgentCreateResponse::Status::OrSymbol,
          tags: T::Array[String],
          task: String,
          usage: ContextDev::Models::AgentCreateResponse::Usage::OrHash,
          follow_up: ContextDev::Models::AgentCreateResponse::FollowUp::OrHash,
          incomplete_reason:
            ContextDev::Models::AgentCreateResponse::IncompleteReason::OrSymbol,
          input_count: Integer,
          key_metadata:
            ContextDev::Models::AgentCreateResponse::KeyMetadata::OrHash,
          webhook_secret: String
        ).returns(T.attached_class)
      end
      def self.new(
        # Unique ID of the run.
        id:,
        # When the run reached a final status. `null` until then.
        completed_at:,
        # When the run was created.
        created_at:,
        effort:,
        # Why the run failed. `null` unless `status` is `failed`.
        failure:,
        # The workflow has not resolved the output yet. Check run status for cancellation
        # or planning failure.
        output:,
        progress:,
        # Unique ID of this request, also in `X-Request-Id`. Include it when contacting
        # support.
        request_id:,
        # `queued` and `running` are in progress, and `cancelling` is stopping.
        # `completed` finished, `incomplete` ran out of credits or fell short of the
        # requested count, and `cancelled` and `failed` ended early. A run keeps its
        # results however it ends.
        status:,
        # Tags set when the run was started.
        tags:,
        # The task as submitted.
        task:,
        usage:,
        follow_up: nil,
        # For incomplete runs, `credit_limit` means the credit cap or available balance
        # stopped the run. `insufficient_results` means the agent could not find enough
        # supported matches for the requested list size.
        incomplete_reason: nil,
        # Number of subjects supplied by the caller.
        input_count: nil,
        # Credits this request used and your remaining balance.
        key_metadata: nil,
        # Secret for verifying `X-Context-Signature` on this run's webhook. Returned only
        # here and only when a webhook is set, so store it.
        webhook_secret: nil
      )
      end

      sig do
        override.returns(
          {
            id: String,
            completed_at: T.nilable(Time),
            created_at: Time,
            effort:
              ContextDev::Models::AgentCreateResponse::Effort::TaggedSymbol,
            failure:
              T.nilable(ContextDev::Models::AgentCreateResponse::Failure),
            output: ContextDev::Models::AgentCreateResponse::Output::Variants,
            progress: ContextDev::Models::AgentCreateResponse::Progress,
            request_id: String,
            status:
              ContextDev::Models::AgentCreateResponse::Status::TaggedSymbol,
            tags: T::Array[String],
            task: String,
            usage: ContextDev::Models::AgentCreateResponse::Usage,
            follow_up: ContextDev::Models::AgentCreateResponse::FollowUp,
            incomplete_reason:
              ContextDev::Models::AgentCreateResponse::IncompleteReason::TaggedSymbol,
            input_count: Integer,
            key_metadata: ContextDev::Models::AgentCreateResponse::KeyMetadata,
            webhook_secret: String
          }
        )
      end
      def to_hash
      end

      module Effort
        extend ContextDev::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, ContextDev::Models::AgentCreateResponse::Effort)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        FAST =
          T.let(
            :fast,
            ContextDev::Models::AgentCreateResponse::Effort::TaggedSymbol
          )
        ULTRA =
          T.let(
            :ultra,
            ContextDev::Models::AgentCreateResponse::Effort::TaggedSymbol
          )
        MAX =
          T.let(
            :max,
            ContextDev::Models::AgentCreateResponse::Effort::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[
              ContextDev::Models::AgentCreateResponse::Effort::TaggedSymbol
            ]
          )
        end
        def self.values
        end
      end

      class Failure < ContextDev::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              ContextDev::Models::AgentCreateResponse::Failure,
              ContextDev::Internal::AnyHash
            )
          end

        # Machine-readable failure code.
        sig { returns(String) }
        attr_accessor :code

        # Human-readable explanation of the failure.
        sig { returns(String) }
        attr_accessor :message

        # Why the run failed. `null` unless `status` is `failed`.
        sig { params(code: String, message: String).returns(T.attached_class) }
        def self.new(
          # Machine-readable failure code.
          code:,
          # Human-readable explanation of the failure.
          message:
        )
        end

        sig { override.returns({ code: String, message: String }) }
        def to_hash
        end
      end

      # The workflow has not resolved the output yet. Check run status for cancellation
      # or planning failure.
      module Output
        extend ContextDev::Internal::Type::Union

        Variants =
          T.type_alias do
            T.any(
              ContextDev::Models::AgentCreateResponse::Output::Auto,
              ContextDev::Models::AgentCreateResponse::Output::Answer,
              ContextDev::Models::AgentCreateResponse::Output::List
            )
          end

        class Auto < ContextDev::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                ContextDev::Models::AgentCreateResponse::Output::Auto,
                ContextDev::Internal::AnyHash
              )
            end

          sig { returns(Symbol) }
          attr_accessor :type

          # The workflow has not resolved the output yet. Check run status for cancellation
          # or planning failure.
          sig { params(type: Symbol).returns(T.attached_class) }
          def self.new(type: :auto)
          end

          sig { override.returns({ type: Symbol }) }
          def to_hash
          end
        end

        class Answer < ContextDev::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                ContextDev::Models::AgentCreateResponse::Output::Answer,
                ContextDev::Internal::AnyHash
              )
            end

          # The answer, or null when no answer is available.
          sig do
            returns(
              T.nilable(
                ContextDev::Models::AgentCreateResponse::Output::Answer::Data::Variants
              )
            )
          end
          attr_accessor :data

          # URLs this result came from: the pages it was read on, or the website and
          # profiles of the company or person it describes.
          sig { returns(T::Array[String]) }
          attr_accessor :sources

          sig { returns(Symbol) }
          attr_accessor :type

          # Warns about missing details for a named subject or limited coverage in a
          # follow-up, including sampled or shortened rows.
          sig { returns(T.nilable(String)) }
          attr_reader :coverage_warning

          sig { params(coverage_warning: String).void }
          attr_writer :coverage_warning

          # Stored schema when include_schema=true.
          sig { returns(T.nilable(T::Hash[Symbol, T.anything])) }
          attr_reader :schema

          sig { params(schema: T::Hash[Symbol, T.anything]).void }
          attr_writer :schema

          sig do
            params(
              data:
                T.nilable(
                  ContextDev::Models::AgentCreateResponse::Output::Answer::Data::Variants
                ),
              sources: T::Array[String],
              coverage_warning: String,
              schema: T::Hash[Symbol, T.anything],
              type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # The answer, or null when no answer is available.
            data:,
            # URLs this result came from: the pages it was read on, or the website and
            # profiles of the company or person it describes.
            sources:,
            # Warns about missing details for a named subject or limited coverage in a
            # follow-up, including sampled or shortened rows.
            coverage_warning: nil,
            # Stored schema when include_schema=true.
            schema: nil,
            type: :answer
          )
          end

          sig do
            override.returns(
              {
                data:
                  T.nilable(
                    ContextDev::Models::AgentCreateResponse::Output::Answer::Data::Variants
                  ),
                sources: T::Array[String],
                type: Symbol,
                coverage_warning: String,
                schema: T::Hash[Symbol, T.anything]
              }
            )
          end
          def to_hash
          end

          # The answer, or null when no answer is available.
          module Data
            extend ContextDev::Internal::Type::Union

            Variants =
              T.type_alias { T.any(String, T::Hash[Symbol, T.anything]) }

            sig do
              override.returns(
                T::Array[
                  ContextDev::Models::AgentCreateResponse::Output::Answer::Data::Variants
                ]
              )
            end
            def self.variants
            end

            UnionMember1Map =
              T.let(
                ContextDev::Internal::Type::HashOf[
                  ContextDev::Internal::Type::Unknown
                ],
                ContextDev::Internal::Type::Converter
              )
          end
        end

        class List < ContextDev::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                ContextDev::Models::AgentCreateResponse::Output::List,
                ContextDev::Internal::AnyHash
              )
            end

          # Discovery target, or null for open-ended lists, supplied inputs and enrichments.
          sig { returns(T.nilable(Integer)) }
          attr_accessor :count

          # Whether more results are available now.
          sig { returns(T::Boolean) }
          attr_accessor :has_more

          # Results in input order for supplied subjects, previous result order for
          # enrichment, or discovery order for matches. Additional source links can be added
          # as research continues.
          sig do
            returns(
              T::Array[
                ContextDev::Models::AgentCreateResponse::Output::List::Item
              ]
            )
          end
          attr_accessor :items

          # Pass as `cursor` to get the results after this page. `null` once the run has
          # ended and none remain.
          sig { returns(T.nilable(String)) }
          attr_accessor :next_cursor

          # Available rows across all pages, including unresolved positions.
          sig { returns(Integer) }
          attr_accessor :total

          sig { returns(Symbol) }
          attr_accessor :type

          # Present when a completed list is empty or more than half of requested detail
          # cells are missing across published rows.
          sig { returns(T.nilable(String)) }
          attr_reader :coverage_warning

          sig { params(coverage_warning: String).void }
          attr_writer :coverage_warning

          # The subject of one list row. Pass the entity from preview to keep the same
          # grouping. Use company for one row per organization.
          sig { returns(T.nilable(String)) }
          attr_reader :entity

          sig { params(entity: String).void }
          attr_writer :entity

          # Stored schema when include_schema=true.
          sig { returns(T.nilable(T::Hash[Symbol, T.anything])) }
          attr_reader :schema

          sig { params(schema: T::Hash[Symbol, T.anything]).void }
          attr_writer :schema

          sig do
            params(
              count: T.nilable(Integer),
              has_more: T::Boolean,
              items:
                T::Array[
                  ContextDev::Models::AgentCreateResponse::Output::List::Item::OrHash
                ],
              next_cursor: T.nilable(String),
              total: Integer,
              coverage_warning: String,
              entity: String,
              schema: T::Hash[Symbol, T.anything],
              type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # Discovery target, or null for open-ended lists, supplied inputs and enrichments.
            count:,
            # Whether more results are available now.
            has_more:,
            # Results in input order for supplied subjects, previous result order for
            # enrichment, or discovery order for matches. Additional source links can be added
            # as research continues.
            items:,
            # Pass as `cursor` to get the results after this page. `null` once the run has
            # ended and none remain.
            next_cursor:,
            # Available rows across all pages, including unresolved positions.
            total:,
            # Present when a completed list is empty or more than half of requested detail
            # cells are missing across published rows.
            coverage_warning: nil,
            # The subject of one list row. Pass the entity from preview to keep the same
            # grouping. Use company for one row per organization.
            entity: nil,
            # Stored schema when include_schema=true.
            schema: nil,
            type: :list
          )
          end

          sig do
            override.returns(
              {
                count: T.nilable(Integer),
                has_more: T::Boolean,
                items:
                  T::Array[
                    ContextDev::Models::AgentCreateResponse::Output::List::Item
                  ],
                next_cursor: T.nilable(String),
                total: Integer,
                type: Symbol,
                coverage_warning: String,
                entity: String,
                schema: T::Hash[Symbol, T.anything]
              }
            )
          end
          def to_hash
          end

          class Item < ContextDev::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  ContextDev::Models::AgentCreateResponse::Output::List::Item,
                  ContextDev::Internal::AnyHash
                )
              end

            # An object matching the supplied or inferred schema, or Markdown for unstructured
            # results.
            sig do
              returns(
                T.nilable(
                  ContextDev::Models::AgentCreateResponse::Output::List::Item::Data::Variants
                )
              )
            end
            attr_accessor :data

            # URLs this result came from: the pages it was read on, or the website and
            # profiles of the company or person it describes.
            sig { returns(T::Array[String]) }
            attr_accessor :sources

            # Warns about missing details for a named subject or limited coverage in a
            # follow-up, including sampled or shortened rows.
            sig { returns(T.nilable(String)) }
            attr_reader :coverage_warning

            sig { params(coverage_warning: String).void }
            attr_writer :coverage_warning

            # Zero-based position in inputs, or in the previous run’s results for an
            # enrichment.
            sig { returns(T.nilable(Integer)) }
            attr_reader :input_index

            sig { params(input_index: Integer).void }
            attr_writer :input_index

            # Why a subject or enrichment returned null. Unverified results lack sufficient
            # evidence. Research failures can be retried.
            sig do
              returns(
                T.nilable(
                  ContextDev::Models::AgentCreateResponse::Output::List::Item::Reason::TaggedSymbol
                )
              )
            end
            attr_reader :reason

            sig do
              params(
                reason:
                  ContextDev::Models::AgentCreateResponse::Output::List::Item::Reason::OrSymbol
              ).void
            end
            attr_writer :reason

            sig do
              params(
                data:
                  T.nilable(
                    ContextDev::Models::AgentCreateResponse::Output::List::Item::Data::Variants
                  ),
                sources: T::Array[String],
                coverage_warning: String,
                input_index: Integer,
                reason:
                  ContextDev::Models::AgentCreateResponse::Output::List::Item::Reason::OrSymbol
              ).returns(T.attached_class)
            end
            def self.new(
              # An object matching the supplied or inferred schema, or Markdown for unstructured
              # results.
              data:,
              # URLs this result came from: the pages it was read on, or the website and
              # profiles of the company or person it describes.
              sources:,
              # Warns about missing details for a named subject or limited coverage in a
              # follow-up, including sampled or shortened rows.
              coverage_warning: nil,
              # Zero-based position in inputs, or in the previous run’s results for an
              # enrichment.
              input_index: nil,
              # Why a subject or enrichment returned null. Unverified results lack sufficient
              # evidence. Research failures can be retried.
              reason: nil
            )
            end

            sig do
              override.returns(
                {
                  data:
                    T.nilable(
                      ContextDev::Models::AgentCreateResponse::Output::List::Item::Data::Variants
                    ),
                  sources: T::Array[String],
                  coverage_warning: String,
                  input_index: Integer,
                  reason:
                    ContextDev::Models::AgentCreateResponse::Output::List::Item::Reason::TaggedSymbol
                }
              )
            end
            def to_hash
            end

            # An object matching the supplied or inferred schema, or Markdown for unstructured
            # results.
            module Data
              extend ContextDev::Internal::Type::Union

              Variants =
                T.type_alias { T.any(String, T::Hash[Symbol, T.anything]) }

              sig do
                override.returns(
                  T::Array[
                    ContextDev::Models::AgentCreateResponse::Output::List::Item::Data::Variants
                  ]
                )
              end
              def self.variants
              end

              UnionMember1Map =
                T.let(
                  ContextDev::Internal::Type::HashOf[
                    ContextDev::Internal::Type::Unknown
                  ],
                  ContextDev::Internal::Type::Converter
                )
            end

            # Why a subject or enrichment returned null. Unverified results lack sufficient
            # evidence. Research failures can be retried.
            module Reason
              extend ContextDev::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    ContextDev::Models::AgentCreateResponse::Output::List::Item::Reason
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              UNVERIFIED =
                T.let(
                  :unverified,
                  ContextDev::Models::AgentCreateResponse::Output::List::Item::Reason::TaggedSymbol
                )
              RESEARCH_FAILED =
                T.let(
                  :research_failed,
                  ContextDev::Models::AgentCreateResponse::Output::List::Item::Reason::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    ContextDev::Models::AgentCreateResponse::Output::List::Item::Reason::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end
        end

        sig do
          override.returns(
            T::Array[ContextDev::Models::AgentCreateResponse::Output::Variants]
          )
        end
        def self.variants
        end
      end

      class Progress < ContextDev::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              ContextDev::Models::AgentCreateResponse::Progress,
              ContextDev::Internal::AnyHash
            )
          end

        # Number of available results, including unresolved input positions.
        sig { returns(Integer) }
        attr_accessor :completed

        # Planned result limit, or null if automatic planning has not completed.
        sig { returns(T.nilable(Integer)) }
        attr_accessor :total

        sig do
          params(completed: Integer, total: T.nilable(Integer)).returns(
            T.attached_class
          )
        end
        def self.new(
          # Number of available results, including unresolved input positions.
          completed:,
          # Planned result limit, or null if automatic planning has not completed.
          total:
        )
        end

        sig do
          override.returns({ completed: Integer, total: T.nilable(Integer) })
        end
        def to_hash
        end
      end

      # `queued` and `running` are in progress, and `cancelling` is stopping.
      # `completed` finished, `incomplete` ran out of credits or fell short of the
      # requested count, and `cancelled` and `failed` ended early. A run keeps its
      # results however it ends.
      module Status
        extend ContextDev::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, ContextDev::Models::AgentCreateResponse::Status)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        QUEUED =
          T.let(
            :queued,
            ContextDev::Models::AgentCreateResponse::Status::TaggedSymbol
          )
        RUNNING =
          T.let(
            :running,
            ContextDev::Models::AgentCreateResponse::Status::TaggedSymbol
          )
        CANCELLING =
          T.let(
            :cancelling,
            ContextDev::Models::AgentCreateResponse::Status::TaggedSymbol
          )
        COMPLETED =
          T.let(
            :completed,
            ContextDev::Models::AgentCreateResponse::Status::TaggedSymbol
          )
        INCOMPLETE =
          T.let(
            :incomplete,
            ContextDev::Models::AgentCreateResponse::Status::TaggedSymbol
          )
        CANCELLED =
          T.let(
            :cancelled,
            ContextDev::Models::AgentCreateResponse::Status::TaggedSymbol
          )
        FAILED =
          T.let(
            :failed,
            ContextDev::Models::AgentCreateResponse::Status::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[
              ContextDev::Models::AgentCreateResponse::Status::TaggedSymbol
            ]
          )
        end
        def self.values
        end
      end

      class Usage < ContextDev::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              ContextDev::Models::AgentCreateResponse::Usage,
              ContextDev::Internal::AnyHash
            )
          end

        # Credits charged so far, including metered research on unresolved inputs.
        sig { returns(Integer) }
        attr_accessor :credits

        sig { returns(T.nilable(Integer)) }
        attr_accessor :max_credits

        sig do
          params(credits: Integer, max_credits: T.nilable(Integer)).returns(
            T.attached_class
          )
        end
        def self.new(
          # Credits charged so far, including metered research on unresolved inputs.
          credits:,
          max_credits:
        )
        end

        sig do
          override.returns(
            { credits: Integer, max_credits: T.nilable(Integer) }
          )
        end
        def to_hash
        end
      end

      class FollowUp < ContextDev::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              ContextDev::Models::AgentCreateResponse::FollowUp,
              ContextDev::Internal::AnyHash
            )
          end

        sig do
          returns(
            ContextDev::Models::AgentCreateResponse::FollowUp::Action::TaggedSymbol
          )
        end
        attr_accessor :action

        sig { returns(String) }
        attr_accessor :run_id

        sig do
          params(
            action:
              ContextDev::Models::AgentCreateResponse::FollowUp::Action::OrSymbol,
            run_id: String
          ).returns(T.attached_class)
        end
        def self.new(action:, run_id:)
        end

        sig do
          override.returns(
            {
              action:
                ContextDev::Models::AgentCreateResponse::FollowUp::Action::TaggedSymbol,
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
                ContextDev::Models::AgentCreateResponse::FollowUp::Action
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          ANSWER =
            T.let(
              :answer,
              ContextDev::Models::AgentCreateResponse::FollowUp::Action::TaggedSymbol
            )
          EXPAND =
            T.let(
              :expand,
              ContextDev::Models::AgentCreateResponse::FollowUp::Action::TaggedSymbol
            )
          ENRICH =
            T.let(
              :enrich,
              ContextDev::Models::AgentCreateResponse::FollowUp::Action::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                ContextDev::Models::AgentCreateResponse::FollowUp::Action::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end
      end

      # For incomplete runs, `credit_limit` means the credit cap or available balance
      # stopped the run. `insufficient_results` means the agent could not find enough
      # supported matches for the requested list size.
      module IncompleteReason
        extend ContextDev::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(
              Symbol,
              ContextDev::Models::AgentCreateResponse::IncompleteReason
            )
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        CREDIT_LIMIT =
          T.let(
            :credit_limit,
            ContextDev::Models::AgentCreateResponse::IncompleteReason::TaggedSymbol
          )
        INSUFFICIENT_RESULTS =
          T.let(
            :insufficient_results,
            ContextDev::Models::AgentCreateResponse::IncompleteReason::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[
              ContextDev::Models::AgentCreateResponse::IncompleteReason::TaggedSymbol
            ]
          )
        end
        def self.values
        end
      end

      class KeyMetadata < ContextDev::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              ContextDev::Models::AgentCreateResponse::KeyMetadata,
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
