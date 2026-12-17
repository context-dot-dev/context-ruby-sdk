# typed: strong

module ContextDev
  module Models
    class WebMapURLsParams < ContextDev::Internal::Type::BaseModel
      extend ContextDev::Internal::Type::RequestParameters::Converter
      include ContextDev::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(ContextDev::WebMapURLsParams, ContextDev::Internal::AnyHash)
        end

      # Domain to map, such as `stripe.com`.
      sig { returns(String) }
      attr_accessor :domain

      # Your own HTTP proxy. The site is fetched only through it, uncached.
      sig { returns(T.nilable(ContextDev::WebMapURLsParams::CustomProxy)) }
      attr_reader :custom_proxy

      sig do
        params(
          custom_proxy: ContextDev::WebMapURLsParams::CustomProxy::OrHash
        ).void
      end
      attr_writer :custom_proxy

      # Leave out URLs matching this regex, even when they match `urlRegex`.
      sig { returns(T.nilable(String)) }
      attr_reader :exclude_url_regex

      sig { params(exclude_url_regex: String).void }
      attr_writer :exclude_url_regex

      # HTTP headers to send to the site. Credentials such as `Cookie` or
      # `Authorization` skip the cache.
      sig { returns(T.nilable(T::Hash[Symbol, String])) }
      attr_reader :headers

      sig { params(headers: T::Hash[Symbol, String]).void }
      attr_writer :headers

      # Include URLs on subdomains.
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :include_subdomains

      sig { params(include_subdomains: T::Boolean).void }
      attr_writer :include_subdomains

      # Maximum age of a cached result, in milliseconds. `0` always fetches fresh.
      # Defaults to 2 days.
      sig { returns(T.nilable(Integer)) }
      attr_accessor :max_age_ms

      # Maximum number of URLs to return.
      sig { returns(T.nilable(Integer)) }
      attr_reader :max_links

      sig { params(max_links: Integer).void }
      attr_writer :max_links

      # Comma-separated IDs of access policies to apply. A URL must pass all of them.
      # Access policies must be enabled for your organization.
      sig { returns(T.nilable(T::Array[String])) }
      attr_reader :policies

      sig { params(policies: T::Array[String]).void }
      attr_writer :policies

      # Topic or phrase to look for. Returns matching URLs, most relevant first. Adds 1
      # credit.
      sig { returns(T.nilable(String)) }
      attr_reader :search

      sig { params(search: String).void }
      attr_writer :search

      # Use this sitemap instead of discovering one. Must be on the domain or a
      # subdomain.
      sig { returns(T.nilable(String)) }
      attr_reader :sitemap_url

      sig { params(sitemap_url: String).void }
      attr_writer :sitemap_url

      # Comma-separated labels, such as `production,team-alpha`. Filter usage and logs
      # by them.
      sig { returns(T.nilable(T::Array[String])) }
      attr_reader :tags

      sig { params(tags: T::Array[String]).void }
      attr_writer :tags

      # How long to wait, and what to return when time runs out.
      sig { returns(T.nilable(ContextDev::WebMapURLsParams::TimeoutOpts)) }
      attr_reader :timeout_opts

      sig do
        params(
          timeout_opts: ContextDev::WebMapURLsParams::TimeoutOpts::OrHash
        ).void
      end
      attr_writer :timeout_opts

      # Only return URLs matching this regex. Only matches count toward `maxLinks`.
      sig { returns(T.nilable(String)) }
      attr_reader :url_regex

      sig { params(url_regex: String).void }
      attr_writer :url_regex

      # `enabled` turns on zero data retention. Returns 403 `ZDR_NOT_ENABLED` unless
      # your organization has ZDR.
      sig { returns(T.nilable(ContextDev::WebMapURLsParams::Zdr::OrSymbol)) }
      attr_reader :zdr

      sig { params(zdr: ContextDev::WebMapURLsParams::Zdr::OrSymbol).void }
      attr_writer :zdr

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
        ).returns(T.attached_class)
      end
      def self.new(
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

      sig do
        override.returns(
          {
            domain: String,
            custom_proxy: ContextDev::WebMapURLsParams::CustomProxy,
            exclude_url_regex: String,
            headers: T::Hash[Symbol, String],
            include_subdomains: T::Boolean,
            max_age_ms: T.nilable(Integer),
            max_links: Integer,
            policies: T::Array[String],
            search: String,
            sitemap_url: String,
            tags: T::Array[String],
            timeout_opts: ContextDev::WebMapURLsParams::TimeoutOpts,
            url_regex: String,
            zdr: ContextDev::WebMapURLsParams::Zdr::OrSymbol,
            request_options: ContextDev::RequestOptions
          }
        )
      end
      def to_hash
      end

      class CustomProxy < ContextDev::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              ContextDev::WebMapURLsParams::CustomProxy,
              ContextDev::Internal::AnyHash
            )
          end

        # Public hostname or IPv4 address of the proxy, without protocol or port.
        sig { returns(String) }
        attr_accessor :host

        # Port the proxy listens on, from 1 to 65535.
        sig { returns(Integer) }
        attr_accessor :port

        # Password for proxy authentication, if it needs one.
        sig { returns(T.nilable(String)) }
        attr_reader :password

        sig { params(password: String).void }
        attr_writer :password

        # Username for proxy authentication, if it needs one.
        sig { returns(T.nilable(String)) }
        attr_reader :username

        sig { params(username: String).void }
        attr_writer :username

        # Your own HTTP proxy. The site is fetched only through it, uncached.
        sig do
          params(
            host: String,
            port: Integer,
            password: String,
            username: String
          ).returns(T.attached_class)
        end
        def self.new(
          # Public hostname or IPv4 address of the proxy, without protocol or port.
          host:,
          # Port the proxy listens on, from 1 to 65535.
          port:,
          # Password for proxy authentication, if it needs one.
          password: nil,
          # Username for proxy authentication, if it needs one.
          username: nil
        )
        end

        sig do
          override.returns(
            { host: String, port: Integer, password: String, username: String }
          )
        end
        def to_hash
        end
      end

      class TimeoutOpts < ContextDev::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              ContextDev::WebMapURLsParams::TimeoutOpts,
              ContextDev::Internal::AnyHash
            )
          end

        # Time limit in milliseconds.
        sig { returns(Integer) }
        attr_accessor :milliseconds

        # `fail` returns 408 at the deadline. `return-partial` returns whatever finished
        # in time.
        sig do
          returns(
            T.nilable(
              ContextDev::WebMapURLsParams::TimeoutOpts::Behavior::OrSymbol
            )
          )
        end
        attr_reader :behavior

        sig do
          params(
            behavior:
              ContextDev::WebMapURLsParams::TimeoutOpts::Behavior::OrSymbol
          ).void
        end
        attr_writer :behavior

        # How long to wait, and what to return when time runs out.
        sig do
          params(
            milliseconds: Integer,
            behavior:
              ContextDev::WebMapURLsParams::TimeoutOpts::Behavior::OrSymbol
          ).returns(T.attached_class)
        end
        def self.new(
          # Time limit in milliseconds.
          milliseconds:,
          # `fail` returns 408 at the deadline. `return-partial` returns whatever finished
          # in time.
          behavior: nil
        )
        end

        sig do
          override.returns(
            {
              milliseconds: Integer,
              behavior:
                ContextDev::WebMapURLsParams::TimeoutOpts::Behavior::OrSymbol
            }
          )
        end
        def to_hash
        end

        # `fail` returns 408 at the deadline. `return-partial` returns whatever finished
        # in time.
        module Behavior
          extend ContextDev::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, ContextDev::WebMapURLsParams::TimeoutOpts::Behavior)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          FAIL =
            T.let(
              :fail,
              ContextDev::WebMapURLsParams::TimeoutOpts::Behavior::TaggedSymbol
            )
          RETURN_PARTIAL =
            T.let(
              :"return-partial",
              ContextDev::WebMapURLsParams::TimeoutOpts::Behavior::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                ContextDev::WebMapURLsParams::TimeoutOpts::Behavior::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end
      end

      # `enabled` turns on zero data retention. Returns 403 `ZDR_NOT_ENABLED` unless
      # your organization has ZDR.
      module Zdr
        extend ContextDev::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias { T.all(Symbol, ContextDev::WebMapURLsParams::Zdr) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        ENABLED =
          T.let(:enabled, ContextDev::WebMapURLsParams::Zdr::TaggedSymbol)
        DISABLED =
          T.let(:disabled, ContextDev::WebMapURLsParams::Zdr::TaggedSymbol)

        sig do
          override.returns(
            T::Array[ContextDev::WebMapURLsParams::Zdr::TaggedSymbol]
          )
        end
        def self.values
        end
      end
    end
  end
end
