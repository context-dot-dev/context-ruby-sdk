# frozen_string_literal: true

module ContextDev
  module Models
    # @see ContextDev::Resources::Agent#preview
    class AgentPreviewParams < ContextDev::Internal::Type::BaseModel
      extend ContextDev::Internal::Type::RequestParameters::Converter
      include ContextDev::Internal::Type::RequestParameters

      # @!attribute task
      #   What to find or answer, in plain language, up to 10,000 characters.
      #
      #   @return [String]
      required :task, String

      # @!attribute effort
      #   How much work goes into each result. Choose `fast` for speed and lower cost or
      #   `max` for deeper research.
      #
      #   @return [Symbol, ContextDev::Models::AgentPreviewParams::Effort, nil]
      optional :effort, enum: -> { ContextDev::AgentPreviewParams::Effort }

      # @!attribute follow_up
      #   Continue a finished run in this workspace. Ask a question, find more matches or
      #   enrich each prior result.
      #
      #   @return [ContextDev::Models::AgentPreviewParams::FollowUp, nil]
      optional :follow_up, -> { ContextDev::AgentPreviewParams::FollowUp }

      # @!attribute inputs
      #   Research each supplied name, URL or flat object independently, in order. Provide
      #   up to 100 subjects, 4 KiB each and 64 KiB total. Omit output.count.
      #
      #   @return [Array<String, Hash{Symbol=>String, Float, Boolean, nil}>, nil]
      optional :inputs, -> { ContextDev::Internal::Type::ArrayOf[union: ContextDev::AgentPreviewParams::Input] }

      # @!attribute max_credits
      #   Maximum credits for the run. Each verified result costs at least one credit. If
      #   this cap stops the run before it finishes, its status is `incomplete`.
      #
      #   @return [Integer, nil]
      optional :max_credits, Integer

      # @!attribute output
      #   Choose an answer or list and define the fields of each result. Omit to infer
      #   from the task. A count or entity implies a list.
      #
      #   @return [ContextDev::Models::AgentPreviewParams::Output, nil]
      optional :output, -> { ContextDev::AgentPreviewParams::Output }

      # @!method initialize(task:, effort: nil, follow_up: nil, inputs: nil, max_credits: nil, output: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {ContextDev::Models::AgentPreviewParams} for more details.
      #
      #   @param task [String] What to find or answer, in plain language, up to 10,000 characters.
      #
      #   @param effort [Symbol, ContextDev::Models::AgentPreviewParams::Effort] How much work goes into each result. Choose `fast` for speed and lower cost or `
      #
      #   @param follow_up [ContextDev::Models::AgentPreviewParams::FollowUp] Continue a finished run in this workspace. Ask a question, find more matches or
      #
      #   @param inputs [Array<String, Hash{Symbol=>String, Float, Boolean, nil}>] Research each supplied name, URL or flat object independently, in order. Provide
      #
      #   @param max_credits [Integer] Maximum credits for the run. Each verified result costs at least one credit. If
      #
      #   @param output [ContextDev::Models::AgentPreviewParams::Output] Choose an answer or list and define the fields of each result. Omit to infer fro
      #
      #   @param request_options [ContextDev::RequestOptions, Hash{Symbol=>Object}]

      # How much work goes into each result. Choose `fast` for speed and lower cost or
      # `max` for deeper research.
      module Effort
        extend ContextDev::Internal::Type::Enum

        FAST = :fast
        ULTRA = :ultra
        MAX = :max

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      class FollowUp < ContextDev::Internal::Type::BaseModel
        # @!attribute run_id
        #   Finished run in this organization with verified results. Each follow-up starts a
        #   new run with an independent spending limit.
        #
        #   @return [String]
        required :run_id, String

        # @!attribute action
        #   Inferred by default. Ask one question, expand a discovery list with additional
        #   matches, or enrich every previous row. Enriching more than 50 rows requires
        #   max_credits.
        #
        #   @return [Symbol, ContextDev::Models::AgentPreviewParams::FollowUp::Action, nil]
        optional :action, enum: -> { ContextDev::AgentPreviewParams::FollowUp::Action }

        # @!method initialize(run_id:, action: nil)
        #   Some parameter documentations has been truncated, see
        #   {ContextDev::Models::AgentPreviewParams::FollowUp} for more details.
        #
        #   Continue a finished run in this workspace. Ask a question, find more matches or
        #   enrich each prior result.
        #
        #   @param run_id [String] Finished run in this organization with verified results. Each follow-up starts a
        #
        #   @param action [Symbol, ContextDev::Models::AgentPreviewParams::FollowUp::Action] Inferred by default. Ask one question, expand a discovery list with additional m

        # Inferred by default. Ask one question, expand a discovery list with additional
        # matches, or enrich every previous row. Enriching more than 50 rows requires
        # max_credits.
        #
        # @see ContextDev::Models::AgentPreviewParams::FollowUp#action
        module Action
          extend ContextDev::Internal::Type::Enum

          ANSWER = :answer
          EXPAND = :expand
          ENRICH = :enrich

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end

      module Input
        extend ContextDev::Internal::Type::Union

        variant String

        variant -> { ContextDev::Models::AgentPreviewParams::Input::UnionMember1Map }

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
          ContextDev::Internal::Type::HashOf[union: -> {
            ContextDev::AgentPreviewParams::Input::UnionMember1
          },
                                             nil?: true]
      end

      class Output < ContextDev::Internal::Type::BaseModel
        # @!attribute count
        #   Number of distinct matches to discover. A short run returns incomplete. Without
        #   a requested count, complete lists use an estimated limit (1000 if unknown) and
        #   other lists default to 10. These limits are ceilings, not targets.
        #
        #   @return [Integer, nil]
        optional :count, Integer

        # @!attribute entity
        #   The subject of one list row. Pass the entity from preview to keep the same
        #   grouping. Use company for one row per organization.
        #
        #   @return [String, nil]
        optional :entity, String

        # @!attribute schema
        #   JSON Schema for one result’s `data`. Use a top-level object even for lists.
        #   Explicit answer and list runs without a schema return Markdown.
        #
        #   @return [Hash{Symbol=>Object}, nil]
        optional :schema, ContextDev::Internal::Type::HashOf[ContextDev::Internal::Type::Unknown]

        # @!attribute type
        #   Defaults to `auto`, which infers the output and fields from the task. Set
        #   `answer` for one response or `list` for separate records.
        #
        #   @return [Symbol, ContextDev::Models::AgentPreviewParams::Output::Type, nil]
        optional :type, enum: -> { ContextDev::AgentPreviewParams::Output::Type }

        # @!method initialize(count: nil, entity: nil, schema: nil, type: nil)
        #   Some parameter documentations has been truncated, see
        #   {ContextDev::Models::AgentPreviewParams::Output} for more details.
        #
        #   Choose an answer or list and define the fields of each result. Omit to infer
        #   from the task. A count or entity implies a list.
        #
        #   @param count [Integer] Number of distinct matches to discover. A short run returns incomplete. Without
        #
        #   @param entity [String] The subject of one list row. Pass the entity from preview to keep the same group
        #
        #   @param schema [Hash{Symbol=>Object}] JSON Schema for one result’s `data`. Use a top-level object even for lists. Expl
        #
        #   @param type [Symbol, ContextDev::Models::AgentPreviewParams::Output::Type] Defaults to `auto`, which infers the output and fields from the task. Set `answe

        # Defaults to `auto`, which infers the output and fields from the task. Set
        # `answer` for one response or `list` for separate records.
        #
        # @see ContextDev::Models::AgentPreviewParams::Output#type
        module Type
          extend ContextDev::Internal::Type::Enum

          AUTO = :auto
          ANSWER = :answer
          LIST = :list

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end
  end
end
