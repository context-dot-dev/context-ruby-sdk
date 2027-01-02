# frozen_string_literal: true

module ContextDev
  module Models
    # @see ContextDev::Resources::Agent#retrieve
    class AgentRetrieveResponse < ContextDev::Internal::Type::BaseModel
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
      #   @return [Symbol, ContextDev::Models::AgentRetrieveResponse::Effort]
      required :effort, enum: -> { ContextDev::Models::AgentRetrieveResponse::Effort }

      # @!attribute failure
      #   Why the run failed. `null` unless `status` is `failed`.
      #
      #   @return [ContextDev::Models::AgentRetrieveResponse::Failure, nil]
      required :failure, -> { ContextDev::Models::AgentRetrieveResponse::Failure }, nil?: true

      # @!attribute output
      #   The workflow has not resolved the output yet. Check run status for cancellation
      #   or planning failure.
      #
      #   @return [ContextDev::Models::AgentRetrieveResponse::Output::Auto, ContextDev::Models::AgentRetrieveResponse::Output::Answer, ContextDev::Models::AgentRetrieveResponse::Output::List]
      required :output, union: -> { ContextDev::Models::AgentRetrieveResponse::Output }

      # @!attribute progress
      #
      #   @return [ContextDev::Models::AgentRetrieveResponse::Progress]
      required :progress, -> { ContextDev::Models::AgentRetrieveResponse::Progress }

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
      #   @return [Symbol, ContextDev::Models::AgentRetrieveResponse::Status]
      required :status, enum: -> { ContextDev::Models::AgentRetrieveResponse::Status }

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
      #   @return [ContextDev::Models::AgentRetrieveResponse::Usage]
      required :usage, -> { ContextDev::Models::AgentRetrieveResponse::Usage }

      # @!attribute follow_up
      #
      #   @return [ContextDev::Models::AgentRetrieveResponse::FollowUp, nil]
      optional :follow_up, -> { ContextDev::Models::AgentRetrieveResponse::FollowUp }

      # @!attribute incomplete_reason
      #   For incomplete runs, `credit_limit` means the credit cap or available balance
      #   stopped the run. `insufficient_results` means the agent could not find enough
      #   supported matches for the requested list size.
      #
      #   @return [Symbol, ContextDev::Models::AgentRetrieveResponse::IncompleteReason, nil]
      optional :incomplete_reason, enum: -> { ContextDev::Models::AgentRetrieveResponse::IncompleteReason }

      # @!attribute input_count
      #   Number of subjects supplied by the caller.
      #
      #   @return [Integer, nil]
      optional :input_count, Integer

      # @!attribute inputs
      #   Original subjects when include_inputs=true.
      #
      #   @return [Array<String, Hash{Symbol=>String, Float, Boolean, nil}>, nil]
      optional :inputs,
               -> { ContextDev::Internal::Type::ArrayOf[union: ContextDev::Models::AgentRetrieveResponse::Input] }

      # @!attribute key_metadata
      #   Credits this request used and your remaining balance.
      #
      #   @return [ContextDev::Models::AgentRetrieveResponse::KeyMetadata, nil]
      optional :key_metadata, -> { ContextDev::Models::AgentRetrieveResponse::KeyMetadata }

      # @!method initialize(id:, completed_at:, created_at:, effort:, failure:, output:, progress:, request_id:, status:, tags:, task:, usage:, follow_up: nil, incomplete_reason: nil, input_count: nil, inputs: nil, key_metadata: nil)
      #   Some parameter documentations has been truncated, see
      #   {ContextDev::Models::AgentRetrieveResponse} for more details.
      #
      #   @param id [String] Unique ID of the run.
      #
      #   @param completed_at [Time, nil] When the run reached a final status. `null` until then.
      #
      #   @param created_at [Time] When the run was created.
      #
      #   @param effort [Symbol, ContextDev::Models::AgentRetrieveResponse::Effort]
      #
      #   @param failure [ContextDev::Models::AgentRetrieveResponse::Failure, nil] Why the run failed. `null` unless `status` is `failed`.
      #
      #   @param output [ContextDev::Models::AgentRetrieveResponse::Output::Auto, ContextDev::Models::AgentRetrieveResponse::Output::Answer, ContextDev::Models::AgentRetrieveResponse::Output::List] The workflow has not resolved the output yet. Check run status for cancellation
      #
      #   @param progress [ContextDev::Models::AgentRetrieveResponse::Progress]
      #
      #   @param request_id [String] Unique ID of this request, also in `X-Request-Id`. Include it when contacting su
      #
      #   @param status [Symbol, ContextDev::Models::AgentRetrieveResponse::Status] `queued` and `running` are in progress, and `cancelling` is stopping. `completed
      #
      #   @param tags [Array<String>] Tags set when the run was started.
      #
      #   @param task [String] The task as submitted.
      #
      #   @param usage [ContextDev::Models::AgentRetrieveResponse::Usage]
      #
      #   @param follow_up [ContextDev::Models::AgentRetrieveResponse::FollowUp]
      #
      #   @param incomplete_reason [Symbol, ContextDev::Models::AgentRetrieveResponse::IncompleteReason] For incomplete runs, `credit_limit` means the credit cap or available balance st
      #
      #   @param input_count [Integer] Number of subjects supplied by the caller.
      #
      #   @param inputs [Array<String, Hash{Symbol=>String, Float, Boolean, nil}>] Original subjects when include_inputs=true.
      #
      #   @param key_metadata [ContextDev::Models::AgentRetrieveResponse::KeyMetadata] Credits this request used and your remaining balance.

      # @see ContextDev::Models::AgentRetrieveResponse#effort
      module Effort
        extend ContextDev::Internal::Type::Enum

        FAST = :fast
        ULTRA = :ultra
        MAX = :max

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # @see ContextDev::Models::AgentRetrieveResponse#failure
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
      # @see ContextDev::Models::AgentRetrieveResponse#output
      module Output
        extend ContextDev::Internal::Type::Union

        discriminator :type

        # The workflow has not resolved the output yet. Check run status for cancellation or planning failure.
        variant :auto, -> { ContextDev::Models::AgentRetrieveResponse::Output::Auto }

        variant :answer, -> { ContextDev::Models::AgentRetrieveResponse::Output::Answer }

        variant :list, -> { ContextDev::Models::AgentRetrieveResponse::Output::List }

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
          # @!attribute data
          #   The answer, or null when no answer is available.
          #
          #   @return [String, Hash{Symbol=>Object}, nil]
          required :data, union: -> { ContextDev::Models::AgentRetrieveResponse::Output::Answer::Data }, nil?: true

          # @!attribute sources
          #   URLs this result came from: the pages it was read on, or the website and
          #   profiles of the company or person it describes.
          #
          #   @return [Array<String>]
          required :sources, ContextDev::Internal::Type::ArrayOf[String]

          # @!attribute type
          #
          #   @return [Symbol, :answer]
          required :type, const: :answer

          # @!attribute coverage_warning
          #   Warns about missing details for a named subject or limited coverage in a
          #   follow-up, including sampled or shortened rows.
          #
          #   @return [String, nil]
          optional :coverage_warning, String

          # @!attribute schema
          #   Stored schema when include_schema=true.
          #
          #   @return [Hash{Symbol=>Object}, nil]
          optional :schema, ContextDev::Internal::Type::HashOf[ContextDev::Internal::Type::Unknown]

          # @!method initialize(data:, sources:, coverage_warning: nil, schema: nil, type: :answer)
          #   Some parameter documentations has been truncated, see
          #   {ContextDev::Models::AgentRetrieveResponse::Output::Answer} for more details.
          #
          #   @param data [String, Hash{Symbol=>Object}, nil] The answer, or null when no answer is available.
          #
          #   @param sources [Array<String>] URLs this result came from: the pages it was read on, or the website and profile
          #
          #   @param coverage_warning [String] Warns about missing details for a named subject or limited coverage in a follow-
          #
          #   @param schema [Hash{Symbol=>Object}] Stored schema when include_schema=true.
          #
          #   @param type [Symbol, :answer]

          # The answer, or null when no answer is available.
          #
          # @see ContextDev::Models::AgentRetrieveResponse::Output::Answer#data
          module Data
            extend ContextDev::Internal::Type::Union

            variant String

            variant -> { ContextDev::Models::AgentRetrieveResponse::Output::Answer::Data::UnionMember1Map }

            # @!method self.variants
            #   @return [Array(String, Hash{Symbol=>Object})]

            # @type [ContextDev::Internal::Type::Converter]
            UnionMember1Map = ContextDev::Internal::Type::HashOf[ContextDev::Internal::Type::Unknown]
          end
        end

        class List < ContextDev::Internal::Type::BaseModel
          # @!attribute count
          #   Discovery target, or null for open-ended lists, supplied inputs and enrichments.
          #
          #   @return [Integer, nil]
          required :count, Integer, nil?: true

          # @!attribute has_more
          #   Whether more results are available now.
          #
          #   @return [Boolean]
          required :has_more, ContextDev::Internal::Type::Boolean

          # @!attribute items
          #   Results in input order for supplied subjects, previous result order for
          #   enrichment, or discovery order for matches. Additional source links can be added
          #   as research continues.
          #
          #   @return [Array<ContextDev::Models::AgentRetrieveResponse::Output::List::Item>]
          required :items,
                   -> { ContextDev::Internal::Type::ArrayOf[ContextDev::Models::AgentRetrieveResponse::Output::List::Item] }

          # @!attribute next_cursor
          #   Pass as `cursor` to get the results after this page. `null` once the run has
          #   ended and none remain.
          #
          #   @return [String, nil]
          required :next_cursor, String, nil?: true

          # @!attribute total
          #   Available rows across all pages, including unresolved positions.
          #
          #   @return [Integer]
          required :total, Integer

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

          # @!attribute schema
          #   Stored schema when include_schema=true.
          #
          #   @return [Hash{Symbol=>Object}, nil]
          optional :schema, ContextDev::Internal::Type::HashOf[ContextDev::Internal::Type::Unknown]

          # @!method initialize(count:, has_more:, items:, next_cursor:, total:, coverage_warning: nil, entity: nil, schema: nil, type: :list)
          #   Some parameter documentations has been truncated, see
          #   {ContextDev::Models::AgentRetrieveResponse::Output::List} for more details.
          #
          #   @param count [Integer, nil] Discovery target, or null for open-ended lists, supplied inputs and enrichments.
          #
          #   @param has_more [Boolean] Whether more results are available now.
          #
          #   @param items [Array<ContextDev::Models::AgentRetrieveResponse::Output::List::Item>] Results in input order for supplied subjects, previous result order for enrichme
          #
          #   @param next_cursor [String, nil] Pass as `cursor` to get the results after this page. `null` once the run has end
          #
          #   @param total [Integer] Available rows across all pages, including unresolved positions.
          #
          #   @param coverage_warning [String] Present when a completed list is empty or more than half of requested detail cel
          #
          #   @param entity [String] The subject of one list row. Pass the entity from preview to keep the same group
          #
          #   @param schema [Hash{Symbol=>Object}] Stored schema when include_schema=true.
          #
          #   @param type [Symbol, :list]

          class Item < ContextDev::Internal::Type::BaseModel
            # @!attribute data
            #   An object matching the supplied or inferred schema, or Markdown for unstructured
            #   results.
            #
            #   @return [String, Hash{Symbol=>Object}, nil]
            required :data,
                     union: -> { ContextDev::Models::AgentRetrieveResponse::Output::List::Item::Data },
                     nil?: true

            # @!attribute sources
            #   URLs this result came from: the pages it was read on, or the website and
            #   profiles of the company or person it describes.
            #
            #   @return [Array<String>]
            required :sources, ContextDev::Internal::Type::ArrayOf[String]

            # @!attribute coverage_warning
            #   Warns about missing details for a named subject or limited coverage in a
            #   follow-up, including sampled or shortened rows.
            #
            #   @return [String, nil]
            optional :coverage_warning, String

            # @!attribute input_index
            #   Zero-based position in inputs, or in the previous run’s results for an
            #   enrichment.
            #
            #   @return [Integer, nil]
            optional :input_index, Integer

            # @!attribute reason
            #   Why a subject or enrichment returned null. Unverified results lack sufficient
            #   evidence. Research failures can be retried.
            #
            #   @return [Symbol, ContextDev::Models::AgentRetrieveResponse::Output::List::Item::Reason, nil]
            optional :reason, enum: -> { ContextDev::Models::AgentRetrieveResponse::Output::List::Item::Reason }

            # @!method initialize(data:, sources:, coverage_warning: nil, input_index: nil, reason: nil)
            #   Some parameter documentations has been truncated, see
            #   {ContextDev::Models::AgentRetrieveResponse::Output::List::Item} for more
            #   details.
            #
            #   @param data [String, Hash{Symbol=>Object}, nil] An object matching the supplied or inferred schema, or Markdown for unstructured
            #
            #   @param sources [Array<String>] URLs this result came from: the pages it was read on, or the website and profile
            #
            #   @param coverage_warning [String] Warns about missing details for a named subject or limited coverage in a follow-
            #
            #   @param input_index [Integer] Zero-based position in inputs, or in the previous run’s results for an enrichmen
            #
            #   @param reason [Symbol, ContextDev::Models::AgentRetrieveResponse::Output::List::Item::Reason] Why a subject or enrichment returned null. Unverified results lack sufficient ev

            # An object matching the supplied or inferred schema, or Markdown for unstructured
            # results.
            #
            # @see ContextDev::Models::AgentRetrieveResponse::Output::List::Item#data
            module Data
              extend ContextDev::Internal::Type::Union

              variant String

              variant -> { ContextDev::Models::AgentRetrieveResponse::Output::List::Item::Data::UnionMember1Map }

              # @!method self.variants
              #   @return [Array(String, Hash{Symbol=>Object})]

              # @type [ContextDev::Internal::Type::Converter]
              UnionMember1Map = ContextDev::Internal::Type::HashOf[ContextDev::Internal::Type::Unknown]
            end

            # Why a subject or enrichment returned null. Unverified results lack sufficient
            # evidence. Research failures can be retried.
            #
            # @see ContextDev::Models::AgentRetrieveResponse::Output::List::Item#reason
            module Reason
              extend ContextDev::Internal::Type::Enum

              UNVERIFIED = :unverified
              RESEARCH_FAILED = :research_failed

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end
        end

        # @!method self.variants
        #   @return [Array(ContextDev::Models::AgentRetrieveResponse::Output::Auto, ContextDev::Models::AgentRetrieveResponse::Output::Answer, ContextDev::Models::AgentRetrieveResponse::Output::List)]
      end

      # @see ContextDev::Models::AgentRetrieveResponse#progress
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
      # @see ContextDev::Models::AgentRetrieveResponse#status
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

      # @see ContextDev::Models::AgentRetrieveResponse#usage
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

      # @see ContextDev::Models::AgentRetrieveResponse#follow_up
      class FollowUp < ContextDev::Internal::Type::BaseModel
        # @!attribute action
        #
        #   @return [Symbol, ContextDev::Models::AgentRetrieveResponse::FollowUp::Action]
        required :action, enum: -> { ContextDev::Models::AgentRetrieveResponse::FollowUp::Action }

        # @!attribute run_id
        #
        #   @return [String]
        required :run_id, String

        # @!method initialize(action:, run_id:)
        #   @param action [Symbol, ContextDev::Models::AgentRetrieveResponse::FollowUp::Action]
        #   @param run_id [String]

        # @see ContextDev::Models::AgentRetrieveResponse::FollowUp#action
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
      # @see ContextDev::Models::AgentRetrieveResponse#incomplete_reason
      module IncompleteReason
        extend ContextDev::Internal::Type::Enum

        CREDIT_LIMIT = :credit_limit
        INSUFFICIENT_RESULTS = :insufficient_results

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      module Input
        extend ContextDev::Internal::Type::Union

        variant String

        variant -> { ContextDev::Models::AgentRetrieveResponse::Input::UnionMember1Map }

        module UnionMember1
          extend ContextDev::Internal::Type::Union

          variant String

          variant Float

          variant ContextDev::Internal::Type::Boolean

          # @!method self.variants
          #   @return [Array(String, Float, Boolean)]
        end

        # @!method self.variants
        #   @return [Array(String, Hash{Symbol=>String, Float, Boolean, nil})]

        # @type [ContextDev::Internal::Type::Converter]
        UnionMember1Map =
          ContextDev::Internal::Type::HashOf[union: -> { ContextDev::Models::AgentRetrieveResponse::Input::UnionMember1 }, nil?: true]
      end

      # @see ContextDev::Models::AgentRetrieveResponse#key_metadata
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
        #   {ContextDev::Models::AgentRetrieveResponse::KeyMetadata} for more details.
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
