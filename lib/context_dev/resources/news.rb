# frozen_string_literal: true

module ContextDev
  module Resources
    # Search live and historical news from publishers worldwide.
    class News
      # Some parameter documentations has been truncated, see
      # {ContextDev::Models::NewsSearchParams} for more details.
      #
      # Search live and historical news from publishers worldwide. Track a company by
      # name, domain, ticker, or ISIN, or ask for any topic in plain language.
      #
      # @overload search(search_by:, cursor: nil, filter_by: nil, limit: nil, policies: nil, sort_by: nil, tags: nil, request_options: {})
      #
      # @param search_by [ContextDev::Models::NewsSearchParams::SearchBy::NaturalLanguage, ContextDev::Models::NewsSearchParams::SearchBy::Entity] Search for news about one company, or search all news in plain language.
      #
      # @param cursor [String, nil] Cursor from the previous page's `next_cursor`. Omit for the first page.
      #
      # @param filter_by [ContextDev::Models::NewsSearchParams::FilterBy] Narrow results by one of `sourceDomain`, `sourceCountry`, `articleLanguage`, or
      #
      # @param limit [Integer] Maximum number of articles to return per page.
      #
      # @param policies [Array<String>] IDs of access policies to apply. A URL must pass all of them. Access policies mu
      #
      # @param sort_by [ContextDev::Models::NewsSearchParams::SortBy] How to order results. Company searches default to `newest`; plain-language searc
      #
      # @param tags [Array<String>] Labels for this request. Filter usage and logs by them in the dashboard or with
      #
      # @param request_options [ContextDev::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [ContextDev::Models::NewsSearchResponse]
      #
      # @see ContextDev::Models::NewsSearchParams
      def search(params)
        parsed, options = ContextDev::NewsSearchParams.dump_request(params)
        @client.request(
          method: :post,
          path: "news/search",
          body: parsed,
          model: ContextDev::Models::NewsSearchResponse,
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
