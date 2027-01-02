# frozen_string_literal: true

module ContextDev
  module Internal
    # @generic Elem
    #
    # @example
    #   stream.each do |event|
    #     puts(event)
    #   end
    class Stream
      include ContextDev::Internal::Type::BaseStream

      # @api private
      #
      # @return [Enumerable<generic<Elem>>]
      private def iterator
        @iterator ||= ContextDev::Internal::Util.chain_fused(@stream) do |y|
          @stream.each do |msg|
            next if (data = msg.fetch(:data)).nil?
            decoded = JSON.parse(data, symbolize_names: true)
            unwrapped = ContextDev::Internal::Util.dig(decoded, @unwrap)
            y << ContextDev::Internal::Type::Converter.coerce(@model, unwrapped)
          end
        end
      end
    end
  end
end
