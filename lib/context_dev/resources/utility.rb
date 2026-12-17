# frozen_string_literal: true

module ContextDev
  module Resources
    # Warm up brand data before you need it, so lookups return faster.
    class Utility
      # Some parameter documentations has been truncated, see
      # {ContextDev::Models::UtilityPrefetchParams} for more details.
      #
      # Warm up a brand before you need it. Send a domain or work email, and the next
      # lookup returns faster.
      #
      # @overload prefetch(identifier:, type:, policies: nil, tags: nil, timeout_opts: nil, request_options: {})
      #
      # @param identifier [ContextDev::Models::UtilityPrefetchParams::Identifier::UtilityPrefetchDomainIdentifier, ContextDev::Models::UtilityPrefetchParams::Identifier::UtilityPrefetchEmailIdentifier] Domain or work email to prefetch. Provide exactly one.
      #
      # @param type [Symbol, ContextDev::Models::UtilityPrefetchParams::Type] What to prefetch. `brand` covers everything `POST /brand` returns; `styleguide`
      #
      # @param policies [Array<String>] IDs of access policies to apply. A URL must pass all of them. Access policies mu
      #
      # @param tags [Array<String>] Labels for this request. Filter usage and logs by them in the dashboard or with
      #
      # @param timeout_opts [ContextDev::Models::UtilityPrefetchParams::TimeoutOpts] Time limit for the request. It fails with 408 when time runs out.
      #
      # @param request_options [ContextDev::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [ContextDev::Models::UtilityPrefetchResponse]
      #
      # @see ContextDev::Models::UtilityPrefetchParams
      def prefetch(params)
        parsed, options = ContextDev::UtilityPrefetchParams.dump_request(params)
        @client.request(
          method: :post,
          path: "utility/prefetch",
          body: parsed,
          model: ContextDev::Models::UtilityPrefetchResponse,
          options: options
        )
      end

      # @api private
      #
      # @param client [ContextDev::Client]
      def initialize(client:)
        @client = client
      end
    end
  end
end
