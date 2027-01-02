# frozen_string_literal: true

module ContextDev
  module Models
    module AgentEvent
      extend ContextDev::Internal::Type::Union

      variant -> { ContextDev::AgentEvent::UnionMember0 }

      variant -> { ContextDev::AgentEvent::UnionMember1 }

      variant -> { ContextDev::AgentEvent::UnionMember2 }

      variant -> { ContextDev::AgentEvent::UnionMember3 }

      variant -> { ContextDev::AgentEvent::UnionMember4 }

      variant -> { ContextDev::AgentEvent::UnionMember5 }

      variant -> { ContextDev::AgentEvent::UnionMember6 }

      variant -> { ContextDev::AgentEvent::UnionMember7 }

      variant -> { ContextDev::AgentEvent::UnionMember8 }

      variant -> { ContextDev::AgentEvent::UnionMember9 }

      class UnionMember0 < ContextDev::Internal::Type::BaseModel
        # @!attribute id
        #
        #   @return [String]
        required :id, String

        # @!attribute created_at
        #
        #   @return [Time]
        required :created_at, Time

        # @!attribute type
        #
        #   @return [Symbol, ContextDev::Models::AgentEvent::UnionMember0::Type]
        required :type, enum: -> { ContextDev::AgentEvent::UnionMember0::Type }

        # @!method initialize(id:, created_at:, type:)
        #   @param id [String]
        #   @param created_at [Time]
        #   @param type [Symbol, ContextDev::Models::AgentEvent::UnionMember0::Type]

        # @see ContextDev::Models::AgentEvent::UnionMember0#type
        module Type
          extend ContextDev::Internal::Type::Enum

          RUN_QUEUED = :"run.queued"

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end

      class UnionMember1 < ContextDev::Internal::Type::BaseModel
        # @!attribute id
        #
        #   @return [String]
        required :id, String

        # @!attribute created_at
        #
        #   @return [Time]
        required :created_at, Time

        # @!attribute type
        #
        #   @return [Symbol, ContextDev::Models::AgentEvent::UnionMember1::Type]
        required :type, enum: -> { ContextDev::AgentEvent::UnionMember1::Type }

        # @!method initialize(id:, created_at:, type:)
        #   @param id [String]
        #   @param created_at [Time]
        #   @param type [Symbol, ContextDev::Models::AgentEvent::UnionMember1::Type]

        # @see ContextDev::Models::AgentEvent::UnionMember1#type
        module Type
          extend ContextDev::Internal::Type::Enum

          RUN_STARTED = :"run.started"

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end

      class UnionMember2 < ContextDev::Internal::Type::BaseModel
        # @!attribute id
        #
        #   @return [String]
        required :id, String

        # @!attribute created_at
        #
        #   @return [Time]
        required :created_at, Time

        # @!attribute type
        #
        #   @return [Symbol, ContextDev::Models::AgentEvent::UnionMember2::Type]
        required :type, enum: -> { ContextDev::AgentEvent::UnionMember2::Type }

        # @!method initialize(id:, created_at:, type:)
        #   @param id [String]
        #   @param created_at [Time]
        #   @param type [Symbol, ContextDev::Models::AgentEvent::UnionMember2::Type]

        # @see ContextDev::Models::AgentEvent::UnionMember2#type
        module Type
          extend ContextDev::Internal::Type::Enum

          RUN_CANCELLING = :"run.cancelling"

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end

      class UnionMember3 < ContextDev::Internal::Type::BaseModel
        # @!attribute id
        #
        #   @return [String]
        required :id, String

        # @!attribute created_at
        #
        #   @return [Time]
        required :created_at, Time

        # @!attribute scope
        #
        #   @return [Symbol, ContextDev::Models::AgentEvent::UnionMember3::Scope]
        required :scope, enum: -> { ContextDev::AgentEvent::UnionMember3::Scope }

        # @!attribute type
        #
        #   @return [Symbol, ContextDev::Models::AgentEvent::UnionMember3::Type]
        required :type, enum: -> { ContextDev::AgentEvent::UnionMember3::Type }

        # @!method initialize(id:, created_at:, scope:, type:)
        #   @param id [String]
        #   @param created_at [Time]
        #   @param scope [Symbol, ContextDev::Models::AgentEvent::UnionMember3::Scope]
        #   @param type [Symbol, ContextDev::Models::AgentEvent::UnionMember3::Type]

        # @see ContextDev::Models::AgentEvent::UnionMember3#scope
        module Scope
          extend ContextDev::Internal::Type::Enum

          WEB = :web
          COMPANIES = :companies
          PEOPLE = :people

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see ContextDev::Models::AgentEvent::UnionMember3#type
        module Type
          extend ContextDev::Internal::Type::Enum

          SEARCH_STARTED = :"search.started"

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end

      class UnionMember4 < ContextDev::Internal::Type::BaseModel
        # @!attribute id
        #
        #   @return [String]
        required :id, String

        # @!attribute candidates
        #
        #   @return [Integer]
        required :candidates, Integer

        # @!attribute created_at
        #
        #   @return [Time]
        required :created_at, Time

        # @!attribute scope
        #
        #   @return [Symbol, ContextDev::Models::AgentEvent::UnionMember4::Scope]
        required :scope, enum: -> { ContextDev::AgentEvent::UnionMember4::Scope }

        # @!attribute type
        #
        #   @return [Symbol, ContextDev::Models::AgentEvent::UnionMember4::Type]
        required :type, enum: -> { ContextDev::AgentEvent::UnionMember4::Type }

        # @!method initialize(id:, candidates:, created_at:, scope:, type:)
        #   @param id [String]
        #   @param candidates [Integer]
        #   @param created_at [Time]
        #   @param scope [Symbol, ContextDev::Models::AgentEvent::UnionMember4::Scope]
        #   @param type [Symbol, ContextDev::Models::AgentEvent::UnionMember4::Type]

        # @see ContextDev::Models::AgentEvent::UnionMember4#scope
        module Scope
          extend ContextDev::Internal::Type::Enum

          WEB = :web
          COMPANIES = :companies
          PEOPLE = :people

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see ContextDev::Models::AgentEvent::UnionMember4#type
        module Type
          extend ContextDev::Internal::Type::Enum

          SEARCH_COMPLETED = :"search.completed"

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end

      class UnionMember5 < ContextDev::Internal::Type::BaseModel
        # @!attribute id
        #
        #   @return [String]
        required :id, String

        # @!attribute created_at
        #
        #   @return [Time]
        required :created_at, Time

        # @!attribute domain
        #
        #   @return [String]
        required :domain, String

        # @!attribute type
        #
        #   @return [Symbol, ContextDev::Models::AgentEvent::UnionMember5::Type]
        required :type, enum: -> { ContextDev::AgentEvent::UnionMember5::Type }

        # @!method initialize(id:, created_at:, domain:, type:)
        #   @param id [String]
        #   @param created_at [Time]
        #   @param domain [String]
        #   @param type [Symbol, ContextDev::Models::AgentEvent::UnionMember5::Type]

        # @see ContextDev::Models::AgentEvent::UnionMember5#type
        module Type
          extend ContextDev::Internal::Type::Enum

          SOURCE_READ = :"source.read"

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end

      class UnionMember6 < ContextDev::Internal::Type::BaseModel
        # @!attribute id
        #
        #   @return [String]
        required :id, String

        # @!attribute created_at
        #
        #   @return [Time]
        required :created_at, Time

        # @!attribute type
        #
        #   @return [Symbol, ContextDev::Models::AgentEvent::UnionMember6::Type]
        required :type, enum: -> { ContextDev::AgentEvent::UnionMember6::Type }

        # @!method initialize(id:, created_at:, type:)
        #   @param id [String]
        #   @param created_at [Time]
        #   @param type [Symbol, ContextDev::Models::AgentEvent::UnionMember6::Type]

        # @see ContextDev::Models::AgentEvent::UnionMember6#type
        module Type
          extend ContextDev::Internal::Type::Enum

          RESEARCH_STARTED = :"research.started"

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end

      class UnionMember7 < ContextDev::Internal::Type::BaseModel
        # @!attribute id
        #
        #   @return [String]
        required :id, String

        # @!attribute count
        #
        #   @return [Integer]
        required :count, Integer

        # @!attribute created_at
        #
        #   @return [Time]
        required :created_at, Time

        # @!attribute type
        #
        #   @return [Symbol, ContextDev::Models::AgentEvent::UnionMember7::Type]
        required :type, enum: -> { ContextDev::AgentEvent::UnionMember7::Type }

        # @!method initialize(id:, count:, created_at:, type:)
        #   @param id [String]
        #   @param count [Integer]
        #   @param created_at [Time]
        #   @param type [Symbol, ContextDev::Models::AgentEvent::UnionMember7::Type]

        # @see ContextDev::Models::AgentEvent::UnionMember7#type
        module Type
          extend ContextDev::Internal::Type::Enum

          RESULTS_CHECKING = :"results.checking"

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end

      class UnionMember8 < ContextDev::Internal::Type::BaseModel
        # @!attribute id
        #
        #   @return [String]
        required :id, String

        # @!attribute added
        #
        #   @return [Integer]
        required :added, Integer

        # @!attribute created_at
        #
        #   @return [Time]
        required :created_at, Time

        # @!attribute credits_used
        #
        #   @return [Integer]
        required :credits_used, Integer

        # @!attribute duplicates
        #
        #   @return [Integer]
        required :duplicates, Integer

        # @!attribute result_count
        #
        #   @return [Integer]
        required :result_count, Integer

        # @!attribute type
        #
        #   @return [Symbol, ContextDev::Models::AgentEvent::UnionMember8::Type]
        required :type, enum: -> { ContextDev::AgentEvent::UnionMember8::Type }

        # @!method initialize(id:, added:, created_at:, credits_used:, duplicates:, result_count:, type:)
        #   @param id [String]
        #   @param added [Integer]
        #   @param created_at [Time]
        #   @param credits_used [Integer]
        #   @param duplicates [Integer]
        #   @param result_count [Integer]
        #   @param type [Symbol, ContextDev::Models::AgentEvent::UnionMember8::Type]

        # @see ContextDev::Models::AgentEvent::UnionMember8#type
        module Type
          extend ContextDev::Internal::Type::Enum

          RESULTS_UPDATED = :"results.updated"

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end

      class UnionMember9 < ContextDev::Internal::Type::BaseModel
        # @!attribute id
        #
        #   @return [String]
        required :id, String

        # @!attribute created_at
        #
        #   @return [Time]
        required :created_at, Time

        # @!attribute credits_used
        #
        #   @return [Integer]
        required :credits_used, Integer

        # @!attribute result_count
        #
        #   @return [Integer]
        required :result_count, Integer

        # @!attribute status
        #
        #   @return [Symbol, ContextDev::Models::AgentEvent::UnionMember9::Status]
        required :status, enum: -> { ContextDev::AgentEvent::UnionMember9::Status }

        # @!attribute type
        #
        #   @return [Symbol, ContextDev::Models::AgentEvent::UnionMember9::Type]
        required :type, enum: -> { ContextDev::AgentEvent::UnionMember9::Type }

        # @!attribute incomplete_reason
        #
        #   @return [Symbol, ContextDev::Models::AgentEvent::UnionMember9::IncompleteReason, nil]
        optional :incomplete_reason, enum: -> { ContextDev::AgentEvent::UnionMember9::IncompleteReason }

        # @!method initialize(id:, created_at:, credits_used:, result_count:, status:, type:, incomplete_reason: nil)
        #   @param id [String]
        #   @param created_at [Time]
        #   @param credits_used [Integer]
        #   @param result_count [Integer]
        #   @param status [Symbol, ContextDev::Models::AgentEvent::UnionMember9::Status]
        #   @param type [Symbol, ContextDev::Models::AgentEvent::UnionMember9::Type]
        #   @param incomplete_reason [Symbol, ContextDev::Models::AgentEvent::UnionMember9::IncompleteReason]

        # @see ContextDev::Models::AgentEvent::UnionMember9#status
        module Status
          extend ContextDev::Internal::Type::Enum

          COMPLETED = :completed
          INCOMPLETE = :incomplete
          CANCELLED = :cancelled
          FAILED = :failed

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see ContextDev::Models::AgentEvent::UnionMember9#type
        module Type
          extend ContextDev::Internal::Type::Enum

          RUN_FINISHED = :"run.finished"

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see ContextDev::Models::AgentEvent::UnionMember9#incomplete_reason
        module IncompleteReason
          extend ContextDev::Internal::Type::Enum

          CREDIT_LIMIT = :credit_limit
          INSUFFICIENT_RESULTS = :insufficient_results

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end

      # @!method self.variants
      #   @return [Array(ContextDev::Models::AgentEvent::UnionMember0, ContextDev::Models::AgentEvent::UnionMember1, ContextDev::Models::AgentEvent::UnionMember2, ContextDev::Models::AgentEvent::UnionMember3, ContextDev::Models::AgentEvent::UnionMember4, ContextDev::Models::AgentEvent::UnionMember5, ContextDev::Models::AgentEvent::UnionMember6, ContextDev::Models::AgentEvent::UnionMember7, ContextDev::Models::AgentEvent::UnionMember8, ContextDev::Models::AgentEvent::UnionMember9)]
    end
  end
end
