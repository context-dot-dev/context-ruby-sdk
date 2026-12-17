# frozen_string_literal: true

module ContextDev
  module Resources
    # Get a company's logos, colors, fonts, website styles, and social links from a
    # single identifier.
    class Brand
      # @deprecated Use client.brand.lookup() instead.
      #
      # Turn a domain, name, email, ticker, URL, or card transaction into a brand:
      # logos, colors, backdrops, social links, and company details.
      #
      # @overload retrieve(body:, request_options: {})
      #
      # @param body [ContextDev::Models::BrandRetrieveParams::Body::ByDomain, ContextDev::Models::BrandRetrieveParams::Body::ByName, ContextDev::Models::BrandRetrieveParams::Body::ByEmail, ContextDev::Models::BrandRetrieveParams::Body::ByTicker, ContextDev::Models::BrandRetrieveParams::Body::ByDirectURL, ContextDev::Models::BrandRetrieveParams::Body::ByTransaction] Brand lookup. Set `type` to choose how to identify the brand.
      #
      # @param request_options [ContextDev::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [ContextDev::Models::BrandRetrieveResponse]
      #
      # @see ContextDev::Models::BrandRetrieveParams
      def retrieve(params)
        parsed, options = ContextDev::BrandRetrieveParams.dump_request(params)
        @client.request(
          method: :post,
          path: "brand/retrieve",
          body: parsed[:body],
          model: ContextDev::Models::BrandRetrieveResponse,
          options: options
        )
      end

      # Turn a domain, name, email, ticker, URL, or card transaction into a complete
      # brand: logos, colors, fonts, website styles, social links, and company details.
      #
      # @overload lookup(body:, request_options: {})
      #
      # @param body [ContextDev::Models::BrandLookupParams::Body::ByDomain, ContextDev::Models::BrandLookupParams::Body::ByName, ContextDev::Models::BrandLookupParams::Body::ByEmail, ContextDev::Models::BrandLookupParams::Body::ByTicker, ContextDev::Models::BrandLookupParams::Body::ByDirectURL, ContextDev::Models::BrandLookupParams::Body::ByTransaction] Brand lookup. Set `type` to choose how to identify the brand.
      #
      # @param request_options [ContextDev::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [ContextDev::Models::BrandLookupResponse]
      #
      # @see ContextDev::Models::BrandLookupParams
      def lookup(params)
        parsed, options = ContextDev::BrandLookupParams.dump_request(params)
        @client.request(
          method: :post,
          path: "brand",
          body: parsed[:body],
          model: ContextDev::Models::BrandLookupResponse,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {ContextDev::Models::BrandSearchParams} for more details.
      #
      # Add brand autocomplete to any search box. Get up to 10 brands as your user
      # types, ranked by popularity, each with a ready-to-use logo.
      #
      # Pass a result's `domain` to `POST /brand` for the complete brand.
      #
      # @overload search(query:, autocomplete: nil, country: nil, language: nil, query_by: nil, tags: nil, typo_tolerance: nil, request_options: {})
      #
      # @param query [String] Text the user has typed so far, such as `stri`, `stripe`, or `stripe.com`.
      #
      # @param autocomplete [Boolean] Match as the user types, so `stri` finds Stripe. Set to `false` to match whole w
      #
      # @param country [Symbol, ContextDev::Models::BrandSearchParams::Country] Only return brands in this country, as an uppercase ISO 3166-1 alpha-2 code such
      #
      # @param language [Symbol, ContextDev::Models::BrandSearchParams::Language] Only return brands with this primary language, such as `english` or `french`.
      #
      # @param query_by [Array<Symbol, ContextDev::Models::BrandSearchParams::QueryBy>] Fields to search: `name`, `domain`, or both, as a comma-separated list.
      #
      # @param tags [Array<String>] Comma-separated labels, such as `production,team-alpha`. Filter usage and logs b
      #
      # @param typo_tolerance [Integer] How many typos to allow. `0` requires exact spelling.
      #
      # @param request_options [ContextDev::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [ContextDev::Models::BrandSearchResponse]
      #
      # @see ContextDev::Models::BrandSearchParams
      def search(params)
        parsed, options = ContextDev::BrandSearchParams.dump_request(params)
        query = ContextDev::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: "brand/search",
          query: query.transform_keys(query_by: "queryBy", typo_tolerance: "typoTolerance"),
          model: ContextDev::Models::BrandSearchResponse,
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
