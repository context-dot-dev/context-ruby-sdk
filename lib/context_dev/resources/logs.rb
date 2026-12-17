# frozen_string_literal: true

module ContextDev
  module Resources
    # See what your organization sent, what came back, and what it cost.
    class Logs
      # Open any request to see what you sent, what came back, how long it took, and
      # what it cost.
      #
      # New requests take a few seconds to appear. If you get a 404 `NOT_FOUND` right
      # after a request, retry shortly.
      #
      # @overload retrieve(request_id, request_options: {})
      #
      # @param request_id [String] ID of the request, from its response's `request_id` or `X-Request-Id` header.
      #
      # @param request_options [ContextDev::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [ContextDev::Models::LogRetrieveResponse]
      #
      # @see ContextDev::Models::LogRetrieveParams
      def retrieve(request_id, params = {})
        @client.request(
          method: :get,
          path: ["org/logs/%1$s", request_id],
          model: ContextDev::Models::LogRetrieveResponse,
          options: params[:request_options]
        )
      end

      # Some parameter documentations has been truncated, see
      # {ContextDev::Models::LogListParams} for more details.
      #
      # See your organization's API requests in one searchable feed, newest first.
      # Filter by endpoint, key, status, error, tag, or text. Includes batches and
      # monitor runs.
      #
      # @overload list(error_code: nil, errors_only: nil, from: nil, key_id: nil, limit: nil, page: nil, path: nil, search: nil, status_code: nil, tags: nil, to: nil, request_options: {})
      #
      # @param error_code [String] Filter by the `error_code` returned in the response.
      #
      # @param errors_only [Boolean] Return only requests that failed with a 4xx or 5xx status.
      #
      # @param from [Time] Return requests at or after this time. Defaults to 24 hours before `to`.
      #
      # @param key_id [String] Filter by the ID of the API key that made the request.
      #
      # @param limit [Integer] Maximum number of log entries to return per page.
      #
      # @param page [Integer] Page number, starting at 1.
      #
      # @param path [String] Filter by endpoint path, with or without the `/v1` prefix.
      #
      # @param search [String] Text to find in the request query or body, such as a domain. Not case-sensitive.
      #
      # @param status_code [Integer] Filter by exact HTTP status code.
      #
      # @param tags [String] Comma-separated tags. Returns requests that have any of them. Up to 20.
      #
      # @param to [Time] Return requests at or before this time. Defaults to now.
      #
      # @param request_options [ContextDev::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [ContextDev::Models::LogListResponse]
      #
      # @see ContextDev::Models::LogListParams
      def list(params = {})
        parsed, options = ContextDev::LogListParams.dump_request(params)
        query = ContextDev::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: "org/logs",
          query: query,
          model: ContextDev::Models::LogListResponse,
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
