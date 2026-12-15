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

    # Convert uploaded files, such as PDFs and Office documents, into Markdown.
    # @return [ContextDev::Resources::Parse]
    attr_reader :parse

    # @return [ContextDev::Resources::Web]
    attr_reader :web

    # Retrieve a brand's logos, colors, company details, and social links, or find
    # brands by name or domain.
    # @return [ContextDev::Resources::Brand]
    attr_reader :brand

    # Extract structured data, competitors, styleguides, and fonts from any website.
    # @return [ContextDev::Resources::Industry]
    attr_reader :industry

    # Prefetch brand and styleguide data so later lookups return sooner.
    # @return [ContextDev::Resources::Utility]
    attr_reader :utility

    # Watch websites on a schedule for exact or meaningful changes.
    # @return [ContextDev::Resources::Monitors]
    attr_reader :monitors

    # Scrape up to 100,000 URLs or crawl a site asynchronously.
    # @return [ContextDev::Resources::Batch]
    attr_reader :batch

    # @return [ContextDev::Resources::Webhooks]
    attr_reader :webhooks

    # Enrich a person from identity clues, or find people with a natural-language
    # query.
    # @return [ContextDev::Resources::People]
    attr_reader :people

    # Search live and historical news by company or with a natural-language query.
    # @return [ContextDev::Resources::News]
    attr_reader :news

    # Search full-text academic papers from arXiv and Europe PMC.
    # @return [ContextDev::Resources::Scholar]
    attr_reader :scholar

    # Inspect your organization's API requests, including retained inputs and
    # responses.
    # @return [ContextDev::Resources::Logs]
    attr_reader :logs

    # @return [ContextDev::Resources::Browser]
    attr_reader :browser

    # Report bugs, wrong results, and docs mismatches to the Context.dev team.
    # @return [ContextDev::Resources::Feedback]
    attr_reader :feedback

    # Some parameter documentations has been truncated, see
    # {ContextDev::Models::ClientSearchParams} for more details.
    #
    # One endpoint for the web, news, research papers, people, and companies. Pick
    # where to search with `index.id`, add that index's filters, and get ranked links
    # back. Each result can include company, person, and paper records. A `self`
    # record describes the result. A `mention` describes a person, company, or paper
    # it references.
    #
    # Each 10 results cost 1 credit on `web`, `news`, and `scholar`, 10 on `people`
    # (50 in `ultra` mode), and 2 on `companies` (10 in `ultra` mode). Highlights add
    # 1 credit per 10 results.
    #
    # Page with `cursor` and `next_cursor` on every index but `web`, which returns up
    # to 100 results in one page.
    #
    # Basic `web` searches, up to 10 results without highlights, also work without an
    # API key, with rate limits. The other indexes and highlights need an API key.
    #
    # @overload search(query:, cursor: nil, index: nil, limit: nil, policies: nil, tags: nil, timeout_opts: nil, zdr: nil, request_options: {})
    #
    # @param query [String] What to search for, in plain language.
    #
    # @param cursor [String] Send the previous page's `next_cursor` with the same `query`, `index`, and `limi
    #
    # @param index [ContextDev::Models::ClientSearchParams::Index::Web, ContextDev::Models::ClientSearchParams::Index::News, ContextDev::Models::ClientSearchParams::Index::Scholar, ContextDev::Models::ClientSearchParams::Index::People, ContextDev::Models::ClientSearchParams::Index::Companies] Where to search. `id` picks the index; the other fields are that index's filters
    #
    # @param limit [Integer] Results per page.
    #
    # @param policies [Array<String>] Access policy IDs to apply; each URL must pass all of them. Requires access poli
    #
    # @param tags [Array<String>] Labels for this request. Filter usage and request logs by them in the dashboard
    #
    # @param timeout_opts [ContextDev::Models::ClientSearchParams::TimeoutOpts] Request deadline. The request fails with 408 when it passes.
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
