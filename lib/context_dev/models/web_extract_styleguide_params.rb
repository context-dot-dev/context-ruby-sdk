# frozen_string_literal: true

module ContextDev
  module Models
    # @see ContextDev::Resources::Web#extract_styleguide
    class WebExtractStyleguideParams < ContextDev::Internal::Type::BaseModel
      extend ContextDev::Internal::Type::RequestParameters::Converter
      include ContextDev::Internal::Type::RequestParameters

      # @!attribute color_scheme
      #   Emulate a light or dark color scheme. Each scheme is cached separately.
      #
      #   @return [Symbol, ContextDev::Models::WebExtractStyleguideParams::ColorScheme, nil]
      optional :color_scheme, enum: -> { ContextDev::WebExtractStyleguideParams::ColorScheme }

      # @!attribute direct_url
      #   Exact page URL to analyze. Provide either `domain` or `directUrl`, not both.
      #
      #   @return [String, nil]
      optional :direct_url, String

      # @!attribute domain
      #   Domain to analyze, such as `stripe.com`. Provide either `domain` or `directUrl`,
      #   not both.
      #
      #   @return [String, nil]
      optional :domain, String

      # @!attribute max_age_ms
      #   Maximum age of a cached result, in milliseconds. `0` always fetches fresh.
      #   Defaults to 90 days, capped at 1 year.
      #
      #   @return [Integer, nil]
      optional :max_age_ms, Integer, nil?: true

      # @!attribute policies
      #   Comma-separated IDs of access policies to apply. A URL must pass all of them.
      #   Access policies must be enabled for your organization.
      #
      #   @return [Array<String>, nil]
      optional :policies, ContextDev::Internal::Type::ArrayOf[String]

      # @!attribute tags
      #   Comma-separated labels, such as `production,team-alpha`. Filter usage and logs
      #   by them.
      #
      #   @return [Array<String>, nil]
      optional :tags, ContextDev::Internal::Type::ArrayOf[String]

      # @!attribute timeout_opts
      #   How long to wait, and what to return when time runs out.
      #
      #   @return [ContextDev::Models::WebExtractStyleguideParams::TimeoutOpts, nil]
      optional :timeout_opts, -> { ContextDev::WebExtractStyleguideParams::TimeoutOpts }

      # @!attribute zdr
      #   `enabled` keeps this request out of logs and traces, and its content out of
      #   usage logs. Brand data and hosted assets may still be stored. Needs ZDR on your
      #   organization, or returns 403 `ZDR_NOT_ENABLED`.
      #
      #   @return [Symbol, ContextDev::Models::WebExtractStyleguideParams::Zdr, nil]
      optional :zdr, enum: -> { ContextDev::WebExtractStyleguideParams::Zdr }

      # @!method initialize(color_scheme: nil, direct_url: nil, domain: nil, max_age_ms: nil, policies: nil, tags: nil, timeout_opts: nil, zdr: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {ContextDev::Models::WebExtractStyleguideParams} for more details.
      #
      #   @param color_scheme [Symbol, ContextDev::Models::WebExtractStyleguideParams::ColorScheme] Emulate a light or dark color scheme. Each scheme is cached separately.
      #
      #   @param direct_url [String] Exact page URL to analyze. Provide either `domain` or `directUrl`, not both.
      #
      #   @param domain [String] Domain to analyze, such as `stripe.com`. Provide either `domain` or `directUrl`,
      #
      #   @param max_age_ms [Integer, nil] Maximum age of a cached result, in milliseconds. `0` always fetches fresh. Defau
      #
      #   @param policies [Array<String>] Comma-separated IDs of access policies to apply. A URL must pass all of them. Ac
      #
      #   @param tags [Array<String>] Comma-separated labels, such as `production,team-alpha`. Filter usage and logs b
      #
      #   @param timeout_opts [ContextDev::Models::WebExtractStyleguideParams::TimeoutOpts] How long to wait, and what to return when time runs out.
      #
      #   @param zdr [Symbol, ContextDev::Models::WebExtractStyleguideParams::Zdr] `enabled` keeps this request out of logs and traces, and its content out of usag
      #
      #   @param request_options [ContextDev::RequestOptions, Hash{Symbol=>Object}]

      # Emulate a light or dark color scheme. Each scheme is cached separately.
      module ColorScheme
        extend ContextDev::Internal::Type::Enum

        LIGHT = :light
        DARK = :dark

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      class TimeoutOpts < ContextDev::Internal::Type::BaseModel
        # @!attribute milliseconds
        #   Time limit in milliseconds.
        #
        #   @return [Integer]
        required :milliseconds, Integer

        # @!attribute behavior
        #   `fail` returns 408 at the deadline. `return-partial` returns whatever finished
        #   in time. `return-partial` requires at least 5000 ms. On `POST /web/scrape`, a
        #   single late output fails with `REQUEST_TIMEOUT` inside a 200 response either
        #   way.
        #
        #   @return [Symbol, ContextDev::Models::WebExtractStyleguideParams::TimeoutOpts::Behavior, nil]
        optional :behavior, enum: -> { ContextDev::WebExtractStyleguideParams::TimeoutOpts::Behavior }

        # @!method initialize(milliseconds:, behavior: nil)
        #   Some parameter documentations has been truncated, see
        #   {ContextDev::Models::WebExtractStyleguideParams::TimeoutOpts} for more details.
        #
        #   How long to wait, and what to return when time runs out.
        #
        #   @param milliseconds [Integer] Time limit in milliseconds.
        #
        #   @param behavior [Symbol, ContextDev::Models::WebExtractStyleguideParams::TimeoutOpts::Behavior] `fail` returns 408 at the deadline. `return-partial` returns whatever finished i

        # `fail` returns 408 at the deadline. `return-partial` returns whatever finished
        # in time. `return-partial` requires at least 5000 ms. On `POST /web/scrape`, a
        # single late output fails with `REQUEST_TIMEOUT` inside a 200 response either
        # way.
        #
        # @see ContextDev::Models::WebExtractStyleguideParams::TimeoutOpts#behavior
        module Behavior
          extend ContextDev::Internal::Type::Enum

          FAIL = :fail
          RETURN_PARTIAL = :"return-partial"

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end

      # `enabled` keeps this request out of logs and traces, and its content out of
      # usage logs. Brand data and hosted assets may still be stored. Needs ZDR on your
      # organization, or returns 403 `ZDR_NOT_ENABLED`.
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
