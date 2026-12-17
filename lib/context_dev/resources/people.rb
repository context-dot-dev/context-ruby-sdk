# frozen_string_literal: true

module ContextDev
  module Resources
    # Search 1 billion people, or turn a work email or profile URL into a full
    # professional profile.
    class People
      # Some parameter documentations has been truncated, see
      # {ContextDev::Models::PersonEnrichParams} for more details.
      #
      # Turn a work email, profile URL, or name into a full professional profile, with
      # work history, education, and a match score from 0 to 100.
      #
      # You always get the best candidate, even a weak one, so set a score threshold.
      # `not_found` results are free.
      #
      # @overload enrich(company: nil, education: nil, email: nil, location: nil, name: nil, social_urls: nil, tags: nil, timeout_opts: nil, zdr: nil, request_options: {})
      #
      # @param company [ContextDev::Models::PersonEnrichParams::Company] Company associated with the person. Send a `name`, a `domain`, or both.
      #
      # @param education [Array<ContextDev::Models::PersonEnrichParams::Education>] Education history to help distinguish people with similar names.
      #
      # @param email [String] Work email address of the person. Free and disposable email providers return 422
      #
      # @param location [ContextDev::Models::PersonEnrichParams::Location] Location associated with the person. Send at least one of `city`, `region`, or `
      #
      # @param name [ContextDev::Models::PersonEnrichParams::Name] Name of the person. Without an email or profile URL, send `first`, `last`, and `
      #
      # @param social_urls [Array<String>] Public profile URLs for the person. One is enough to identify them.
      #
      # @param tags [Array<String>] Labels for this request. Filter usage and logs by them in the dashboard or with
      #
      # @param timeout_opts [ContextDev::Models::PersonEnrichParams::TimeoutOpts] How long to wait, and what to return when time runs out.
      #
      # @param zdr [Symbol, ContextDev::Models::PersonEnrichParams::Zdr] `enabled` turns on zero data retention. Returns 403 `ZDR_NOT_ENABLED` unless you
      #
      # @param request_options [ContextDev::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [ContextDev::Models::PersonEnrichResponse]
      #
      # @see ContextDev::Models::PersonEnrichParams
      def enrich(params = {})
        parsed, options = ContextDev::PersonEnrichParams.dump_request(params)
        @client.request(
          method: :post,
          path: "people/enrich",
          body: parsed,
          model: ContextDev::Models::PersonEnrichResponse,
          options: options
        )
      end

      # Search 1 billion people in plain language, such as
      # `VPs of sales at solar companies in California`, or with exact filters. Get
      # their role, employer, skills, and profiles.
      #
      # Pages with no matches are free.
      #
      # @overload search(body:, request_options: {})
      #
      # @param body [ContextDev::Models::PersonSearchParams::Body::Semantic, ContextDev::Models::PersonSearchParams::Body::Explicit] Find people from a plain-language description.
      #
      # @param request_options [ContextDev::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [ContextDev::Models::PersonSearchResponse]
      #
      # @see ContextDev::Models::PersonSearchParams
      def search(params)
        parsed, options = ContextDev::PersonSearchParams.dump_request(params)
        @client.request(
          method: :post,
          path: "people/search",
          body: parsed[:body],
          model: ContextDev::Models::PersonSearchResponse,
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
