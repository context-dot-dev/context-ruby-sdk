# typed: strong

module ContextDev
  module Resources
    class Webhooks
      # See every webhook delivery for your batches and monitors, and resend the ones
      # you missed.
      class Deliveries
        # Find out whether a webhook arrived, what happened on the last attempt, and when
        # the next retry is due.
        sig do
          params(
            delivery_id: String,
            tags: T::Array[String],
            request_options: ContextDev::RequestOptions::OrHash
          ).returns(ContextDev::Models::Webhooks::DeliveryRetrieveResponse)
        end
        def retrieve(
          # ID of the delivery.
          delivery_id,
          # Comma-separated labels, such as `production,team-alpha`. Filter usage and logs
          # by them.
          tags: nil,
          request_options: {}
        )
        end

        # See every webhook sent for your batches or monitors in the last 30 days, newest
        # first. Filter by source, status, or time.
        sig do
          params(
            body:
              T.any(
                ContextDev::Webhooks::DeliveryListParams::Body::Batch::OrHash,
                ContextDev::Webhooks::DeliveryListParams::Body::Monitor::OrHash
              ),
            request_options: ContextDev::RequestOptions::OrHash
          ).returns(ContextDev::Models::Webhooks::DeliveryListResponse)
        end
        def list(body:, request_options: {})
        end

        # See every attempt to deliver a webhook, newest first, with the status code or
        # error from your endpoint.
        sig do
          params(
            delivery_id: String,
            cursor: String,
            limit: Integer,
            tags: T::Array[String],
            request_options: ContextDev::RequestOptions::OrHash
          ).returns(ContextDev::Models::Webhooks::DeliveryListAttemptsResponse)
        end
        def list_attempts(
          # ID of the delivery.
          delivery_id,
          # Cursor from the previous page's `next_cursor`. Omit for the first page.
          cursor: nil,
          # Maximum number of attempts to return per page.
          limit: nil,
          # Comma-separated labels, such as `production,team-alpha`. Filter usage and logs
          # by them.
          tags: nil,
          request_options: {}
        )
        end

        # Missed a webhook? Resend the original payload to your current URL, signed with
        # your current secret. Available for 7 days after the event.
        sig do
          params(
            delivery_id: String,
            force: T::Boolean,
            tags: T::Array[String],
            idempotency_key: String,
            request_options: ContextDev::RequestOptions::OrHash
          ).returns(ContextDev::Models::Webhooks::DeliveryRetryResponse)
        end
        def retry_(
          # Path param: ID of the delivery.
          delivery_id,
          # Body param: Resend even if the delivery already succeeded.
          force: nil,
          # Body param: Labels for this request. Filter usage and logs by them in the
          # dashboard or with `GET /org/logs`.
          tags: nil,
          # Header param: Unique key for this retry. Sending the same key again never
          # resends the payload.
          idempotency_key: nil,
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
end
