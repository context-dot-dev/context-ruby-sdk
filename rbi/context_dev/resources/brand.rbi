# typed: strong

module ContextDev
  module Resources
    # Get a company's logos, colors, fonts, website styles, and social links from a
    # single identifier.
    class Brand
      # Turn a domain, name, email, ticker, URL, or card transaction into a brand:
      # logos, colors, backdrops, social links, and company details.
      sig do
        params(
          body:
            T.any(
              ContextDev::BrandRetrieveParams::Body::ByDomain::OrHash,
              ContextDev::BrandRetrieveParams::Body::ByName::OrHash,
              ContextDev::BrandRetrieveParams::Body::ByEmail::OrHash,
              ContextDev::BrandRetrieveParams::Body::ByTicker::OrHash,
              ContextDev::BrandRetrieveParams::Body::ByDirectURL::OrHash,
              ContextDev::BrandRetrieveParams::Body::ByTransaction::OrHash
            ),
          request_options: ContextDev::RequestOptions::OrHash
        ).returns(ContextDev::Models::BrandRetrieveResponse)
      end
      def retrieve(
        # Brand lookup. Set `type` to choose how to identify the brand.
        body:,
        request_options: {}
      )
      end

      # Turn a domain, name, email, ticker, URL, or card transaction into a complete
      # brand: logos, colors, fonts, website styles, social links, and company details.
      sig do
        params(
          body:
            T.any(
              ContextDev::BrandLookupParams::Body::ByDomain::OrHash,
              ContextDev::BrandLookupParams::Body::ByName::OrHash,
              ContextDev::BrandLookupParams::Body::ByEmail::OrHash,
              ContextDev::BrandLookupParams::Body::ByTicker::OrHash,
              ContextDev::BrandLookupParams::Body::ByDirectURL::OrHash,
              ContextDev::BrandLookupParams::Body::ByTransaction::OrHash
            ),
          request_options: ContextDev::RequestOptions::OrHash
        ).returns(ContextDev::Models::BrandLookupResponse)
      end
      def lookup(
        # Brand lookup. Set `type` to choose how to identify the brand.
        body:,
        request_options: {}
      )
      end

      # Add brand autocomplete to any search box. Get up to 10 brands as your user
      # types, ranked by popularity, each with a ready-to-use logo.
      #
      # Pass a result's `domain` to `POST /brand` for the complete brand.
      sig do
        params(
          query: String,
          autocomplete: T::Boolean,
          country: ContextDev::BrandSearchParams::Country::OrSymbol,
          language: ContextDev::BrandSearchParams::Language::OrSymbol,
          query_by: T::Array[ContextDev::BrandSearchParams::QueryBy::OrSymbol],
          tags: T::Array[String],
          typo_tolerance: Integer,
          request_options: ContextDev::RequestOptions::OrHash
        ).returns(ContextDev::Models::BrandSearchResponse)
      end
      def search(
        # Text the user has typed so far, such as `stri`, `stripe`, or `stripe.com`.
        query:,
        # Match as the user types, so `stri` finds Stripe. Set to `false` to match whole
        # words only.
        autocomplete: nil,
        # Only return brands in this country, as an uppercase ISO 3166-1 alpha-2 code such
        # as `US` or `GB`.
        country: nil,
        # Only return brands with this primary language, such as `english` or `french`.
        language: nil,
        # Fields to search: `name`, `domain`, or both, as a comma-separated list.
        query_by: nil,
        # Comma-separated labels, such as `production,team-alpha`. Filter usage and logs
        # by them.
        tags: nil,
        # How many typos to allow. `0` requires exact spelling.
        typo_tolerance: nil,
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
