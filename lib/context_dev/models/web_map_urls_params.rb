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
      #   Your own HTTP proxy. The site is fetched only through it, uncached.
      #
      #   @return [ContextDev::Models::WebMapURLsParams::CustomProxy, nil]
      optional :custom_proxy, -> { ContextDev::WebMapURLsParams::CustomProxy }

      # @!attribute exclude_url_regex
      #   Leave out URLs matching this regex, even when they match `urlRegex`.
      #
      #   @return [String, nil]
      optional :exclude_url_regex, String

      # @!attribute headers
      #   HTTP headers to send to the site. Credentials such as `Cookie` or
      #   `Authorization` skip the cache.
      #
      #   @return [Hash{Symbol=>String}, nil]
      optional :headers, ContextDev::Internal::Type::HashOf[String]

      # @!attribute include_subdomains
      #   Include URLs on subdomains.
      #
      #   @return [Boolean, nil]
      optional :include_subdomains, ContextDev::Internal::Type::Boolean

      # @!attribute max_age_ms
      #   Maximum age of a cached result, in milliseconds. `0` always fetches fresh.
      #   Defaults to 2 days.
      #
      #   @return [Integer, nil]
      optional :max_age_ms, Integer, nil?: true

      # @!attribute max_links
      #   Maximum number of URLs to return.
      #
      #   @return [Integer, nil]
      optional :max_links, Integer

      # @!attribute policies
      #   Comma-separated IDs of access policies to apply. A URL must pass all of them.
      #   Access policies must be enabled for your organization.
      #
      #   @return [Array<String>, nil]
      optional :policies, ContextDev::Internal::Type::ArrayOf[String]

      # @!attribute search
      #   Topic or phrase to look for. Returns matching URLs, most relevant first. Adds 1
      #   credit.
      #
      #   @return [String, nil]
      optional :search, String

      # @!attribute sitemap_url
      #   Use this sitemap instead of discovering one. Must be on the domain or a
      #   subdomain.
      #
      #   @return [String, nil]
      optional :sitemap_url, String

      # @!attribute tags
      #   Comma-separated labels, such as `production,team-alpha`. Filter usage and logs
      #   by them.
      #
      #   @return [Array<String>, nil]
      optional :tags, ContextDev::Internal::Type::ArrayOf[String]

      # @!attribute timeout_opts
      #   How long to wait, and what to return when time runs out.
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
      #   @param custom_proxy [ContextDev::Models::WebMapURLsParams::CustomProxy] Your own HTTP proxy. The site is fetched only through it, uncached.
      #
      #   @param exclude_url_regex [String] Leave out URLs matching this regex, even when they match `urlRegex`.
      #
      #   @param headers [Hash{Symbol=>String}] HTTP headers to send to the site. Credentials such as `Cookie` or `Authorization
      #
      #   @param include_subdomains [Boolean] Include URLs on subdomains.
      #
      #   @param max_age_ms [Integer, nil] Maximum age of a cached result, in milliseconds. `0` always fetches fresh. Defau
      #
      #   @param max_links [Integer] Maximum number of URLs to return.
      #
      #   @param policies [Array<String>] Comma-separated IDs of access policies to apply. A URL must pass all of them. Ac
      #
      #   @param search [String] Topic or phrase to look for. Returns matching URLs, most relevant first. Adds 1
      #
      #   @param sitemap_url [String] Use this sitemap instead of discovering one. Must be on the domain or a subdomai
      #
      #   @param tags [Array<String>] Comma-separated labels, such as `production,team-alpha`. Filter usage and logs b
      #
      #   @param timeout_opts [ContextDev::Models::WebMapURLsParams::TimeoutOpts] How long to wait, and what to return when time runs out.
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
        #   Your own HTTP proxy. The site is fetched only through it, uncached.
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
        #   Time limit in milliseconds.
        #
        #   @return [Integer]
        required :milliseconds, Integer

        # @!attribute behavior
        #   `fail` returns 408 at the deadline. `return-partial` returns whatever finished
        #   in time.
        #
        #   @return [Symbol, ContextDev::Models::WebMapURLsParams::TimeoutOpts::Behavior, nil]
        optional :behavior, enum: -> { ContextDev::WebMapURLsParams::TimeoutOpts::Behavior }

        # @!method initialize(milliseconds:, behavior: nil)
        #   Some parameter documentations has been truncated, see
        #   {ContextDev::Models::WebMapURLsParams::TimeoutOpts} for more details.
        #
        #   How long to wait, and what to return when time runs out.
        #
        #   @param milliseconds [Integer] Time limit in milliseconds.
        #
        #   @param behavior [Symbol, ContextDev::Models::WebMapURLsParams::TimeoutOpts::Behavior] `fail` returns 408 at the deadline. `return-partial` returns whatever finished i

        # `fail` returns 408 at the deadline. `return-partial` returns whatever finished
        # in time.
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
