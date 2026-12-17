# typed: strong

module ContextDev
  module Resources
    # Warm up brand data before you need it, so lookups return faster.
    class Utility
      # Warm up a brand before you need it. Send a domain or work email, and the next
      # lookup returns faster.
      sig do
        params(
          identifier:
            T.any(
              ContextDev::UtilityPrefetchParams::Identifier::UtilityPrefetchDomainIdentifier::OrHash,
              ContextDev::UtilityPrefetchParams::Identifier::UtilityPrefetchEmailIdentifier::OrHash
            ),
          type: ContextDev::UtilityPrefetchParams::Type::OrSymbol,
          policies: T::Array[String],
          tags: T::Array[String],
          timeout_opts: ContextDev::UtilityPrefetchParams::TimeoutOpts::OrHash,
          request_options: ContextDev::RequestOptions::OrHash
        ).returns(ContextDev::Models::UtilityPrefetchResponse)
      end
      def prefetch(
        # Domain or work email to prefetch. Provide exactly one.
        identifier:,
        # What to prefetch. `brand` covers everything `POST /brand` returns; `styleguide`
        # covers only the styleguide.
        type:,
        # IDs of access policies to apply. A URL must pass all of them. Access policies
        # must be enabled for your organization.
        policies: nil,
        # Labels for this request. Filter usage and logs by them in the dashboard or with
        # `GET /org/logs`.
        tags: nil,
        # Time limit for the request. It fails with 408 when time runs out.
        timeout_opts: nil,
        request_options: {}
      )
      end

      # @api private
      sig { params(client: ContextDev::Client).returns(T.attached_class) }
      def self.new(client:)
      end
    end
  end
end
