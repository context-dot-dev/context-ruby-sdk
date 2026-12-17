# frozen_string_literal: true

module ContextDev
  module Resources
    class Browser
      # See the saved sign-ins your organization can scrape with.
      # @return [ContextDev::Resources::Browser::Profiles]
      attr_reader :profiles

      # @api private
      #
      # @param client [ContextDev::Client]
      def initialize(client:)
        @client = client
        @profiles = ContextDev::Resources::Browser::Profiles.new(client: client)
      end
    end
  end
end
