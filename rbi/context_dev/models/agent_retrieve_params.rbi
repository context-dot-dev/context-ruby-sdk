# typed: strong

module ContextDev
  module Models
    class AgentRetrieveParams < ContextDev::Internal::Type::BaseModel
      extend ContextDev::Internal::Type::RequestParameters::Converter
      include ContextDev::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(ContextDev::AgentRetrieveParams, ContextDev::Internal::AnyHash)
        end

      # ID of the run.
      sig { returns(String) }
      attr_accessor :run_id

      # `next_cursor` from an earlier response, to get only the results after it. Omit
      # to start from the first result.
      sig { returns(T.nilable(String)) }
      attr_reader :cursor

      sig { params(cursor: String).void }
      attr_writer :cursor

      # Include the original subjects to edit or repeat this run.
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :include_inputs

      sig { params(include_inputs: T::Boolean).void }
      attr_writer :include_inputs

      # Include the original output schema for a structured run.
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :include_schema

      sig { params(include_schema: T::Boolean).void }
      attr_writer :include_schema

      # Maximum number of results to return.
      sig { returns(T.nilable(Integer)) }
      attr_reader :limit

      sig { params(limit: Integer).void }
      attr_writer :limit

      sig do
        params(
          run_id: String,
          cursor: String,
          include_inputs: T::Boolean,
          include_schema: T::Boolean,
          limit: Integer,
          request_options: ContextDev::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        # ID of the run.
        run_id:,
        # `next_cursor` from an earlier response, to get only the results after it. Omit
        # to start from the first result.
        cursor: nil,
        # Include the original subjects to edit or repeat this run.
        include_inputs: nil,
        # Include the original output schema for a structured run.
        include_schema: nil,
        # Maximum number of results to return.
        limit: nil,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            run_id: String,
            cursor: String,
            include_inputs: T::Boolean,
            include_schema: T::Boolean,
            limit: Integer,
            request_options: ContextDev::RequestOptions
          }
        )
      end
      def to_hash
      end
    end
  end
end
