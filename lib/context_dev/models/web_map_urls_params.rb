# frozen_string_literal: true

module ContextDev
  module Models
    # @see ContextDev::Resources::Web#map_urls
    class WebMapURLsParams < ContextDev::Internal::Type::BaseModel
      extend ContextDev::Internal::Type::RequestParameters::Converter
      include ContextDev::Internal::Type::RequestParameters

      # @!attribute domain
      #   Domain to map, such as `stripe.com`.
      #
      #   @return [String]
      required :domain, String

      # @!attribute custom_proxy
      #   Your own HTTP proxy. The site is fetched only through it and skips the cache.
      #
      #   @return [ContextDev::Models::WebMapURLsParams::CustomProxy, nil]
      optional :custom_proxy, -> { ContextDev::WebMapURLsParams::CustomProxy }

      # @!attribute exclude_url_regex
      #   Leave out URLs matching this regex, even when they match `urlRegex`.
      #
      #   @return [String, nil]
      optional :exclude_url_regex, String

      # @!attribute headers
      #   HTTP headers to send to the target site. Headers that carry credentials, such as
      #   `Cookie` or `Authorization`, skip the cache.
      #
      #   @return [Hash{Symbol=>String}, nil]
      optional :headers, ContextDev::Internal::Type::HashOf[String]

      # @!attribute include_subdomains
      #   Include URLs on subdomains.
      #
      #   @return [Boolean, nil]
      optional :include_subdomains, ContextDev::Internal::Type::Boolean

      # @!attribute max_age_ms
      #   Maximum cache age in milliseconds. Defaults to 2 days (172800000 ms). Maximum: 1
      #   year (31536000000 ms). `0` fetches fresh.
      #
      #   @return [Integer, nil]
      optional :max_age_ms, Integer, nil?: true

      # @!attribute max_links
      #   Maximum number of URLs to return.
      #
      #   @return [Integer, nil]
      optional :max_links, Integer

      # @!attribute policies
      #   Comma-separated access policy IDs to apply; each URL must pass all of them.
      #   Requires access policies enabled for your organization; otherwise returns
      #   `ACCESS_POLICIES_NOT_ENABLED`.
      #
      #   @return [Array<String>, nil]
      optional :policies, ContextDev::Internal::Type::ArrayOf[String]

      # @!attribute search
      #   Filter URLs by a topic or phrase, most relevant first.
      #
      #   @return [String, nil]
      optional :search, String

      # @!attribute sitemap_url
      #   Fetch this sitemap instead of discovering sitemaps. Must belong to the domain or
      #   a subdomain.
      #
      #   @return [String, nil]
      optional :sitemap_url, String

      # @!attribute tags
      #   Comma-separated labels for this request, such as `production,team-alpha`. Filter
      #   usage and request logs by them.
      #
      #   @return [Array<String>, nil]
      optional :tags, ContextDev::Internal::Type::ArrayOf[String]

      # @!attribute timeout_opts
      #   Request deadline and what to return when it passes.
      #
      #   @return [ContextDev::Models::WebMapURLsParams::TimeoutOpts, nil]
      optional :timeout_opts, -> { ContextDev::WebMapURLsParams::TimeoutOpts }

      # @!attribute url_regex
      #   Only return URLs matching this regex. Only matches count toward `maxLinks`.
      #
      #   @return [String, nil]
      optional :url_regex, String

      # @!attribute zdr
      #   `enabled` turns on zero data retention. Returns 403 `ZDR_NOT_ENABLED` unless
      #   your organization has ZDR.
      #
      #   @return [Symbol, ContextDev::Models::WebMapURLsParams::Zdr, nil]
      optional :zdr, enum: -> { ContextDev::WebMapURLsParams::Zdr }

      # @!method initialize(domain:, custom_proxy: nil, exclude_url_regex: nil, headers: nil, include_subdomains: nil, max_age_ms: nil, max_links: nil, policies: nil, search: nil, sitemap_url: nil, tags: nil, timeout_opts: nil, url_regex: nil, zdr: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {ContextDev::Models::WebMapURLsParams} for more details.
      #
      #   @param domain [String] Domain to map, such as `stripe.com`.
      #
      #   @param custom_proxy [ContextDev::Models::WebMapURLsParams::CustomProxy] Your own HTTP proxy. The site is fetched only through it and skips the cache.
      #
      #   @param exclude_url_regex [String] Leave out URLs matching this regex, even when they match `urlRegex`.
      #
      #   @param headers [Hash{Symbol=>String}] HTTP headers to send to the target site. Headers that carry credentials, such as
      #
      #   @param include_subdomains [Boolean] Include URLs on subdomains.
      #
      #   @param max_age_ms [Integer, nil] Maximum cache age in milliseconds. Defaults to 2 days (172800000 ms). Maximum: 1
      #
      #   @param max_links [Integer] Maximum number of URLs to return.
      #
      #   @param policies [Array<String>] Comma-separated access policy IDs to apply; each URL must pass all of them. Requ
      #
      #   @param search [String] Filter URLs by a topic or phrase, most relevant first.
      #
      #   @param sitemap_url [String] Fetch this sitemap instead of discovering sitemaps. Must belong to the domain or
      #
      #   @param tags [Array<String>] Comma-separated labels for this request, such as `production,team-alpha`. Filter
      #
      #   @param timeout_opts [ContextDev::Models::WebMapURLsParams::TimeoutOpts] Request deadline and what to return when it passes.
      #
      #   @param url_regex [String] Only return URLs matching this regex. Only matches count toward `maxLinks`.
      #
      #   @param zdr [Symbol, ContextDev::Models::WebMapURLsParams::Zdr] `enabled` turns on zero data retention. Returns 403 `ZDR_NOT_ENABLED` unless you
      #
      #   @param request_options [ContextDev::RequestOptions, Hash{Symbol=>Object}]

      class CustomProxy < ContextDev::Internal::Type::BaseModel
        # @!attribute host
        #   Public hostname or IPv4 address of the proxy, without protocol or port.
        #
        #   @return [String]
        required :host, String

        # @!attribute port
        #   Port the proxy listens on, from 1 to 65535.
        #
        #   @return [Integer]
        required :port, Integer

        # @!attribute password
        #   Password for proxy authentication, if it needs one.
        #
        #   @return [String, nil]
        optional :password, String

        # @!attribute username
        #   Username for proxy authentication, if it needs one.
        #
        #   @return [String, nil]
        optional :username, String

        # @!method initialize(host:, port:, password: nil, username: nil)
        #   Your own HTTP proxy. The site is fetched only through it and skips the cache.
        #
        #   @param host [String] Public hostname or IPv4 address of the proxy, without protocol or port.
        #
        #   @param port [Integer] Port the proxy listens on, from 1 to 65535.
        #
        #   @param password [String] Password for proxy authentication, if it needs one.
        #
        #   @param username [String] Username for proxy authentication, if it needs one.
      end

      class TimeoutOpts < ContextDev::Internal::Type::BaseModel
        # @!attribute milliseconds
        #   Deadline in milliseconds.
        #
        #   @return [Integer]
        required :milliseconds, Integer

        # @!attribute behavior
        #   `fail` returns 408 at the deadline. `return-partial` returns the results
        #   collected so far and marks the response as partial.
        #
        #   @return [Symbol, ContextDev::Models::WebMapURLsParams::TimeoutOpts::Behavior, nil]
        optional :behavior, enum: -> { ContextDev::WebMapURLsParams::TimeoutOpts::Behavior }

        # @!method initialize(milliseconds:, behavior: nil)
        #   Some parameter documentations has been truncated, see
        #   {ContextDev::Models::WebMapURLsParams::TimeoutOpts} for more details.
        #
        #   Request deadline and what to return when it passes.
        #
        #   @param milliseconds [Integer] Deadline in milliseconds.
        #
        #   @param behavior [Symbol, ContextDev::Models::WebMapURLsParams::TimeoutOpts::Behavior] `fail` returns 408 at the deadline. `return-partial` returns the results collect

        # `fail` returns 408 at the deadline. `return-partial` returns the results
        # collected so far and marks the response as partial.
        #
        # @see ContextDev::Models::WebMapURLsParams::TimeoutOpts#behavior
        module Behavior
          extend ContextDev::Internal::Type::Enum

          FAIL = :fail
          RETURN_PARTIAL = :"return-partial"

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end

      # `enabled` turns on zero data retention. Returns 403 `ZDR_NOT_ENABLED` unless
      # your organization has ZDR.
      module Zdr
        extend ContextDev::Internal::Type::Enum

        ENABLED = :enabled
        DISABLED = :disabled

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
