# frozen_string_literal: true

module ContextDev
  module Models
    # @see ContextDev::Resources::Batch#set_storage
    class BatchSetStorageParams < ContextDev::Models::Storage
      extend ContextDev::Internal::Type::RequestParameters::Converter
      include ContextDev::Internal::Type::RequestParameters

      # @!method initialize(request_options: {})
      #   @param request_options [ContextDev::RequestOptions, Hash{Symbol=>Object}]
    end
  end
end
