# frozen_string_literal: true

module ContextDev
  module Models
    # @see ContextDev::Resources::Agent#preview
    class AgentPreviewResponse < ContextDev::Internal::Type::BaseModel
      # @!attribute credit_ceiling
      #   Maximum credits for the proposed output, effort and result limit, capped by
      #   `max_credits` if set. Actual usage can be lower.
      #
      #   @return [Integer]
      required :credit_ceiling, Integer

      # @!attribute output
      #
      #   @return [ContextDev::Models::AgentPreviewResponse::Output]
      required :output, -> { ContextDev::Models::AgentPreviewResponse::Output }

      # @!attribute planned_results
      #
      #   @return [Integer]
      required :planned_results, Integer

      # @!attribute request_id
      #   Unique ID of this request, also in `X-Request-Id`. Include it when contacting
      #   support.
      #
      #   @return [String]
      required :request_id, String

      # @!attribute follow_up
      #
      #   @return [ContextDev::Models::AgentPreviewResponse::FollowUp, nil]
      optional :follow_up, -> { ContextDev::Models::AgentPreviewResponse::FollowUp }

      # @!attribute key_metadata
      #   Credits this request used and your remaining balance.
      #
      #   @return [ContextDev::Models::AgentPreviewResponse::KeyMetadata, nil]
      optional :key_metadata, -> { ContextDev::Models::AgentPreviewResponse::KeyMetadata }

      # @!method initialize(credit_ceiling:, output:, planned_results:, request_id:, follow_up: nil, key_metadata: nil)
      #   Some parameter documentations has been truncated, see
      #   {ContextDev::Models::AgentPreviewResponse} for more details.
      #
      #   @param credit_ceiling [Integer] Maximum credits for the proposed output, effort and result limit, capped by `max
      #
      #   @param output [ContextDev::Models::AgentPreviewResponse::Output]
      #
      #   @param planned_results [Integer]
      #
      #   @param request_id [String] Unique ID of this request, also in `X-Request-Id`. Include it when contacting su
      #
      #   @param follow_up [ContextDev::Models::AgentPreviewResponse::FollowUp]
      #
      #   @param key_metadata [ContextDev::Models::AgentPreviewResponse::KeyMetadata] Credits this request used and your remaining balance.

      # @see ContextDev::Models::AgentPreviewResponse#output
      class Output < ContextDev::Internal::Type::BaseModel
        # @!attribute count
        #
        #   @return [Integer, nil]
        required :count, Integer, nil?: true

        # @!attribute entity
        #
        #   @return [String, nil]
        required :entity, String, nil?: true

        # @!attribute fields
        #
        #   @return [Array<ContextDev::Models::AgentPreviewResponse::Output::Field>]
        required :fields,
                 -> { ContextDev::Internal::Type::ArrayOf[ContextDev::Models::AgentPreviewResponse::Output::Field] }

        # @!attribute type
        #
        #   @return [Symbol, ContextDev::Models::AgentPreviewResponse::Output::Type]
        required :type, enum: -> { ContextDev::Models::AgentPreviewResponse::Output::Type }

        # @!attribute schema
        #   JSON Schema for one result, omitted for prose. Inferred schemas include every
        #   field in each result. Unknown values are null where the schema allows it.
        #
        #   @return [Hash{Symbol=>Object}, nil]
        optional :schema, ContextDev::Internal::Type::HashOf[ContextDev::Internal::Type::Unknown]

        # @!method initialize(count:, entity:, fields:, type:, schema: nil)
        #   Some parameter documentations has been truncated, see
        #   {ContextDev::Models::AgentPreviewResponse::Output} for more details.
        #
        #   @param count [Integer, nil]
        #
        #   @param entity [String, nil]
        #
        #   @param fields [Array<ContextDev::Models::AgentPreviewResponse::Output::Field>]
        #
        #   @param type [Symbol, ContextDev::Models::AgentPreviewResponse::Output::Type]
        #
        #   @param schema [Hash{Symbol=>Object}] JSON Schema for one result, omitted for prose. Inferred schemas include every fi

        class Field < ContextDev::Internal::Type::BaseModel
          # @!attribute description
          #
          #   @return [String, nil]
          required :description, String, nil?: true

          # @!attribute name
          #
          #   @return [String]
          required :name, String

          # @!attribute phrase
          #   The matching phrase in the task, if present.
          #
          #   @return [String, nil]
          required :phrase, String, nil?: true

          # @!attribute required
          #
          #   @return [Boolean]
          required :required, ContextDev::Internal::Type::Boolean

          # @!attribute type
          #
          #   @return [String]
          required :type, String

          # @!method initialize(description:, name:, phrase:, required:, type:)
          #   @param description [String, nil]
          #
          #   @param name [String]
          #
          #   @param phrase [String, nil] The matching phrase in the task, if present.
          #
          #   @param required [Boolean]
          #
          #   @param type [String]
        end

        # @see ContextDev::Models::AgentPreviewResponse::Output#type
        module Type
          extend ContextDev::Internal::Type::Enum

          ANSWER = :answer
          LIST = :list

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end

      # @see ContextDev::Models::AgentPreviewResponse#follow_up
      class FollowUp < ContextDev::Internal::Type::BaseModel
        # @!attribute action
        #
        #   @return [Symbol, ContextDev::Models::AgentPreviewResponse::FollowUp::Action]
        required :action, enum: -> { ContextDev::Models::AgentPreviewResponse::FollowUp::Action }

        # @!attribute run_id
        #
        #   @return [String]
        required :run_id, String

        # @!method initialize(action:, run_id:)
        #   @param action [Symbol, ContextDev::Models::AgentPreviewResponse::FollowUp::Action]
        #   @param run_id [String]

        # @see ContextDev::Models::AgentPreviewResponse::FollowUp#action
        module Action
          extend ContextDev::Internal::Type::Enum

          ANSWER = :answer
          EXPAND = :expand
          ENRICH = :enrich

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end

      # @see ContextDev::Models::AgentPreviewResponse#key_metadata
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
        #   {ContextDev::Models::AgentPreviewResponse::KeyMetadata} for more details.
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
