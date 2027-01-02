# frozen_string_literal: true

module ContextDev
  module Models
    # @see ContextDev::Resources::Agent#list
    class AgentListParams < ContextDev::Internal::Type::BaseModel
      extend ContextDev::Internal::Type::RequestParameters::Converter
      include ContextDev::Internal::Type::RequestParameters

      # @!attribute cursor
      #   Cursor from the previous page's `next_cursor`. Omit for the first page.
      #
      #   @return [String, nil]
      optional :cursor, String

      # @!attribute limit
      #   Maximum number of runs to return per page.
      #
      #   @return [Integer, nil]
      optional :limit, Integer

      # @!attribute search
      #   Case-insensitive text in the task or a tag. Each request checks up to 100 runs
      #   after other filters. Follow next_cursor even if a page is empty.
      #
      #   @return [String, nil]
      optional :search, String

      # @!attribute status
      #   Only return runs with this status.
      #
      #   @return [Symbol, ContextDev::Models::AgentListParams::Status, nil]
      optional :status, enum: -> { ContextDev::AgentListParams::Status }

      # @!attribute tags
      #   Comma-separated tags. Returns runs that have any of them.
      #
      #   @return [String, Array<String>, nil]
      optional :tags, union: -> { ContextDev::AgentListParams::Tags }

      # @!method initialize(cursor: nil, limit: nil, search: nil, status: nil, tags: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {ContextDev::Models::AgentListParams} for more details.
      #
      #   @param cursor [String] Cursor from the previous page's `next_cursor`. Omit for the first page.
      #
      #   @param limit [Integer] Maximum number of runs to return per page.
      #
      #   @param search [String] Case-insensitive text in the task or a tag. Each request checks up to 100 runs a
      #
      #   @param status [Symbol, ContextDev::Models::AgentListParams::Status] Only return runs with this status.
      #
      #   @param tags [String, Array<String>] Comma-separated tags. Returns runs that have any of them.
      #
      #   @param request_options [ContextDev::RequestOptions, Hash{Symbol=>Object}]

      # Only return runs with this status.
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

      # Comma-separated tags. Returns runs that have any of them.
      module Tags
        extend ContextDev::Internal::Type::Union

        variant String

        variant -> { ContextDev::Models::AgentListParams::Tags::StringArray }

        # @!method self.variants
        #   @return [Array(String, Array<String>)]

        # @type [ContextDev::Internal::Type::Converter]
        StringArray = ContextDev::Internal::Type::ArrayOf[String]
      end
    end
  end
end
