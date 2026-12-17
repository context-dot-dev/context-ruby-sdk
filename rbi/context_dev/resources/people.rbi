# typed: strong

module ContextDev
  module Resources
    # Search 1 billion people, or turn a work email or profile URL into a full
    # professional profile.
    class People
      # Turn a work email, profile URL, or name into a full professional profile, with
      # work history, education, and a match score from 0 to 100.
      #
      # You always get the best candidate, even a weak one, so set a score threshold.
      # `not_found` results are free.
      sig do
        params(
          company: ContextDev::PersonEnrichParams::Company::OrHash,
          education:
            T::Array[ContextDev::PersonEnrichParams::Education::OrHash],
          email: String,
          location: ContextDev::PersonEnrichParams::Location::OrHash,
          name: ContextDev::PersonEnrichParams::Name::OrHash,
          social_urls: T::Array[String],
          tags: T::Array[String],
          timeout_opts: ContextDev::PersonEnrichParams::TimeoutOpts::OrHash,
          zdr: ContextDev::PersonEnrichParams::Zdr::OrSymbol,
          request_options: ContextDev::RequestOptions::OrHash
        ).returns(ContextDev::Models::PersonEnrichResponse)
      end
      def enrich(
        # Company associated with the person. Send a `name`, a `domain`, or both.
        company: nil,
        # Education history to help distinguish people with similar names.
        education: nil,
        # Work email address of the person. Free and disposable email providers
        # return 422.
        email: nil,
        # Location associated with the person. Send at least one of `city`, `region`, or
        # `country`.
        location: nil,
        # Name of the person. Without an email or profile URL, send `first`, `last`, and
        # `company`, `education`, or `location`.
        name: nil,
        # Public profile URLs for the person. One is enough to identify them.
        social_urls: nil,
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

      # Search 1 billion people in plain language, such as
      # `VPs of sales at solar companies in California`, or with exact filters. Get
      # their role, employer, skills, and profiles.
      #
      # Pages with no matches are free.
      sig do
        params(
          body:
            T.any(
              ContextDev::PersonSearchParams::Body::Semantic::OrHash,
              ContextDev::PersonSearchParams::Body::Explicit::OrHash
            ),
          request_options: ContextDev::RequestOptions::OrHash
        ).returns(ContextDev::Models::PersonSearchResponse)
      end
      def search(
        # Find people from a plain-language description.
        body:,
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
