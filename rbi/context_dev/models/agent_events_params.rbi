# typed: strong

module ContextDev
  module Models
    class AgentEventsParams < ContextDev::Internal::Type::BaseModel
      extend ContextDev::Internal::Type::RequestParameters::Converter
      include ContextDev::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(ContextDev::AgentEventsParams, ContextDev::Internal::AnyHash)
        end

      # ID of the run.
      sig { returns(String) }
      attr_accessor :run_id

      # Fetch activity after this event in the requested order.
      sig { returns(T.nilable(String)) }
      attr_reader :cursor

      sig { params(cursor: String).void }
      attr_writer :cursor

      # Maximum events per page. A stream can send multiple pages.
      sig { returns(T.nilable(Integer)) }
      attr_reader :limit

      sig { params(limit: Integer).void }
      attr_writer :limit

      # Use desc for newest first. Streams use asc.
      sig { returns(T.nilable(ContextDev::AgentEventsParams::Order::OrSymbol)) }
      attr_reader :order

      sig { params(order: ContextDev::AgentEventsParams::Order::OrSymbol).void }
      attr_writer :order

      # Resume a stream after the last event you processed. This header takes precedence
      # over `cursor` when streaming.
      sig { returns(T.nilable(String)) }
      attr_reader :last_event_id

      sig { params(last_event_id: String).void }
      attr_writer :last_event_id

      sig do
        params(
          run_id: String,
          cursor: String,
          limit: Integer,
          order: ContextDev::AgentEventsParams::Order::OrSymbol,
          last_event_id: String,
          request_options: ContextDev::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        # ID of the run.
        run_id:,
        # Fetch activity after this event in the requested order.
        cursor: nil,
        # Maximum events per page. A stream can send multiple pages.
        limit: nil,
        # Use desc for newest first. Streams use asc.
        order: nil,
        # Resume a stream after the last event you processed. This header takes precedence
        # over `cursor` when streaming.
        last_event_id: nil,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            run_id: String,
            cursor: String,
            limit: Integer,
            order: ContextDev::AgentEventsParams::Order::OrSymbol,
            last_event_id: String,
            request_options: ContextDev::RequestOptions
          }
        )
      end
      def to_hash
      end

      # Use desc for newest first. Streams use asc.
      module Order
        extend ContextDev::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias { T.all(Symbol, ContextDev::AgentEventsParams::Order) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        ASC = T.let(:asc, ContextDev::AgentEventsParams::Order::TaggedSymbol)
        DESC = T.let(:desc, ContextDev::AgentEventsParams::Order::TaggedSymbol)

        sig do
          override.returns(
            T::Array[ContextDev::AgentEventsParams::Order::TaggedSymbol]
          )
        end
        def self.values
        end
      end
    end
  end
end
