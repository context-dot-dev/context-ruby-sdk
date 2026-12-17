# typed: strong

module ContextDev
  module Resources
    # Turn websites into structured data, competitor lists, and font files.
    class Industry
      # Turn a company's domain or name into NAICS industry codes, with a confidence
      # level for each.
      sig do
        params(
          input: String,
          max_results: Integer,
          min_results: Integer,
          tags: T::Array[String],
          timeout_opts:
            ContextDev::IndustryRetrieveNaicsParams::TimeoutOpts::OrHash,
          zdr: ContextDev::IndustryRetrieveNaicsParams::Zdr::OrSymbol,
          request_options: ContextDev::RequestOptions::OrHash
        ).returns(ContextDev::Models::IndustryRetrieveNaicsResponse)
      end
      def retrieve_naics(
        # Domain or name of the company to classify.
        input:,
        # Maximum number of codes to return, from 1 to 10. Defaults to 5.
        max_results: nil,
        # Minimum number of codes to return. Defaults to 1.
        min_results: nil,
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

      # Turn a company's domain or name into SIC industry codes, with a confidence level
      # for each. Choose the original 1987 codes or the latest SEC list.
      sig do
        params(
          input: String,
          max_results: Integer,
          min_results: Integer,
          tags: T::Array[String],
          timeout_opts:
            ContextDev::IndustryRetrieveSicParams::TimeoutOpts::OrHash,
          type: ContextDev::IndustryRetrieveSicParams::Type::OrSymbol,
          zdr: ContextDev::IndustryRetrieveSicParams::Zdr::OrSymbol,
          request_options: ContextDev::RequestOptions::OrHash
        ).returns(ContextDev::Models::IndustryRetrieveSicResponse)
      end
      def retrieve_sic(
        # Domain or name of the company to classify.
        input:,
        # Maximum number of codes to return, from 1 to 10. Defaults to 5.
        max_results: nil,
        # Minimum number of codes to return. Defaults to 1.
        min_results: nil,
        # Comma-separated labels, such as `production,team-alpha`. Filter usage and logs
        # by them.
        tags: nil,
        # How long to wait, and what to return when time runs out.
        timeout_opts: nil,
        # SIC list to use: `original_sic` (1987) or `latest_sec` (the current SEC list).
        type: nil,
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
