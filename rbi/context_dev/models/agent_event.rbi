# typed: strong

module ContextDev
  module Models
    module AgentEvent
      extend ContextDev::Internal::Type::Union

      Variants =
        T.type_alias do
          T.any(
            ContextDev::AgentEvent::UnionMember0,
            ContextDev::AgentEvent::UnionMember1,
            ContextDev::AgentEvent::UnionMember2,
            ContextDev::AgentEvent::UnionMember3,
            ContextDev::AgentEvent::UnionMember4,
            ContextDev::AgentEvent::UnionMember5,
            ContextDev::AgentEvent::UnionMember6,
            ContextDev::AgentEvent::UnionMember7,
            ContextDev::AgentEvent::UnionMember8,
            ContextDev::AgentEvent::UnionMember9
          )
        end

      class UnionMember0 < ContextDev::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              ContextDev::AgentEvent::UnionMember0,
              ContextDev::Internal::AnyHash
            )
          end

        sig { returns(String) }
        attr_accessor :id

        sig { returns(Time) }
        attr_accessor :created_at

        sig do
          returns(ContextDev::AgentEvent::UnionMember0::Type::TaggedSymbol)
        end
        attr_accessor :type

        sig do
          params(
            id: String,
            created_at: Time,
            type: ContextDev::AgentEvent::UnionMember0::Type::OrSymbol
          ).returns(T.attached_class)
        end
        def self.new(id:, created_at:, type:)
        end

        sig do
          override.returns(
            {
              id: String,
              created_at: Time,
              type: ContextDev::AgentEvent::UnionMember0::Type::TaggedSymbol
            }
          )
        end
        def to_hash
        end

        module Type
          extend ContextDev::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, ContextDev::AgentEvent::UnionMember0::Type)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          RUN_QUEUED =
            T.let(
              :"run.queued",
              ContextDev::AgentEvent::UnionMember0::Type::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[ContextDev::AgentEvent::UnionMember0::Type::TaggedSymbol]
            )
          end
          def self.values
          end
        end
      end

      class UnionMember1 < ContextDev::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              ContextDev::AgentEvent::UnionMember1,
              ContextDev::Internal::AnyHash
            )
          end

        sig { returns(String) }
        attr_accessor :id

        sig { returns(Time) }
        attr_accessor :created_at

        sig do
          returns(ContextDev::AgentEvent::UnionMember1::Type::TaggedSymbol)
        end
        attr_accessor :type

        sig do
          params(
            id: String,
            created_at: Time,
            type: ContextDev::AgentEvent::UnionMember1::Type::OrSymbol
          ).returns(T.attached_class)
        end
        def self.new(id:, created_at:, type:)
        end

        sig do
          override.returns(
            {
              id: String,
              created_at: Time,
              type: ContextDev::AgentEvent::UnionMember1::Type::TaggedSymbol
            }
          )
        end
        def to_hash
        end

        module Type
          extend ContextDev::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, ContextDev::AgentEvent::UnionMember1::Type)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          RUN_STARTED =
            T.let(
              :"run.started",
              ContextDev::AgentEvent::UnionMember1::Type::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[ContextDev::AgentEvent::UnionMember1::Type::TaggedSymbol]
            )
          end
          def self.values
          end
        end
      end

      class UnionMember2 < ContextDev::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              ContextDev::AgentEvent::UnionMember2,
              ContextDev::Internal::AnyHash
            )
          end

        sig { returns(String) }
        attr_accessor :id

        sig { returns(Time) }
        attr_accessor :created_at

        sig do
          returns(ContextDev::AgentEvent::UnionMember2::Type::TaggedSymbol)
        end
        attr_accessor :type

        sig do
          params(
            id: String,
            created_at: Time,
            type: ContextDev::AgentEvent::UnionMember2::Type::OrSymbol
          ).returns(T.attached_class)
        end
        def self.new(id:, created_at:, type:)
        end

        sig do
          override.returns(
            {
              id: String,
              created_at: Time,
              type: ContextDev::AgentEvent::UnionMember2::Type::TaggedSymbol
            }
          )
        end
        def to_hash
        end

        module Type
          extend ContextDev::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, ContextDev::AgentEvent::UnionMember2::Type)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          RUN_CANCELLING =
            T.let(
              :"run.cancelling",
              ContextDev::AgentEvent::UnionMember2::Type::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[ContextDev::AgentEvent::UnionMember2::Type::TaggedSymbol]
            )
          end
          def self.values
          end
        end
      end

      class UnionMember3 < ContextDev::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              ContextDev::AgentEvent::UnionMember3,
              ContextDev::Internal::AnyHash
            )
          end

        sig { returns(String) }
        attr_accessor :id

        sig { returns(Time) }
        attr_accessor :created_at

        sig do
          returns(ContextDev::AgentEvent::UnionMember3::Scope::TaggedSymbol)
        end
        attr_accessor :scope

        sig do
          returns(ContextDev::AgentEvent::UnionMember3::Type::TaggedSymbol)
        end
        attr_accessor :type

        sig do
          params(
            id: String,
            created_at: Time,
            scope: ContextDev::AgentEvent::UnionMember3::Scope::OrSymbol,
            type: ContextDev::AgentEvent::UnionMember3::Type::OrSymbol
          ).returns(T.attached_class)
        end
        def self.new(id:, created_at:, scope:, type:)
        end

        sig do
          override.returns(
            {
              id: String,
              created_at: Time,
              scope: ContextDev::AgentEvent::UnionMember3::Scope::TaggedSymbol,
              type: ContextDev::AgentEvent::UnionMember3::Type::TaggedSymbol
            }
          )
        end
        def to_hash
        end

        module Scope
          extend ContextDev::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, ContextDev::AgentEvent::UnionMember3::Scope)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          WEB =
            T.let(
              :web,
              ContextDev::AgentEvent::UnionMember3::Scope::TaggedSymbol
            )
          COMPANIES =
            T.let(
              :companies,
              ContextDev::AgentEvent::UnionMember3::Scope::TaggedSymbol
            )
          PEOPLE =
            T.let(
              :people,
              ContextDev::AgentEvent::UnionMember3::Scope::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                ContextDev::AgentEvent::UnionMember3::Scope::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        module Type
          extend ContextDev::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, ContextDev::AgentEvent::UnionMember3::Type)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          SEARCH_STARTED =
            T.let(
              :"search.started",
              ContextDev::AgentEvent::UnionMember3::Type::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[ContextDev::AgentEvent::UnionMember3::Type::TaggedSymbol]
            )
          end
          def self.values
          end
        end
      end

      class UnionMember4 < ContextDev::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              ContextDev::AgentEvent::UnionMember4,
              ContextDev::Internal::AnyHash
            )
          end

        sig { returns(String) }
        attr_accessor :id

        sig { returns(Integer) }
        attr_accessor :candidates

        sig { returns(Time) }
        attr_accessor :created_at

        sig do
          returns(ContextDev::AgentEvent::UnionMember4::Scope::TaggedSymbol)
        end
        attr_accessor :scope

        sig do
          returns(ContextDev::AgentEvent::UnionMember4::Type::TaggedSymbol)
        end
        attr_accessor :type

        sig do
          params(
            id: String,
            candidates: Integer,
            created_at: Time,
            scope: ContextDev::AgentEvent::UnionMember4::Scope::OrSymbol,
            type: ContextDev::AgentEvent::UnionMember4::Type::OrSymbol
          ).returns(T.attached_class)
        end
        def self.new(id:, candidates:, created_at:, scope:, type:)
        end

        sig do
          override.returns(
            {
              id: String,
              candidates: Integer,
              created_at: Time,
              scope: ContextDev::AgentEvent::UnionMember4::Scope::TaggedSymbol,
              type: ContextDev::AgentEvent::UnionMember4::Type::TaggedSymbol
            }
          )
        end
        def to_hash
        end

        module Scope
          extend ContextDev::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, ContextDev::AgentEvent::UnionMember4::Scope)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          WEB =
            T.let(
              :web,
              ContextDev::AgentEvent::UnionMember4::Scope::TaggedSymbol
            )
          COMPANIES =
            T.let(
              :companies,
              ContextDev::AgentEvent::UnionMember4::Scope::TaggedSymbol
            )
          PEOPLE =
            T.let(
              :people,
              ContextDev::AgentEvent::UnionMember4::Scope::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                ContextDev::AgentEvent::UnionMember4::Scope::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        module Type
          extend ContextDev::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, ContextDev::AgentEvent::UnionMember4::Type)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          SEARCH_COMPLETED =
            T.let(
              :"search.completed",
              ContextDev::AgentEvent::UnionMember4::Type::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[ContextDev::AgentEvent::UnionMember4::Type::TaggedSymbol]
            )
          end
          def self.values
          end
        end
      end

      class UnionMember5 < ContextDev::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              ContextDev::AgentEvent::UnionMember5,
              ContextDev::Internal::AnyHash
            )
          end

        sig { returns(String) }
        attr_accessor :id

        sig { returns(Time) }
        attr_accessor :created_at

        sig { returns(String) }
        attr_accessor :domain

        sig do
          returns(ContextDev::AgentEvent::UnionMember5::Type::TaggedSymbol)
        end
        attr_accessor :type

        sig do
          params(
            id: String,
            created_at: Time,
            domain: String,
            type: ContextDev::AgentEvent::UnionMember5::Type::OrSymbol
          ).returns(T.attached_class)
        end
        def self.new(id:, created_at:, domain:, type:)
        end

        sig do
          override.returns(
            {
              id: String,
              created_at: Time,
              domain: String,
              type: ContextDev::AgentEvent::UnionMember5::Type::TaggedSymbol
            }
          )
        end
        def to_hash
        end

        module Type
          extend ContextDev::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, ContextDev::AgentEvent::UnionMember5::Type)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          SOURCE_READ =
            T.let(
              :"source.read",
              ContextDev::AgentEvent::UnionMember5::Type::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[ContextDev::AgentEvent::UnionMember5::Type::TaggedSymbol]
            )
          end
          def self.values
          end
        end
      end

      class UnionMember6 < ContextDev::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              ContextDev::AgentEvent::UnionMember6,
              ContextDev::Internal::AnyHash
            )
          end

        sig { returns(String) }
        attr_accessor :id

        sig { returns(Time) }
        attr_accessor :created_at

        sig do
          returns(ContextDev::AgentEvent::UnionMember6::Type::TaggedSymbol)
        end
        attr_accessor :type

        sig do
          params(
            id: String,
            created_at: Time,
            type: ContextDev::AgentEvent::UnionMember6::Type::OrSymbol
          ).returns(T.attached_class)
        end
        def self.new(id:, created_at:, type:)
        end

        sig do
          override.returns(
            {
              id: String,
              created_at: Time,
              type: ContextDev::AgentEvent::UnionMember6::Type::TaggedSymbol
            }
          )
        end
        def to_hash
        end

        module Type
          extend ContextDev::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, ContextDev::AgentEvent::UnionMember6::Type)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          RESEARCH_STARTED =
            T.let(
              :"research.started",
              ContextDev::AgentEvent::UnionMember6::Type::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[ContextDev::AgentEvent::UnionMember6::Type::TaggedSymbol]
            )
          end
          def self.values
          end
        end
      end

      class UnionMember7 < ContextDev::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              ContextDev::AgentEvent::UnionMember7,
              ContextDev::Internal::AnyHash
            )
          end

        sig { returns(String) }
        attr_accessor :id

        sig { returns(Integer) }
        attr_accessor :count

        sig { returns(Time) }
        attr_accessor :created_at

        sig do
          returns(ContextDev::AgentEvent::UnionMember7::Type::TaggedSymbol)
        end
        attr_accessor :type

        sig do
          params(
            id: String,
            count: Integer,
            created_at: Time,
            type: ContextDev::AgentEvent::UnionMember7::Type::OrSymbol
          ).returns(T.attached_class)
        end
        def self.new(id:, count:, created_at:, type:)
        end

        sig do
          override.returns(
            {
              id: String,
              count: Integer,
              created_at: Time,
              type: ContextDev::AgentEvent::UnionMember7::Type::TaggedSymbol
            }
          )
        end
        def to_hash
        end

        module Type
          extend ContextDev::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, ContextDev::AgentEvent::UnionMember7::Type)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          RESULTS_CHECKING =
            T.let(
              :"results.checking",
              ContextDev::AgentEvent::UnionMember7::Type::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[ContextDev::AgentEvent::UnionMember7::Type::TaggedSymbol]
            )
          end
          def self.values
          end
        end
      end

      class UnionMember8 < ContextDev::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              ContextDev::AgentEvent::UnionMember8,
              ContextDev::Internal::AnyHash
            )
          end

        sig { returns(String) }
        attr_accessor :id

        sig { returns(Integer) }
        attr_accessor :added

        sig { returns(Time) }
        attr_accessor :created_at

        sig { returns(Integer) }
        attr_accessor :credits_used

        sig { returns(Integer) }
        attr_accessor :duplicates

        sig { returns(Integer) }
        attr_accessor :result_count

        sig do
          returns(ContextDev::AgentEvent::UnionMember8::Type::TaggedSymbol)
        end
        attr_accessor :type

        sig do
          params(
            id: String,
            added: Integer,
            created_at: Time,
            credits_used: Integer,
            duplicates: Integer,
            result_count: Integer,
            type: ContextDev::AgentEvent::UnionMember8::Type::OrSymbol
          ).returns(T.attached_class)
        end
        def self.new(
          id:,
          added:,
          created_at:,
          credits_used:,
          duplicates:,
          result_count:,
          type:
        )
        end

        sig do
          override.returns(
            {
              id: String,
              added: Integer,
              created_at: Time,
              credits_used: Integer,
              duplicates: Integer,
              result_count: Integer,
              type: ContextDev::AgentEvent::UnionMember8::Type::TaggedSymbol
            }
          )
        end
        def to_hash
        end

        module Type
          extend ContextDev::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, ContextDev::AgentEvent::UnionMember8::Type)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          RESULTS_UPDATED =
            T.let(
              :"results.updated",
              ContextDev::AgentEvent::UnionMember8::Type::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[ContextDev::AgentEvent::UnionMember8::Type::TaggedSymbol]
            )
          end
          def self.values
          end
        end
      end

      class UnionMember9 < ContextDev::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              ContextDev::AgentEvent::UnionMember9,
              ContextDev::Internal::AnyHash
            )
          end

        sig { returns(String) }
        attr_accessor :id

        sig { returns(Time) }
        attr_accessor :created_at

        sig { returns(Integer) }
        attr_accessor :credits_used

        sig { returns(Integer) }
        attr_accessor :result_count

        sig do
          returns(ContextDev::AgentEvent::UnionMember9::Status::TaggedSymbol)
        end
        attr_accessor :status

        sig do
          returns(ContextDev::AgentEvent::UnionMember9::Type::TaggedSymbol)
        end
        attr_accessor :type

        sig do
          returns(
            T.nilable(
              ContextDev::AgentEvent::UnionMember9::IncompleteReason::TaggedSymbol
            )
          )
        end
        attr_reader :incomplete_reason

        sig do
          params(
            incomplete_reason:
              ContextDev::AgentEvent::UnionMember9::IncompleteReason::OrSymbol
          ).void
        end
        attr_writer :incomplete_reason

        sig do
          params(
            id: String,
            created_at: Time,
            credits_used: Integer,
            result_count: Integer,
            status: ContextDev::AgentEvent::UnionMember9::Status::OrSymbol,
            type: ContextDev::AgentEvent::UnionMember9::Type::OrSymbol,
            incomplete_reason:
              ContextDev::AgentEvent::UnionMember9::IncompleteReason::OrSymbol
          ).returns(T.attached_class)
        end
        def self.new(
          id:,
          created_at:,
          credits_used:,
          result_count:,
          status:,
          type:,
          incomplete_reason: nil
        )
        end

        sig do
          override.returns(
            {
              id: String,
              created_at: Time,
              credits_used: Integer,
              result_count: Integer,
              status:
                ContextDev::AgentEvent::UnionMember9::Status::TaggedSymbol,
              type: ContextDev::AgentEvent::UnionMember9::Type::TaggedSymbol,
              incomplete_reason:
                ContextDev::AgentEvent::UnionMember9::IncompleteReason::TaggedSymbol
            }
          )
        end
        def to_hash
        end

        module Status
          extend ContextDev::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, ContextDev::AgentEvent::UnionMember9::Status)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          COMPLETED =
            T.let(
              :completed,
              ContextDev::AgentEvent::UnionMember9::Status::TaggedSymbol
            )
          INCOMPLETE =
            T.let(
              :incomplete,
              ContextDev::AgentEvent::UnionMember9::Status::TaggedSymbol
            )
          CANCELLED =
            T.let(
              :cancelled,
              ContextDev::AgentEvent::UnionMember9::Status::TaggedSymbol
            )
          FAILED =
            T.let(
              :failed,
              ContextDev::AgentEvent::UnionMember9::Status::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                ContextDev::AgentEvent::UnionMember9::Status::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        module Type
          extend ContextDev::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, ContextDev::AgentEvent::UnionMember9::Type)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          RUN_FINISHED =
            T.let(
              :"run.finished",
              ContextDev::AgentEvent::UnionMember9::Type::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[ContextDev::AgentEvent::UnionMember9::Type::TaggedSymbol]
            )
          end
          def self.values
          end
        end

        module IncompleteReason
          extend ContextDev::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                ContextDev::AgentEvent::UnionMember9::IncompleteReason
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          CREDIT_LIMIT =
            T.let(
              :credit_limit,
              ContextDev::AgentEvent::UnionMember9::IncompleteReason::TaggedSymbol
            )
          INSUFFICIENT_RESULTS =
            T.let(
              :insufficient_results,
              ContextDev::AgentEvent::UnionMember9::IncompleteReason::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                ContextDev::AgentEvent::UnionMember9::IncompleteReason::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end
      end

      sig { override.returns(T::Array[ContextDev::AgentEvent::Variants]) }
      def self.variants
      end
    end
  end
end
