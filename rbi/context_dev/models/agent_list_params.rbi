# typed: strong

module ContextDev
  module Models
    class AgentListParams < ContextDev::Internal::Type::BaseModel
      extend ContextDev::Internal::Type::RequestParameters::Converter
      include ContextDev::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(ContextDev::AgentListParams, ContextDev::Internal::AnyHash)
        end

      # Cursor from the previous page's `next_cursor`. Omit for the first page.
      sig { returns(T.nilable(String)) }
      attr_reader :cursor

      sig { params(cursor: String).void }
      attr_writer :cursor

      # Maximum number of runs to return per page.
      sig { returns(T.nilable(Integer)) }
      attr_reader :limit

      sig { params(limit: Integer).void }
      attr_writer :limit

      # Case-insensitive text in the task or a tag. Each request checks up to 100 runs
      # after other filters. Follow next_cursor even if a page is empty.
      sig { returns(T.nilable(String)) }
      attr_reader :search

      sig { params(search: String).void }
      attr_writer :search

      # Only return runs with this status.
      sig { returns(T.nilable(ContextDev::AgentListParams::Status::OrSymbol)) }
      attr_reader :status

      sig { params(status: ContextDev::AgentListParams::Status::OrSymbol).void }
      attr_writer :status

      # Comma-separated tags. Returns runs that have any of them.
      sig { returns(T.nilable(ContextDev::AgentListParams::Tags::Variants)) }
      attr_reader :tags

      sig { params(tags: ContextDev::AgentListParams::Tags::Variants).void }
      attr_writer :tags

      sig do
        params(
          cursor: String,
          limit: Integer,
          search: String,
          status: ContextDev::AgentListParams::Status::OrSymbol,
          tags: ContextDev::AgentListParams::Tags::Variants,
          request_options: ContextDev::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        # Cursor from the previous page's `next_cursor`. Omit for the first page.
        cursor: nil,
        # Maximum number of runs to return per page.
        limit: nil,
        # Case-insensitive text in the task or a tag. Each request checks up to 100 runs
        # after other filters. Follow next_cursor even if a page is empty.
        search: nil,
        # Only return runs with this status.
        status: nil,
        # Comma-separated tags. Returns runs that have any of them.
        tags: nil,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            cursor: String,
            limit: Integer,
            search: String,
            status: ContextDev::AgentListParams::Status::OrSymbol,
            tags: ContextDev::AgentListParams::Tags::Variants,
            request_options: ContextDev::RequestOptions
          }
        )
      end
      def to_hash
      end

      # Only return runs with this status.
      module Status
        extend ContextDev::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias { T.all(Symbol, ContextDev::AgentListParams::Status) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        QUEUED =
          T.let(:queued, ContextDev::AgentListParams::Status::TaggedSymbol)
        RUNNING =
          T.let(:running, ContextDev::AgentListParams::Status::TaggedSymbol)
        CANCELLING =
          T.let(:cancelling, ContextDev::AgentListParams::Status::TaggedSymbol)
        COMPLETED =
          T.let(:completed, ContextDev::AgentListParams::Status::TaggedSymbol)
        INCOMPLETE =
          T.let(:incomplete, ContextDev::AgentListParams::Status::TaggedSymbol)
        CANCELLED =
          T.let(:cancelled, ContextDev::AgentListParams::Status::TaggedSymbol)
        FAILED =
          T.let(:failed, ContextDev::AgentListParams::Status::TaggedSymbol)

        sig do
          override.returns(
            T::Array[ContextDev::AgentListParams::Status::TaggedSymbol]
          )
        end
        def self.values
        end
      end

      # Comma-separated tags. Returns runs that have any of them.
      module Tags
        extend ContextDev::Internal::Type::Union

        Variants = T.type_alias { T.any(String, T::Array[String]) }

        sig do
          override.returns(
            T::Array[ContextDev::AgentListParams::Tags::Variants]
          )
        end
        def self.variants
        end

        StringArray =
          T.let(
            ContextDev::Internal::Type::ArrayOf[String],
            ContextDev::Internal::Type::Converter
          )
      end
    end
  end
end
