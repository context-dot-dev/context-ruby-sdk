# frozen_string_literal: true

module ContextDev
  module Resources
    class Webhooks
      # See every webhook delivery for your batches and monitors, and resend the ones
      # you missed.
      # @return [ContextDev::Resources::Webhooks::Deliveries]
      attr_reader :deliveries

      # @api private
      #
      # @param client [ContextDev::Client]
      def initialize(client:)
        @client = client
        @deliveries = ContextDev::Resources::Webhooks::Deliveries.new(client: client)
      end
    end
  end
end
