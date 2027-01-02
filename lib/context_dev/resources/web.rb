# frozen_string_literal: true

module ContextDev
  module Resources
    class Web
      # Some parameter documentations has been truncated, see
      # {ContextDev::Models::WebAnswersParams} for more details.
      #
      # Ask anything and get a researched answer in the exact JSON shape you want, with
      # sources. Draws on the live web, 1 billion people, and 100 million companies.
      #
      # @overload answers(task:, controls: nil, json_format: nil, mode: nil, policies: nil, tags: nil, timeout_opts: nil, zdr: nil, request_options: {})
      #
      # @param task [String] What to research, in plain language, up to 2000 characters. Add domains or URLs
      #
      # @param controls [ContextDev::Models::WebAnswersParams::Controls] Choose which sites the research can use.
      #
      # @param json_format [Hash{Symbol=>Object}] Example of the answer you want back, not a JSON Schema. Values that can't be fou
      #
      # @param mode [Symbol, ContextDev::Models::WebAnswersParams::Mode] `fast` (10 credits) answers quickly, in up to 30 seconds. `ultra` (100 credits,
      #
      # @param policies [Array<String>] IDs of access policies to apply. A URL must pass all of them. Access policies mu
      #
      # @param tags [Array<String>] Labels for this request. Filter usage and logs by them in the dashboard or with
      #
      # @param timeout_opts [ContextDev::Models::WebAnswersParams::TimeoutOpts] How long to wait, and what to return when time runs out.
      #
      # @param zdr [Symbol, ContextDev::Models::WebAnswersParams::Zdr] `enabled` turns on zero data retention. Returns 403 `ZDR_NOT_ENABLED` unless you
      #
      # @param request_options [ContextDev::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [ContextDev::Models::WebAnswersResponse]
      #
      # @see ContextDev::Models::WebAnswersParams
      def answers(params)
        parsed, options = ContextDev::WebAnswersParams.dump_request(params)
        @client.request(
          method: :post,
          path: "web/answers",
          body: parsed,
          model: ContextDev::Models::WebAnswersResponse,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {ContextDev::Models::WebExtractCompetitorsParams} for more details.
      #
      # Find a company's direct competitors in one call, each with a confidence level
      # and the search results behind it.
      #
      # @overload extract_competitors(domain:, num_competitors: nil, tags: nil, timeout_opts: nil, zdr: nil, request_options: {})
      #
      # @param domain [String] Company domain, such as `stripe.com`. Full URLs are reduced to their domain.
      #
      # @param num_competitors [Integer] Exact number of direct competitors to return.
      #
      # @param tags [Array<String>] Comma-separated labels, such as `production,team-alpha`. Filter usage and logs b
      #
      # @param timeout_opts [ContextDev::Models::WebExtractCompetitorsParams::TimeoutOpts] How long to wait, and what to return when time runs out.
      #
      # @param zdr [Symbol, ContextDev::Models::WebExtractCompetitorsParams::Zdr] `enabled` turns on zero data retention. Returns 403 `ZDR_NOT_ENABLED` unless you
      #
      # @param request_options [ContextDev::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [ContextDev::Models::WebExtractCompetitorsResponse]
      #
      # @see ContextDev::Models::WebExtractCompetitorsParams
      def extract_competitors(params)
        parsed, options = ContextDev::WebExtractCompetitorsParams.dump_request(params)
        query = ContextDev::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: "web/competitors",
          query: query.transform_keys(num_competitors: "numCompetitors", timeout_opts: "timeoutOpts"),
          model: ContextDev::Models::WebExtractCompetitorsResponse,
          options: options
        )
      end

      # @deprecated Use client.brand.lookup() instead.
      #
      # Some parameter documentations has been truncated, see
      # {ContextDev::Models::WebExtractStyleguideParams} for more details.
      #
      # Turn any website into a design system: colors, typography, spacing, shadows,
      # buttons, cards, and font files, with ready-to-use CSS.
      #
      # @overload extract_styleguide(color_scheme: nil, direct_url: nil, domain: nil, max_age_ms: nil, policies: nil, tags: nil, timeout_opts: nil, zdr: nil, request_options: {})
      #
      # @param color_scheme [Symbol, ContextDev::Models::WebExtractStyleguideParams::ColorScheme] Emulate a light or dark color scheme. Each scheme is cached separately.
      #
      # @param direct_url [String] Exact page URL to analyze. Provide either `domain` or `directUrl`, not both.
      #
      # @param domain [String] Domain to analyze, such as `stripe.com`. Provide either `domain` or `directUrl`,
      #
      # @param max_age_ms [Integer, nil] Maximum age of a cached result, in milliseconds. `0` always fetches fresh. Defau
      #
      # @param policies [Array<String>] Comma-separated IDs of access policies to apply. A URL must pass all of them. Ac
      #
      # @param tags [Array<String>] Comma-separated labels, such as `production,team-alpha`. Filter usage and logs b
      #
      # @param timeout_opts [ContextDev::Models::WebExtractStyleguideParams::TimeoutOpts] How long to wait, and what to return when time runs out.
      #
      # @param zdr [Symbol, ContextDev::Models::WebExtractStyleguideParams::Zdr] `enabled` keeps this request out of logs and traces, and its content out of usag
      #
      # @param request_options [ContextDev::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [ContextDev::Models::WebExtractStyleguideResponse]
      #
      # @see ContextDev::Models::WebExtractStyleguideParams
      def extract_styleguide(params = {})
        parsed, options = ContextDev::WebExtractStyleguideParams.dump_request(params)
        query = ContextDev::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: "web/styleguide",
          query: query.transform_keys(
            color_scheme: "colorScheme",
            direct_url: "directUrl",
            max_age_ms: "maxAgeMs",
            timeout_opts: "timeoutOpts"
          ),
          model: ContextDev::Models::WebExtractStyleguideResponse,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {ContextDev::Models::WebMapURLsParams} for more details.
      #
      # Map up to 100,000 URLs on a site in one call, with titles, descriptions,
      # keywords, and language. Filter by regex or rank by topic.
      #
      # Newly discovered URLs can lack metadata.
      #
      # @overload map_urls(domain:, custom_proxy: nil, exclude_url_regex: nil, headers: nil, include_subdomains: nil, max_age_ms: nil, max_links: nil, policies: nil, search: nil, sitemap_url: nil, tags: nil, timeout_opts: nil, url_regex: nil, zdr: nil, request_options: {})
      #
      # @param domain [String] Domain to map, such as `stripe.com`.
      #
      # @param custom_proxy [ContextDev::Models::WebMapURLsParams::CustomProxy] Your own HTTP proxy. The site is fetched only through it, uncached.
      #
      # @param exclude_url_regex [String] Leave out URLs matching this regex, even when they match `urlRegex`.
      #
      # @param headers [Hash{Symbol=>String}] HTTP headers to send to the site. Credentials such as `Cookie` or `Authorization
      #
      # @param include_subdomains [Boolean] Include URLs on subdomains.
      #
      # @param max_age_ms [Integer, nil] Maximum age of a cached result, in milliseconds. `0` always fetches fresh. Defau
      #
      # @param max_links [Integer] Maximum number of URLs to return.
      #
      # @param policies [Array<String>] Comma-separated IDs of access policies to apply. A URL must pass all of them. Ac
      #
      # @param search [String] Topic or phrase to look for. Returns matching URLs, most relevant first. Adds 1
      #
      # @param sitemap_url [String] Use this sitemap instead of discovering one. Must be on the domain or a subdomai
      #
      # @param tags [Array<String>] Comma-separated labels, such as `production,team-alpha`. Filter usage and logs b
      #
      # @param timeout_opts [ContextDev::Models::WebMapURLsParams::TimeoutOpts] How long to wait, and what to return when time runs out.
      #
      # @param url_regex [String] Only return URLs matching this regex. Only matches count toward `maxLinks`.
      #
      # @param zdr [Symbol, ContextDev::Models::WebMapURLsParams::Zdr] `enabled` turns on zero data retention. Returns 403 `ZDR_NOT_ENABLED` unless you
      #
      # @param request_options [ContextDev::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [ContextDev::Models::WebMapURLsResponse]
      #
      # @see ContextDev::Models::WebMapURLsParams
      def map_urls(params)
        parsed, options = ContextDev::WebMapURLsParams.dump_request(params)
        query = ContextDev::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: "web/urls",
          query: query.transform_keys(
            custom_proxy: "customProxy",
            exclude_url_regex: "excludeUrlRegex",
            include_subdomains: "includeSubdomains",
            max_age_ms: "maxAgeMs",
            max_links: "maxLinks",
            sitemap_url: "sitemapUrl",
            timeout_opts: "timeoutOpts",
            url_regex: "urlRegex"
          ),
          model: ContextDev::Models::WebMapURLsResponse,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {ContextDev::Models::WebScrapeParams} for more details.
      #
      # Get HTML, Markdown, screenshots, images, bytes, and structured fields in one
      # request. PDFs, DOCX, Excel, and 40+ other file types supported.
      #
      # Basic HTML and Markdown scrapes work without an API key, with rate limits.
      #
      # If a browser action fails or is skipped, the server still returns and bills for
      # any requested `formats.html` or `formats.screenshot` capture it can deliver.
      # Normal burst pricing applies. Check `isPartial` and `actionsApplied` to confirm
      # what ran. Even without a capture, the same charge applies if any step failed and
      # a `perform` step was applied or failed. On timeout, the same charge applies if a
      # `perform` step was applied or failed, or a browser request containing one was
      # still in flight. If the browser reports a page or action failure and no attempt
      # captures the page, the same charge applies when the API cancels another attempt
      # containing a `perform`, even before that step starts.
      #
      # @overload scrape(url:, allow_partial_formats: nil, changes_params: nil, formats: nil, highlights_params: nil, image_params: nil, json_params: nil, markdown_params: nil, max_age_ms: nil, network_params: nil, parse_params: nil, policies: nil, product_params: nil, screenshot_params: nil, shared_params: nil, swarm: nil, tags: nil, timeout_opts: nil, zdr: nil, request_options: {})
      #
      # @param url [String] Public HTTP or HTTPS URL to scrape.
      #
      # @param allow_partial_formats [Boolean] When keyless, return requested Markdown, HTML or custom parse results and report
      #
      # @param changes_params [ContextDev::Models::WebScrapeParams::ChangesParams] Options for the `changes` output. Use with `formats.changes: true`.
      #
      # @param formats [ContextDev::Models::WebScrapeParams::Formats] Outputs to return. Turn on as many as you need in one request. Defaults to Markd
      #
      # @param highlights_params [ContextDev::Models::WebScrapeParams::HighlightsParams] Query for the `highlights` output. Required with `formats.highlights: true`.
      #
      # @param image_params [ContextDev::Models::WebScrapeParams::ImageParams] Options for the `images` output. Use with `formats.images: true`.
      #
      # @param json_params [ContextDev::Models::WebScrapeParams::JsonParams] Schema and instructions for the `json` output. Required with `formats.json: true
      #
      # @param markdown_params [ContextDev::Models::WebScrapeParams::MarkdownParams] Options for the `markdown` output. Use with `formats.markdown: true`.
      #
      # @param max_age_ms [Integer] Maximum age of a cached result, in milliseconds. `0` always fetches fresh. Defau
      #
      # @param network_params [ContextDev::Models::WebScrapeParams::NetworkParams] URL patterns for the `network` output. Required with `formats.network: true`.
      #
      # @param parse_params [ContextDev::Models::WebScrapeParams::ParseParams::CustomParser, ContextDev::Models::WebScrapeParams::ParseParams::PrebuiltParser] Your own CSS rules or a prebuilt parser, for the `parsed` output. Required with
      #
      # @param policies [Array<String>] IDs of access policies to apply. A URL must pass all of them. Access policies mu
      #
      # @param product_params [ContextDev::Models::WebScrapeParams::ProductParams] Options for the `product` output. Use with `formats.product: true`.
      #
      # @param screenshot_params [ContextDev::Models::WebScrapeParams::ScreenshotParams] Options for the `screenshot` output. Use with `formats.screenshot: true`.
      #
      # @param shared_params [ContextDev::Models::WebScrapeParams::SharedParams] Browser and content settings for every output.
      #
      # @param swarm [ContextDev::Models::WebScrapeParams::Swarm] Reuse equivalent successful public scrapes at no additional charge for up to 24
      #
      # @param tags [Array<String>] Labels for this request. Filter usage and logs by them in the dashboard or with
      #
      # @param timeout_opts [ContextDev::Models::WebScrapeParams::TimeoutOpts] How long to wait, and what to return when time runs out.
      #
      # @param zdr [Symbol, ContextDev::Models::WebScrapeParams::Zdr] `enabled` turns on zero data retention. Returns 403 `ZDR_NOT_ENABLED` unless you
      #
      # @param request_options [ContextDev::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [ContextDev::Models::WebScrapeResponse]
      #
      # @see ContextDev::Models::WebScrapeParams
      def scrape(params)
        parsed, options = ContextDev::WebScrapeParams.dump_request(params)
        @client.request(
          method: :post,
          path: "web/scrape",
          body: parsed,
          model: ContextDev::Models::WebScrapeResponse,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {ContextDev::Models::WebScreenshotParams} for more details.
      #
      # Screenshot any website: its home page, a page type such as pricing, or an exact
      # URL. Capture the viewport, a slice, or the full page.
      #
      # @overload screenshot(clear_popups: nil, color_scheme: nil, country: nil, direct_url: nil, domain: nil, full_screenshot: nil, handle_cookie_popup: nil, headers: nil, max_age_ms: nil, page: nil, scroll_offset: nil, tags: nil, timeout_opts: nil, viewport: nil, wait_for_ms: nil, zdr: nil, request_options: {})
      #
      # @param clear_popups [Boolean] Dismiss cookie banners and close other popups and overlays before capture.
      #
      # @param color_scheme [Symbol, ContextDev::Models::WebScreenshotParams::ColorScheme] View the page in light or dark mode.
      #
      # @param country [Symbol, ContextDev::Models::WebScreenshotParams::Country] Country to fetch from, as an ISO 3166-1 alpha-2 code.
      #
      # @param direct_url [String] Exact URL to capture, such as `https://example.com/pricing`. Provide either `dom
      #
      # @param domain [String] Domain to capture, such as `stripe.com`. Provide either `domain` or `directUrl`,
      #
      # @param full_screenshot [Symbol, ContextDev::Models::WebScreenshotParams::FullScreenshot] Capture the full scrollable page instead of only the viewport.
      #
      # @param handle_cookie_popup [Boolean] Dismiss cookie consent banners before capture.
      #
      # @param headers [Hash{Symbol=>String}] HTTP headers to send to the target origin, such as `headers[Authorization]=Beare
      #
      # @param max_age_ms [Integer, nil] Maximum age of a cached result, in milliseconds. `0` always fetches fresh. Defau
      #
      # @param page [Symbol, ContextDev::Models::WebScreenshotParams::Page] Capture this type of page instead of the home page. Context.dev finds it among t
      #
      # @param scroll_offset [Integer, nil] Return the viewport-sized slice of the full page that starts this many pixels fr
      #
      # @param tags [Array<String>] Comma-separated labels, such as `production,team-alpha`. Filter usage and logs b
      #
      # @param timeout_opts [ContextDev::Models::WebScreenshotParams::TimeoutOpts] How long to wait, and what to return when time runs out.
      #
      # @param viewport [ContextDev::Models::WebScreenshotParams::Viewport] Browser viewport size in pixels.
      #
      # @param wait_for_ms [Integer, nil] Time to wait after the page loads before capturing, in milliseconds. `0` waits 5
      #
      # @param zdr [Symbol, ContextDev::Models::WebScreenshotParams::Zdr] `enabled` turns on zero data retention. Returns 403 `ZDR_NOT_ENABLED` unless you
      #
      # @param request_options [ContextDev::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [ContextDev::Models::WebScreenshotResponse]
      #
      # @see ContextDev::Models::WebScreenshotParams
      def screenshot(params = {})
        parsed, options = ContextDev::WebScreenshotParams.dump_request(params)
        query = ContextDev::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: "web/screenshot",
          query: query.transform_keys(
            clear_popups: "clearPopups",
            color_scheme: "colorScheme",
            direct_url: "directUrl",
            full_screenshot: "fullScreenshot",
            handle_cookie_popup: "handleCookiePopup",
            max_age_ms: "maxAgeMs",
            scroll_offset: "scrollOffset",
            timeout_opts: "timeoutOpts",
            wait_for_ms: "waitForMs"
          ),
          model: ContextDev::Models::WebScreenshotResponse,
          options: options
        )
      end

      # @deprecated Use client.search() instead.
      #
      # Some parameter documentations has been truncated, see
      # {ContextDev::Models::WebSearchParams} for more details.
      #
      # Search the entire internet and get ranked results, with full-page Markdown or
      # just the passages that match your query. Filter by domain, freshness, country,
      # and language.
      #
      # Basic searches work without an API key, with rate limits. Markdown and
      # highlights need an API key.
      #
      # @overload search(query:, country: nil, description_max_characters: nil, exclude_domains: nil, freshness: nil, highlights_options: nil, include_domains: nil, languages: nil, markdown_options: nil, num_results: nil, policies: nil, tags: nil, timeout_opts: nil, zdr: nil, request_options: {})
      #
      # @param query [String] Search query. Accepts natural language and search operators such as `site:`, `-s
      #
      # @param country [Symbol, ContextDev::Models::WebSearchParams::Country] Localize results to this country, as an ISO 3166-1 alpha-2 code such as `us` or
      #
      # @param description_max_characters [Integer, nil] Maximum length of each result's `description`, in characters.
      #
      # @param exclude_domains [Array<String>] Leave out results from these domains, such as `pinterest.com`.
      #
      # @param freshness [Symbol, ContextDev::Models::WebSearchParams::Freshness] Restrict results to content published within this window.
      #
      # @param highlights_options [ContextDev::Models::WebSearchParams::HighlightsOptions, nil] Return the passages of each result that match the top-level `query`. Pages are r
      #
      # @param include_domains [Array<String>] Only return results from these domains, such as `arxiv.org`.
      #
      # @param languages [Symbol, Array<Symbol, ContextDev::Models::WebSearchParams::Languages::UnionMember1>, ContextDev::Models::WebSearchParams::Languages] Languages to return results in, as BCP 47 codes such as `en` or `de`, or `all` f
      #
      # @param markdown_options [ContextDev::Models::WebSearchParams::MarkdownOptions, nil] Scrape each result page to Markdown. Set `enabled` to `true` to turn it on.
      #
      # @param num_results [Integer] Number of results to return.
      #
      # @param policies [Array<String>] IDs of access policies to apply. A URL must pass all of them. Access policies mu
      #
      # @param tags [Array<String>] Labels for this request. Filter usage and logs by them in the dashboard or with
      #
      # @param timeout_opts [ContextDev::Models::WebSearchParams::TimeoutOpts] How long to wait, and what to return when time runs out.
      #
      # @param zdr [Symbol, ContextDev::Models::WebSearchParams::Zdr] `enabled` turns on zero data retention. Returns 403 `ZDR_NOT_ENABLED` unless you
      #
      # @param request_options [ContextDev::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [ContextDev::Models::WebSearchResponse]
      #
      # @see ContextDev::Models::WebSearchParams
      def search(params)
        parsed, options = ContextDev::WebSearchParams.dump_request(params)
        @client.request(
          method: :post,
          path: "web/search",
          body: parsed,
          model: ContextDev::Models::WebSearchResponse,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {ContextDev::Models::WebWebCrawlMdParams} for more details.
      #
      # Give it one URL and get up to 500 pages back as clean Markdown. Control the
      # crawl by depth, path, and subdomain. Need more? Batches crawl up to 100,000.
      #
      # @overload web_crawl_md(url:, country: nil, custom_proxy: nil, exclude_selectors: nil, exclude_url_regex: nil, follow_subdomains: nil, include_frames: nil, include_images: nil, include_links: nil, include_selectors: nil, max_age_ms: nil, max_depth: nil, max_pages: nil, pdf: nil, policies: nil, settle_animations: nil, shorten_base64_images: nil, source_preference: nil, stop_after_ms: nil, tags: nil, timeout_opts: nil, url_regex: nil, use_main_content_only: nil, wait_for_ms: nil, zdr: nil, request_options: {})
      #
      # @param url [String] Start URL, including `http://` or `https://`.
      #
      # @param country [Symbol, ContextDev::Models::WebWebCrawlMdParams::Country] Country to fetch from, as an ISO 3166-1 alpha-2 code.
      #
      # @param custom_proxy [ContextDev::Models::WebWebCrawlMdParams::CustomProxy] Your own HTTP proxy. Every page is fetched only through it, uncached. Can't be c
      #
      # @param exclude_selectors [Array<String>, nil] Remove elements matching these CSS selectors. Overrides `includeSelectors`.
      #
      # @param exclude_url_regex [String] Skip URLs matching this regex, even when they match `urlRegex`. The start URL is
      #
      # @param follow_subdomains [Boolean] Follow links to subdomains, such as `docs.example.com` from `example.com`.
      #
      # @param include_frames [Boolean, Symbol, ContextDev::Models::WebWebCrawlMdParams::IncludeFrames] Which iframes to include in each page's Markdown. `auto` includes the ones that
      #
      # @param include_images [Boolean] Include image references in the Markdown (`html-conversion` only).
      #
      # @param include_links [Boolean] Keep link URLs in the Markdown (`html-conversion` only).
      #
      # @param include_selectors [Array<String>, nil] Keep only elements matching these CSS selectors.
      #
      # @param max_age_ms [Integer, nil] Maximum age of a cached result, in milliseconds. `0` always fetches fresh. Defau
      #
      # @param max_depth [Integer] Maximum link depth from the start URL. `0` crawls only the start URL. Omit for n
      #
      # @param max_pages [Integer] Maximum number of pages to crawl.
      #
      # @param pdf [ContextDev::Models::WebWebCrawlMdParams::Pdf] Whether to parse PDFs and which pages to read.
      #
      # @param policies [Array<String>] IDs of access policies to apply. A URL must pass all of them. Access policies mu
      #
      # @param settle_animations [Boolean] Let CSS animations and transitions settle before reading each page.
      #
      # @param shorten_base64_images [Boolean] Shorten inline base64 image data (`html-conversion` only).
      #
      # @param source_preference [Array<Symbol, ContextDev::Models::WebWebCrawlMdParams::SourcePreference>] Where to get the Markdown, in order of preference. `html-conversion` converts th
      #
      # @param stop_after_ms [Integer] Time budget for the crawl, in milliseconds. When it runs out, you get the pages
      #
      # @param tags [Array<String>] Labels for this request. Filter usage and logs by them in the dashboard or with
      #
      # @param timeout_opts [ContextDev::Models::WebWebCrawlMdParams::TimeoutOpts] How long to wait, and what to return when time runs out.
      #
      # @param url_regex [String] Only crawl URLs matching this regex.
      #
      # @param use_main_content_only [Boolean] Keep only the main content, without navigation, headers, footers, or sidebars.
      #
      # @param wait_for_ms [Integer, nil] Time to wait after each page loads, in milliseconds. `timeoutOpts.milliseconds`
      #
      # @param zdr [Symbol, ContextDev::Models::WebWebCrawlMdParams::Zdr] `enabled` turns on zero data retention. Returns 403 `ZDR_NOT_ENABLED` unless you
      #
      # @param request_options [ContextDev::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [ContextDev::Models::WebWebCrawlMdResponse]
      #
      # @see ContextDev::Models::WebWebCrawlMdParams
      def web_crawl_md(params)
        parsed, options = ContextDev::WebWebCrawlMdParams.dump_request(params)
        @client.request(
          method: :post,
          path: "web/crawl",
          body: parsed,
          model: ContextDev::Models::WebWebCrawlMdResponse,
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
