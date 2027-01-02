# frozen_string_literal: true

module ContextDev
  module Models
    # @see ContextDev::Resources::Agent#cancel
    class AgentCancelParams < ContextDev::Internal::Type::BaseModel
      extend ContextDev::Internal::Type::RequestParameters::Converter
      include ContextDev::Internal::Type::RequestParameters

      # @!attribute run_id
      #   ID of the run.
      #
      #   @return [String]
      required :run_id, String

      # @!method initialize(run_id:, request_options: {})
      #   @param run_id [String] ID of the run.
      #
      #   @param request_options [ContextDev::RequestOptions, Hash{Symbol=>Object}]
    end
  end
end
