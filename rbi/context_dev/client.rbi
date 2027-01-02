# typed: strong

module ContextDev
  class Client < ContextDev::Internal::Transport::BaseClient
    DEFAULT_MAX_RETRIES = 2

    DEFAULT_TIMEOUT_IN_SECONDS = T.let(120.0, Float)

    DEFAULT_INITIAL_RETRY_DELAY = T.let(0.5, Float)

    DEFAULT_MAX_RETRY_DELAY = T.let(8.0, Float)

    sig { returns(T.nilable(String)) }
    attr_reader :api_key

    # Give an agent a task and collect an answer or a list as it researches the web.
    sig { returns(ContextDev::Resources::Agent) }
    attr_reader :agent

    # Turn PDFs, Word, Excel, PowerPoint, and 40+ other file types into clean
    # Markdown.
    sig { returns(ContextDev::Resources::Parse) }
    attr_reader :parse

    sig { returns(ContextDev::Resources::Web) }
    attr_reader :web

    # Get a company's logos, colors, fonts, website styles, and social links from a
    # single identifier.
    sig { returns(ContextDev::Resources::Brand) }
    attr_reader :brand

    # Turn websites into structured data, competitor lists, and font files.
    sig { returns(ContextDev::Resources::Industry) }
    attr_reader :industry

    # Warm up brand data before you need it, so lookups return faster.
    sig { returns(ContextDev::Resources::Utility) }
    attr_reader :utility

    # Watch pages, sitemaps, searches, and site data, and get alerted when something
    # changes.
    sig { returns(ContextDev::Resources::Monitors) }
    attr_reader :monitors

    # Scrape up to 100,000 URLs or crawl a whole site in one request.
    sig { returns(ContextDev::Resources::Batch) }
    attr_reader :batch

    sig { returns(ContextDev::Resources::Webhooks) }
    attr_reader :webhooks

    # Search 1 billion people, or turn a work email or profile URL into a full
    # professional profile.
    sig { returns(ContextDev::Resources::People) }
    attr_reader :people

    # Search live and historical news from publishers worldwide.
    sig { returns(ContextDev::Resources::News) }
    attr_reader :news

    # Search research papers from arXiv, Europe PMC, bioRxiv, medRxiv, ChemRxiv and
    # PubMed.
    sig { returns(ContextDev::Resources::Scholar) }
    attr_reader :scholar

    # See what your organization sent, what came back, and what it cost.
    sig { returns(ContextDev::Resources::Logs) }
    attr_reader :logs

    sig { returns(ContextDev::Resources::Browser) }
    attr_reader :browser

    # Report bugs, wrong results, and docs mismatches straight to the Context.dev
    # team.
    sig { returns(ContextDev::Resources::Feedback) }
    attr_reader :feedback

    # Search the entire internet for web pages, news articles, research papers, 1
    # billion people, and 100 million companies.
    #
    # Basic web searches, up to 10 results without highlights, work without an API
    # key, with rate limits.
    sig do
      params(
        query: String,
        cursor: String,
        index:
          T.any(
            ContextDev::ClientSearchParams::Index::Web::OrHash,
            ContextDev::ClientSearchParams::Index::News::OrHash,
            ContextDev::ClientSearchParams::Index::Scholar::OrHash,
            ContextDev::ClientSearchParams::Index::People::OrHash,
            ContextDev::ClientSearchParams::Index::Companies::OrHash
          ),
        limit: Integer,
        policies: T::Array[String],
        swarm: ContextDev::ClientSearchParams::Swarm::OrHash,
        tags: T::Array[String],
        timeout_opts: ContextDev::ClientSearchParams::TimeoutOpts::OrHash,
        zdr: ContextDev::ClientSearchParams::Zdr::OrSymbol,
        request_options: ContextDev::RequestOptions::OrHash
      ).returns(ContextDev::Models::SearchResponse)
    end
    def search(
      # What to search for, in plain language. Up to 500 characters, or 5000 in `ultra`
      # mode.
      query:,
      # `next_cursor` from the previous page. Keep the same `query`, `index`, and
      # `limit`. Not available on `web`, which returns every result in one page.
      cursor: nil,
      # What to search: `web`, `news`, `scholar`, `people`, or `companies`, each with
      # its own filters. Defaults to `web`.
      index: nil,
      # Results per page.
      limit: nil,
      # IDs of access policies to apply. A URL must pass all of them. Access policies
      # must be enabled for your organization.
      policies: nil,
      # Return only results not yet claimed by this swarm in the last 24 hours. Requires
      # authentication and is unavailable with zero data retention.
      swarm: nil,
      # Labels for this request. Filter usage and logs by them in the dashboard or with
      # `GET /org/logs`.
      tags: nil,
      # Time limit for the request. It fails with 408 when time runs out.
      timeout_opts: nil,
      # `enabled` turns on zero data retention. Returns 403 `ZDR_NOT_ENABLED` unless
      # your organization has ZDR.
      zdr: nil,
      request_options: {}
    )
    end

    # @api private
    sig { override.returns(T::Hash[String, String]) }
    private def auth_headers
    end

    # Creates and returns a new client for interacting with the API.
    sig do
      params(
        api_key: T.nilable(String),
        base_url: T.nilable(String),
        max_retries: Integer,
        timeout: Float,
        initial_retry_delay: Float,
        max_retry_delay: Float
      ).returns(T.attached_class)
    end
    def self.new(
      # Defaults to `ENV["CONTEXT_DEV_API_KEY"]`
      api_key: ENV["CONTEXT_DEV_API_KEY"],
      # Override the default base URL for the API, e.g.,
      # `"https://api.example.com/v2/"`. Defaults to `ENV["CONTEXT_DEV_BASE_URL"]`
      base_url: ENV["CONTEXT_DEV_BASE_URL"],
      # Max number of retries to attempt after a failed retryable request.
      max_retries: ContextDev::Client::DEFAULT_MAX_RETRIES,
      timeout: ContextDev::Client::DEFAULT_TIMEOUT_IN_SECONDS,
      initial_retry_delay: ContextDev::Client::DEFAULT_INITIAL_RETRY_DELAY,
      max_retry_delay: ContextDev::Client::DEFAULT_MAX_RETRY_DELAY
    )
    end
  end
end
