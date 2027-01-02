# typed: strong

module ContextDev
  module Models
    class AgentCancelParams < ContextDev::Internal::Type::BaseModel
      extend ContextDev::Internal::Type::RequestParameters::Converter
      include ContextDev::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(ContextDev::AgentCancelParams, ContextDev::Internal::AnyHash)
        end

      # ID of the run.
      sig { returns(String) }
      attr_accessor :run_id

      sig do
        params(
          run_id: String,
          request_options: ContextDev::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        # ID of the run.
        run_id:,
        request_options: {}
      )
      end

      sig do
        override.returns(
          { run_id: String, request_options: ContextDev::RequestOptions }
        )
      end
      def to_hash
      end
    end
  end
end
