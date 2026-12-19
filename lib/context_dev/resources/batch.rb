# frozen_string_literal: true

module ContextDev
  module Resources
    # Scrape up to 100,000 URLs or crawl a whole site in one request.
    class Batch
      # Track a batch as it runs: pages done, credits used, and download links when it
      # finishes. Results are kept for 180 days.
      #
      # @overload retrieve(batch_id, request_options: {})
      #
      # @param batch_id [String] ID of the batch.
      #
      # @param request_options [ContextDev::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [ContextDev::Models::BatchRetrieveResponse]
      #
      # @see ContextDev::Models::BatchRetrieveParams
      def retrieve(batch_id, params = {})
        @client.request(
          method: :get,
          path: ["batch/%1$s", batch_id],
          model: ContextDev::Models::BatchRetrieveResponse,
          options: params[:request_options]
        )
      end

      # Some parameter documentations has been truncated, see
      # {ContextDev::Models::BatchListParams} for more details.
      #
      # See every batch you've run, newest first. Filter by status or tag, or search by
      # ID, start URL, or domain.
      #
      # @overload list(cursor: nil, limit: nil, q: nil, search_type: nil, status: nil, tags: nil, request_options: {})
      #
      # @param cursor [String] Cursor from the previous page's `next_cursor`. Omit for the first page.
      #
      # @param limit [Integer] Maximum number of batches to return per page.
      #
      # @param q [String] Text to search for in batch IDs, start URLs, sitemap domains, and tags.
      #
      # @param search_type [Symbol, ContextDev::Models::BatchListParams::SearchType] How `q` matches. `prefix` (default) matches the start of a term, for search as y
      #
      # @param status [Symbol, ContextDev::Models::BatchListParams::Status] Filter by batch status.
      #
      # @param tags [String, Array<String>] Comma-separated tags. Returns batches that have any of them.
      #
      # @param request_options [ContextDev::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [ContextDev::Models::BatchListResponse]
      #
      # @see ContextDev::Models::BatchListParams
      def list(params = {})
        parsed, options = ContextDev::BatchListParams.dump_request(params)
        query = ContextDev::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: "batch/list",
          query: query,
          model: ContextDev::Models::BatchListResponse,
          options: options
        )
      end

      # Permanently delete a finished batch and its results. Its webhook deliveries can
      # no longer be retried.
      #
      # @overload delete(batch_id, request_options: {})
      #
      # @param batch_id [String] ID of the batch.
      #
      # @param request_options [ContextDev::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [ContextDev::Models::BatchDeleteResponse]
      #
      # @see ContextDev::Models::BatchDeleteParams
      def delete(batch_id, params = {})
        @client.request(
          method: :delete,
          path: ["batch/%1$s", batch_id],
          model: ContextDev::Models::BatchDeleteResponse,
          options: params[:request_options]
        )
      end

      # Stop a batch and get your unused credits back. Pages already in progress finish
      # first.
      #
      # @overload cancel(batch_id, request_options: {})
      #
      # @param batch_id [String] ID of the batch.
      #
      # @param request_options [ContextDev::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [ContextDev::Models::BatchCancelResponse]
      #
      # @see ContextDev::Models::BatchCancelParams
      def cancel(batch_id, params = {})
        @client.request(
          method: :post,
          path: ["batch/%1$s/cancel", batch_id],
          model: ContextDev::Models::BatchCancelResponse,
          options: params[:request_options]
        )
      end

      # Remove the organization default. Batches can still specify their own `storage`.
      # This leaves files in S3 and destinations for already prepared batches unchanged.
      # Requires `batches:write`.
      #
      # @overload clear_storage(request_options: {})
      #
      # @param request_options [ContextDev::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [ContextDev::Models::BatchClearStorageResponse]
      #
      # @see ContextDev::Models::BatchClearStorageParams
      def clear_storage(params = {})
        @client.request(
          method: :delete,
          path: "batch/storage",
          model: ContextDev::Models::BatchClearStorageResponse,
          options: params[:request_options]
        )
      end

      # Some parameter documentations has been truncated, see
      # {ContextDev::Models::BatchGetResultsParams} for more details.
      #
      # Read a finished batch's results as JSON, page by page, in the same shape as
      # `POST /web/scrape`. Results are kept for 180 days.
      #
      # @overload get_results(batch_id, cursor: nil, limit: nil, request_options: {})
      #
      # @param batch_id [String] ID of the batch.
      #
      # @param cursor [String] Cursor from the previous page's `next_cursor`. Omit for the first page.
      #
      # @param limit [Integer] Maximum number of results to return per page. Pages can hold fewer to stay under
      #
      # @param request_options [ContextDev::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [ContextDev::Models::BatchGetResultsResponse]
      #
      # @see ContextDev::Models::BatchGetResultsParams
      def get_results(batch_id, params = {})
        parsed, options = ContextDev::BatchGetResultsParams.dump_request(params)
        query = ContextDev::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: ["batch/%1$s/results", batch_id],
          query: query,
          model: ContextDev::Models::BatchGetResultsResponse,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {ContextDev::Models::BatchSetStorageParams} for more details.
      #
      # Save or replace the S3 destination for batches in your organization. Context.dev
      # writes `.context-dev-write-check` under the prefix before saving. Batches
      # without an explicit `storage` use this default when prepared. Requires
      # `batches:write`.
      #
      # @overload set_storage(type:, url:, request_options: {})
      #
      # @param type [Symbol, ContextDev::Models::Storage::Type] Destination service for batch result files.
      #
      # @param url [String] S3 bucket and optional prefix. Each gzipped NDJSON file is written under the bat
      #
      # @param request_options [ContextDev::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [ContextDev::Models::BatchSetStorageResponse]
      #
      # @see ContextDev::Models::BatchSetStorageParams
      def set_storage(params)
        parsed, options = ContextDev::BatchSetStorageParams.dump_request(params)
        @client.request(
          method: :put,
          path: "batch/storage",
          body: parsed,
          model: ContextDev::Models::BatchSetStorageResponse,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {ContextDev::Models::BatchSubmitParams} for more details.
      #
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
      #
      # @overload submit(input:, policies: nil, storage: nil, tags: nil, webhook: nil, idempotency_key: nil, request_options: {})
      #
      # @param input [ContextDev::Models::BatchSubmitParams::Input::Scrape, ContextDev::Models::BatchSubmitParams::Input::Crawl] Body param: What to scrape: a list of URLs (`scrape`) or a site crawl (`crawl`).
      #
      # @param policies [Array<String>] Body param: IDs of access policies to apply to every page. A URL must pass all o
      #
      # @param storage [ContextDev::Models::Storage] Body param: Amazon S3 destination for batch results. Allow the Context.dev deliv
      #
      # @param tags [Array<String>] Body param: Tags to store on the batch. Filter `GET /batch/list` by them later.
      #
      # @param webhook [ContextDev::Models::BatchSubmitParams::Webhook] Body param: Webhook to notify when the batch finishes. Pass `retry: {}` for auto
      #
      # @param idempotency_key [String] Header param: Unique key for this submission. Retrying with the same key and bod
      #
      # @param request_options [ContextDev::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [ContextDev::Models::BatchSubmitResponse]
      #
      # @see ContextDev::Models::BatchSubmitParams
      def submit(params)
        parsed, options = ContextDev::BatchSubmitParams.dump_request(params)
        header_params = {idempotency_key: "idempotency-key"}
        @client.request(
          method: :post,
          path: "batch/submit",
          headers: parsed.slice(*header_params.keys).transform_keys(header_params),
          body: parsed.except(*header_params.keys),
          model: ContextDev::Models::BatchSubmitResponse,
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
