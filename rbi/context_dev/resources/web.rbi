# typed: strong

module ContextDev
  module Resources
    class Web
      # Ask anything and get a researched answer in the exact JSON shape you want, with
      # sources. Draws on the live web, 1 billion people, and 100 million companies.
      sig do
        params(
          task: String,
          controls: ContextDev::WebAnswersParams::Controls::OrHash,
          json_format: T::Hash[Symbol, T.anything],
          mode: ContextDev::WebAnswersParams::Mode::OrSymbol,
          policies: T::Array[String],
          tags: T::Array[String],
          timeout_opts: ContextDev::WebAnswersParams::TimeoutOpts::OrHash,
          zdr: ContextDev::WebAnswersParams::Zdr::OrSymbol,
          request_options: ContextDev::RequestOptions::OrHash
        ).returns(ContextDev::Models::WebAnswersResponse)
      end
      def answers(
        # What to research, in plain language, up to 2000 characters. Add domains or URLs
        # to focus the research.
        task:,
        # Choose which sites the research can use.
        controls: nil,
        # Example of the answer you want back, not a JSON Schema. Values that can't be
        # found come back as `null`. Up to 8 levels deep, 500 values, and 16,000
        # characters. Defaults to `{ "result": "" }`.
        json_format: nil,
        # `fast` (10 credits) answers quickly, in up to 30 seconds. `ultra` (100 credits,
        # the default) reads more sources for deeper research, in up to 50 seconds.
        mode: nil,
        # IDs of access policies to apply. A URL must pass all of them. Access policies
        # must be enabled for your organization.
        policies: nil,
        # Labels for this request. Filter usage and logs by them in the dashboard or with
        # `GET /org/logs`.
        tags: nil,
        # How long to wait, and what to return when time runs out.
        timeout_opts: nil,
        # `enabled` turns on zero data retention. Returns 403 `ZDR_NOT_ENABLED` unless
        # your organization has ZDR.
        zdr: nil,
        request_options: {}
      )
      end

      # Find a company's direct competitors in one call, each with a confidence level
      # and the search results behind it.
      sig do
        params(
          domain: String,
          num_competitors: Integer,
          tags: T::Array[String],
          timeout_opts:
            ContextDev::WebExtractCompetitorsParams::TimeoutOpts::OrHash,
          zdr: ContextDev::WebExtractCompetitorsParams::Zdr::OrSymbol,
          request_options: ContextDev::RequestOptions::OrHash
        ).returns(ContextDev::Models::WebExtractCompetitorsResponse)
      end
      def extract_competitors(
        # Company domain, such as `stripe.com`. Full URLs are reduced to their domain.
        domain:,
        # Exact number of direct competitors to return.
        num_competitors: nil,
        # Comma-separated labels, such as `production,team-alpha`. Filter usage and logs
        # by them.
        tags: nil,
        # How long to wait, and what to return when time runs out.
        timeout_opts: nil,
        # `enabled` turns on zero data retention. Returns 403 `ZDR_NOT_ENABLED` unless
        # your organization has ZDR.
        zdr: nil,
        request_options: {}
      )
      end

      # Turn any website into a design system: colors, typography, spacing, shadows,
      # buttons, cards, and font files, with ready-to-use CSS.
      sig do
        params(
          color_scheme:
            ContextDev::WebExtractStyleguideParams::ColorScheme::OrSymbol,
          direct_url: String,
          domain: String,
          max_age_ms: T.nilable(Integer),
          policies: T::Array[String],
          tags: T::Array[String],
          timeout_opts:
            ContextDev::WebExtractStyleguideParams::TimeoutOpts::OrHash,
          zdr: ContextDev::WebExtractStyleguideParams::Zdr::OrSymbol,
          request_options: ContextDev::RequestOptions::OrHash
        ).returns(ContextDev::Models::WebExtractStyleguideResponse)
      end
      def extract_styleguide(
        # Emulate a light or dark color scheme. Each scheme is cached separately.
        color_scheme: nil,
        # Exact page URL to analyze. Provide either `domain` or `directUrl`, not both.
        direct_url: nil,
        # Domain to analyze, such as `stripe.com`. Provide either `domain` or `directUrl`,
        # not both.
        domain: nil,
        # Maximum age of a cached result, in milliseconds. `0` always fetches fresh.
        # Defaults to 90 days, capped at 1 year.
        max_age_ms: nil,
        # Comma-separated IDs of access policies to apply. A URL must pass all of them.
        # Access policies must be enabled for your organization.
        policies: nil,
        # Comma-separated labels, such as `production,team-alpha`. Filter usage and logs
        # by them.
        tags: nil,
        # How long to wait, and what to return when time runs out.
        timeout_opts: nil,
        # `enabled` keeps this request out of logs and traces, and its content out of
        # usage logs. Brand data and hosted assets may still be stored. Needs ZDR on your
        # organization, or returns 403 `ZDR_NOT_ENABLED`.
        zdr: nil,
        request_options: {}
      )
      end

      # Map up to 100,000 URLs on a site in one call, with titles, descriptions,
      # keywords, and language. Filter by regex or rank by topic.
      #
      # Newly discovered URLs can lack metadata.
      sig do
        params(
          domain: String,
          custom_proxy: ContextDev::WebMapURLsParams::CustomProxy::OrHash,
          exclude_url_regex: String,
          headers: T::Hash[Symbol, String],
          include_subdomains: T::Boolean,
          max_age_ms: T.nilable(Integer),
          max_links: Integer,
          policies: T::Array[String],
          search: String,
          sitemap_url: String,
          tags: T::Array[String],
          timeout_opts: ContextDev::WebMapURLsParams::TimeoutOpts::OrHash,
          url_regex: String,
          zdr: ContextDev::WebMapURLsParams::Zdr::OrSymbol,
          request_options: ContextDev::RequestOptions::OrHash
        ).returns(ContextDev::Models::WebMapURLsResponse)
      end
      def map_urls(
        # Domain to map, such as `stripe.com`.
        domain:,
        # Your own HTTP proxy. The site is fetched only through it, uncached.
        custom_proxy: nil,
        # Leave out URLs matching this regex, even when they match `urlRegex`.
        exclude_url_regex: nil,
        # HTTP headers to send to the site. Credentials such as `Cookie` or
        # `Authorization` skip the cache.
        headers: nil,
        # Include URLs on subdomains.
        include_subdomains: nil,
        # Maximum age of a cached result, in milliseconds. `0` always fetches fresh.
        # Defaults to 2 days.
        max_age_ms: nil,
        # Maximum number of URLs to return.
        max_links: nil,
        # Comma-separated IDs of access policies to apply. A URL must pass all of them.
        # Access policies must be enabled for your organization.
        policies: nil,
        # Topic or phrase to look for. Returns matching URLs, most relevant first. Adds 1
        # credit.
        search: nil,
        # Use this sitemap instead of discovering one. Must be on the domain or a
        # subdomain.
        sitemap_url: nil,
        # Comma-separated labels, such as `production,team-alpha`. Filter usage and logs
        # by them.
        tags: nil,
        # How long to wait, and what to return when time runs out.
        timeout_opts: nil,
        # Only return URLs matching this regex. Only matches count toward `maxLinks`.
        url_regex: nil,
        # `enabled` turns on zero data retention. Returns 403 `ZDR_NOT_ENABLED` unless
        # your organization has ZDR.
        zdr: nil,
        request_options: {}
      )
      end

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
      sig do
        params(
          url: String,
          allow_partial_formats: T::Boolean,
          changes_params: ContextDev::WebScrapeParams::ChangesParams::OrHash,
          formats: ContextDev::WebScrapeParams::Formats::OrHash,
          highlights_params:
            ContextDev::WebScrapeParams::HighlightsParams::OrHash,
          image_params: ContextDev::WebScrapeParams::ImageParams::OrHash,
          json_params: ContextDev::WebScrapeParams::JsonParams::OrHash,
          markdown_params: ContextDev::WebScrapeParams::MarkdownParams::OrHash,
          max_age_ms: Integer,
          network_params: ContextDev::WebScrapeParams::NetworkParams::OrHash,
          parse_params:
            T.any(
              ContextDev::WebScrapeParams::ParseParams::CustomParser::OrHash,
              ContextDev::WebScrapeParams::ParseParams::PrebuiltParser::OrHash
            ),
          policies: T::Array[String],
          product_params: ContextDev::WebScrapeParams::ProductParams::OrHash,
          screenshot_params:
            ContextDev::WebScrapeParams::ScreenshotParams::OrHash,
          shared_params: ContextDev::WebScrapeParams::SharedParams::OrHash,
          swarm: ContextDev::WebScrapeParams::Swarm::OrHash,
          tags: T::Array[String],
          timeout_opts: ContextDev::WebScrapeParams::TimeoutOpts::OrHash,
          zdr: ContextDev::WebScrapeParams::Zdr::OrSymbol,
          request_options: ContextDev::RequestOptions::OrHash
        ).returns(ContextDev::Models::WebScrapeResponse)
      end
      def scrape(
        # Public HTTP or HTTPS URL to scrape.
        url:,
        # When keyless, return requested Markdown, HTML or custom parse results and report
        # a per-output error for screenshots, images, bytes, JSON, highlights or product
        # data. Requires at least one supported output. Other restrictions and
        # authenticated requests are unchanged.
        allow_partial_formats: nil,
        # Options for the `changes` output. Use with `formats.changes: true`.
        changes_params: nil,
        # Outputs to return. Turn on as many as you need in one request. Defaults to
        # Markdown (`{ "markdown": true }`).
        formats: nil,
        # Query for the `highlights` output. Required with `formats.highlights: true`.
        highlights_params: nil,
        # Options for the `images` output. Use with `formats.images: true`.
        image_params: nil,
        # Schema and instructions for the `json` output. Required with
        # `formats.json: true`.
        json_params: nil,
        # Options for the `markdown` output. Use with `formats.markdown: true`.
        markdown_params: nil,
        # Maximum age of a cached result, in milliseconds. `0` always fetches fresh.
        # Defaults to 3 days.
        max_age_ms: nil,
        # URL patterns for the `network` output. Required with `formats.network: true`.
        network_params: nil,
        # Your own CSS rules or a prebuilt parser, for the `parsed` output. Required with
        # `formats.parse: true`.
        parse_params: nil,
        # IDs of access policies to apply. A URL must pass all of them. Access policies
        # must be enabled for your organization.
        policies: nil,
        # Options for the `product` output. Use with `formats.product: true`.
        product_params: nil,
        # Options for the `screenshot` output. Use with `formats.screenshot: true`.
        screenshot_params: nil,
        # Browser and content settings for every output.
        shared_params: nil,
        # Reuse equivalent successful public scrapes at no additional charge for up to 24
        # hours, subject to maxAgeMs. Requires authentication. Unavailable with ZDR,
        # credentials, custom proxies, actions, network capture or change detection.
        swarm: nil,
        # Labels for this request. Filter usage and logs by them in the dashboard or with
        # `GET /org/logs`.
        tags: nil,
        # How long to wait, and what to return when time runs out.
        timeout_opts: nil,
        # `enabled` turns on zero data retention. Returns 403 `ZDR_NOT_ENABLED` unless
        # your organization has ZDR.
        zdr: nil,
        request_options: {}
      )
      end

      # Screenshot any website: its home page, a page type such as pricing, or an exact
      # URL. Capture the viewport, a slice, or the full page.
      sig do
        params(
          clear_popups: T::Boolean,
          color_scheme: ContextDev::WebScreenshotParams::ColorScheme::OrSymbol,
          country: ContextDev::WebScreenshotParams::Country::OrSymbol,
          direct_url: String,
          domain: String,
          full_screenshot:
            ContextDev::WebScreenshotParams::FullScreenshot::OrSymbol,
          handle_cookie_popup: T::Boolean,
          headers: T::Hash[Symbol, String],
          max_age_ms: T.nilable(Integer),
          page: ContextDev::WebScreenshotParams::Page::OrSymbol,
          scroll_offset: T.nilable(Integer),
          tags: T::Array[String],
          timeout_opts: ContextDev::WebScreenshotParams::TimeoutOpts::OrHash,
          viewport: ContextDev::WebScreenshotParams::Viewport::OrHash,
          wait_for_ms: T.nilable(Integer),
          zdr: ContextDev::WebScreenshotParams::Zdr::OrSymbol,
          request_options: ContextDev::RequestOptions::OrHash
        ).returns(ContextDev::Models::WebScreenshotResponse)
      end
      def screenshot(
        # Dismiss cookie banners and close other popups and overlays before capture.
        clear_popups: nil,
        # View the page in light or dark mode.
        color_scheme: nil,
        # Country to fetch from, as an ISO 3166-1 alpha-2 code.
        country: nil,
        # Exact URL to capture, such as `https://example.com/pricing`. Provide either
        # `domain` or `directUrl`, not both.
        direct_url: nil,
        # Domain to capture, such as `stripe.com`. Provide either `domain` or `directUrl`,
        # not both.
        domain: nil,
        # Capture the full scrollable page instead of only the viewport.
        full_screenshot: nil,
        # Dismiss cookie consent banners before capture.
        handle_cookie_popup: nil,
        # HTTP headers to send to the target origin, such as
        # `headers[Authorization]=Bearer token`. Requests with headers skip the cache and
        # return the image as a data URL.
        headers: nil,
        # Maximum age of a cached result, in milliseconds. `0` always fetches fresh.
        # Defaults to 1 day.
        max_age_ms: nil,
        # Capture this type of page instead of the home page. Context.dev finds it among
        # the domain's links, in 30 languages. Only with `domain`.
        page: nil,
        # Return the viewport-sized slice of the full page that starts this many pixels
        # from the top. Step by the viewport height, such as `0`, `1080`, `2160`, to walk
        # a long page. The last slice can be shorter. Overrides `fullScreenshot`.
        scroll_offset: nil,
        # Comma-separated labels, such as `production,team-alpha`. Filter usage and logs
        # by them.
        tags: nil,
        # How long to wait, and what to return when time runs out.
        timeout_opts: nil,
        # Browser viewport size in pixels.
        viewport: nil,
        # Time to wait after the page loads before capturing, in milliseconds. `0` waits
        # 500 ms. `timeoutOpts.milliseconds` must be at least 10000 ms longer, or the
        # request fails with `TIMEOUT_TOO_SHORT_FOR_WAIT`.
        wait_for_ms: nil,
        # `enabled` turns on zero data retention. Returns 403 `ZDR_NOT_ENABLED` unless
        # your organization has ZDR.
        zdr: nil,
        request_options: {}
      )
      end

      # Search the entire internet and get ranked results, with full-page Markdown or
      # just the passages that match your query. Filter by domain, freshness, country,
      # and language.
      #
      # Basic searches work without an API key, with rate limits. Markdown and
      # highlights need an API key.
      sig do
        params(
          query: String,
          country: ContextDev::WebSearchParams::Country::OrSymbol,
          description_max_characters: T.nilable(Integer),
          exclude_domains: T::Array[String],
          freshness: ContextDev::WebSearchParams::Freshness::OrSymbol,
          highlights_options:
            T.nilable(ContextDev::WebSearchParams::HighlightsOptions::OrHash),
          include_domains: T::Array[String],
          languages:
            T.any(
              ContextDev::WebSearchParams::Languages::OrSymbol,
              T::Array[
                ContextDev::WebSearchParams::Languages::UnionMember1::OrSymbol
              ]
            ),
          markdown_options:
            T.nilable(ContextDev::WebSearchParams::MarkdownOptions::OrHash),
          num_results: Integer,
          policies: T::Array[String],
          tags: T::Array[String],
          timeout_opts: ContextDev::WebSearchParams::TimeoutOpts::OrHash,
          zdr: ContextDev::WebSearchParams::Zdr::OrSymbol,
          request_options: ContextDev::RequestOptions::OrHash
        ).returns(ContextDev::Models::WebSearchResponse)
      end
      def search(
        # Search query. Accepts natural language and search operators such as `site:`,
        # `-site:`, `inurl:`, `intitle:`, quoted phrases, and `OR`.
        query:,
        # Localize results to this country, as an ISO 3166-1 alpha-2 code such as `us` or
        # `de`.
        country: nil,
        # Maximum length of each result's `description`, in characters.
        description_max_characters: nil,
        # Leave out results from these domains, such as `pinterest.com`.
        exclude_domains: nil,
        # Restrict results to content published within this window.
        freshness: nil,
        # Return the passages of each result that match the top-level `query`. Pages are
        # read with the `markdownOptions` settings.
        highlights_options: nil,
        # Only return results from these domains, such as `arxiv.org`.
        include_domains: nil,
        # Languages to return results in, as BCP 47 codes such as `en` or `de`, or `all`
        # for any language.
        languages: nil,
        # Scrape each result page to Markdown. Set `enabled` to `true` to turn it on.
        markdown_options: nil,
        # Number of results to return.
        num_results: nil,
        # IDs of access policies to apply. A URL must pass all of them. Access policies
        # must be enabled for your organization.
        policies: nil,
        # Labels for this request. Filter usage and logs by them in the dashboard or with
        # `GET /org/logs`.
        tags: nil,
        # How long to wait, and what to return when time runs out.
        timeout_opts: nil,
        # `enabled` turns on zero data retention. Returns 403 `ZDR_NOT_ENABLED` unless
        # your organization has ZDR.
        zdr: nil,
        request_options: {}
      )
      end

      # Give it one URL and get up to 500 pages back as clean Markdown. Control the
      # crawl by depth, path, and subdomain. Need more? Batches crawl up to 100,000.
      sig do
        params(
          url: String,
          country: ContextDev::WebWebCrawlMdParams::Country::OrSymbol,
          custom_proxy: ContextDev::WebWebCrawlMdParams::CustomProxy::OrHash,
          exclude_selectors: T.nilable(T::Array[String]),
          exclude_url_regex: String,
          follow_subdomains: T::Boolean,
          include_frames:
            T.any(
              T::Boolean,
              ContextDev::WebWebCrawlMdParams::IncludeFrames::OrSymbol
            ),
          include_images: T::Boolean,
          include_links: T::Boolean,
          include_selectors: T.nilable(T::Array[String]),
          max_age_ms: T.nilable(Integer),
          max_depth: Integer,
          max_pages: Integer,
          pdf: ContextDev::WebWebCrawlMdParams::Pdf::OrHash,
          policies: T::Array[String],
          settle_animations: T::Boolean,
          shorten_base64_images: T::Boolean,
          source_preference:
            T::Array[
              ContextDev::WebWebCrawlMdParams::SourcePreference::OrSymbol
            ],
          stop_after_ms: Integer,
          tags: T::Array[String],
          timeout_opts: ContextDev::WebWebCrawlMdParams::TimeoutOpts::OrHash,
          url_regex: String,
          use_main_content_only: T::Boolean,
          wait_for_ms: T.nilable(Integer),
          zdr: ContextDev::WebWebCrawlMdParams::Zdr::OrSymbol,
          request_options: ContextDev::RequestOptions::OrHash
        ).returns(ContextDev::Models::WebWebCrawlMdResponse)
      end
      def web_crawl_md(
        # Start URL, including `http://` or `https://`.
        url:,
        # Country to fetch from, as an ISO 3166-1 alpha-2 code.
        country: nil,
        # Your own HTTP proxy. Every page is fetched only through it, uncached. Can't be
        # combined with `country`.
        custom_proxy: nil,
        # Remove elements matching these CSS selectors. Overrides `includeSelectors`.
        exclude_selectors: nil,
        # Skip URLs matching this regex, even when they match `urlRegex`. The start URL is
        # always scraped.
        exclude_url_regex: nil,
        # Follow links to subdomains, such as `docs.example.com` from `example.com`.
        follow_subdomains: nil,
        # Which iframes to include in each page's Markdown. `auto` includes the ones that
        # hold page content and skips ads and widgets. `true` includes every iframe;
        # `false` includes none.
        include_frames: nil,
        # Include image references in the Markdown (`html-conversion` only).
        include_images: nil,
        # Keep link URLs in the Markdown (`html-conversion` only).
        include_links: nil,
        # Keep only elements matching these CSS selectors.
        include_selectors: nil,
        # Maximum age of a cached result, in milliseconds. `0` always fetches fresh.
        # Defaults to 1 day.
        max_age_ms: nil,
        # Maximum link depth from the start URL. `0` crawls only the start URL. Omit for
        # no depth limit.
        max_depth: nil,
        # Maximum number of pages to crawl.
        max_pages: nil,
        # Whether to parse PDFs and which pages to read.
        pdf: nil,
        # IDs of access policies to apply. A URL must pass all of them. Access policies
        # must be enabled for your organization.
        policies: nil,
        # Let CSS animations and transitions settle before reading each page.
        settle_animations: nil,
        # Shorten inline base64 image data (`html-conversion` only).
        shorten_base64_images: nil,
        # Where to get the Markdown, in order of preference. `html-conversion` converts
        # the page; `markdown-direct` uses Markdown the site publishes.
        source_preference: nil,
        # Time budget for the crawl, in milliseconds. When it runs out, you get the pages
        # collected so far.
        stop_after_ms: nil,
        # Labels for this request. Filter usage and logs by them in the dashboard or with
        # `GET /org/logs`.
        tags: nil,
        # How long to wait, and what to return when time runs out.
        timeout_opts: nil,
        # Only crawl URLs matching this regex.
        url_regex: nil,
        # Keep only the main content, without navigation, headers, footers, or sidebars.
        use_main_content_only: nil,
        # Time to wait after each page loads, in milliseconds. `timeoutOpts.milliseconds`
        # must be at least 10000 ms longer, or the request fails with
        # `TIMEOUT_TOO_SHORT_FOR_WAIT`.
        wait_for_ms: nil,
        # `enabled` turns on zero data retention. Returns 403 `ZDR_NOT_ENABLED` unless
        # your organization has ZDR.
        zdr: nil,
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
