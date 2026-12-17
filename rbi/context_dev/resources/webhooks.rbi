# typed: strong

module ContextDev
  module Resources
    class Webhooks
      # See every webhook delivery for your batches and monitors, and resend the ones
      # you missed.
      sig { returns(ContextDev::Resources::Webhooks::Deliveries) }
      attr_reader :deliveries

      # @api private
      sig { params(client: ContextDev::Client).returns(T.attached_class) }
      def self.new(client:)
      end
    end
  end
end
