# typed: strong

module ContextDev
  module Resources
    class Browser
      # See the saved sign-ins your organization can scrape with.
      sig { returns(ContextDev::Resources::Browser::Profiles) }
      attr_reader :profiles

      # @api private
      sig { params(client: ContextDev::Client).returns(T.attached_class) }
      def self.new(client:)
      end
    end
  end
end
