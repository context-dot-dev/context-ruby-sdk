# frozen_string_literal: true

module ContextDev
  module Resources
    # Turn websites into structured data, competitor lists, and font files.
    class Industry
      # @deprecated
      #
      # Some parameter documentations has been truncated, see
      # {ContextDev::Models::IndustryRetrieveNaicsParams} for more details.
      #
      # Turn a company's domain or name into NAICS industry codes, with a confidence
      # level for each.
      #
      # @overload retrieve_naics(input:, max_results: nil, min_results: nil, tags: nil, timeout_opts: nil, zdr: nil, request_options: {})
      #
      # @param input [String] Domain or name of the company to classify.
      #
      # @param max_results [Integer] Maximum number of codes to return, from 1 to 10. Defaults to 5.
      #
      # @param min_results [Integer] Minimum number of codes to return. Defaults to 1.
      #
      # @param tags [Array<String>] Comma-separated labels, such as `production,team-alpha`. Filter usage and logs b
      #
      # @param timeout_opts [ContextDev::Models::IndustryRetrieveNaicsParams::TimeoutOpts] How long to wait, and what to return when time runs out.
      #
      # @param zdr [Symbol, ContextDev::Models::IndustryRetrieveNaicsParams::Zdr] `enabled` turns on zero data retention. Returns 403 `ZDR_NOT_ENABLED` unless you
      #
      # @param request_options [ContextDev::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [ContextDev::Models::IndustryRetrieveNaicsResponse]
      #
      # @see ContextDev::Models::IndustryRetrieveNaicsParams
      def retrieve_naics(params)
        parsed, options = ContextDev::IndustryRetrieveNaicsParams.dump_request(params)
        query = ContextDev::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: "web/naics",
          query: query.transform_keys(
            max_results: "maxResults",
            min_results: "minResults",
            timeout_opts: "timeoutOpts"
          ),
          model: ContextDev::Models::IndustryRetrieveNaicsResponse,
          options: options
        )
      end

      # @deprecated
      #
      # Some parameter documentations has been truncated, see
      # {ContextDev::Models::IndustryRetrieveSicParams} for more details.
      #
      # Turn a company's domain or name into SIC industry codes, with a confidence level
      # for each. Choose the original 1987 codes or the latest SEC list.
      #
      # @overload retrieve_sic(input:, max_results: nil, min_results: nil, tags: nil, timeout_opts: nil, type: nil, zdr: nil, request_options: {})
      #
      # @param input [String] Domain or name of the company to classify.
      #
      # @param max_results [Integer] Maximum number of codes to return, from 1 to 10. Defaults to 5.
      #
      # @param min_results [Integer] Minimum number of codes to return. Defaults to 1.
      #
      # @param tags [Array<String>] Comma-separated labels, such as `production,team-alpha`. Filter usage and logs b
      #
      # @param timeout_opts [ContextDev::Models::IndustryRetrieveSicParams::TimeoutOpts] How long to wait, and what to return when time runs out.
      #
      # @param type [Symbol, ContextDev::Models::IndustryRetrieveSicParams::Type] SIC list to use: `original_sic` (1987) or `latest_sec` (the current SEC list).
      #
      # @param zdr [Symbol, ContextDev::Models::IndustryRetrieveSicParams::Zdr] `enabled` turns on zero data retention. Returns 403 `ZDR_NOT_ENABLED` unless you
      #
      # @param request_options [ContextDev::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [ContextDev::Models::IndustryRetrieveSicResponse]
      #
      # @see ContextDev::Models::IndustryRetrieveSicParams
      def retrieve_sic(params)
        parsed, options = ContextDev::IndustryRetrieveSicParams.dump_request(params)
        query = ContextDev::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: "web/sic",
          query: query.transform_keys(
            max_results: "maxResults",
            min_results: "minResults",
            timeout_opts: "timeoutOpts"
          ),
          model: ContextDev::Models::IndustryRetrieveSicResponse,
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
