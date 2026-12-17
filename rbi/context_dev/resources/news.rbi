# typed: strong

module ContextDev
  module Resources
    # Search live and historical news from publishers worldwide.
    class News
      # Search live and historical news from publishers worldwide. Track a company by
      # name, domain, ticker, or ISIN, or ask for any topic in plain language.
      sig do
        params(
          search_by:
            T.any(
              ContextDev::NewsSearchParams::SearchBy::NaturalLanguage::OrHash,
              ContextDev::NewsSearchParams::SearchBy::Entity::OrHash
            ),
          cursor: T.nilable(String),
          filter_by: ContextDev::NewsSearchParams::FilterBy::OrHash,
          limit: Integer,
          policies: T::Array[String],
          sort_by: ContextDev::NewsSearchParams::SortBy::OrHash,
          tags: T::Array[String],
          request_options: ContextDev::RequestOptions::OrHash
        ).returns(ContextDev::Models::NewsSearchResponse)
      end
      def search(
        # Search for news about one company, or search all news in plain language.
        search_by:,
        # Cursor from the previous page's `next_cursor`. Omit for the first page.
        cursor: nil,
        # Narrow results by one of `sourceDomain`, `sourceCountry`, `articleLanguage`, or
        # `articleType`, plus an optional `date`.
        filter_by: nil,
        # Maximum number of articles to return per page.
        limit: nil,
        # IDs of access policies to apply. A URL must pass all of them. Access policies
        # must be enabled for your organization.
        policies: nil,
        # How to order results. Company searches default to `newest`; plain-language
        # searches always use `relevance`.
        sort_by: nil,
        # Labels for this request. Filter usage and logs by them in the dashboard or with
        # `GET /org/logs`.
        tags: nil,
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
