# frozen_string_literal: true

module ContextDev
  class Client < ContextDev::Internal::Transport::BaseClient
    # Default max number of retries to attempt after a failed retryable request.
    DEFAULT_MAX_RETRIES = 2

    # Default per-request timeout.
    DEFAULT_TIMEOUT_IN_SECONDS = 120.0

    # Default initial retry delay in seconds.
    # Overall delay is calculated using exponential backoff + jitter.
    DEFAULT_INITIAL_RETRY_DELAY = 0.5

    # Default max retry delay in seconds.
    DEFAULT_MAX_RETRY_DELAY = 8.0

    # @return [String, nil]
    attr_reader :api_key

    # Give an agent a task and collect an answer or a list as it researches the web.
    # @return [ContextDev::Resources::Agent]
    attr_reader :agent

    # Turn PDFs, Word, Excel, PowerPoint, and 40+ other file types into clean
    # Markdown.
    # @return [ContextDev::Resources::Parse]
    attr_reader :parse

    # @return [ContextDev::Resources::Web]
    attr_reader :web

    # Get a company's logos, colors, fonts, website styles, and social links from a
    # single identifier.
    # @return [ContextDev::Resources::Brand]
    attr_reader :brand

    # Turn websites into structured data, competitor lists, and font files.
    # @return [ContextDev::Resources::Industry]
    attr_reader :industry

    # Warm up brand data before you need it, so lookups return faster.
    # @return [ContextDev::Resources::Utility]
    attr_reader :utility

    # Watch pages, sitemaps, searches, and site data, and get alerted when something
    # changes.
    # @return [ContextDev::Resources::Monitors]
    attr_reader :monitors

    # Scrape up to 100,000 URLs or crawl a whole site in one request.
    # @return [ContextDev::Resources::Batch]
    attr_reader :batch

    # @return [ContextDev::Resources::Webhooks]
    attr_reader :webhooks

    # Search 1 billion people, or turn a work email or profile URL into a full
    # professional profile.
    # @return [ContextDev::Resources::People]
    attr_reader :people

    # Search live and historical news from publishers worldwide.
    # @return [ContextDev::Resources::News]
    attr_reader :news

    # Search research papers from arXiv, Europe PMC, bioRxiv, medRxiv, ChemRxiv and
    # PubMed.
    # @return [ContextDev::Resources::Scholar]
    attr_reader :scholar

    # See what your organization sent, what came back, and what it cost.
    # @return [ContextDev::Resources::Logs]
    attr_reader :logs

    # @return [ContextDev::Resources::Browser]
    attr_reader :browser

    # Report bugs, wrong results, and docs mismatches straight to the Context.dev
    # team.
    # @return [ContextDev::Resources::Feedback]
    attr_reader :feedback

    # Some parameter documentations has been truncated, see
    # {ContextDev::Models::ClientSearchParams} for more details.
    #
    # Search the entire internet for web pages, news articles, research papers, 1
    # billion people, and 100 million companies.
    #
    # Basic web searches, up to 10 results without highlights, work without an API
    # key, with rate limits.
    #
    # @overload search(query:, cursor: nil, index: nil, limit: nil, policies: nil, swarm: nil, tags: nil, timeout_opts: nil, zdr: nil, request_options: {})
    #
    # @param query [String] What to search for, in plain language. Up to 500 characters, or 5000 in `ultra`
    #
    # @param cursor [String] `next_cursor` from the previous page. Keep the same `query`, `index`, and `limit
    #
    # @param index [ContextDev::Models::ClientSearchParams::Index::Web, ContextDev::Models::ClientSearchParams::Index::News, ContextDev::Models::ClientSearchParams::Index::Scholar, ContextDev::Models::ClientSearchParams::Index::People, ContextDev::Models::ClientSearchParams::Index::Companies] What to search: `web`, `news`, `scholar`, `people`, or `companies`, each with it
    #
    # @param limit [Integer] Results per page.
    #
    # @param policies [Array<String>] IDs of access policies to apply. A URL must pass all of them. Access policies mu
    #
    # @param swarm [ContextDev::Models::ClientSearchParams::Swarm] Return only results not yet claimed by this swarm in the last 24 hours. Requires
    #
    # @param tags [Array<String>] Labels for this request. Filter usage and logs by them in the dashboard or with
    #
    # @param timeout_opts [ContextDev::Models::ClientSearchParams::TimeoutOpts] Time limit for the request. It fails with 408 when time runs out.
    #
    # @param zdr [Symbol, ContextDev::Models::ClientSearchParams::Zdr] `enabled` turns on zero data retention. Returns 403 `ZDR_NOT_ENABLED` unless you
    #
    # @param request_options [ContextDev::RequestOptions, Hash{Symbol=>Object}, nil]
    #
    # @return [ContextDev::Models::SearchResponse]
    #
    # @see ContextDev::Models::ClientSearchParams
    def search(params)
      parsed, options = ContextDev::ClientSearchParams.dump_request(params)
      request(
        method: :post,
        path: "search",
        body: parsed,
        model: ContextDev::Models::SearchResponse,
        options: options
      )
    end

    # @api private
    #
    # @return [Hash{String=>String}]
    private def auth_headers
      return {} if @api_key.nil?

      {"authorization" => "Bearer #{@api_key}"}
    end

    # Creates and returns a new client for interacting with the API.
    #
    # @param api_key [String, nil] Defaults to `ENV["CONTEXT_DEV_API_KEY"]`
    #
    # @param base_url [String, nil] Override the default base URL for the API, e.g.,
    # `"https://api.example.com/v2/"`. Defaults to `ENV["CONTEXT_DEV_BASE_URL"]`
    #
    # @param max_retries [Integer] Max number of retries to attempt after a failed retryable request.
    #
    # @param timeout [Float]
    #
    # @param initial_retry_delay [Float]
    #
    # @param max_retry_delay [Float]
    def initialize(
      api_key: ENV["CONTEXT_DEV_API_KEY"],
      base_url: ENV["CONTEXT_DEV_BASE_URL"],
      max_retries: self.class::DEFAULT_MAX_RETRIES,
      timeout: self.class::DEFAULT_TIMEOUT_IN_SECONDS,
      initial_retry_delay: self.class::DEFAULT_INITIAL_RETRY_DELAY,
      max_retry_delay: self.class::DEFAULT_MAX_RETRY_DELAY
    )
      base_url ||= "https://api.context.dev/v1"

      headers = {}
      custom_headers_env = ENV["CONTEXT_DEV_CUSTOM_HEADERS"]
      unless custom_headers_env.nil?
        parsed = {}
        custom_headers_env.split("\n").each do |line|
          colon = line.index(":")
          unless colon.nil?
            parsed[line[0...colon].strip] = line[(colon + 1)..].strip
          end
        end
        headers = parsed.merge(headers)
      end

      @api_key = api_key&.to_s

      super(
        base_url: base_url,
        timeout: timeout,
        max_retries: max_retries,
        initial_retry_delay: initial_retry_delay,
        max_retry_delay: max_retry_delay,
        headers: headers
      )

      @agent = ContextDev::Resources::Agent.new(client: self)
      @parse = ContextDev::Resources::Parse.new(client: self)
      @web = ContextDev::Resources::Web.new(client: self)
      @brand = ContextDev::Resources::Brand.new(client: self)
      @industry = ContextDev::Resources::Industry.new(client: self)
      @utility = ContextDev::Resources::Utility.new(client: self)
      @monitors = ContextDev::Resources::Monitors.new(client: self)
      @batch = ContextDev::Resources::Batch.new(client: self)
      @webhooks = ContextDev::Resources::Webhooks.new(client: self)
      @people = ContextDev::Resources::People.new(client: self)
      @news = ContextDev::Resources::News.new(client: self)
      @scholar = ContextDev::Resources::Scholar.new(client: self)
      @logs = ContextDev::Resources::Logs.new(client: self)
      @browser = ContextDev::Resources::Browser.new(client: self)
      @feedback = ContextDev::Resources::Feedback.new(client: self)
    end
  end
end
