# typed: strong

module ContextDev
  module Resources
    # See what your organization sent, what came back, and what it cost.
    class Logs
      # Open any request to see what you sent, what came back, how long it took, and
      # what it cost.
      #
      # New requests take a few seconds to appear. If you get a 404 `NOT_FOUND` right
      # after a request, retry shortly.
      sig do
        params(
          request_id: String,
          request_options: ContextDev::RequestOptions::OrHash
        ).returns(ContextDev::Models::LogRetrieveResponse)
      end
      def retrieve(
        # ID of the request, from its response's `request_id` or `X-Request-Id` header.
        request_id,
        request_options: {}
      )
      end

      # See your organization's API requests in one searchable feed, newest first.
      # Filter by endpoint, key, status, error, tag, or text. Includes batches and
      # monitor runs.
      sig do
        params(
          error_code: String,
          errors_only: T::Boolean,
          from: Time,
          key_id: String,
          limit: Integer,
          page: Integer,
          path: String,
          search: String,
          status_code: Integer,
          tags: String,
          to: Time,
          request_options: ContextDev::RequestOptions::OrHash
        ).returns(ContextDev::Models::LogListResponse)
      end
      def list(
        # Filter by the `error_code` returned in the response.
        error_code: nil,
        # Return only requests that failed with a 4xx or 5xx status.
        errors_only: nil,
        # Return requests at or after this time. Defaults to 24 hours before `to`.
        from: nil,
        # Filter by the ID of the API key that made the request.
        key_id: nil,
        # Maximum number of log entries to return per page.
        limit: nil,
        # Page number, starting at 1.
        page: nil,
        # Filter by endpoint path, with or without the `/v1` prefix.
        path: nil,
        # Text to find in the request query or body, such as a domain. Not case-sensitive.
        search: nil,
        # Filter by exact HTTP status code.
        status_code: nil,
        # Comma-separated tags. Returns requests that have any of them. Up to 20.
        tags: nil,
        # Return requests at or before this time. Defaults to now.
        to: nil,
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
