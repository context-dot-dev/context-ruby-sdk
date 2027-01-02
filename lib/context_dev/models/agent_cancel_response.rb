# frozen_string_literal: true

module ContextDev
  module Models
    # @see ContextDev::Resources::Agent#cancel
    class AgentCancelResponse < ContextDev::Internal::Type::BaseModel
      # @!attribute id
      #   Unique ID of the run.
      #
      #   @return [String]
      required :id, String

      # @!attribute completed_at
      #   When the run reached a final status. `null` until then.
      #
      #   @return [Time, nil]
      required :completed_at, Time, nil?: true

      # @!attribute created_at
      #   When the run was created.
      #
      #   @return [Time]
      required :created_at, Time

      # @!attribute effort
      #
      #   @return [Symbol, ContextDev::Models::AgentCancelResponse::Effort]
      required :effort, enum: -> { ContextDev::Models::AgentCancelResponse::Effort }

      # @!attribute failure
      #   Why the run failed. `null` unless `status` is `failed`.
      #
      #   @return [ContextDev::Models::AgentCancelResponse::Failure, nil]
      required :failure, -> { ContextDev::Models::AgentCancelResponse::Failure }, nil?: true

      # @!attribute output
      #   The workflow has not resolved the output yet. Check run status for cancellation
      #   or planning failure.
      #
      #   @return [ContextDev::Models::AgentCancelResponse::Output::Auto, ContextDev::Models::AgentCancelResponse::Output::Answer, ContextDev::Models::AgentCancelResponse::Output::List]
      required :output, union: -> { ContextDev::Models::AgentCancelResponse::Output }

      # @!attribute progress
      #
      #   @return [ContextDev::Models::AgentCancelResponse::Progress]
      required :progress, -> { ContextDev::Models::AgentCancelResponse::Progress }

      # @!attribute request_id
      #   Unique ID of this request, also in `X-Request-Id`. Include it when contacting
      #   support.
      #
      #   @return [String]
      required :request_id, String

      # @!attribute status
      #   `queued` and `running` are in progress, and `cancelling` is stopping.
      #   `completed` finished, `incomplete` ran out of credits or fell short of the
      #   requested count, and `cancelled` and `failed` ended early. A run keeps its
      #   results however it ends.
      #
      #   @return [Symbol, ContextDev::Models::AgentCancelResponse::Status]
      required :status, enum: -> { ContextDev::Models::AgentCancelResponse::Status }

      # @!attribute tags
      #   Tags set when the run was started.
      #
      #   @return [Array<String>]
      required :tags, ContextDev::Internal::Type::ArrayOf[String]

      # @!attribute task
      #   The task as submitted.
      #
      #   @return [String]
      required :task, String

      # @!attribute usage
      #
      #   @return [ContextDev::Models::AgentCancelResponse::Usage]
      required :usage, -> { ContextDev::Models::AgentCancelResponse::Usage }

      # @!attribute follow_up
      #
      #   @return [ContextDev::Models::AgentCancelResponse::FollowUp, nil]
      optional :follow_up, -> { ContextDev::Models::AgentCancelResponse::FollowUp }

      # @!attribute incomplete_reason
      #   For incomplete runs, `credit_limit` means the credit cap or available balance
      #   stopped the run. `insufficient_results` means the agent could not find enough
      #   supported matches for the requested list size.
      #
      #   @return [Symbol, ContextDev::Models::AgentCancelResponse::IncompleteReason, nil]
      optional :incomplete_reason, enum: -> { ContextDev::Models::AgentCancelResponse::IncompleteReason }

      # @!attribute input_count
      #   Number of subjects supplied by the caller.
      #
      #   @return [Integer, nil]
      optional :input_count, Integer

      # @!attribute key_metadata
      #   Credits this request used and your remaining balance.
      #
      #   @return [ContextDev::Models::AgentCancelResponse::KeyMetadata, nil]
      optional :key_metadata, -> { ContextDev::Models::AgentCancelResponse::KeyMetadata }

      # @!method initialize(id:, completed_at:, created_at:, effort:, failure:, output:, progress:, request_id:, status:, tags:, task:, usage:, follow_up: nil, incomplete_reason: nil, input_count: nil, key_metadata: nil)
      #   Some parameter documentations has been truncated, see
      #   {ContextDev::Models::AgentCancelResponse} for more details.
      #
      #   @param id [String] Unique ID of the run.
      #
      #   @param completed_at [Time, nil] When the run reached a final status. `null` until then.
      #
      #   @param created_at [Time] When the run was created.
      #
      #   @param effort [Symbol, ContextDev::Models::AgentCancelResponse::Effort]
      #
      #   @param failure [ContextDev::Models::AgentCancelResponse::Failure, nil] Why the run failed. `null` unless `status` is `failed`.
      #
      #   @param output [ContextDev::Models::AgentCancelResponse::Output::Auto, ContextDev::Models::AgentCancelResponse::Output::Answer, ContextDev::Models::AgentCancelResponse::Output::List] The workflow has not resolved the output yet. Check run status for cancellation
      #
      #   @param progress [ContextDev::Models::AgentCancelResponse::Progress]
      #
      #   @param request_id [String] Unique ID of this request, also in `X-Request-Id`. Include it when contacting su
      #
      #   @param status [Symbol, ContextDev::Models::AgentCancelResponse::Status] `queued` and `running` are in progress, and `cancelling` is stopping. `completed
      #
      #   @param tags [Array<String>] Tags set when the run was started.
      #
      #   @param task [String] The task as submitted.
      #
      #   @param usage [ContextDev::Models::AgentCancelResponse::Usage]
      #
      #   @param follow_up [ContextDev::Models::AgentCancelResponse::FollowUp]
      #
      #   @param incomplete_reason [Symbol, ContextDev::Models::AgentCancelResponse::IncompleteReason] For incomplete runs, `credit_limit` means the credit cap or available balance st
      #
      #   @param input_count [Integer] Number of subjects supplied by the caller.
      #
      #   @param key_metadata [ContextDev::Models::AgentCancelResponse::KeyMetadata] Credits this request used and your remaining balance.

      # @see ContextDev::Models::AgentCancelResponse#effort
      module Effort
        extend ContextDev::Internal::Type::Enum

        FAST = :fast
        ULTRA = :ultra
        MAX = :max

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # @see ContextDev::Models::AgentCancelResponse#failure
      class Failure < ContextDev::Internal::Type::BaseModel
        # @!attribute code
        #   Machine-readable failure code.
        #
        #   @return [String]
        required :code, String

        # @!attribute message
        #   Human-readable explanation of the failure.
        #
        #   @return [String]
        required :message, String

        # @!method initialize(code:, message:)
        #   Why the run failed. `null` unless `status` is `failed`.
        #
        #   @param code [String] Machine-readable failure code.
        #
        #   @param message [String] Human-readable explanation of the failure.
      end

      # The workflow has not resolved the output yet. Check run status for cancellation
      # or planning failure.
      #
      # @see ContextDev::Models::AgentCancelResponse#output
      module Output
        extend ContextDev::Internal::Type::Union

        discriminator :type

        # The workflow has not resolved the output yet. Check run status for cancellation or planning failure.
        variant :auto, -> { ContextDev::Models::AgentCancelResponse::Output::Auto }

        variant :answer, -> { ContextDev::Models::AgentCancelResponse::Output::Answer }

        variant :list, -> { ContextDev::Models::AgentCancelResponse::Output::List }

        class Auto < ContextDev::Internal::Type::BaseModel
          # @!attribute type
          #
          #   @return [Symbol, :auto]
          required :type, const: :auto

          # @!method initialize(type: :auto)
          #   The workflow has not resolved the output yet. Check run status for cancellation
          #   or planning failure.
          #
          #   @param type [Symbol, :auto]
        end

        class Answer < ContextDev::Internal::Type::BaseModel
          # @!attribute type
          #
          #   @return [Symbol, :answer]
          required :type, const: :answer

          # @!method initialize(type: :answer)
          #   @param type [Symbol, :answer]
        end

        class List < ContextDev::Internal::Type::BaseModel
          # @!attribute count
          #   Discovery target, or null for open-ended lists, supplied inputs and enrichments.
          #
          #   @return [Integer, nil]
          required :count, Integer, nil?: true

          # @!attribute type
          #
          #   @return [Symbol, :list]
          required :type, const: :list

          # @!attribute coverage_warning
          #   Present when a completed list is empty or more than half of requested detail
          #   cells are missing across published rows.
          #
          #   @return [String, nil]
          optional :coverage_warning, String

          # @!attribute entity
          #   The subject of one list row. Pass the entity from preview to keep the same
          #   grouping. Use company for one row per organization.
          #
          #   @return [String, nil]
          optional :entity, String

          # @!method initialize(count:, coverage_warning: nil, entity: nil, type: :list)
          #   Some parameter documentations has been truncated, see
          #   {ContextDev::Models::AgentCancelResponse::Output::List} for more details.
          #
          #   @param count [Integer, nil] Discovery target, or null for open-ended lists, supplied inputs and enrichments.
          #
          #   @param coverage_warning [String] Present when a completed list is empty or more than half of requested detail cel
          #
          #   @param entity [String] The subject of one list row. Pass the entity from preview to keep the same group
          #
          #   @param type [Symbol, :list]
        end

        # @!method self.variants
        #   @return [Array(ContextDev::Models::AgentCancelResponse::Output::Auto, ContextDev::Models::AgentCancelResponse::Output::Answer, ContextDev::Models::AgentCancelResponse::Output::List)]
      end

      # @see ContextDev::Models::AgentCancelResponse#progress
      class Progress < ContextDev::Internal::Type::BaseModel
        # @!attribute completed
        #   Number of available results, including unresolved input positions.
        #
        #   @return [Integer]
        required :completed, Integer

        # @!attribute total
        #   Planned result limit, or null if automatic planning has not completed.
        #
        #   @return [Integer, nil]
        required :total, Integer, nil?: true

        # @!method initialize(completed:, total:)
        #   @param completed [Integer] Number of available results, including unresolved input positions.
        #
        #   @param total [Integer, nil] Planned result limit, or null if automatic planning has not completed.
      end

      # `queued` and `running` are in progress, and `cancelling` is stopping.
      # `completed` finished, `incomplete` ran out of credits or fell short of the
      # requested count, and `cancelled` and `failed` ended early. A run keeps its
      # results however it ends.
      #
      # @see ContextDev::Models::AgentCancelResponse#status
      module Status
        extend ContextDev::Internal::Type::Enum

        QUEUED = :queued
        RUNNING = :running
        CANCELLING = :cancelling
        COMPLETED = :completed
        INCOMPLETE = :incomplete
        CANCELLED = :cancelled
        FAILED = :failed

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # @see ContextDev::Models::AgentCancelResponse#usage
      class Usage < ContextDev::Internal::Type::BaseModel
        # @!attribute credits
        #   Credits charged so far, including metered research on unresolved inputs.
        #
        #   @return [Integer]
        required :credits, Integer

        # @!attribute max_credits
        #
        #   @return [Integer, nil]
        required :max_credits, Integer, nil?: true

        # @!method initialize(credits:, max_credits:)
        #   @param credits [Integer] Credits charged so far, including metered research on unresolved inputs.
        #
        #   @param max_credits [Integer, nil]
      end

      # @see ContextDev::Models::AgentCancelResponse#follow_up
      class FollowUp < ContextDev::Internal::Type::BaseModel
        # @!attribute action
        #
        #   @return [Symbol, ContextDev::Models::AgentCancelResponse::FollowUp::Action]
        required :action, enum: -> { ContextDev::Models::AgentCancelResponse::FollowUp::Action }

        # @!attribute run_id
        #
        #   @return [String]
        required :run_id, String

        # @!method initialize(action:, run_id:)
        #   @param action [Symbol, ContextDev::Models::AgentCancelResponse::FollowUp::Action]
        #   @param run_id [String]

        # @see ContextDev::Models::AgentCancelResponse::FollowUp#action
        module Action
          extend ContextDev::Internal::Type::Enum

          ANSWER = :answer
          EXPAND = :expand
          ENRICH = :enrich

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end

      # For incomplete runs, `credit_limit` means the credit cap or available balance
      # stopped the run. `insufficient_results` means the agent could not find enough
      # supported matches for the requested list size.
      #
      # @see ContextDev::Models::AgentCancelResponse#incomplete_reason
      module IncompleteReason
        extend ContextDev::Internal::Type::Enum

        CREDIT_LIMIT = :credit_limit
        INSUFFICIENT_RESULTS = :insufficient_results

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # @see ContextDev::Models::AgentCancelResponse#key_metadata
      class KeyMetadata < ContextDev::Internal::Type::BaseModel
        # @!attribute credits_consumed
        #   Credits charged for this request.
        #
        #   @return [Integer]
        required :credits_consumed, Integer

        # @!attribute credits_remaining
        #   Credits your organization has left after this request.
        #
        #   @return [Integer]
        required :credits_remaining, Integer

        # @!attribute burst
        #   True when this request ran above the normal concurrency limit at 2× the usual
        #   credit cost.
        #
        #   @return [Boolean, nil]
        optional :burst, ContextDev::Internal::Type::Boolean

        # @!method initialize(credits_consumed:, credits_remaining:, burst: nil)
        #   Some parameter documentations has been truncated, see
        #   {ContextDev::Models::AgentCancelResponse::KeyMetadata} for more details.
        #
        #   Credits this request used and your remaining balance.
        #
        #   @param credits_consumed [Integer] Credits charged for this request.
        #
        #   @param credits_remaining [Integer] Credits your organization has left after this request.
        #
        #   @param burst [Boolean] True when this request ran above the normal concurrency limit at 2× the usual cr
      end
    end
  end
end
