# typed: strong

module ContextDev
  module Internal
    class Stream
      Message =
        type_member(:in) do
          { fixed: ContextDev::Internal::Util::ServerSentEvent }
        end
      Elem = type_member(:out)

      include ContextDev::Internal::Type::BaseStream

      # @api private
      sig { override.returns(T::Enumerable[Elem]) }
      private def iterator
      end
    end
  end
end
