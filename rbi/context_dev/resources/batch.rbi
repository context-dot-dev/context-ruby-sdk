# typed: strong

module ContextDev
  module Resources
    # Scrape up to 100,000 URLs or crawl a whole site in one request.
    class Batch
      # Track a batch as it runs: pages done, credits used, and download links when it
      # finishes. Results are kept for 180 days.
      sig do
        params(
          batch_id: String,
          request_options: ContextDev::RequestOptions::OrHash
        ).returns(ContextDev::Models::BatchRetrieveResponse)
      end
      def retrieve(
        # ID of the batch.
        batch_id,
        request_options: {}
      )
      end

      # See every batch you've run, newest first. Filter by status or tag, or search by
      # ID, start URL, or domain.
      sig do
        params(
          cursor: String,
          limit: Integer,
          q: String,
          search_type: ContextDev::BatchListParams::SearchType::OrSymbol,
          status: ContextDev::BatchListParams::Status::OrSymbol,
          tags: ContextDev::BatchListParams::Tags::Variants,
          request_options: ContextDev::RequestOptions::OrHash
        ).returns(ContextDev::Models::BatchListResponse)
      end
      def list(
        # Cursor from the previous page's `next_cursor`. Omit for the first page.
        cursor: nil,
        # Maximum number of batches to return per page.
        limit: nil,
        # Text to search for in batch IDs, start URLs, sitemap domains, and tags.
        q: nil,
        # How `q` matches. `prefix` (default) matches the start of a term, for search as
        # you type. `exact` matches whole terms.
        search_type: nil,
        # Filter by batch status.
        status: nil,
        # Comma-separated tags. Returns batches that have any of them.
        tags: nil,
        request_options: {}
      )
      end

      # Permanently delete a finished batch and its results. Its webhook deliveries can
      # no longer be retried.
      sig do
        params(
          batch_id: String,
          request_options: ContextDev::RequestOptions::OrHash
        ).returns(ContextDev::Models::BatchDeleteResponse)
      end
      def delete(
        # ID of the batch.
        batch_id,
        request_options: {}
      )
      end

      # Stop a batch and get your unused credits back. Pages already in progress finish
      # first.
      sig do
        params(
          batch_id: String,
          request_options: ContextDev::RequestOptions::OrHash
        ).returns(ContextDev::Models::BatchCancelResponse)
      end
      def cancel(
        # ID of the batch.
        batch_id,
        request_options: {}
      )
      end

      # Remove the organization default. Batches can still specify their own `storage`.
      # This leaves files in S3 and destinations for already prepared batches unchanged.
      # Requires `batches:write`.
      sig do
        params(request_options: ContextDev::RequestOptions::OrHash).returns(
          ContextDev::Models::BatchClearStorageResponse
        )
      end
      def clear_storage(request_options: {})
      end

      # Read a finished batch's results as JSON, page by page, in the same shape as
      # `POST /web/scrape`. Results are kept for 180 days.
      sig do
        params(
          batch_id: String,
          cursor: String,
          limit: Integer,
          request_options: ContextDev::RequestOptions::OrHash
        ).returns(ContextDev::Models::BatchGetResultsResponse)
      end
      def get_results(
        # ID of the batch.
        batch_id,
        # Cursor from the previous page's `next_cursor`. Omit for the first page.
        cursor: nil,
        # Maximum number of results to return per page. Pages can hold fewer to stay under
        # about 8 MB, so rely on `next_cursor`.
        limit: nil,
        request_options: {}
      )
      end

      # Save or replace the S3 destination for batches in your organization. Context.dev
      # writes `.context-dev-write-check` under the prefix before saving. Batches
      # without an explicit `storage` use this default when prepared. Requires
      # `batches:write`.
      sig do
        params(
          type: ContextDev::Storage::Type::OrSymbol,
          url: String,
          request_options: ContextDev::RequestOptions::OrHash
        ).returns(ContextDev::Models::BatchSetStorageResponse)
      end
      def set_storage(
        # Destination service for batch result files.
        type:,
        # S3 bucket and optional prefix. Each gzipped NDJSON file is written under the
        # batch ID, for example
        # `s3://my-bucket/context-dev/batch_9f2c8a/part-0.ndjson.gz`.
        url:,
        request_options: {}
      )
      end

      # Scrape up to 100,000 URLs or crawl a whole site in one request, with every
      # Scrape Anything format. Get a webhook when it's done.
      #
      # Pass `storage` to send results to S3 for this batch only. It overrides the
      # organization default set with `PUT /batch/storage`. If S3 refuses the test
      # write, submission returns 400. Omit `storage` to use the default, if configured.
      #
      # Pass `webhook` to get notified, or track progress with `GET /batch/{batch_id}`.
      # URLs and credits are checked after the batch is accepted, so a batch that fails
      # those checks ends as `failed` with a `failure` code.
      sig do
        params(
          input:
            T.any(
              ContextDev::BatchSubmitParams::Input::Scrape::OrHash,
              ContextDev::BatchSubmitParams::Input::Crawl::OrHash
            ),
          policies: T::Array[String],
          storage: ContextDev::Storage::OrHash,
          tags: T::Array[String],
          webhook: ContextDev::BatchSubmitParams::Webhook::OrHash,
          idempotency_key: String,
          request_options: ContextDev::RequestOptions::OrHash
        ).returns(ContextDev::Models::BatchSubmitResponse)
      end
      def submit(
        # Body param: What to scrape: a list of URLs (`scrape`) or a site crawl (`crawl`).
        input:,
        # Body param: IDs of access policies to apply to every page. A URL must pass all
        # of them. Access policies must be enabled for your organization.
        policies: nil,
        # Body param: Amazon S3 destination for batch results. Allow the Context.dev
        # delivery role to use `s3:PutObject` on the prefix only when
        # `aws:PrincipalTag/organization_id` equals your Context.dev organization ID.
        # Results remain available from `GET /batch/{batch_id}/results` even if an upload
        # fails.
        storage: nil,
        # Body param: Tags to store on the batch. Filter `GET /batch/list` by them later.
        tags: nil,
        # Body param: Webhook to notify when the batch finishes. Pass `retry: {}` for
        # automatic retries, or omit `retry` for a single attempt.
        webhook: nil,
        # Header param: Unique key for this submission. Retrying with the same key and
        # body returns the original batch instead of a new one.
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
