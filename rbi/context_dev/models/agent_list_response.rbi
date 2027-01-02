# typed: strong

module ContextDev
  module Models
    class AgentListResponse < ContextDev::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            ContextDev::Models::AgentListResponse,
            ContextDev::Internal::AnyHash
          )
        end

      # Runs on this page.
      sig { returns(T::Array[ContextDev::Models::AgentListResponse::Data]) }
      attr_accessor :data

      # Whether more runs remain to check after this page.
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
        returns(T.nilable(ContextDev::Models::AgentListResponse::KeyMetadata))
      end
      attr_reader :key_metadata

      sig do
        params(
          key_metadata:
            ContextDev::Models::AgentListResponse::KeyMetadata::OrHash
        ).void
      end
      attr_writer :key_metadata

      sig do
        params(
          data: T::Array[ContextDev::Models::AgentListResponse::Data::OrHash],
          has_more: T::Boolean,
          next_cursor: T.nilable(String),
          request_id: String,
          key_metadata:
            ContextDev::Models::AgentListResponse::KeyMetadata::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        # Runs on this page.
        data:,
        # Whether more runs remain to check after this page.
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
            data: T::Array[ContextDev::Models::AgentListResponse::Data],
            has_more: T::Boolean,
            next_cursor: T.nilable(String),
            request_id: String,
            key_metadata: ContextDev::Models::AgentListResponse::KeyMetadata
          }
        )
      end
      def to_hash
      end

      class Data < ContextDev::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              ContextDev::Models::AgentListResponse::Data,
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
          returns(
            ContextDev::Models::AgentListResponse::Data::Effort::TaggedSymbol
          )
        end
        attr_accessor :effort

        # Why the run failed. `null` unless `status` is `failed`.
        sig do
          returns(
            T.nilable(ContextDev::Models::AgentListResponse::Data::Failure)
          )
        end
        attr_reader :failure

        sig do
          params(
            failure:
              T.nilable(
                ContextDev::Models::AgentListResponse::Data::Failure::OrHash
              )
          ).void
        end
        attr_writer :failure

        # The workflow has not resolved the output yet. Check run status for cancellation
        # or planning failure.
        sig do
          returns(ContextDev::Models::AgentListResponse::Data::Output::Variants)
        end
        attr_accessor :output

        sig { returns(ContextDev::Models::AgentListResponse::Data::Progress) }
        attr_reader :progress

        sig do
          params(
            progress:
              ContextDev::Models::AgentListResponse::Data::Progress::OrHash
          ).void
        end
        attr_writer :progress

        # `queued` and `running` are in progress, and `cancelling` is stopping.
        # `completed` finished, `incomplete` ran out of credits or fell short of the
        # requested count, and `cancelled` and `failed` ended early. A run keeps its
        # results however it ends.
        sig do
          returns(
            ContextDev::Models::AgentListResponse::Data::Status::TaggedSymbol
          )
        end
        attr_accessor :status

        # Tags set when the run was started.
        sig { returns(T::Array[String]) }
        attr_accessor :tags

        # The task as submitted.
        sig { returns(String) }
        attr_accessor :task

        sig { returns(ContextDev::Models::AgentListResponse::Data::Usage) }
        attr_reader :usage

        sig do
          params(
            usage: ContextDev::Models::AgentListResponse::Data::Usage::OrHash
          ).void
        end
        attr_writer :usage

        sig do
          returns(
            T.nilable(ContextDev::Models::AgentListResponse::Data::FollowUp)
          )
        end
        attr_reader :follow_up

        sig do
          params(
            follow_up:
              ContextDev::Models::AgentListResponse::Data::FollowUp::OrHash
          ).void
        end
        attr_writer :follow_up

        # For incomplete runs, `credit_limit` means the credit cap or available balance
        # stopped the run. `insufficient_results` means the agent could not find enough
        # supported matches for the requested list size.
        sig do
          returns(
            T.nilable(
              ContextDev::Models::AgentListResponse::Data::IncompleteReason::TaggedSymbol
            )
          )
        end
        attr_reader :incomplete_reason

        sig do
          params(
            incomplete_reason:
              ContextDev::Models::AgentListResponse::Data::IncompleteReason::OrSymbol
          ).void
        end
        attr_writer :incomplete_reason

        # Number of subjects supplied by the caller.
        sig { returns(T.nilable(Integer)) }
        attr_reader :input_count

        sig { params(input_count: Integer).void }
        attr_writer :input_count

        # One run of the agent.
        sig do
          params(
            id: String,
            completed_at: T.nilable(Time),
            created_at: Time,
            effort:
              ContextDev::Models::AgentListResponse::Data::Effort::OrSymbol,
            failure:
              T.nilable(
                ContextDev::Models::AgentListResponse::Data::Failure::OrHash
              ),
            output:
              T.any(
                ContextDev::Models::AgentListResponse::Data::Output::Auto::OrHash,
                ContextDev::Models::AgentListResponse::Data::Output::Answer::OrHash,
                ContextDev::Models::AgentListResponse::Data::Output::List::OrHash
              ),
            progress:
              ContextDev::Models::AgentListResponse::Data::Progress::OrHash,
            status:
              ContextDev::Models::AgentListResponse::Data::Status::OrSymbol,
            tags: T::Array[String],
            task: String,
            usage: ContextDev::Models::AgentListResponse::Data::Usage::OrHash,
            follow_up:
              ContextDev::Models::AgentListResponse::Data::FollowUp::OrHash,
            incomplete_reason:
              ContextDev::Models::AgentListResponse::Data::IncompleteReason::OrSymbol,
            input_count: Integer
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
          input_count: nil
        )
        end

        sig do
          override.returns(
            {
              id: String,
              completed_at: T.nilable(Time),
              created_at: Time,
              effort:
                ContextDev::Models::AgentListResponse::Data::Effort::TaggedSymbol,
              failure:
                T.nilable(ContextDev::Models::AgentListResponse::Data::Failure),
              output:
                ContextDev::Models::AgentListResponse::Data::Output::Variants,
              progress: ContextDev::Models::AgentListResponse::Data::Progress,
              status:
                ContextDev::Models::AgentListResponse::Data::Status::TaggedSymbol,
              tags: T::Array[String],
              task: String,
              usage: ContextDev::Models::AgentListResponse::Data::Usage,
              follow_up: ContextDev::Models::AgentListResponse::Data::FollowUp,
              incomplete_reason:
                ContextDev::Models::AgentListResponse::Data::IncompleteReason::TaggedSymbol,
              input_count: Integer
            }
          )
        end
        def to_hash
        end

        module Effort
          extend ContextDev::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, ContextDev::Models::AgentListResponse::Data::Effort)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          FAST =
            T.let(
              :fast,
              ContextDev::Models::AgentListResponse::Data::Effort::TaggedSymbol
            )
          ULTRA =
            T.let(
              :ultra,
              ContextDev::Models::AgentListResponse::Data::Effort::TaggedSymbol
            )
          MAX =
            T.let(
              :max,
              ContextDev::Models::AgentListResponse::Data::Effort::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                ContextDev::Models::AgentListResponse::Data::Effort::TaggedSymbol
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
                ContextDev::Models::AgentListResponse::Data::Failure,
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
          sig do
            params(code: String, message: String).returns(T.attached_class)
          end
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
                ContextDev::Models::AgentListResponse::Data::Output::Auto,
                ContextDev::Models::AgentListResponse::Data::Output::Answer,
                ContextDev::Models::AgentListResponse::Data::Output::List
              )
            end

          class Auto < ContextDev::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  ContextDev::Models::AgentListResponse::Data::Output::Auto,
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
                  ContextDev::Models::AgentListResponse::Data::Output::Answer,
                  ContextDev::Internal::AnyHash
                )
              end

            sig { returns(Symbol) }
            attr_accessor :type

            sig { params(type: Symbol).returns(T.attached_class) }
            def self.new(type: :answer)
            end

            sig { override.returns({ type: Symbol }) }
            def to_hash
            end
          end

          class List < ContextDev::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  ContextDev::Models::AgentListResponse::Data::Output::List,
                  ContextDev::Internal::AnyHash
                )
              end

            # Discovery target, or null for open-ended lists, supplied inputs and enrichments.
            sig { returns(T.nilable(Integer)) }
            attr_accessor :count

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

            sig do
              params(
                count: T.nilable(Integer),
                coverage_warning: String,
                entity: String,
                type: Symbol
              ).returns(T.attached_class)
            end
            def self.new(
              # Discovery target, or null for open-ended lists, supplied inputs and enrichments.
              count:,
              # Present when a completed list is empty or more than half of requested detail
              # cells are missing across published rows.
              coverage_warning: nil,
              # The subject of one list row. Pass the entity from preview to keep the same
              # grouping. Use company for one row per organization.
              entity: nil,
              type: :list
            )
            end

            sig do
              override.returns(
                {
                  count: T.nilable(Integer),
                  type: Symbol,
                  coverage_warning: String,
                  entity: String
                }
              )
            end
            def to_hash
            end
          end

          sig do
            override.returns(
              T::Array[
                ContextDev::Models::AgentListResponse::Data::Output::Variants
              ]
            )
          end
          def self.variants
          end
        end

        class Progress < ContextDev::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                ContextDev::Models::AgentListResponse::Data::Progress,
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
              T.all(Symbol, ContextDev::Models::AgentListResponse::Data::Status)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          QUEUED =
            T.let(
              :queued,
              ContextDev::Models::AgentListResponse::Data::Status::TaggedSymbol
            )
          RUNNING =
            T.let(
              :running,
              ContextDev::Models::AgentListResponse::Data::Status::TaggedSymbol
            )
          CANCELLING =
            T.let(
              :cancelling,
              ContextDev::Models::AgentListResponse::Data::Status::TaggedSymbol
            )
          COMPLETED =
            T.let(
              :completed,
              ContextDev::Models::AgentListResponse::Data::Status::TaggedSymbol
            )
          INCOMPLETE =
            T.let(
              :incomplete,
              ContextDev::Models::AgentListResponse::Data::Status::TaggedSymbol
            )
          CANCELLED =
            T.let(
              :cancelled,
              ContextDev::Models::AgentListResponse::Data::Status::TaggedSymbol
            )
          FAILED =
            T.let(
              :failed,
              ContextDev::Models::AgentListResponse::Data::Status::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                ContextDev::Models::AgentListResponse::Data::Status::TaggedSymbol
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
                ContextDev::Models::AgentListResponse::Data::Usage,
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
                ContextDev::Models::AgentListResponse::Data::FollowUp,
                ContextDev::Internal::AnyHash
              )
            end

          sig do
            returns(
              ContextDev::Models::AgentListResponse::Data::FollowUp::Action::TaggedSymbol
            )
          end
          attr_accessor :action

          sig { returns(String) }
          attr_accessor :run_id

          sig do
            params(
              action:
                ContextDev::Models::AgentListResponse::Data::FollowUp::Action::OrSymbol,
              run_id: String
            ).returns(T.attached_class)
          end
          def self.new(action:, run_id:)
          end

          sig do
            override.returns(
              {
                action:
                  ContextDev::Models::AgentListResponse::Data::FollowUp::Action::TaggedSymbol,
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
                  ContextDev::Models::AgentListResponse::Data::FollowUp::Action
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            ANSWER =
              T.let(
                :answer,
                ContextDev::Models::AgentListResponse::Data::FollowUp::Action::TaggedSymbol
              )
            EXPAND =
              T.let(
                :expand,
                ContextDev::Models::AgentListResponse::Data::FollowUp::Action::TaggedSymbol
              )
            ENRICH =
              T.let(
                :enrich,
                ContextDev::Models::AgentListResponse::Data::FollowUp::Action::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  ContextDev::Models::AgentListResponse::Data::FollowUp::Action::TaggedSymbol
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
                ContextDev::Models::AgentListResponse::Data::IncompleteReason
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          CREDIT_LIMIT =
            T.let(
              :credit_limit,
              ContextDev::Models::AgentListResponse::Data::IncompleteReason::TaggedSymbol
            )
          INSUFFICIENT_RESULTS =
            T.let(
              :insufficient_results,
              ContextDev::Models::AgentListResponse::Data::IncompleteReason::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                ContextDev::Models::AgentListResponse::Data::IncompleteReason::TaggedSymbol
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
              ContextDev::Models::AgentListResponse::KeyMetadata,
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
