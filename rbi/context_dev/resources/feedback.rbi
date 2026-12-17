# typed: strong

module ContextDev
  module Resources
    # Report bugs, wrong results, and docs mismatches straight to the Context.dev
    # team.
    class Feedback
      # Found a bug, a wrong result, or a docs mismatch? Report it straight to the
      # Context.dev team from your code or agent.
      #
      # Send `request_id`, `url`, or both. Any API key can submit.
      sig do
        params(
          category: ContextDev::FeedbackSubmitParams::Category::OrSymbol,
          note: String,
          request_id: String,
          tags: T::Array[String],
          url: String,
          request_options: ContextDev::RequestOptions::OrHash
        ).returns(ContextDev::Models::FeedbackSubmitResponse)
      end
      def submit(
        # Kind of issue. Use `quality_degradation` for wrong or incomplete results and
        # `bad_brand` for wrong or outdated brand data.
        category:,
        # What went wrong and what you expected instead. Leave out API keys and personal
        # data.
        note:,
        # ID of the API call you're reporting, from its `request_id` or `X-Request-Id`
        # header. Send this, `url`, or both.
        request_id: nil,
        # Labels for this request. Filter usage and logs by them in the dashboard or with
        # `GET /org/logs`.
        tags: nil,
        # URL you're reporting, such as a crawled page or a docs page. Send this,
        # `request_id`, or both.
        url: nil,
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
