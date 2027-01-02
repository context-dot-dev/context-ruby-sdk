# frozen_string_literal: true

module ContextDev
  module Models
    # @see ContextDev::Resources::Batch#get_results
    class BatchGetResultsResponse < ContextDev::Internal::Type::BaseModel
      # @!attribute request_id
      #   Unique ID of this request, also in `X-Request-Id`. Include it when contacting
      #   support.
      #
      #   @return [String]
      required :request_id, String

      # @!attribute data
      #   Results on this page.
      #
      #   @return [Array<ContextDev::Models::BatchGetResultsResponse::Data::Ok, ContextDev::Models::BatchGetResultsResponse::Data::Error>, nil]
      optional :data,
               -> { ContextDev::Internal::Type::ArrayOf[union: ContextDev::Models::BatchGetResultsResponse::Data] }

      # @!attribute has_more
      #   Whether more results are available after this page.
      #
      #   @return [Boolean, nil]
      optional :has_more, ContextDev::Internal::Type::Boolean

      # @!attribute key_metadata
      #   Credits this request used and your remaining balance.
      #
      #   @return [ContextDev::Models::BatchGetResultsResponse::KeyMetadata, nil]
      optional :key_metadata, -> { ContextDev::Models::BatchGetResultsResponse::KeyMetadata }

      # @!attribute next_cursor
      #   Pass as `cursor` to fetch the next page. `null` on the last page.
      #
      #   @return [String, nil]
      optional :next_cursor, String, nil?: true

      # @!method initialize(request_id:, data: nil, has_more: nil, key_metadata: nil, next_cursor: nil)
      #   Some parameter documentations has been truncated, see
      #   {ContextDev::Models::BatchGetResultsResponse} for more details.
      #
      #   @param request_id [String] Unique ID of this request, also in `X-Request-Id`. Include it when contacting su
      #
      #   @param data [Array<ContextDev::Models::BatchGetResultsResponse::Data::Ok, ContextDev::Models::BatchGetResultsResponse::Data::Error>] Results on this page.
      #
      #   @param has_more [Boolean] Whether more results are available after this page.
      #
      #   @param key_metadata [ContextDev::Models::BatchGetResultsResponse::KeyMetadata] Credits this request used and your remaining balance.
      #
      #   @param next_cursor [String, nil] Pass as `cursor` to fetch the next page. `null` on the last page.

      # The outcome for one page. `result` matches a `POST /web/scrape` response, and
      # `itemId` and `meta` echo your input.
      module Data
        extend ContextDev::Internal::Type::Union

        discriminator :status

        # A page where at least one requested format succeeded. Check `result.isPartial` and each format's `success` for incomplete results.
        variant :ok, -> { ContextDev::Models::BatchGetResultsResponse::Data::Ok }

        # A page that could not be scraped.
        variant :error, -> { ContextDev::Models::BatchGetResultsResponse::Data::Error }

        class Ok < ContextDev::Internal::Type::BaseModel
          # @!attribute credits_used
          #   Credits charged for this page, including OCR.
          #
          #   @return [Integer]
          required :credits_used, Integer

          # @!attribute result
          #   Scrape output, in the same shape as a `POST /web/scrape` response.
          #
          #   @return [ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result]
          required :result, -> { ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result }

          # @!attribute status
          #   The page was scraped.
          #
          #   @return [Symbol, :ok]
          required :status, const: :ok

          # @!attribute url
          #   URL as submitted, or as discovered by the crawl.
          #
          #   @return [String]
          required :url, String

          # @!attribute item_id
          #   The `itemId` you submitted with this URL.
          #
          #   @return [String, nil]
          optional :item_id, String, api_name: :itemId

          # @!attribute meta
          #   The `meta` you submitted with this URL.
          #
          #   @return [Hash{Symbol=>Object}, nil]
          optional :meta, ContextDev::Internal::Type::HashOf[ContextDev::Internal::Type::Unknown]

          # @!attribute ocr_pages
          #   Number of PDF pages read with OCR. Omitted when OCR did not run.
          #
          #   @return [Integer, nil]
          optional :ocr_pages, Integer

          # @!attribute scraped_at
          #   When the page was fetched, in UTC. For a cache hit, when the cached copy was
          #   fetched; otherwise, when this batch finished fetching the page, including
          #   attempts that failed. Omitted when the batch never attempted the page, such as
          #   when it ran out of time or browser capacity first.
          #
          #   @return [Time, nil]
          optional :scraped_at, Time

          # @!method initialize(credits_used:, result:, url:, item_id: nil, meta: nil, ocr_pages: nil, scraped_at: nil, status: :ok)
          #   Some parameter documentations has been truncated, see
          #   {ContextDev::Models::BatchGetResultsResponse::Data::Ok} for more details.
          #
          #   A page where at least one requested format succeeded. Check `result.isPartial`
          #   and each format's `success` for incomplete results.
          #
          #   @param credits_used [Integer] Credits charged for this page, including OCR.
          #
          #   @param result [ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result] Scrape output, in the same shape as a `POST /web/scrape` response.
          #
          #   @param url [String] URL as submitted, or as discovered by the crawl.
          #
          #   @param item_id [String] The `itemId` you submitted with this URL.
          #
          #   @param meta [Hash{Symbol=>Object}] The `meta` you submitted with this URL.
          #
          #   @param ocr_pages [Integer] Number of PDF pages read with OCR. Omitted when OCR did not run.
          #
          #   @param scraped_at [Time] When the page was fetched, in UTC. For a cache hit, when the cached copy was fet
          #
          #   @param status [Symbol, :ok] The page was scraped.

          # @see ContextDev::Models::BatchGetResultsResponse::Data::Ok#result
          class Result < ContextDev::Internal::Type::BaseModel
            # @!attribute bytes
            #   The original response body, untouched by waits, actions, and filters.
            #
            #   @return [ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Bytes]
            required :bytes, -> { ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Bytes }

            # @!attribute cache_metadata
            #   Cache status of this response.
            #
            #   @return [ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::CacheMetadata]
            required :cache_metadata,
                     -> { ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::CacheMetadata }

            # @!attribute changes
            #   Whether the page's content changed since your last scrape with the same content
            #   options. If the page appears incomplete, `changes` can fail with
            #   `INCOMPLETE_CONTENT` even when Markdown succeeds. The previous baseline is
            #   preserved. Retry the scrape.
            #
            #   @return [ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Changes]
            required :changes, -> { ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Changes }

            # @!attribute highlights
            #   Excerpts that best match your query, in page order. `[Heading]` adds context;
            #   `…` marks skipped text.
            #
            #   @return [ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Highlights]
            required :highlights, -> { ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Highlights }

            # @!attribute html
            #   Rendered HTML of the page, after content filters.
            #
            #   @return [ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::HTML]
            required :html, -> { ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::HTML }

            # @!attribute images
            #   Images found on the page, after content filters. `[]` when there are none.
            #
            #   @return [ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Images]
            required :images, -> { ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Images }

            # @!attribute json
            #   Object matching `jsonParams.schema`.
            #
            #   @return [ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Json]
            required :json, -> { ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Json }

            # @!attribute markdown
            #   Page content as Markdown, after content filters.
            #
            #   @return [ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Markdown]
            required :markdown, -> { ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Markdown }

            # @!attribute metadata
            #   Page metadata. Fields are omitted when not found.
            #
            #   @return [ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Metadata]
            required :metadata, -> { ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Metadata }

            # @!attribute network
            #   Responses the page loaded from URLs matching `networkParams.urls`, in arrival
            #   order. Up to 20, 2 MiB each.
            #
            #   @return [ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Network]
            required :network, -> { ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Network }

            # @!attribute parsed
            #   Fields extracted by `parseParams`. Custom rules return each field after content
            #   filters, with `null` when nothing matches (`[]` for `list` rules). Prebuilt
            #   parsers return the record or lists described under `parseParams.parser`.
            #
            #   @return [ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Parsed]
            required :parsed, -> { ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Parsed }

            # @!attribute product
            #   Product details found on the page.
            #
            #   @return [ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Product]
            required :product, -> { ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Product }

            # @!attribute profile
            #   Browser profile used for this scrape. `null` when no profile was requested.
            #
            #   @return [ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Profile, nil]
            required :profile,
                     -> { ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Profile },
                     nil?: true

            # @!attribute request_id
            #   Unique ID of this request, also in `X-Request-Id`. Include it when contacting
            #   support.
            #
            #   @return [String]
            required :request_id, String

            # @!attribute screenshot
            #   Screenshot as a base64 image data URL.
            #
            #   @return [ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Screenshot]
            required :screenshot, -> { ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Screenshot }

            # @!attribute url
            #   Final URL after redirects and browser actions, or the last one reached when the
            #   site blocks the request.
            #
            #   @return [String]
            required :url, String

            # @!attribute actions_applied
            #   One outcome per browser action, in order. If the browser reports a failed or
            #   skipped step, synchronous POST /v1/web/scrape returns any available HTML or
            #   screenshot you requested. Check `actionsApplied` before using the capture.
            #   Delivering one or both captures incurs a single 2-credit base charge. Normal
            #   burst pricing and exemptions apply. Failed extractions cost nothing. Other
            #   requested outputs report `ACTION_FAILED` unless the page was missing or the
            #   request timed out. Without a capture, the same charge applies if any step failed
            #   and a `perform` step was applied or failed. On timeout, the same charge applies
            #   if a `perform` step was applied or failed, or a browser request containing one
            #   was still in flight. A reply without action outcomes does not count. If the
            #   browser reports a page or action failure and no attempt captures the page, the
            #   same charge applies when the API cancels another attempt containing a `perform`,
            #   even before that step starts. Normal 404 billing still applies.
            #
            #   @return [Array<ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::ActionsApplied>, nil]
            optional :actions_applied,
                     -> { ContextDev::Internal::Type::ArrayOf[ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::ActionsApplied] },
                     api_name: :actionsApplied

            # @!attribute is_partial
            #   `true` when at least one output succeeded and the request was incomplete. This
            #   includes a capture returned after a failed or skipped action, even if all
            #   requested formats succeeded. Absent otherwise.
            #
            #   @return [Boolean, ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::IsPartial, nil]
            optional :is_partial,
                     enum: -> { ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::IsPartial },
                     api_name: :isPartial

            # @!attribute key_metadata
            #   Credits this request used and your remaining balance.
            #
            #   @return [ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::KeyMetadata, nil]
            optional :key_metadata, -> { ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::KeyMetadata }

            # @!method initialize(bytes:, cache_metadata:, changes:, highlights:, html:, images:, json:, markdown:, metadata:, network:, parsed:, product:, profile:, request_id:, screenshot:, url:, actions_applied: nil, is_partial: nil, key_metadata: nil)
            #   Some parameter documentations has been truncated, see
            #   {ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result} for more
            #   details.
            #
            #   Scrape output, in the same shape as a `POST /web/scrape` response.
            #
            #   @param bytes [ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Bytes] The original response body, untouched by waits, actions, and filters.
            #
            #   @param cache_metadata [ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::CacheMetadata] Cache status of this response.
            #
            #   @param changes [ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Changes] Whether the page's content changed since your last scrape with the same content
            #
            #   @param highlights [ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Highlights] Excerpts that best match your query, in page order. `[Heading]` adds context; `…
            #
            #   @param html [ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::HTML] Rendered HTML of the page, after content filters.
            #
            #   @param images [ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Images] Images found on the page, after content filters. `[]` when there are none.
            #
            #   @param json [ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Json] Object matching `jsonParams.schema`.
            #
            #   @param markdown [ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Markdown] Page content as Markdown, after content filters.
            #
            #   @param metadata [ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Metadata] Page metadata. Fields are omitted when not found.
            #
            #   @param network [ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Network] Responses the page loaded from URLs matching `networkParams.urls`, in arrival or
            #
            #   @param parsed [ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Parsed] Fields extracted by `parseParams`. Custom rules return each field after content
            #
            #   @param product [ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Product] Product details found on the page.
            #
            #   @param profile [ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Profile, nil] Browser profile used for this scrape. `null` when no profile was requested.
            #
            #   @param request_id [String] Unique ID of this request, also in `X-Request-Id`. Include it when contacting su
            #
            #   @param screenshot [ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Screenshot] Screenshot as a base64 image data URL.
            #
            #   @param url [String] Final URL after redirects and browser actions, or the last one reached when the
            #
            #   @param actions_applied [Array<ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::ActionsApplied>] One outcome per browser action, in order. If the browser reports a failed or ski
            #
            #   @param is_partial [Boolean, ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::IsPartial] `true` when at least one output succeeded and the request was incomplete. This i
            #
            #   @param key_metadata [ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::KeyMetadata] Credits this request used and your remaining balance.

            # @see ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result#bytes
            class Bytes < ContextDev::Internal::Type::BaseModel
              # @!attribute data
              #
              #   @return [ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Bytes::Data, nil]
              required :data,
                       -> { ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Bytes::Data },
                       nil?: true

              # @!attribute requested
              #   Whether you requested this output in `formats`.
              #
              #   @return [Boolean]
              required :requested, ContextDev::Internal::Type::Boolean

              # @!attribute success
              #   `true` when the output succeeded, `false` when it failed, `null` when it was not
              #   requested.
              #
              #   @return [Boolean, nil]
              required :success, ContextDev::Internal::Type::Boolean, nil?: true

              # @!attribute error_code
              #   Machine-readable error code. Present only when `success` is `false`.
              #
              #   @return [String, nil]
              optional :error_code, String

              # @!attribute message
              #   Human-readable explanation of the error and how to resolve it.
              #
              #   @return [String, nil]
              optional :message, String

              # @!method initialize(data:, requested:, success:, error_code: nil, message: nil)
              #   Some parameter documentations has been truncated, see
              #   {ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Bytes} for more
              #   details.
              #
              #   The original response body, untouched by waits, actions, and filters.
              #
              #   @param data [ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Bytes::Data, nil]
              #
              #   @param requested [Boolean] Whether you requested this output in `formats`.
              #
              #   @param success [Boolean, nil] `true` when the output succeeded, `false` when it failed, `null` when it was not
              #
              #   @param error_code [String] Machine-readable error code. Present only when `success` is `false`.
              #
              #   @param message [String] Human-readable explanation of the error and how to resolve it.

              # @see ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Bytes#data
              class Data < ContextDev::Internal::Type::BaseModel
                # @!attribute base64
                #   Response body as base64, after HTTP decompression. Up to 50 MiB decoded.
                #
                #   @return [String]
                required :base64, String

                # @!attribute content_type
                #   `Content-Type` of the response.
                #
                #   @return [String]
                required :content_type, String, api_name: :contentType

                # @!method initialize(base64:, content_type:)
                #   @param base64 [String] Response body as base64, after HTTP decompression. Up to 50 MiB decoded.
                #
                #   @param content_type [String] `Content-Type` of the response.
              end
            end

            # @see ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result#cache_metadata
            class CacheMetadata < ContextDev::Internal::Type::BaseModel
              # @!attribute age_ms
              #   Age of the cached data, in milliseconds. `0` for `miss` and `zdr`.
              #
              #   @return [Integer]
              required :age_ms, Integer

              # @!attribute status
              #   `hit` when served from cache, `miss` when fetched fresh, `zdr` when zero data
              #   retention bypassed the cache.
              #
              #   @return [Symbol, ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::CacheMetadata::Status]
              required :status,
                       enum: -> { ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::CacheMetadata::Status }

              # @!method initialize(age_ms:, status:)
              #   Some parameter documentations has been truncated, see
              #   {ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::CacheMetadata}
              #   for more details.
              #
              #   Cache status of this response.
              #
              #   @param age_ms [Integer] Age of the cached data, in milliseconds. `0` for `miss` and `zdr`.
              #
              #   @param status [Symbol, ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::CacheMetadata::Status] `hit` when served from cache, `miss` when fetched fresh, `zdr` when zero data re

              # `hit` when served from cache, `miss` when fetched fresh, `zdr` when zero data
              # retention bypassed the cache.
              #
              # @see ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::CacheMetadata#status
              module Status
                extend ContextDev::Internal::Type::Enum

                HIT = :hit
                MISS = :miss
                ZDR = :zdr

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end

            # @see ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result#changes
            class Changes < ContextDev::Internal::Type::BaseModel
              # @!attribute data
              #   How the page compares with your last scrape of it.
              #
              #   @return [ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Changes::Data, nil]
              required :data,
                       -> { ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Changes::Data },
                       nil?: true

              # @!attribute requested
              #   Whether you requested this output in `formats`.
              #
              #   @return [Boolean]
              required :requested, ContextDev::Internal::Type::Boolean

              # @!attribute success
              #   `true` when the output succeeded, `false` when it failed, `null` when it was not
              #   requested.
              #
              #   @return [Boolean, nil]
              required :success, ContextDev::Internal::Type::Boolean, nil?: true

              # @!attribute error_code
              #   Machine-readable error code. Present only when `success` is `false`.
              #
              #   @return [String, nil]
              optional :error_code, String

              # @!attribute message
              #   Human-readable explanation of the error and how to resolve it.
              #
              #   @return [String, nil]
              optional :message, String

              # @!method initialize(data:, requested:, success:, error_code: nil, message: nil)
              #   Some parameter documentations has been truncated, see
              #   {ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Changes} for
              #   more details.
              #
              #   Whether the page's content changed since your last scrape with the same content
              #   options. If the page appears incomplete, `changes` can fail with
              #   `INCOMPLETE_CONTENT` even when Markdown succeeds. The previous baseline is
              #   preserved. Retry the scrape.
              #
              #   @param data [ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Changes::Data, nil] How the page compares with your last scrape of it.
              #
              #   @param requested [Boolean] Whether you requested this output in `formats`.
              #
              #   @param success [Boolean, nil] `true` when the output succeeded, `false` when it failed, `null` when it was not
              #
              #   @param error_code [String] Machine-readable error code. Present only when `success` is `false`.
              #
              #   @param message [String] Human-readable explanation of the error and how to resolve it.

              # @see ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Changes#data
              class Data < ContextDev::Internal::Type::BaseModel
                # @!attribute checks
                #   Each check on its own, whether or not `changesParams.compareBy` used it.
                #
                #   @return [ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Changes::Data::Checks]
                required :checks,
                         -> { ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Changes::Data::Checks }

                # @!attribute content_hash
                #   Fingerprint of the page content. The same value means the same content.
                #
                #   @return [String]
                required :content_hash, String, api_name: :contentHash

                # @!attribute diff
                #   Lines added (`+`) and removed (`-`) since your last scrape. Needs
                #   `changesParams.diff`. `null` when nothing changed, or above 400 changed lines or
                #   200,000 characters.
                #
                #   @return [String, nil]
                required :diff, String, nil?: true

                # @!attribute previous_scrape_at
                #   When you last scraped this page. `null` when `status` is `new`.
                #
                #   @return [Time, nil]
                required :previous_scrape_at, Time, api_name: :previousScrapeAt, nil?: true

                # @!attribute status
                #   `new` on your first scrape of this page with these content options, `changed`
                #   when it differs from your last scrape, `unchanged` otherwise.
                #
                #   @return [Symbol, ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Changes::Data::Status]
                required :status,
                         enum: -> { ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Changes::Data::Status }

                # @!method initialize(checks:, content_hash:, diff:, previous_scrape_at:, status:)
                #   Some parameter documentations has been truncated, see
                #   {ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Changes::Data}
                #   for more details.
                #
                #   How the page compares with your last scrape of it.
                #
                #   @param checks [ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Changes::Data::Checks] Each check on its own, whether or not `changesParams.compareBy` used it.
                #
                #   @param content_hash [String] Fingerprint of the page content. The same value means the same content.
                #
                #   @param diff [String, nil] Lines added (`+`) and removed (`-`) since your last scrape. Needs `changesParams
                #
                #   @param previous_scrape_at [Time, nil] When you last scraped this page. `null` when `status` is `new`.
                #
                #   @param status [Symbol, ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Changes::Data::Status] `new` on your first scrape of this page with these content options, `changed` wh

                # @see ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Changes::Data#checks
                class Checks < ContextDev::Internal::Type::BaseModel
                  # @!attribute content
                  #   Whether the page content changed since your last scrape. `null` when `status` is
                  #   `new`.
                  #
                  #   @return [Symbol, ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Changes::Data::Checks::Content, nil]
                  required :content,
                           enum: -> { ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Changes::Data::Checks::Content },
                           nil?: true

                  # @!attribute etag
                  #   Whether the page's `ETag` header changed since your last scrape. `null` when
                  #   either scrape had none.
                  #
                  #   @return [Symbol, ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Changes::Data::Checks::Etag, nil]
                  required :etag,
                           enum: -> { ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Changes::Data::Checks::Etag },
                           nil?: true

                  # @!method initialize(content:, etag:)
                  #   Some parameter documentations has been truncated, see
                  #   {ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Changes::Data::Checks}
                  #   for more details.
                  #
                  #   Each check on its own, whether or not `changesParams.compareBy` used it.
                  #
                  #   @param content [Symbol, ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Changes::Data::Checks::Content, nil] Whether the page content changed since your last scrape. `null` when `status` is
                  #
                  #   @param etag [Symbol, ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Changes::Data::Checks::Etag, nil] Whether the page's `ETag` header changed since your last scrape. `null` when eit

                  # Whether the page content changed since your last scrape. `null` when `status` is
                  # `new`.
                  #
                  # @see ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Changes::Data::Checks#content
                  module Content
                    extend ContextDev::Internal::Type::Enum

                    CHANGED = :changed
                    UNCHANGED = :unchanged

                    # @!method self.values
                    #   @return [Array<Symbol>]
                  end

                  # Whether the page's `ETag` header changed since your last scrape. `null` when
                  # either scrape had none.
                  #
                  # @see ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Changes::Data::Checks#etag
                  module Etag
                    extend ContextDev::Internal::Type::Enum

                    CHANGED = :changed
                    UNCHANGED = :unchanged

                    # @!method self.values
                    #   @return [Array<Symbol>]
                  end
                end

                # `new` on your first scrape of this page with these content options, `changed`
                # when it differs from your last scrape, `unchanged` otherwise.
                #
                # @see ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Changes::Data#status
                module Status
                  extend ContextDev::Internal::Type::Enum

                  NEW = :new
                  CHANGED = :changed
                  UNCHANGED = :unchanged

                  # @!method self.values
                  #   @return [Array<Symbol>]
                end
              end
            end

            # @see ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result#highlights
            class Highlights < ContextDev::Internal::Type::BaseModel
              # @!attribute data
              #
              #   @return [Array<String>, nil]
              required :data, ContextDev::Internal::Type::ArrayOf[String], nil?: true

              # @!attribute requested
              #   Whether you requested this output in `formats`.
              #
              #   @return [Boolean]
              required :requested, ContextDev::Internal::Type::Boolean

              # @!attribute success
              #   `true` when the output succeeded, `false` when it failed, `null` when it was not
              #   requested.
              #
              #   @return [Boolean, nil]
              required :success, ContextDev::Internal::Type::Boolean, nil?: true

              # @!attribute error_code
              #   Machine-readable error code. Present only when `success` is `false`.
              #
              #   @return [String, nil]
              optional :error_code, String

              # @!attribute message
              #   Human-readable explanation of the error and how to resolve it.
              #
              #   @return [String, nil]
              optional :message, String

              # @!method initialize(data:, requested:, success:, error_code: nil, message: nil)
              #   Some parameter documentations has been truncated, see
              #   {ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Highlights} for
              #   more details.
              #
              #   Excerpts that best match your query, in page order. `[Heading]` adds context;
              #   `…` marks skipped text.
              #
              #   @param data [Array<String>, nil]
              #
              #   @param requested [Boolean] Whether you requested this output in `formats`.
              #
              #   @param success [Boolean, nil] `true` when the output succeeded, `false` when it failed, `null` when it was not
              #
              #   @param error_code [String] Machine-readable error code. Present only when `success` is `false`.
              #
              #   @param message [String] Human-readable explanation of the error and how to resolve it.
            end

            # @see ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result#html
            class HTML < ContextDev::Internal::Type::BaseModel
              # @!attribute data
              #
              #   @return [String, nil]
              required :data, String, nil?: true

              # @!attribute requested
              #   Whether you requested this output in `formats`.
              #
              #   @return [Boolean]
              required :requested, ContextDev::Internal::Type::Boolean

              # @!attribute success
              #   `true` when the output succeeded, `false` when it failed, `null` when it was not
              #   requested.
              #
              #   @return [Boolean, nil]
              required :success, ContextDev::Internal::Type::Boolean, nil?: true

              # @!attribute error_code
              #   Machine-readable error code. Present only when `success` is `false`.
              #
              #   @return [String, nil]
              optional :error_code, String

              # @!attribute message
              #   Human-readable explanation of the error and how to resolve it.
              #
              #   @return [String, nil]
              optional :message, String

              # @!method initialize(data:, requested:, success:, error_code: nil, message: nil)
              #   Some parameter documentations has been truncated, see
              #   {ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::HTML} for more
              #   details.
              #
              #   Rendered HTML of the page, after content filters.
              #
              #   @param data [String, nil]
              #
              #   @param requested [Boolean] Whether you requested this output in `formats`.
              #
              #   @param success [Boolean, nil] `true` when the output succeeded, `false` when it failed, `null` when it was not
              #
              #   @param error_code [String] Machine-readable error code. Present only when `success` is `false`.
              #
              #   @param message [String] Human-readable explanation of the error and how to resolve it.
            end

            # @see ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result#images
            class Images < ContextDev::Internal::Type::BaseModel
              # @!attribute data
              #
              #   @return [Array<ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Images::Data>, nil]
              required :data,
                       -> { ContextDev::Internal::Type::ArrayOf[ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Images::Data] },
                       nil?: true

              # @!attribute requested
              #   Whether you requested this output in `formats`.
              #
              #   @return [Boolean]
              required :requested, ContextDev::Internal::Type::Boolean

              # @!attribute success
              #   `true` when the output succeeded, `false` when it failed, `null` when it was not
              #   requested.
              #
              #   @return [Boolean, nil]
              required :success, ContextDev::Internal::Type::Boolean, nil?: true

              # @!attribute error_code
              #   Machine-readable error code. Present only when `success` is `false`.
              #
              #   @return [String, nil]
              optional :error_code, String

              # @!attribute message
              #   Human-readable explanation of the error and how to resolve it.
              #
              #   @return [String, nil]
              optional :message, String

              # @!method initialize(data:, requested:, success:, error_code: nil, message: nil)
              #   Some parameter documentations has been truncated, see
              #   {ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Images} for more
              #   details.
              #
              #   Images found on the page, after content filters. `[]` when there are none.
              #
              #   @param data [Array<ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Images::Data>, nil]
              #
              #   @param requested [Boolean] Whether you requested this output in `formats`.
              #
              #   @param success [Boolean, nil] `true` when the output succeeded, `false` when it failed, `null` when it was not
              #
              #   @param error_code [String] Machine-readable error code. Present only when `success` is `false`.
              #
              #   @param message [String] Human-readable explanation of the error and how to resolve it.

              class Data < ContextDev::Internal::Type::BaseModel
                # @!attribute alt
                #   Alt text. `null` when the image has none.
                #
                #   @return [String, nil]
                required :alt, String, nil?: true

                # @!attribute url
                #   Image URL, or a data URI for inline images.
                #
                #   @return [String]
                required :url, String

                # @!attribute classification
                #   What the image shows, such as a photo, logo, or icon. Requires `classification`
                #   enrichment.
                #
                #   @return [Symbol, ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Images::Data::Classification, nil]
                optional :classification,
                         enum: -> { ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Images::Data::Classification }

                # @!attribute file_url
                #   Hosted copy of the image, valid for 24 hours after capture. Requires `file`
                #   enrichment; not returned with ZDR.
                #
                #   @return [String, nil]
                optional :file_url, String, api_name: :fileUrl

                # @!attribute height
                #   Image height in pixels. Requires `dimensions` enrichment.
                #
                #   @return [Integer, nil]
                optional :height, Integer

                # @!attribute width
                #   Image width in pixels. Requires `dimensions` enrichment.
                #
                #   @return [Integer, nil]
                optional :width, Integer

                # @!method initialize(alt:, url:, classification: nil, file_url: nil, height: nil, width: nil)
                #   Some parameter documentations has been truncated, see
                #   {ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Images::Data}
                #   for more details.
                #
                #   @param alt [String, nil] Alt text. `null` when the image has none.
                #
                #   @param url [String] Image URL, or a data URI for inline images.
                #
                #   @param classification [Symbol, ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Images::Data::Classification] What the image shows, such as a photo, logo, or icon. Requires `classification`
                #
                #   @param file_url [String] Hosted copy of the image, valid for 24 hours after capture. Requires `file` enri
                #
                #   @param height [Integer] Image height in pixels. Requires `dimensions` enrichment.
                #
                #   @param width [Integer] Image width in pixels. Requires `dimensions` enrichment.

                # What the image shows, such as a photo, logo, or icon. Requires `classification`
                # enrichment.
                #
                # @see ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Images::Data#classification
                module Classification
                  extend ContextDev::Internal::Type::Enum

                  PHOTOGRAPHY = :photography
                  ILLUSTRATION = :illustration
                  LOGO = :logo
                  WORDMARK = :wordmark
                  ICON = :icon
                  PATTERN = :pattern
                  GRAPHIC = :graphic
                  OTHER = :other

                  # @!method self.values
                  #   @return [Array<Symbol>]
                end
              end
            end

            # @see ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result#json
            class Json < ContextDev::Internal::Type::BaseModel
              # @!attribute data
              #
              #   @return [Hash{Symbol=>Object}, nil]
              required :data,
                       ContextDev::Internal::Type::HashOf[ContextDev::Internal::Type::Unknown],
                       nil?: true

              # @!attribute requested
              #   Whether you requested this output in `formats`.
              #
              #   @return [Boolean]
              required :requested, ContextDev::Internal::Type::Boolean

              # @!attribute success
              #   `true` when the output succeeded, `false` when it failed, `null` when it was not
              #   requested.
              #
              #   @return [Boolean, nil]
              required :success, ContextDev::Internal::Type::Boolean, nil?: true

              # @!attribute error_code
              #   Machine-readable error code. Present only when `success` is `false`.
              #
              #   @return [String, nil]
              optional :error_code, String

              # @!attribute is_truncated
              #   `true` when the page was too long to read in full, so some values may be
              #   missing.
              #
              #   @return [Boolean, ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Json::IsTruncated, nil]
              optional :is_truncated,
                       enum: -> { ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Json::IsTruncated },
                       api_name: :isTruncated

              # @!attribute message
              #   Human-readable explanation of the error and how to resolve it.
              #
              #   @return [String, nil]
              optional :message, String

              # @!method initialize(data:, requested:, success:, error_code: nil, is_truncated: nil, message: nil)
              #   Some parameter documentations has been truncated, see
              #   {ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Json} for more
              #   details.
              #
              #   Object matching `jsonParams.schema`.
              #
              #   @param data [Hash{Symbol=>Object}, nil]
              #
              #   @param requested [Boolean] Whether you requested this output in `formats`.
              #
              #   @param success [Boolean, nil] `true` when the output succeeded, `false` when it failed, `null` when it was not
              #
              #   @param error_code [String] Machine-readable error code. Present only when `success` is `false`.
              #
              #   @param is_truncated [Boolean, ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Json::IsTruncated] `true` when the page was too long to read in full, so some values may be missing
              #
              #   @param message [String] Human-readable explanation of the error and how to resolve it.

              # `true` when the page was too long to read in full, so some values may be
              # missing.
              #
              # @see ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Json#is_truncated
              module IsTruncated
                extend ContextDev::Internal::Type::Enum

                TRUE = true

                # @!method self.values
                #   @return [Array<Boolean>]
              end
            end

            # @see ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result#markdown
            class Markdown < ContextDev::Internal::Type::BaseModel
              # @!attribute data
              #
              #   @return [String, nil]
              required :data, String, nil?: true

              # @!attribute requested
              #   Whether you requested this output in `formats`.
              #
              #   @return [Boolean]
              required :requested, ContextDev::Internal::Type::Boolean

              # @!attribute success
              #   `true` when the output succeeded, `false` when it failed, `null` when it was not
              #   requested.
              #
              #   @return [Boolean, nil]
              required :success, ContextDev::Internal::Type::Boolean, nil?: true

              # @!attribute error_code
              #   Machine-readable error code. Present only when `success` is `false`.
              #
              #   @return [String, nil]
              optional :error_code, String

              # @!attribute message
              #   Human-readable explanation of the error and how to resolve it.
              #
              #   @return [String, nil]
              optional :message, String

              # @!attribute source
              #   Where the Markdown came from: `markdown-direct` (published by the site) or
              #   `html-conversion` (converted from the page). Omitted for PDFs and other files.
              #
              #   @return [Symbol, ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Markdown::Source, nil]
              optional :source,
                       enum: -> { ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Markdown::Source }

              # @!method initialize(data:, requested:, success:, error_code: nil, message: nil, source: nil)
              #   Some parameter documentations has been truncated, see
              #   {ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Markdown} for
              #   more details.
              #
              #   Page content as Markdown, after content filters.
              #
              #   @param data [String, nil]
              #
              #   @param requested [Boolean] Whether you requested this output in `formats`.
              #
              #   @param success [Boolean, nil] `true` when the output succeeded, `false` when it failed, `null` when it was not
              #
              #   @param error_code [String] Machine-readable error code. Present only when `success` is `false`.
              #
              #   @param message [String] Human-readable explanation of the error and how to resolve it.
              #
              #   @param source [Symbol, ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Markdown::Source] Where the Markdown came from: `markdown-direct` (published by the site) or `html

              # Where the Markdown came from: `markdown-direct` (published by the site) or
              # `html-conversion` (converted from the page). Omitted for PDFs and other files.
              #
              # @see ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Markdown#source
              module Source
                extend ContextDev::Internal::Type::Enum

                MARKDOWN_DIRECT = :"markdown-direct"
                HTML_CONVERSION = :"html-conversion"

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end

            # @see ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result#metadata
            class Metadata < ContextDev::Internal::Type::BaseModel
              # @!attribute additional_meta
              #   Other meta tags that don't have their own field.
              #
              #   @return [Hash{Symbol=>String, Array<String>}, nil]
              optional :additional_meta,
                       -> { ContextDev::Internal::Type::HashOf[union: ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Metadata::AdditionalMeta] },
                       api_name: :additionalMeta

              # @!attribute alternates
              #   Alternate links from `link rel="alternate"` tags, as absolute URLs.
              #
              #   @return [Array<ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Metadata::Alternate>, nil]
              optional :alternates,
                       -> { ContextDev::Internal::Type::ArrayOf[ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Metadata::Alternate] }

              # @!attribute author
              #   Author, when present.
              #
              #   @return [String, nil]
              optional :author, String

              # @!attribute canonical_url
              #   Absolute canonical URL, when present.
              #
              #   @return [String, nil]
              optional :canonical_url, String, api_name: :canonicalUrl

              # @!attribute description
              #   Best description found on the page.
              #
              #   @return [String, nil]
              optional :description, String

              # @!attribute favicon
              #   Absolute favicon URL, when present.
              #
              #   @return [String, nil]
              optional :favicon, String

              # @!attribute headings
              #   Headings (`h1` to `h6`) in page order, before any filtering. Up to 500.
              #
              #   @return [Array<ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Metadata::Heading>, nil]
              optional :headings,
                       -> { ContextDev::Internal::Type::ArrayOf[ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Metadata::Heading] }

              # @!attribute image
              #   Main preview image URL.
              #
              #   @return [String, nil]
              optional :image, String

              # @!attribute json_ld
              #   JSON-LD structured data blocks parsed from the page.
              #
              #   @return [Array<Hash{Symbol=>Object}>, nil]
              optional :json_ld,
                       ContextDev::Internal::Type::ArrayOf[ContextDev::Internal::Type::HashOf[ContextDev::Internal::Type::Unknown]],
                       api_name: :jsonLd

              # @!attribute keywords
              #   Keywords from the page's `keywords` meta tag.
              #
              #   @return [Array<String>, nil]
              optional :keywords, ContextDev::Internal::Type::ArrayOf[String]

              # @!attribute language
              #   Page language, from the `html` `lang` attribute or language meta tags.
              #
              #   @return [String, nil]
              optional :language, String

              # @!attribute modified_time
              #   When the page was last modified, when present.
              #
              #   @return [String, nil]
              optional :modified_time, String, api_name: :modifiedTime

              # @!attribute open_graph
              #   Open Graph tags, with the `og:` prefix removed and keys in camelCase.
              #
              #   @return [Hash{Symbol=>String, Array<String>}, nil]
              optional :open_graph,
                       -> { ContextDev::Internal::Type::HashOf[union: ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Metadata::OpenGraph] },
                       api_name: :openGraph

              # @!attribute published_time
              #   When the page was published, when present.
              #
              #   @return [String, nil]
              optional :published_time, String, api_name: :publishedTime

              # @!attribute robots
              #   `robots` meta directive, when present.
              #
              #   @return [String, nil]
              optional :robots, String

              # @!attribute site_name
              #   Name of the site or app.
              #
              #   @return [String, nil]
              optional :site_name, String, api_name: :siteName

              # @!attribute title
              #   Best title found on the page.
              #
              #   @return [String, nil]
              optional :title, String

              # @!attribute twitter
              #   Twitter card tags, with the `twitter:` prefix removed and keys in camelCase.
              #
              #   @return [Hash{Symbol=>String, Array<String>}, nil]
              optional :twitter,
                       -> { ContextDev::Internal::Type::HashOf[union: ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Metadata::Twitter] }

              # @!method initialize(additional_meta: nil, alternates: nil, author: nil, canonical_url: nil, description: nil, favicon: nil, headings: nil, image: nil, json_ld: nil, keywords: nil, language: nil, modified_time: nil, open_graph: nil, published_time: nil, robots: nil, site_name: nil, title: nil, twitter: nil)
              #   Page metadata. Fields are omitted when not found.
              #
              #   @param additional_meta [Hash{Symbol=>String, Array<String>}] Other meta tags that don't have their own field.
              #
              #   @param alternates [Array<ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Metadata::Alternate>] Alternate links from `link rel="alternate"` tags, as absolute URLs.
              #
              #   @param author [String] Author, when present.
              #
              #   @param canonical_url [String] Absolute canonical URL, when present.
              #
              #   @param description [String] Best description found on the page.
              #
              #   @param favicon [String] Absolute favicon URL, when present.
              #
              #   @param headings [Array<ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Metadata::Heading>] Headings (`h1` to `h6`) in page order, before any filtering. Up to 500.
              #
              #   @param image [String] Main preview image URL.
              #
              #   @param json_ld [Array<Hash{Symbol=>Object}>] JSON-LD structured data blocks parsed from the page.
              #
              #   @param keywords [Array<String>] Keywords from the page's `keywords` meta tag.
              #
              #   @param language [String] Page language, from the `html` `lang` attribute or language meta tags.
              #
              #   @param modified_time [String] When the page was last modified, when present.
              #
              #   @param open_graph [Hash{Symbol=>String, Array<String>}] Open Graph tags, with the `og:` prefix removed and keys in camelCase.
              #
              #   @param published_time [String] When the page was published, when present.
              #
              #   @param robots [String] `robots` meta directive, when present.
              #
              #   @param site_name [String] Name of the site or app.
              #
              #   @param title [String] Best title found on the page.
              #
              #   @param twitter [Hash{Symbol=>String, Array<String>}] Twitter card tags, with the `twitter:` prefix removed and keys in camelCase.

              module AdditionalMeta
                extend ContextDev::Internal::Type::Union

                variant String

                variant -> { ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Metadata::AdditionalMeta::StringArray }

                # @!method self.variants
                #   @return [Array(String, Array<String>)]

                # @type [ContextDev::Internal::Type::Converter]
                StringArray = ContextDev::Internal::Type::ArrayOf[String]
              end

              class Alternate < ContextDev::Internal::Type::BaseModel
                # @!attribute href
                #   Absolute URL of the alternate version.
                #
                #   @return [String]
                required :href, String

                # @!attribute hreflang
                #   Language or locale of the alternate version, when present.
                #
                #   @return [String, nil]
                optional :hreflang, String

                # @!attribute title
                #   Title of the alternate version, when present.
                #
                #   @return [String, nil]
                optional :title, String

                # @!attribute type
                #   MIME type of the alternate version, when present.
                #
                #   @return [String, nil]
                optional :type, String

                # @!method initialize(href:, hreflang: nil, title: nil, type: nil)
                #   @param href [String] Absolute URL of the alternate version.
                #
                #   @param hreflang [String] Language or locale of the alternate version, when present.
                #
                #   @param title [String] Title of the alternate version, when present.
                #
                #   @param type [String] MIME type of the alternate version, when present.
              end

              class Heading < ContextDev::Internal::Type::BaseModel
                # @!attribute level
                #   Heading level, from 1 (`h1`) to 6 (`h6`).
                #
                #   @return [Integer]
                required :level, Integer

                # @!attribute text
                #   Heading text with whitespace collapsed, truncated to 1000 characters.
                #
                #   @return [String]
                required :text, String

                # @!method initialize(level:, text:)
                #   @param level [Integer] Heading level, from 1 (`h1`) to 6 (`h6`).
                #
                #   @param text [String] Heading text with whitespace collapsed, truncated to 1000 characters.
              end

              module OpenGraph
                extend ContextDev::Internal::Type::Union

                variant String

                variant -> { ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Metadata::OpenGraph::StringArray }

                # @!method self.variants
                #   @return [Array(String, Array<String>)]

                # @type [ContextDev::Internal::Type::Converter]
                StringArray = ContextDev::Internal::Type::ArrayOf[String]
              end

              module Twitter
                extend ContextDev::Internal::Type::Union

                variant String

                variant -> { ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Metadata::Twitter::StringArray }

                # @!method self.variants
                #   @return [Array(String, Array<String>)]

                # @type [ContextDev::Internal::Type::Converter]
                StringArray = ContextDev::Internal::Type::ArrayOf[String]
              end
            end

            # @see ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result#network
            class Network < ContextDev::Internal::Type::BaseModel
              # @!attribute data
              #
              #   @return [Array<ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Network::Data>, nil]
              required :data,
                       -> { ContextDev::Internal::Type::ArrayOf[ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Network::Data] },
                       nil?: true

              # @!attribute requested
              #   Whether you requested this output in `formats`.
              #
              #   @return [Boolean]
              required :requested, ContextDev::Internal::Type::Boolean

              # @!attribute success
              #   `true` when the output succeeded, `false` when it failed, `null` when it was not
              #   requested.
              #
              #   @return [Boolean, nil]
              required :success, ContextDev::Internal::Type::Boolean, nil?: true

              # @!attribute error_code
              #   Machine-readable error code. Present only when `success` is `false`.
              #
              #   @return [String, nil]
              optional :error_code, String

              # @!attribute message
              #   Human-readable explanation of the error and how to resolve it.
              #
              #   @return [String, nil]
              optional :message, String

              # @!method initialize(data:, requested:, success:, error_code: nil, message: nil)
              #   Some parameter documentations has been truncated, see
              #   {ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Network} for
              #   more details.
              #
              #   Responses the page loaded from URLs matching `networkParams.urls`, in arrival
              #   order. Up to 20, 2 MiB each.
              #
              #   @param data [Array<ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Network::Data>, nil]
              #
              #   @param requested [Boolean] Whether you requested this output in `formats`.
              #
              #   @param success [Boolean, nil] `true` when the output succeeded, `false` when it failed, `null` when it was not
              #
              #   @param error_code [String] Machine-readable error code. Present only when `success` is `false`.
              #
              #   @param message [String] Human-readable explanation of the error and how to resolve it.

              class Data < ContextDev::Internal::Type::BaseModel
                # @!attribute body
                #   Response body after HTTP decompression, as text or base64 per `encoding`.
                #
                #   @return [String]
                required :body, String

                # @!attribute encoding
                #   `utf8` for text, JSON, XML, and HTML bodies; `base64` for others.
                #
                #   @return [Symbol, ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Network::Data::Encoding]
                required :encoding,
                         enum: -> { ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Network::Data::Encoding }

                # @!attribute status
                #   HTTP status code.
                #
                #   @return [Integer]
                required :status, Integer

                # @!attribute url
                #   URL of the request.
                #
                #   @return [String]
                required :url, String

                # @!attribute content_type
                #   `Content-Type` of the response. Absent when the response has none.
                #
                #   @return [String, nil]
                optional :content_type, String, api_name: :contentType

                # @!method initialize(body:, encoding:, status:, url:, content_type: nil)
                #   @param body [String] Response body after HTTP decompression, as text or base64 per `encoding`.
                #
                #   @param encoding [Symbol, ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Network::Data::Encoding] `utf8` for text, JSON, XML, and HTML bodies; `base64` for others.
                #
                #   @param status [Integer] HTTP status code.
                #
                #   @param url [String] URL of the request.
                #
                #   @param content_type [String] `Content-Type` of the response. Absent when the response has none.

                # `utf8` for text, JSON, XML, and HTML bodies; `base64` for others.
                #
                # @see ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Network::Data#encoding
                module Encoding
                  extend ContextDev::Internal::Type::Enum

                  UTF8 = :utf8
                  BASE64 = :base64

                  # @!method self.values
                  #   @return [Array<Symbol>]
                end
              end
            end

            # @see ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result#parsed
            class Parsed < ContextDev::Internal::Type::BaseModel
              # @!attribute data
              #
              #   @return [Hash{Symbol=>Object}, nil]
              required :data,
                       ContextDev::Internal::Type::HashOf[ContextDev::Internal::Type::Unknown],
                       nil?: true

              # @!attribute requested
              #   Whether you requested this output in `formats`.
              #
              #   @return [Boolean]
              required :requested, ContextDev::Internal::Type::Boolean

              # @!attribute success
              #   `true` when the output succeeded, `false` when it failed, `null` when it was not
              #   requested.
              #
              #   @return [Boolean, nil]
              required :success, ContextDev::Internal::Type::Boolean, nil?: true

              # @!attribute type
              #   Prebuilt parser that ran, or `custom` for custom rules or when `parse` was not
              #   requested.
              #
              #   @return [Symbol, ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Parsed::Type]
              required :type, enum: -> { ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Parsed::Type }

              # @!attribute error_code
              #   Machine-readable error code. Present only when `success` is `false`.
              #
              #   @return [String, nil]
              optional :error_code, String

              # @!attribute message
              #   Human-readable explanation of the error and how to resolve it.
              #
              #   @return [String, nil]
              optional :message, String

              # @!method initialize(data:, requested:, success:, type:, error_code: nil, message: nil)
              #   Some parameter documentations has been truncated, see
              #   {ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Parsed} for more
              #   details.
              #
              #   Fields extracted by `parseParams`. Custom rules return each field after content
              #   filters, with `null` when nothing matches (`[]` for `list` rules). Prebuilt
              #   parsers return the record or lists described under `parseParams.parser`.
              #
              #   @param data [Hash{Symbol=>Object}, nil]
              #
              #   @param requested [Boolean] Whether you requested this output in `formats`.
              #
              #   @param success [Boolean, nil] `true` when the output succeeded, `false` when it failed, `null` when it was not
              #
              #   @param type [Symbol, ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Parsed::Type] Prebuilt parser that ran, or `custom` for custom rules or when `parse` was not r
              #
              #   @param error_code [String] Machine-readable error code. Present only when `success` is `false`.
              #
              #   @param message [String] Human-readable explanation of the error and how to resolve it.

              # Prebuilt parser that ran, or `custom` for custom rules or when `parse` was not
              # requested.
              #
              # @see ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Parsed#type
              module Type
                extend ContextDev::Internal::Type::Enum

                CUSTOM = :custom
                GOOGLE_MAPS = :"google-maps"
                GOOGLE_MAPS_REVIEWS = :"google-maps-reviews"
                GOOGLE_PLAY = :"google-play"
                GOOGLE_PLAY_REVIEWS = :"google-play-reviews"
                APP_STORE = :"app-store"
                APP_STORE_REVIEWS = :"app-store-reviews"
                G2_REVIEWS = :"g2-reviews"
                INSTAGRAM_PROFILE = :"instagram-profile"
                INSTAGRAM_POST = :"instagram-post"
                INSTAGRAM_FEED = :"instagram-feed"
                TIKTOK_PROFILE = :"tiktok-profile"
                TIKTOK_VIDEO = :"tiktok-video"
                TIKTOK_FEED = :"tiktok-feed"
                TIKTOK_COMMENTS = :"tiktok-comments"
                TIKTOK_FOLLOWERS = :"tiktok-followers"
                TIKTOK_FOLLOWING = :"tiktok-following"
                TIKTOK_USER_SEARCH = :"tiktok-user-search"
                REDDIT_POST = :"reddit-post"
                REDDIT_SEARCH = :"reddit-search"
                REDDIT_SUBREDDIT = :"reddit-subreddit"
                REDDIT_USER = :"reddit-user"
                YELP_SEARCH = :"yelp-search"
                YELP_REVIEWS = :"yelp-reviews"
                TRIPADVISOR_REVIEWS = :"tripadvisor-reviews"
                AMAZON_SEARCH = :"amazon-search"
                AMAZON_PRODUCT = :"amazon-product"
                AMAZON_PRICING = :"amazon-pricing"
                AMAZON_BESTSELLERS = :"amazon-bestsellers"
                AMAZON_SELLER = :"amazon-seller"
                AMAZON_REVIEWS = :"amazon-reviews"
                POSHMARK_LISTING = :"poshmark-listing"
                POSHMARK_SEARCH = :"poshmark-search"
                SHOPGOODWILL_ITEM = :"shopgoodwill-item"
                SHOPGOODWILL_SEARCH = :"shopgoodwill-search"
                GOAT_PRODUCT = :"goat-product"
                GOAT_SEARCH = :"goat-search"
                STOCKX_PRODUCT = :"stockx-product"
                STOCKX_SEARCH = :"stockx-search"
                FARFETCH_PRODUCT = :"farfetch-product"
                FARFETCH_SEARCH = :"farfetch-search"
                EBAY_LISTING = :"ebay-listing"
                EBAY_SEARCH = :"ebay-search"
                EMAILS = :emails
                PHONE_NUMBERS = :"phone-numbers"
                LINKS = :links

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end

            # @see ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result#product
            class Product < ContextDev::Internal::Type::BaseModel
              # @!attribute data
              #
              #   @return [ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Product::Data, nil]
              required :data,
                       -> { ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Product::Data },
                       nil?: true

              # @!attribute requested
              #   Whether you requested this output in `formats`.
              #
              #   @return [Boolean]
              required :requested, ContextDev::Internal::Type::Boolean

              # @!attribute success
              #   `true` when the output succeeded, `false` when it failed, `null` when it was not
              #   requested.
              #
              #   @return [Boolean, nil]
              required :success, ContextDev::Internal::Type::Boolean, nil?: true

              # @!attribute error_code
              #   Machine-readable error code. Present only when `success` is `false`.
              #
              #   @return [String, nil]
              optional :error_code, String

              # @!attribute message
              #   Human-readable explanation of the error and how to resolve it.
              #
              #   @return [String, nil]
              optional :message, String

              # @!method initialize(data:, requested:, success:, error_code: nil, message: nil)
              #   Some parameter documentations has been truncated, see
              #   {ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Product} for
              #   more details.
              #
              #   Product details found on the page.
              #
              #   @param data [ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Product::Data, nil]
              #
              #   @param requested [Boolean] Whether you requested this output in `formats`.
              #
              #   @param success [Boolean, nil] `true` when the output succeeded, `false` when it failed, `null` when it was not
              #
              #   @param error_code [String] Machine-readable error code. Present only when `success` is `false`.
              #
              #   @param message [String] Human-readable explanation of the error and how to resolve it.

              # @see ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Product#data
              class Data < ContextDev::Internal::Type::BaseModel
                # @!attribute is_product_page
                #   Whether the page is a product detail page.
                #
                #   @return [Boolean]
                required :is_product_page, ContextDev::Internal::Type::Boolean, api_name: :isProductPage

                # @!attribute product
                #   The extracted product. `null` when the page is not a product detail page.
                #
                #   @return [ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Product::Data::Product, nil]
                required :product,
                         -> { ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Product::Data::Product },
                         nil?: true

                # @!method initialize(is_product_page:, product:)
                #   @param is_product_page [Boolean] Whether the page is a product detail page.
                #
                #   @param product [ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Product::Data::Product, nil] The extracted product. `null` when the page is not a product detail page.

                # @see ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Product::Data#product
                class Product < ContextDev::Internal::Type::BaseModel
                  # @!attribute availability
                  #   Stock or ordering availability.
                  #
                  #   @return [Symbol, ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Product::Data::Product::Availability, nil]
                  required :availability,
                           enum: -> { ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Product::Data::Product::Availability },
                           nil?: true

                  # @!attribute brand
                  #   Brand or vendor.
                  #
                  #   @return [String, nil]
                  required :brand, String, nil?: true

                  # @!attribute category
                  #   Product category.
                  #
                  #   @return [String, nil]
                  required :category, String, nil?: true

                  # @!attribute currency
                  #   ISO 4217 currency code of `price`.
                  #
                  #   @return [String, nil]
                  required :currency, String, nil?: true

                  # @!attribute description
                  #   Product description.
                  #
                  #   @return [String, nil]
                  required :description, String, nil?: true

                  # @!attribute dimensions
                  #   Product dimensions as shown on the page.
                  #
                  #   @return [Array<String>]
                  required :dimensions, ContextDev::Internal::Type::ArrayOf[String]

                  # @!attribute features
                  #   Key features and specifications.
                  #
                  #   @return [Array<String>]
                  required :features, ContextDev::Internal::Type::ArrayOf[String]

                  # @!attribute images
                  #   Product image URLs, main image first.
                  #
                  #   @return [Array<String>]
                  required :images, ContextDev::Internal::Type::ArrayOf[String]

                  # @!attribute image_url
                  #   Main product image URL.
                  #
                  #   @return [String, nil]
                  required :image_url, String, api_name: :imageUrl, nil?: true

                  # @!attribute name
                  #   Product name.
                  #
                  #   @return [String]
                  required :name, String

                  # @!attribute price
                  #   Current price.
                  #
                  #   @return [Float, nil]
                  required :price, Float, nil?: true

                  # @!attribute regular_price
                  #   List price before any discount.
                  #
                  #   @return [Float, nil]
                  required :regular_price, Float, api_name: :regularPrice, nil?: true

                  # @!attribute sku
                  #   Product identifier such as a SKU or model number.
                  #
                  #   @return [String, nil]
                  required :sku, String, nil?: true

                  # @!attribute tags
                  #   Product tags.
                  #
                  #   @return [Array<String>]
                  required :tags, ContextDev::Internal::Type::ArrayOf[String]

                  # @!attribute target_audience
                  #   Intended audience.
                  #
                  #   @return [Array<String>]
                  required :target_audience,
                           ContextDev::Internal::Type::ArrayOf[String],
                           api_name: :targetAudience

                  # @!attribute variants
                  #   Product variants, such as colors or sizes. May not include every variant the
                  #   store offers.
                  #
                  #   @return [Array<ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Product::Data::Product::Variant>]
                  required :variants,
                           -> { ContextDev::Internal::Type::ArrayOf[ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Product::Data::Product::Variant] }

                  # @!method initialize(availability:, brand:, category:, currency:, description:, dimensions:, features:, images:, image_url:, name:, price:, regular_price:, sku:, tags:, target_audience:, variants:)
                  #   Some parameter documentations has been truncated, see
                  #   {ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Product::Data::Product}
                  #   for more details.
                  #
                  #   The extracted product. `null` when the page is not a product detail page.
                  #
                  #   @param availability [Symbol, ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Product::Data::Product::Availability, nil] Stock or ordering availability.
                  #
                  #   @param brand [String, nil] Brand or vendor.
                  #
                  #   @param category [String, nil] Product category.
                  #
                  #   @param currency [String, nil] ISO 4217 currency code of `price`.
                  #
                  #   @param description [String, nil] Product description.
                  #
                  #   @param dimensions [Array<String>] Product dimensions as shown on the page.
                  #
                  #   @param features [Array<String>] Key features and specifications.
                  #
                  #   @param images [Array<String>] Product image URLs, main image first.
                  #
                  #   @param image_url [String, nil] Main product image URL.
                  #
                  #   @param name [String] Product name.
                  #
                  #   @param price [Float, nil] Current price.
                  #
                  #   @param regular_price [Float, nil] List price before any discount.
                  #
                  #   @param sku [String, nil] Product identifier such as a SKU or model number.
                  #
                  #   @param tags [Array<String>] Product tags.
                  #
                  #   @param target_audience [Array<String>] Intended audience.
                  #
                  #   @param variants [Array<ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Product::Data::Product::Variant>] Product variants, such as colors or sizes. May not include every variant the sto

                  # Stock or ordering availability.
                  #
                  # @see ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Product::Data::Product#availability
                  module Availability
                    extend ContextDev::Internal::Type::Enum

                    IN_STOCK = :in_stock
                    OUT_OF_STOCK = :out_of_stock
                    LIMITED_AVAILABILITY = :limited_availability
                    PREORDER = :preorder
                    BACKORDER = :backorder
                    MADE_TO_ORDER = :made_to_order
                    DISCONTINUED = :discontinued

                    # @!method self.values
                    #   @return [Array<Symbol>]
                  end

                  class Variant < ContextDev::Internal::Type::BaseModel
                    # @!attribute attributes
                    #   What sets this variant apart, such as color, size, material, or pattern.
                    #
                    #   @return [Hash{Symbol=>String}]
                    required :attributes, ContextDev::Internal::Type::HashOf[String]

                    # @!attribute images
                    #   Image URLs for this variant.
                    #
                    #   @return [Array<String>]
                    required :images, ContextDev::Internal::Type::ArrayOf[String]

                    # @!attribute sku
                    #   SKU of this variant. `null` when not stated.
                    #
                    #   @return [String, nil]
                    required :sku, String, nil?: true

                    # @!attribute url
                    #   URL of this variant, when available. Variants can share a URL.
                    #
                    #   @return [String, nil]
                    required :url, String, nil?: true

                    # @!attribute availability
                    #   Stock or ordering availability of this variant.
                    #
                    #   @return [Symbol, ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Product::Data::Product::Variant::Availability, nil]
                    optional :availability,
                             enum: -> { ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Product::Data::Product::Variant::Availability },
                             nil?: true

                    # @!attribute currency
                    #   Currency code of `price`, such as `USD` or `EUR`, when stated.
                    #
                    #   @return [String, nil]
                    optional :currency, String, nil?: true

                    # @!attribute price
                    #   Price of this variant, when stated.
                    #
                    #   @return [Float, nil]
                    optional :price, Float, nil?: true

                    # @!method initialize(attributes:, images:, sku:, url:, availability: nil, currency: nil, price: nil)
                    #   @param attributes [Hash{Symbol=>String}] What sets this variant apart, such as color, size, material, or pattern.
                    #
                    #   @param images [Array<String>] Image URLs for this variant.
                    #
                    #   @param sku [String, nil] SKU of this variant. `null` when not stated.
                    #
                    #   @param url [String, nil] URL of this variant, when available. Variants can share a URL.
                    #
                    #   @param availability [Symbol, ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Product::Data::Product::Variant::Availability, nil] Stock or ordering availability of this variant.
                    #
                    #   @param currency [String, nil] Currency code of `price`, such as `USD` or `EUR`, when stated.
                    #
                    #   @param price [Float, nil] Price of this variant, when stated.

                    # Stock or ordering availability of this variant.
                    #
                    # @see ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Product::Data::Product::Variant#availability
                    module Availability
                      extend ContextDev::Internal::Type::Enum

                      IN_STOCK = :in_stock
                      OUT_OF_STOCK = :out_of_stock
                      LIMITED_AVAILABILITY = :limited_availability
                      PREORDER = :preorder
                      BACKORDER = :backorder
                      MADE_TO_ORDER = :made_to_order
                      DISCONTINUED = :discontinued

                      # @!method self.values
                      #   @return [Array<Symbol>]
                    end
                  end
                end
              end
            end

            # @see ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result#profile
            class Profile < ContextDev::Internal::Type::BaseModel
              # @!attribute id
              #   ID of the browser profile. Save it, then pass it as
              #   `sharedParams.profile.profileId` to scrape as this user again.
              #
              #   @return [String]
              required :id, String

              # @!method initialize(id:)
              #   Some parameter documentations has been truncated, see
              #   {ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Profile} for
              #   more details.
              #
              #   Browser profile used for this scrape. `null` when no profile was requested.
              #
              #   @param id [String] ID of the browser profile. Save it, then pass it as `sharedParams.profile.profil
            end

            # @see ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result#screenshot
            class Screenshot < ContextDev::Internal::Type::BaseModel
              # @!attribute data
              #
              #   @return [String, nil]
              required :data, String, nil?: true

              # @!attribute requested
              #   Whether you requested this output in `formats`.
              #
              #   @return [Boolean]
              required :requested, ContextDev::Internal::Type::Boolean

              # @!attribute success
              #   `true` when the output succeeded, `false` when it failed, `null` when it was not
              #   requested.
              #
              #   @return [Boolean, nil]
              required :success, ContextDev::Internal::Type::Boolean, nil?: true

              # @!attribute error_code
              #   Machine-readable error code. Present only when `success` is `false`.
              #
              #   @return [String, nil]
              optional :error_code, String

              # @!attribute message
              #   Human-readable explanation of the error and how to resolve it.
              #
              #   @return [String, nil]
              optional :message, String

              # @!method initialize(data:, requested:, success:, error_code: nil, message: nil)
              #   Some parameter documentations has been truncated, see
              #   {ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Screenshot} for
              #   more details.
              #
              #   Screenshot as a base64 image data URL.
              #
              #   @param data [String, nil]
              #
              #   @param requested [Boolean] Whether you requested this output in `formats`.
              #
              #   @param success [Boolean, nil] `true` when the output succeeded, `false` when it failed, `null` when it was not
              #
              #   @param error_code [String] Machine-readable error code. Present only when `success` is `false`.
              #
              #   @param message [String] Human-readable explanation of the error and how to resolve it.
            end

            class ActionsApplied < ContextDev::Internal::Type::BaseModel
              # @!attribute instruction
              #
              #   @return [String]
              required :instruction, String

              # @!attribute status
              #   `applied` when the result was confirmed on the page, `failed` when it wasn't,
              #   and `skipped` when the action never ran.
              #
              #   @return [Symbol, ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::ActionsApplied::Status]
              required :status,
                       enum: -> { ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::ActionsApplied::Status }

              # @!attribute completion_evidence
              #   What on the page confirmed the action worked.
              #
              #   @return [String, nil]
              optional :completion_evidence, String, api_name: :completionEvidence

              # @!attribute duration_ms
              #
              #   @return [Float, nil]
              optional :duration_ms, Float, api_name: :durationMs

              # @!attribute error
              #
              #   @return [String, nil]
              optional :error, String

              # @!attribute method_
              #
              #   @return [String, nil]
              optional :method_, String, api_name: :method

              # @!attribute target_description
              #
              #   @return [String, nil]
              optional :target_description, String, api_name: :targetDescription

              # @!method initialize(instruction:, status:, completion_evidence: nil, duration_ms: nil, error: nil, method_: nil, target_description: nil)
              #   Some parameter documentations has been truncated, see
              #   {ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::ActionsApplied}
              #   for more details.
              #
              #   @param instruction [String]
              #
              #   @param status [Symbol, ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::ActionsApplied::Status] `applied` when the result was confirmed on the page, `failed` when it wasn't, an
              #
              #   @param completion_evidence [String] What on the page confirmed the action worked.
              #
              #   @param duration_ms [Float]
              #
              #   @param error [String]
              #
              #   @param method_ [String]
              #
              #   @param target_description [String]

              # `applied` when the result was confirmed on the page, `failed` when it wasn't,
              # and `skipped` when the action never ran.
              #
              # @see ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::ActionsApplied#status
              module Status
                extend ContextDev::Internal::Type::Enum

                APPLIED = :applied
                FAILED = :failed
                SKIPPED = :skipped

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end

            # `true` when at least one output succeeded and the request was incomplete. This
            # includes a capture returned after a failed or skipped action, even if all
            # requested formats succeeded. Absent otherwise.
            #
            # @see ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result#is_partial
            module IsPartial
              extend ContextDev::Internal::Type::Enum

              TRUE = true

              # @!method self.values
              #   @return [Array<Boolean>]
            end

            # @see ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result#key_metadata
            class KeyMetadata < ContextDev::Internal::Type::BaseModel
              # @!attribute credits_consumed
              #   Credits charged for this request.
              #
              #   @return [Integer]
              required :credits_consumed, Integer

              # @!attribute credits_remaining
              #   Credits your organization has left after this request.
              #
              #   @return [Integer]
              required :credits_remaining, Integer

              # @!attribute burst
              #   True when this request ran above the normal concurrency limit at 2× the usual
              #   credit cost.
              #
              #   @return [Boolean, nil]
              optional :burst, ContextDev::Internal::Type::Boolean

              # @!method initialize(credits_consumed:, credits_remaining:, burst: nil)
              #   Some parameter documentations has been truncated, see
              #   {ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::KeyMetadata} for
              #   more details.
              #
              #   Credits this request used and your remaining balance.
              #
              #   @param credits_consumed [Integer] Credits charged for this request.
              #
              #   @param credits_remaining [Integer] Credits your organization has left after this request.
              #
              #   @param burst [Boolean] True when this request ran above the normal concurrency limit at 2× the usual cr
            end
          end
        end

        class Error < ContextDev::Internal::Type::BaseModel
          # @!attribute error_code
          #   Machine-readable error code, such as `NOT_FOUND`.
          #
          #   @return [String]
          required :error_code, String

          # @!attribute message
          #   Human-readable explanation of the error.
          #
          #   @return [String]
          required :message, String

          # @!attribute status
          #   The page could not be scraped.
          #
          #   @return [Symbol, :error]
          required :status, const: :error

          # @!attribute url
          #   URL as submitted, or as discovered by the crawl.
          #
          #   @return [String]
          required :url, String

          # @!attribute credits_used
          #   Credits charged for this page, including OCR.
          #
          #   @return [Integer, nil]
          optional :credits_used, Integer

          # @!attribute item_id
          #   The `itemId` you submitted with this URL.
          #
          #   @return [String, nil]
          optional :item_id, String, api_name: :itemId

          # @!attribute meta
          #   The `meta` you submitted with this URL.
          #
          #   @return [Hash{Symbol=>Object}, nil]
          optional :meta, ContextDev::Internal::Type::HashOf[ContextDev::Internal::Type::Unknown]

          # @!attribute ocr_pages
          #   Number of PDF pages read with OCR. Omitted when OCR did not run.
          #
          #   @return [Integer, nil]
          optional :ocr_pages, Integer

          # @!attribute result
          #   Errors for each format. Omitted when the page couldn't be scraped at all.
          #
          #   @return [ContextDev::Models::BatchGetResultsResponse::Data::Error::Result, nil]
          optional :result, -> { ContextDev::Models::BatchGetResultsResponse::Data::Error::Result }

          # @!attribute scraped_at
          #   When the page was fetched, in UTC. For a cache hit, when the cached copy was
          #   fetched; otherwise, when this batch finished fetching the page, including
          #   attempts that failed. Omitted when the batch never attempted the page, such as
          #   when it ran out of time or browser capacity first.
          #
          #   @return [Time, nil]
          optional :scraped_at, Time

          # @!method initialize(error_code:, message:, url:, credits_used: nil, item_id: nil, meta: nil, ocr_pages: nil, result: nil, scraped_at: nil, status: :error)
          #   Some parameter documentations has been truncated, see
          #   {ContextDev::Models::BatchGetResultsResponse::Data::Error} for more details.
          #
          #   A page that could not be scraped.
          #
          #   @param error_code [String] Machine-readable error code, such as `NOT_FOUND`.
          #
          #   @param message [String] Human-readable explanation of the error.
          #
          #   @param url [String] URL as submitted, or as discovered by the crawl.
          #
          #   @param credits_used [Integer] Credits charged for this page, including OCR.
          #
          #   @param item_id [String] The `itemId` you submitted with this URL.
          #
          #   @param meta [Hash{Symbol=>Object}] The `meta` you submitted with this URL.
          #
          #   @param ocr_pages [Integer] Number of PDF pages read with OCR. Omitted when OCR did not run.
          #
          #   @param result [ContextDev::Models::BatchGetResultsResponse::Data::Error::Result] Errors for each format. Omitted when the page couldn't be scraped at all.
          #
          #   @param scraped_at [Time] When the page was fetched, in UTC. For a cache hit, when the cached copy was fet
          #
          #   @param status [Symbol, :error] The page could not be scraped.

          # @see ContextDev::Models::BatchGetResultsResponse::Data::Error#result
          class Result < ContextDev::Internal::Type::BaseModel
            # @!attribute bytes
            #   The original response body, untouched by waits, actions, and filters.
            #
            #   @return [ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Bytes]
            required :bytes, -> { ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Bytes }

            # @!attribute cache_metadata
            #   Cache status of this response.
            #
            #   @return [ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::CacheMetadata]
            required :cache_metadata,
                     -> { ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::CacheMetadata }

            # @!attribute changes
            #   Whether the page's content changed since your last scrape with the same content
            #   options. If the page appears incomplete, `changes` can fail with
            #   `INCOMPLETE_CONTENT` even when Markdown succeeds. The previous baseline is
            #   preserved. Retry the scrape.
            #
            #   @return [ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Changes]
            required :changes, -> { ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Changes }

            # @!attribute highlights
            #   Excerpts that best match your query, in page order. `[Heading]` adds context;
            #   `…` marks skipped text.
            #
            #   @return [ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Highlights]
            required :highlights, -> { ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Highlights }

            # @!attribute html
            #   Rendered HTML of the page, after content filters.
            #
            #   @return [ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::HTML]
            required :html, -> { ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::HTML }

            # @!attribute images
            #   Images found on the page, after content filters. `[]` when there are none.
            #
            #   @return [ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Images]
            required :images, -> { ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Images }

            # @!attribute json
            #   Object matching `jsonParams.schema`.
            #
            #   @return [ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Json]
            required :json, -> { ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Json }

            # @!attribute markdown
            #   Page content as Markdown, after content filters.
            #
            #   @return [ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Markdown]
            required :markdown, -> { ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Markdown }

            # @!attribute metadata
            #   Page metadata. Fields are omitted when not found.
            #
            #   @return [ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Metadata]
            required :metadata, -> { ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Metadata }

            # @!attribute network
            #   Responses the page loaded from URLs matching `networkParams.urls`, in arrival
            #   order. Up to 20, 2 MiB each.
            #
            #   @return [ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Network]
            required :network, -> { ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Network }

            # @!attribute parsed
            #   Fields extracted by `parseParams`. Custom rules return each field after content
            #   filters, with `null` when nothing matches (`[]` for `list` rules). Prebuilt
            #   parsers return the record or lists described under `parseParams.parser`.
            #
            #   @return [ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Parsed]
            required :parsed, -> { ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Parsed }

            # @!attribute product
            #   Product details found on the page.
            #
            #   @return [ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Product]
            required :product, -> { ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Product }

            # @!attribute profile
            #   Browser profile used for this scrape. `null` when no profile was requested.
            #
            #   @return [ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Profile, nil]
            required :profile,
                     -> { ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Profile },
                     nil?: true

            # @!attribute request_id
            #   Unique ID of this request, also in `X-Request-Id`. Include it when contacting
            #   support.
            #
            #   @return [String]
            required :request_id, String

            # @!attribute screenshot
            #   Screenshot as a base64 image data URL.
            #
            #   @return [ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Screenshot]
            required :screenshot, -> { ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Screenshot }

            # @!attribute url
            #   Final URL after redirects and browser actions, or the last one reached when the
            #   site blocks the request.
            #
            #   @return [String]
            required :url, String

            # @!attribute actions_applied
            #   One outcome per browser action, in order. If the browser reports a failed or
            #   skipped step, synchronous POST /v1/web/scrape returns any available HTML or
            #   screenshot you requested. Check `actionsApplied` before using the capture.
            #   Delivering one or both captures incurs a single 2-credit base charge. Normal
            #   burst pricing and exemptions apply. Failed extractions cost nothing. Other
            #   requested outputs report `ACTION_FAILED` unless the page was missing or the
            #   request timed out. Without a capture, the same charge applies if any step failed
            #   and a `perform` step was applied or failed. On timeout, the same charge applies
            #   if a `perform` step was applied or failed, or a browser request containing one
            #   was still in flight. A reply without action outcomes does not count. If the
            #   browser reports a page or action failure and no attempt captures the page, the
            #   same charge applies when the API cancels another attempt containing a `perform`,
            #   even before that step starts. Normal 404 billing still applies.
            #
            #   @return [Array<ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::ActionsApplied>, nil]
            optional :actions_applied,
                     -> { ContextDev::Internal::Type::ArrayOf[ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::ActionsApplied] },
                     api_name: :actionsApplied

            # @!attribute is_partial
            #   `true` when at least one output succeeded and the request was incomplete. This
            #   includes a capture returned after a failed or skipped action, even if all
            #   requested formats succeeded. Absent otherwise.
            #
            #   @return [Boolean, ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::IsPartial, nil]
            optional :is_partial,
                     enum: -> { ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::IsPartial },
                     api_name: :isPartial

            # @!attribute key_metadata
            #   Credits this request used and your remaining balance.
            #
            #   @return [ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::KeyMetadata, nil]
            optional :key_metadata,
                     -> { ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::KeyMetadata }

            # @!method initialize(bytes:, cache_metadata:, changes:, highlights:, html:, images:, json:, markdown:, metadata:, network:, parsed:, product:, profile:, request_id:, screenshot:, url:, actions_applied: nil, is_partial: nil, key_metadata: nil)
            #   Some parameter documentations has been truncated, see
            #   {ContextDev::Models::BatchGetResultsResponse::Data::Error::Result} for more
            #   details.
            #
            #   Errors for each format. Omitted when the page couldn't be scraped at all.
            #
            #   @param bytes [ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Bytes] The original response body, untouched by waits, actions, and filters.
            #
            #   @param cache_metadata [ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::CacheMetadata] Cache status of this response.
            #
            #   @param changes [ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Changes] Whether the page's content changed since your last scrape with the same content
            #
            #   @param highlights [ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Highlights] Excerpts that best match your query, in page order. `[Heading]` adds context; `…
            #
            #   @param html [ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::HTML] Rendered HTML of the page, after content filters.
            #
            #   @param images [ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Images] Images found on the page, after content filters. `[]` when there are none.
            #
            #   @param json [ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Json] Object matching `jsonParams.schema`.
            #
            #   @param markdown [ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Markdown] Page content as Markdown, after content filters.
            #
            #   @param metadata [ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Metadata] Page metadata. Fields are omitted when not found.
            #
            #   @param network [ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Network] Responses the page loaded from URLs matching `networkParams.urls`, in arrival or
            #
            #   @param parsed [ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Parsed] Fields extracted by `parseParams`. Custom rules return each field after content
            #
            #   @param product [ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Product] Product details found on the page.
            #
            #   @param profile [ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Profile, nil] Browser profile used for this scrape. `null` when no profile was requested.
            #
            #   @param request_id [String] Unique ID of this request, also in `X-Request-Id`. Include it when contacting su
            #
            #   @param screenshot [ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Screenshot] Screenshot as a base64 image data URL.
            #
            #   @param url [String] Final URL after redirects and browser actions, or the last one reached when the
            #
            #   @param actions_applied [Array<ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::ActionsApplied>] One outcome per browser action, in order. If the browser reports a failed or ski
            #
            #   @param is_partial [Boolean, ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::IsPartial] `true` when at least one output succeeded and the request was incomplete. This i
            #
            #   @param key_metadata [ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::KeyMetadata] Credits this request used and your remaining balance.

            # @see ContextDev::Models::BatchGetResultsResponse::Data::Error::Result#bytes
            class Bytes < ContextDev::Internal::Type::BaseModel
              # @!attribute data
              #
              #   @return [ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Bytes::Data, nil]
              required :data,
                       -> { ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Bytes::Data },
                       nil?: true

              # @!attribute requested
              #   Whether you requested this output in `formats`.
              #
              #   @return [Boolean]
              required :requested, ContextDev::Internal::Type::Boolean

              # @!attribute success
              #   `true` when the output succeeded, `false` when it failed, `null` when it was not
              #   requested.
              #
              #   @return [Boolean, nil]
              required :success, ContextDev::Internal::Type::Boolean, nil?: true

              # @!attribute error_code
              #   Machine-readable error code. Present only when `success` is `false`.
              #
              #   @return [String, nil]
              optional :error_code, String

              # @!attribute message
              #   Human-readable explanation of the error and how to resolve it.
              #
              #   @return [String, nil]
              optional :message, String

              # @!method initialize(data:, requested:, success:, error_code: nil, message: nil)
              #   Some parameter documentations has been truncated, see
              #   {ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Bytes} for
              #   more details.
              #
              #   The original response body, untouched by waits, actions, and filters.
              #
              #   @param data [ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Bytes::Data, nil]
              #
              #   @param requested [Boolean] Whether you requested this output in `formats`.
              #
              #   @param success [Boolean, nil] `true` when the output succeeded, `false` when it failed, `null` when it was not
              #
              #   @param error_code [String] Machine-readable error code. Present only when `success` is `false`.
              #
              #   @param message [String] Human-readable explanation of the error and how to resolve it.

              # @see ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Bytes#data
              class Data < ContextDev::Internal::Type::BaseModel
                # @!attribute base64
                #   Response body as base64, after HTTP decompression. Up to 50 MiB decoded.
                #
                #   @return [String]
                required :base64, String

                # @!attribute content_type
                #   `Content-Type` of the response.
                #
                #   @return [String]
                required :content_type, String, api_name: :contentType

                # @!method initialize(base64:, content_type:)
                #   @param base64 [String] Response body as base64, after HTTP decompression. Up to 50 MiB decoded.
                #
                #   @param content_type [String] `Content-Type` of the response.
              end
            end

            # @see ContextDev::Models::BatchGetResultsResponse::Data::Error::Result#cache_metadata
            class CacheMetadata < ContextDev::Internal::Type::BaseModel
              # @!attribute age_ms
              #   Age of the cached data, in milliseconds. `0` for `miss` and `zdr`.
              #
              #   @return [Integer]
              required :age_ms, Integer

              # @!attribute status
              #   `hit` when served from cache, `miss` when fetched fresh, `zdr` when zero data
              #   retention bypassed the cache.
              #
              #   @return [Symbol, ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::CacheMetadata::Status]
              required :status,
                       enum: -> { ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::CacheMetadata::Status }

              # @!method initialize(age_ms:, status:)
              #   Some parameter documentations has been truncated, see
              #   {ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::CacheMetadata}
              #   for more details.
              #
              #   Cache status of this response.
              #
              #   @param age_ms [Integer] Age of the cached data, in milliseconds. `0` for `miss` and `zdr`.
              #
              #   @param status [Symbol, ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::CacheMetadata::Status] `hit` when served from cache, `miss` when fetched fresh, `zdr` when zero data re

              # `hit` when served from cache, `miss` when fetched fresh, `zdr` when zero data
              # retention bypassed the cache.
              #
              # @see ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::CacheMetadata#status
              module Status
                extend ContextDev::Internal::Type::Enum

                HIT = :hit
                MISS = :miss
                ZDR = :zdr

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end

            # @see ContextDev::Models::BatchGetResultsResponse::Data::Error::Result#changes
            class Changes < ContextDev::Internal::Type::BaseModel
              # @!attribute data
              #   How the page compares with your last scrape of it.
              #
              #   @return [ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Changes::Data, nil]
              required :data,
                       -> { ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Changes::Data },
                       nil?: true

              # @!attribute requested
              #   Whether you requested this output in `formats`.
              #
              #   @return [Boolean]
              required :requested, ContextDev::Internal::Type::Boolean

              # @!attribute success
              #   `true` when the output succeeded, `false` when it failed, `null` when it was not
              #   requested.
              #
              #   @return [Boolean, nil]
              required :success, ContextDev::Internal::Type::Boolean, nil?: true

              # @!attribute error_code
              #   Machine-readable error code. Present only when `success` is `false`.
              #
              #   @return [String, nil]
              optional :error_code, String

              # @!attribute message
              #   Human-readable explanation of the error and how to resolve it.
              #
              #   @return [String, nil]
              optional :message, String

              # @!method initialize(data:, requested:, success:, error_code: nil, message: nil)
              #   Some parameter documentations has been truncated, see
              #   {ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Changes} for
              #   more details.
              #
              #   Whether the page's content changed since your last scrape with the same content
              #   options. If the page appears incomplete, `changes` can fail with
              #   `INCOMPLETE_CONTENT` even when Markdown succeeds. The previous baseline is
              #   preserved. Retry the scrape.
              #
              #   @param data [ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Changes::Data, nil] How the page compares with your last scrape of it.
              #
              #   @param requested [Boolean] Whether you requested this output in `formats`.
              #
              #   @param success [Boolean, nil] `true` when the output succeeded, `false` when it failed, `null` when it was not
              #
              #   @param error_code [String] Machine-readable error code. Present only when `success` is `false`.
              #
              #   @param message [String] Human-readable explanation of the error and how to resolve it.

              # @see ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Changes#data
              class Data < ContextDev::Internal::Type::BaseModel
                # @!attribute checks
                #   Each check on its own, whether or not `changesParams.compareBy` used it.
                #
                #   @return [ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Changes::Data::Checks]
                required :checks,
                         -> { ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Changes::Data::Checks }

                # @!attribute content_hash
                #   Fingerprint of the page content. The same value means the same content.
                #
                #   @return [String]
                required :content_hash, String, api_name: :contentHash

                # @!attribute diff
                #   Lines added (`+`) and removed (`-`) since your last scrape. Needs
                #   `changesParams.diff`. `null` when nothing changed, or above 400 changed lines or
                #   200,000 characters.
                #
                #   @return [String, nil]
                required :diff, String, nil?: true

                # @!attribute previous_scrape_at
                #   When you last scraped this page. `null` when `status` is `new`.
                #
                #   @return [Time, nil]
                required :previous_scrape_at, Time, api_name: :previousScrapeAt, nil?: true

                # @!attribute status
                #   `new` on your first scrape of this page with these content options, `changed`
                #   when it differs from your last scrape, `unchanged` otherwise.
                #
                #   @return [Symbol, ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Changes::Data::Status]
                required :status,
                         enum: -> { ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Changes::Data::Status }

                # @!method initialize(checks:, content_hash:, diff:, previous_scrape_at:, status:)
                #   Some parameter documentations has been truncated, see
                #   {ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Changes::Data}
                #   for more details.
                #
                #   How the page compares with your last scrape of it.
                #
                #   @param checks [ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Changes::Data::Checks] Each check on its own, whether or not `changesParams.compareBy` used it.
                #
                #   @param content_hash [String] Fingerprint of the page content. The same value means the same content.
                #
                #   @param diff [String, nil] Lines added (`+`) and removed (`-`) since your last scrape. Needs `changesParams
                #
                #   @param previous_scrape_at [Time, nil] When you last scraped this page. `null` when `status` is `new`.
                #
                #   @param status [Symbol, ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Changes::Data::Status] `new` on your first scrape of this page with these content options, `changed` wh

                # @see ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Changes::Data#checks
                class Checks < ContextDev::Internal::Type::BaseModel
                  # @!attribute content
                  #   Whether the page content changed since your last scrape. `null` when `status` is
                  #   `new`.
                  #
                  #   @return [Symbol, ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Changes::Data::Checks::Content, nil]
                  required :content,
                           enum: -> { ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Changes::Data::Checks::Content },
                           nil?: true

                  # @!attribute etag
                  #   Whether the page's `ETag` header changed since your last scrape. `null` when
                  #   either scrape had none.
                  #
                  #   @return [Symbol, ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Changes::Data::Checks::Etag, nil]
                  required :etag,
                           enum: -> { ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Changes::Data::Checks::Etag },
                           nil?: true

                  # @!method initialize(content:, etag:)
                  #   Some parameter documentations has been truncated, see
                  #   {ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Changes::Data::Checks}
                  #   for more details.
                  #
                  #   Each check on its own, whether or not `changesParams.compareBy` used it.
                  #
                  #   @param content [Symbol, ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Changes::Data::Checks::Content, nil] Whether the page content changed since your last scrape. `null` when `status` is
                  #
                  #   @param etag [Symbol, ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Changes::Data::Checks::Etag, nil] Whether the page's `ETag` header changed since your last scrape. `null` when eit

                  # Whether the page content changed since your last scrape. `null` when `status` is
                  # `new`.
                  #
                  # @see ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Changes::Data::Checks#content
                  module Content
                    extend ContextDev::Internal::Type::Enum

                    CHANGED = :changed
                    UNCHANGED = :unchanged

                    # @!method self.values
                    #   @return [Array<Symbol>]
                  end

                  # Whether the page's `ETag` header changed since your last scrape. `null` when
                  # either scrape had none.
                  #
                  # @see ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Changes::Data::Checks#etag
                  module Etag
                    extend ContextDev::Internal::Type::Enum

                    CHANGED = :changed
                    UNCHANGED = :unchanged

                    # @!method self.values
                    #   @return [Array<Symbol>]
                  end
                end

                # `new` on your first scrape of this page with these content options, `changed`
                # when it differs from your last scrape, `unchanged` otherwise.
                #
                # @see ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Changes::Data#status
                module Status
                  extend ContextDev::Internal::Type::Enum

                  NEW = :new
                  CHANGED = :changed
                  UNCHANGED = :unchanged

                  # @!method self.values
                  #   @return [Array<Symbol>]
                end
              end
            end

            # @see ContextDev::Models::BatchGetResultsResponse::Data::Error::Result#highlights
            class Highlights < ContextDev::Internal::Type::BaseModel
              # @!attribute data
              #
              #   @return [Array<String>, nil]
              required :data, ContextDev::Internal::Type::ArrayOf[String], nil?: true

              # @!attribute requested
              #   Whether you requested this output in `formats`.
              #
              #   @return [Boolean]
              required :requested, ContextDev::Internal::Type::Boolean

              # @!attribute success
              #   `true` when the output succeeded, `false` when it failed, `null` when it was not
              #   requested.
              #
              #   @return [Boolean, nil]
              required :success, ContextDev::Internal::Type::Boolean, nil?: true

              # @!attribute error_code
              #   Machine-readable error code. Present only when `success` is `false`.
              #
              #   @return [String, nil]
              optional :error_code, String

              # @!attribute message
              #   Human-readable explanation of the error and how to resolve it.
              #
              #   @return [String, nil]
              optional :message, String

              # @!method initialize(data:, requested:, success:, error_code: nil, message: nil)
              #   Some parameter documentations has been truncated, see
              #   {ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Highlights}
              #   for more details.
              #
              #   Excerpts that best match your query, in page order. `[Heading]` adds context;
              #   `…` marks skipped text.
              #
              #   @param data [Array<String>, nil]
              #
              #   @param requested [Boolean] Whether you requested this output in `formats`.
              #
              #   @param success [Boolean, nil] `true` when the output succeeded, `false` when it failed, `null` when it was not
              #
              #   @param error_code [String] Machine-readable error code. Present only when `success` is `false`.
              #
              #   @param message [String] Human-readable explanation of the error and how to resolve it.
            end

            # @see ContextDev::Models::BatchGetResultsResponse::Data::Error::Result#html
            class HTML < ContextDev::Internal::Type::BaseModel
              # @!attribute data
              #
              #   @return [String, nil]
              required :data, String, nil?: true

              # @!attribute requested
              #   Whether you requested this output in `formats`.
              #
              #   @return [Boolean]
              required :requested, ContextDev::Internal::Type::Boolean

              # @!attribute success
              #   `true` when the output succeeded, `false` when it failed, `null` when it was not
              #   requested.
              #
              #   @return [Boolean, nil]
              required :success, ContextDev::Internal::Type::Boolean, nil?: true

              # @!attribute error_code
              #   Machine-readable error code. Present only when `success` is `false`.
              #
              #   @return [String, nil]
              optional :error_code, String

              # @!attribute message
              #   Human-readable explanation of the error and how to resolve it.
              #
              #   @return [String, nil]
              optional :message, String

              # @!method initialize(data:, requested:, success:, error_code: nil, message: nil)
              #   Some parameter documentations has been truncated, see
              #   {ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::HTML} for
              #   more details.
              #
              #   Rendered HTML of the page, after content filters.
              #
              #   @param data [String, nil]
              #
              #   @param requested [Boolean] Whether you requested this output in `formats`.
              #
              #   @param success [Boolean, nil] `true` when the output succeeded, `false` when it failed, `null` when it was not
              #
              #   @param error_code [String] Machine-readable error code. Present only when `success` is `false`.
              #
              #   @param message [String] Human-readable explanation of the error and how to resolve it.
            end

            # @see ContextDev::Models::BatchGetResultsResponse::Data::Error::Result#images
            class Images < ContextDev::Internal::Type::BaseModel
              # @!attribute data
              #
              #   @return [Array<ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Images::Data>, nil]
              required :data,
                       -> { ContextDev::Internal::Type::ArrayOf[ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Images::Data] },
                       nil?: true

              # @!attribute requested
              #   Whether you requested this output in `formats`.
              #
              #   @return [Boolean]
              required :requested, ContextDev::Internal::Type::Boolean

              # @!attribute success
              #   `true` when the output succeeded, `false` when it failed, `null` when it was not
              #   requested.
              #
              #   @return [Boolean, nil]
              required :success, ContextDev::Internal::Type::Boolean, nil?: true

              # @!attribute error_code
              #   Machine-readable error code. Present only when `success` is `false`.
              #
              #   @return [String, nil]
              optional :error_code, String

              # @!attribute message
              #   Human-readable explanation of the error and how to resolve it.
              #
              #   @return [String, nil]
              optional :message, String

              # @!method initialize(data:, requested:, success:, error_code: nil, message: nil)
              #   Some parameter documentations has been truncated, see
              #   {ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Images} for
              #   more details.
              #
              #   Images found on the page, after content filters. `[]` when there are none.
              #
              #   @param data [Array<ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Images::Data>, nil]
              #
              #   @param requested [Boolean] Whether you requested this output in `formats`.
              #
              #   @param success [Boolean, nil] `true` when the output succeeded, `false` when it failed, `null` when it was not
              #
              #   @param error_code [String] Machine-readable error code. Present only when `success` is `false`.
              #
              #   @param message [String] Human-readable explanation of the error and how to resolve it.

              class Data < ContextDev::Internal::Type::BaseModel
                # @!attribute alt
                #   Alt text. `null` when the image has none.
                #
                #   @return [String, nil]
                required :alt, String, nil?: true

                # @!attribute url
                #   Image URL, or a data URI for inline images.
                #
                #   @return [String]
                required :url, String

                # @!attribute classification
                #   What the image shows, such as a photo, logo, or icon. Requires `classification`
                #   enrichment.
                #
                #   @return [Symbol, ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Images::Data::Classification, nil]
                optional :classification,
                         enum: -> { ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Images::Data::Classification }

                # @!attribute file_url
                #   Hosted copy of the image, valid for 24 hours after capture. Requires `file`
                #   enrichment; not returned with ZDR.
                #
                #   @return [String, nil]
                optional :file_url, String, api_name: :fileUrl

                # @!attribute height
                #   Image height in pixels. Requires `dimensions` enrichment.
                #
                #   @return [Integer, nil]
                optional :height, Integer

                # @!attribute width
                #   Image width in pixels. Requires `dimensions` enrichment.
                #
                #   @return [Integer, nil]
                optional :width, Integer

                # @!method initialize(alt:, url:, classification: nil, file_url: nil, height: nil, width: nil)
                #   Some parameter documentations has been truncated, see
                #   {ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Images::Data}
                #   for more details.
                #
                #   @param alt [String, nil] Alt text. `null` when the image has none.
                #
                #   @param url [String] Image URL, or a data URI for inline images.
                #
                #   @param classification [Symbol, ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Images::Data::Classification] What the image shows, such as a photo, logo, or icon. Requires `classification`
                #
                #   @param file_url [String] Hosted copy of the image, valid for 24 hours after capture. Requires `file` enri
                #
                #   @param height [Integer] Image height in pixels. Requires `dimensions` enrichment.
                #
                #   @param width [Integer] Image width in pixels. Requires `dimensions` enrichment.

                # What the image shows, such as a photo, logo, or icon. Requires `classification`
                # enrichment.
                #
                # @see ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Images::Data#classification
                module Classification
                  extend ContextDev::Internal::Type::Enum

                  PHOTOGRAPHY = :photography
                  ILLUSTRATION = :illustration
                  LOGO = :logo
                  WORDMARK = :wordmark
                  ICON = :icon
                  PATTERN = :pattern
                  GRAPHIC = :graphic
                  OTHER = :other

                  # @!method self.values
                  #   @return [Array<Symbol>]
                end
              end
            end

            # @see ContextDev::Models::BatchGetResultsResponse::Data::Error::Result#json
            class Json < ContextDev::Internal::Type::BaseModel
              # @!attribute data
              #
              #   @return [Hash{Symbol=>Object}, nil]
              required :data,
                       ContextDev::Internal::Type::HashOf[ContextDev::Internal::Type::Unknown],
                       nil?: true

              # @!attribute requested
              #   Whether you requested this output in `formats`.
              #
              #   @return [Boolean]
              required :requested, ContextDev::Internal::Type::Boolean

              # @!attribute success
              #   `true` when the output succeeded, `false` when it failed, `null` when it was not
              #   requested.
              #
              #   @return [Boolean, nil]
              required :success, ContextDev::Internal::Type::Boolean, nil?: true

              # @!attribute error_code
              #   Machine-readable error code. Present only when `success` is `false`.
              #
              #   @return [String, nil]
              optional :error_code, String

              # @!attribute is_truncated
              #   `true` when the page was too long to read in full, so some values may be
              #   missing.
              #
              #   @return [Boolean, ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Json::IsTruncated, nil]
              optional :is_truncated,
                       enum: -> { ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Json::IsTruncated },
                       api_name: :isTruncated

              # @!attribute message
              #   Human-readable explanation of the error and how to resolve it.
              #
              #   @return [String, nil]
              optional :message, String

              # @!method initialize(data:, requested:, success:, error_code: nil, is_truncated: nil, message: nil)
              #   Some parameter documentations has been truncated, see
              #   {ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Json} for
              #   more details.
              #
              #   Object matching `jsonParams.schema`.
              #
              #   @param data [Hash{Symbol=>Object}, nil]
              #
              #   @param requested [Boolean] Whether you requested this output in `formats`.
              #
              #   @param success [Boolean, nil] `true` when the output succeeded, `false` when it failed, `null` when it was not
              #
              #   @param error_code [String] Machine-readable error code. Present only when `success` is `false`.
              #
              #   @param is_truncated [Boolean, ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Json::IsTruncated] `true` when the page was too long to read in full, so some values may be missing
              #
              #   @param message [String] Human-readable explanation of the error and how to resolve it.

              # `true` when the page was too long to read in full, so some values may be
              # missing.
              #
              # @see ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Json#is_truncated
              module IsTruncated
                extend ContextDev::Internal::Type::Enum

                TRUE = true

                # @!method self.values
                #   @return [Array<Boolean>]
              end
            end

            # @see ContextDev::Models::BatchGetResultsResponse::Data::Error::Result#markdown
            class Markdown < ContextDev::Internal::Type::BaseModel
              # @!attribute data
              #
              #   @return [String, nil]
              required :data, String, nil?: true

              # @!attribute requested
              #   Whether you requested this output in `formats`.
              #
              #   @return [Boolean]
              required :requested, ContextDev::Internal::Type::Boolean

              # @!attribute success
              #   `true` when the output succeeded, `false` when it failed, `null` when it was not
              #   requested.
              #
              #   @return [Boolean, nil]
              required :success, ContextDev::Internal::Type::Boolean, nil?: true

              # @!attribute error_code
              #   Machine-readable error code. Present only when `success` is `false`.
              #
              #   @return [String, nil]
              optional :error_code, String

              # @!attribute message
              #   Human-readable explanation of the error and how to resolve it.
              #
              #   @return [String, nil]
              optional :message, String

              # @!attribute source
              #   Where the Markdown came from: `markdown-direct` (published by the site) or
              #   `html-conversion` (converted from the page). Omitted for PDFs and other files.
              #
              #   @return [Symbol, ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Markdown::Source, nil]
              optional :source,
                       enum: -> { ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Markdown::Source }

              # @!method initialize(data:, requested:, success:, error_code: nil, message: nil, source: nil)
              #   Some parameter documentations has been truncated, see
              #   {ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Markdown} for
              #   more details.
              #
              #   Page content as Markdown, after content filters.
              #
              #   @param data [String, nil]
              #
              #   @param requested [Boolean] Whether you requested this output in `formats`.
              #
              #   @param success [Boolean, nil] `true` when the output succeeded, `false` when it failed, `null` when it was not
              #
              #   @param error_code [String] Machine-readable error code. Present only when `success` is `false`.
              #
              #   @param message [String] Human-readable explanation of the error and how to resolve it.
              #
              #   @param source [Symbol, ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Markdown::Source] Where the Markdown came from: `markdown-direct` (published by the site) or `html

              # Where the Markdown came from: `markdown-direct` (published by the site) or
              # `html-conversion` (converted from the page). Omitted for PDFs and other files.
              #
              # @see ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Markdown#source
              module Source
                extend ContextDev::Internal::Type::Enum

                MARKDOWN_DIRECT = :"markdown-direct"
                HTML_CONVERSION = :"html-conversion"

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end

            # @see ContextDev::Models::BatchGetResultsResponse::Data::Error::Result#metadata
            class Metadata < ContextDev::Internal::Type::BaseModel
              # @!attribute additional_meta
              #   Other meta tags that don't have their own field.
              #
              #   @return [Hash{Symbol=>String, Array<String>}, nil]
              optional :additional_meta,
                       -> { ContextDev::Internal::Type::HashOf[union: ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Metadata::AdditionalMeta] },
                       api_name: :additionalMeta

              # @!attribute alternates
              #   Alternate links from `link rel="alternate"` tags, as absolute URLs.
              #
              #   @return [Array<ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Metadata::Alternate>, nil]
              optional :alternates,
                       -> { ContextDev::Internal::Type::ArrayOf[ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Metadata::Alternate] }

              # @!attribute author
              #   Author, when present.
              #
              #   @return [String, nil]
              optional :author, String

              # @!attribute canonical_url
              #   Absolute canonical URL, when present.
              #
              #   @return [String, nil]
              optional :canonical_url, String, api_name: :canonicalUrl

              # @!attribute description
              #   Best description found on the page.
              #
              #   @return [String, nil]
              optional :description, String

              # @!attribute favicon
              #   Absolute favicon URL, when present.
              #
              #   @return [String, nil]
              optional :favicon, String

              # @!attribute headings
              #   Headings (`h1` to `h6`) in page order, before any filtering. Up to 500.
              #
              #   @return [Array<ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Metadata::Heading>, nil]
              optional :headings,
                       -> { ContextDev::Internal::Type::ArrayOf[ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Metadata::Heading] }

              # @!attribute image
              #   Main preview image URL.
              #
              #   @return [String, nil]
              optional :image, String

              # @!attribute json_ld
              #   JSON-LD structured data blocks parsed from the page.
              #
              #   @return [Array<Hash{Symbol=>Object}>, nil]
              optional :json_ld,
                       ContextDev::Internal::Type::ArrayOf[ContextDev::Internal::Type::HashOf[ContextDev::Internal::Type::Unknown]],
                       api_name: :jsonLd

              # @!attribute keywords
              #   Keywords from the page's `keywords` meta tag.
              #
              #   @return [Array<String>, nil]
              optional :keywords, ContextDev::Internal::Type::ArrayOf[String]

              # @!attribute language
              #   Page language, from the `html` `lang` attribute or language meta tags.
              #
              #   @return [String, nil]
              optional :language, String

              # @!attribute modified_time
              #   When the page was last modified, when present.
              #
              #   @return [String, nil]
              optional :modified_time, String, api_name: :modifiedTime

              # @!attribute open_graph
              #   Open Graph tags, with the `og:` prefix removed and keys in camelCase.
              #
              #   @return [Hash{Symbol=>String, Array<String>}, nil]
              optional :open_graph,
                       -> { ContextDev::Internal::Type::HashOf[union: ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Metadata::OpenGraph] },
                       api_name: :openGraph

              # @!attribute published_time
              #   When the page was published, when present.
              #
              #   @return [String, nil]
              optional :published_time, String, api_name: :publishedTime

              # @!attribute robots
              #   `robots` meta directive, when present.
              #
              #   @return [String, nil]
              optional :robots, String

              # @!attribute site_name
              #   Name of the site or app.
              #
              #   @return [String, nil]
              optional :site_name, String, api_name: :siteName

              # @!attribute title
              #   Best title found on the page.
              #
              #   @return [String, nil]
              optional :title, String

              # @!attribute twitter
              #   Twitter card tags, with the `twitter:` prefix removed and keys in camelCase.
              #
              #   @return [Hash{Symbol=>String, Array<String>}, nil]
              optional :twitter,
                       -> { ContextDev::Internal::Type::HashOf[union: ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Metadata::Twitter] }

              # @!method initialize(additional_meta: nil, alternates: nil, author: nil, canonical_url: nil, description: nil, favicon: nil, headings: nil, image: nil, json_ld: nil, keywords: nil, language: nil, modified_time: nil, open_graph: nil, published_time: nil, robots: nil, site_name: nil, title: nil, twitter: nil)
              #   Page metadata. Fields are omitted when not found.
              #
              #   @param additional_meta [Hash{Symbol=>String, Array<String>}] Other meta tags that don't have their own field.
              #
              #   @param alternates [Array<ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Metadata::Alternate>] Alternate links from `link rel="alternate"` tags, as absolute URLs.
              #
              #   @param author [String] Author, when present.
              #
              #   @param canonical_url [String] Absolute canonical URL, when present.
              #
              #   @param description [String] Best description found on the page.
              #
              #   @param favicon [String] Absolute favicon URL, when present.
              #
              #   @param headings [Array<ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Metadata::Heading>] Headings (`h1` to `h6`) in page order, before any filtering. Up to 500.
              #
              #   @param image [String] Main preview image URL.
              #
              #   @param json_ld [Array<Hash{Symbol=>Object}>] JSON-LD structured data blocks parsed from the page.
              #
              #   @param keywords [Array<String>] Keywords from the page's `keywords` meta tag.
              #
              #   @param language [String] Page language, from the `html` `lang` attribute or language meta tags.
              #
              #   @param modified_time [String] When the page was last modified, when present.
              #
              #   @param open_graph [Hash{Symbol=>String, Array<String>}] Open Graph tags, with the `og:` prefix removed and keys in camelCase.
              #
              #   @param published_time [String] When the page was published, when present.
              #
              #   @param robots [String] `robots` meta directive, when present.
              #
              #   @param site_name [String] Name of the site or app.
              #
              #   @param title [String] Best title found on the page.
              #
              #   @param twitter [Hash{Symbol=>String, Array<String>}] Twitter card tags, with the `twitter:` prefix removed and keys in camelCase.

              module AdditionalMeta
                extend ContextDev::Internal::Type::Union

                variant String

                variant -> { ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Metadata::AdditionalMeta::StringArray }

                # @!method self.variants
                #   @return [Array(String, Array<String>)]

                # @type [ContextDev::Internal::Type::Converter]
                StringArray = ContextDev::Internal::Type::ArrayOf[String]
              end

              class Alternate < ContextDev::Internal::Type::BaseModel
                # @!attribute href
                #   Absolute URL of the alternate version.
                #
                #   @return [String]
                required :href, String

                # @!attribute hreflang
                #   Language or locale of the alternate version, when present.
                #
                #   @return [String, nil]
                optional :hreflang, String

                # @!attribute title
                #   Title of the alternate version, when present.
                #
                #   @return [String, nil]
                optional :title, String

                # @!attribute type
                #   MIME type of the alternate version, when present.
                #
                #   @return [String, nil]
                optional :type, String

                # @!method initialize(href:, hreflang: nil, title: nil, type: nil)
                #   @param href [String] Absolute URL of the alternate version.
                #
                #   @param hreflang [String] Language or locale of the alternate version, when present.
                #
                #   @param title [String] Title of the alternate version, when present.
                #
                #   @param type [String] MIME type of the alternate version, when present.
              end

              class Heading < ContextDev::Internal::Type::BaseModel
                # @!attribute level
                #   Heading level, from 1 (`h1`) to 6 (`h6`).
                #
                #   @return [Integer]
                required :level, Integer

                # @!attribute text
                #   Heading text with whitespace collapsed, truncated to 1000 characters.
                #
                #   @return [String]
                required :text, String

                # @!method initialize(level:, text:)
                #   @param level [Integer] Heading level, from 1 (`h1`) to 6 (`h6`).
                #
                #   @param text [String] Heading text with whitespace collapsed, truncated to 1000 characters.
              end

              module OpenGraph
                extend ContextDev::Internal::Type::Union

                variant String

                variant -> { ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Metadata::OpenGraph::StringArray }

                # @!method self.variants
                #   @return [Array(String, Array<String>)]

                # @type [ContextDev::Internal::Type::Converter]
                StringArray = ContextDev::Internal::Type::ArrayOf[String]
              end

              module Twitter
                extend ContextDev::Internal::Type::Union

                variant String

                variant -> { ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Metadata::Twitter::StringArray }

                # @!method self.variants
                #   @return [Array(String, Array<String>)]

                # @type [ContextDev::Internal::Type::Converter]
                StringArray = ContextDev::Internal::Type::ArrayOf[String]
              end
            end

            # @see ContextDev::Models::BatchGetResultsResponse::Data::Error::Result#network
            class Network < ContextDev::Internal::Type::BaseModel
              # @!attribute data
              #
              #   @return [Array<ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Network::Data>, nil]
              required :data,
                       -> { ContextDev::Internal::Type::ArrayOf[ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Network::Data] },
                       nil?: true

              # @!attribute requested
              #   Whether you requested this output in `formats`.
              #
              #   @return [Boolean]
              required :requested, ContextDev::Internal::Type::Boolean

              # @!attribute success
              #   `true` when the output succeeded, `false` when it failed, `null` when it was not
              #   requested.
              #
              #   @return [Boolean, nil]
              required :success, ContextDev::Internal::Type::Boolean, nil?: true

              # @!attribute error_code
              #   Machine-readable error code. Present only when `success` is `false`.
              #
              #   @return [String, nil]
              optional :error_code, String

              # @!attribute message
              #   Human-readable explanation of the error and how to resolve it.
              #
              #   @return [String, nil]
              optional :message, String

              # @!method initialize(data:, requested:, success:, error_code: nil, message: nil)
              #   Some parameter documentations has been truncated, see
              #   {ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Network} for
              #   more details.
              #
              #   Responses the page loaded from URLs matching `networkParams.urls`, in arrival
              #   order. Up to 20, 2 MiB each.
              #
              #   @param data [Array<ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Network::Data>, nil]
              #
              #   @param requested [Boolean] Whether you requested this output in `formats`.
              #
              #   @param success [Boolean, nil] `true` when the output succeeded, `false` when it failed, `null` when it was not
              #
              #   @param error_code [String] Machine-readable error code. Present only when `success` is `false`.
              #
              #   @param message [String] Human-readable explanation of the error and how to resolve it.

              class Data < ContextDev::Internal::Type::BaseModel
                # @!attribute body
                #   Response body after HTTP decompression, as text or base64 per `encoding`.
                #
                #   @return [String]
                required :body, String

                # @!attribute encoding
                #   `utf8` for text, JSON, XML, and HTML bodies; `base64` for others.
                #
                #   @return [Symbol, ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Network::Data::Encoding]
                required :encoding,
                         enum: -> { ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Network::Data::Encoding }

                # @!attribute status
                #   HTTP status code.
                #
                #   @return [Integer]
                required :status, Integer

                # @!attribute url
                #   URL of the request.
                #
                #   @return [String]
                required :url, String

                # @!attribute content_type
                #   `Content-Type` of the response. Absent when the response has none.
                #
                #   @return [String, nil]
                optional :content_type, String, api_name: :contentType

                # @!method initialize(body:, encoding:, status:, url:, content_type: nil)
                #   @param body [String] Response body after HTTP decompression, as text or base64 per `encoding`.
                #
                #   @param encoding [Symbol, ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Network::Data::Encoding] `utf8` for text, JSON, XML, and HTML bodies; `base64` for others.
                #
                #   @param status [Integer] HTTP status code.
                #
                #   @param url [String] URL of the request.
                #
                #   @param content_type [String] `Content-Type` of the response. Absent when the response has none.

                # `utf8` for text, JSON, XML, and HTML bodies; `base64` for others.
                #
                # @see ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Network::Data#encoding
                module Encoding
                  extend ContextDev::Internal::Type::Enum

                  UTF8 = :utf8
                  BASE64 = :base64

                  # @!method self.values
                  #   @return [Array<Symbol>]
                end
              end
            end

            # @see ContextDev::Models::BatchGetResultsResponse::Data::Error::Result#parsed
            class Parsed < ContextDev::Internal::Type::BaseModel
              # @!attribute data
              #
              #   @return [Hash{Symbol=>Object}, nil]
              required :data,
                       ContextDev::Internal::Type::HashOf[ContextDev::Internal::Type::Unknown],
                       nil?: true

              # @!attribute requested
              #   Whether you requested this output in `formats`.
              #
              #   @return [Boolean]
              required :requested, ContextDev::Internal::Type::Boolean

              # @!attribute success
              #   `true` when the output succeeded, `false` when it failed, `null` when it was not
              #   requested.
              #
              #   @return [Boolean, nil]
              required :success, ContextDev::Internal::Type::Boolean, nil?: true

              # @!attribute type
              #   Prebuilt parser that ran, or `custom` for custom rules or when `parse` was not
              #   requested.
              #
              #   @return [Symbol, ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Parsed::Type]
              required :type,
                       enum: -> { ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Parsed::Type }

              # @!attribute error_code
              #   Machine-readable error code. Present only when `success` is `false`.
              #
              #   @return [String, nil]
              optional :error_code, String

              # @!attribute message
              #   Human-readable explanation of the error and how to resolve it.
              #
              #   @return [String, nil]
              optional :message, String

              # @!method initialize(data:, requested:, success:, type:, error_code: nil, message: nil)
              #   Some parameter documentations has been truncated, see
              #   {ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Parsed} for
              #   more details.
              #
              #   Fields extracted by `parseParams`. Custom rules return each field after content
              #   filters, with `null` when nothing matches (`[]` for `list` rules). Prebuilt
              #   parsers return the record or lists described under `parseParams.parser`.
              #
              #   @param data [Hash{Symbol=>Object}, nil]
              #
              #   @param requested [Boolean] Whether you requested this output in `formats`.
              #
              #   @param success [Boolean, nil] `true` when the output succeeded, `false` when it failed, `null` when it was not
              #
              #   @param type [Symbol, ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Parsed::Type] Prebuilt parser that ran, or `custom` for custom rules or when `parse` was not r
              #
              #   @param error_code [String] Machine-readable error code. Present only when `success` is `false`.
              #
              #   @param message [String] Human-readable explanation of the error and how to resolve it.

              # Prebuilt parser that ran, or `custom` for custom rules or when `parse` was not
              # requested.
              #
              # @see ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Parsed#type
              module Type
                extend ContextDev::Internal::Type::Enum

                CUSTOM = :custom
                GOOGLE_MAPS = :"google-maps"
                GOOGLE_MAPS_REVIEWS = :"google-maps-reviews"
                GOOGLE_PLAY = :"google-play"
                GOOGLE_PLAY_REVIEWS = :"google-play-reviews"
                APP_STORE = :"app-store"
                APP_STORE_REVIEWS = :"app-store-reviews"
                G2_REVIEWS = :"g2-reviews"
                INSTAGRAM_PROFILE = :"instagram-profile"
                INSTAGRAM_POST = :"instagram-post"
                INSTAGRAM_FEED = :"instagram-feed"
                TIKTOK_PROFILE = :"tiktok-profile"
                TIKTOK_VIDEO = :"tiktok-video"
                TIKTOK_FEED = :"tiktok-feed"
                TIKTOK_COMMENTS = :"tiktok-comments"
                TIKTOK_FOLLOWERS = :"tiktok-followers"
                TIKTOK_FOLLOWING = :"tiktok-following"
                TIKTOK_USER_SEARCH = :"tiktok-user-search"
                REDDIT_POST = :"reddit-post"
                REDDIT_SEARCH = :"reddit-search"
                REDDIT_SUBREDDIT = :"reddit-subreddit"
                REDDIT_USER = :"reddit-user"
                YELP_SEARCH = :"yelp-search"
                YELP_REVIEWS = :"yelp-reviews"
                TRIPADVISOR_REVIEWS = :"tripadvisor-reviews"
                AMAZON_SEARCH = :"amazon-search"
                AMAZON_PRODUCT = :"amazon-product"
                AMAZON_PRICING = :"amazon-pricing"
                AMAZON_BESTSELLERS = :"amazon-bestsellers"
                AMAZON_SELLER = :"amazon-seller"
                AMAZON_REVIEWS = :"amazon-reviews"
                POSHMARK_LISTING = :"poshmark-listing"
                POSHMARK_SEARCH = :"poshmark-search"
                SHOPGOODWILL_ITEM = :"shopgoodwill-item"
                SHOPGOODWILL_SEARCH = :"shopgoodwill-search"
                GOAT_PRODUCT = :"goat-product"
                GOAT_SEARCH = :"goat-search"
                STOCKX_PRODUCT = :"stockx-product"
                STOCKX_SEARCH = :"stockx-search"
                FARFETCH_PRODUCT = :"farfetch-product"
                FARFETCH_SEARCH = :"farfetch-search"
                EBAY_LISTING = :"ebay-listing"
                EBAY_SEARCH = :"ebay-search"
                EMAILS = :emails
                PHONE_NUMBERS = :"phone-numbers"
                LINKS = :links

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end

            # @see ContextDev::Models::BatchGetResultsResponse::Data::Error::Result#product
            class Product < ContextDev::Internal::Type::BaseModel
              # @!attribute data
              #
              #   @return [ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Product::Data, nil]
              required :data,
                       -> { ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Product::Data },
                       nil?: true

              # @!attribute requested
              #   Whether you requested this output in `formats`.
              #
              #   @return [Boolean]
              required :requested, ContextDev::Internal::Type::Boolean

              # @!attribute success
              #   `true` when the output succeeded, `false` when it failed, `null` when it was not
              #   requested.
              #
              #   @return [Boolean, nil]
              required :success, ContextDev::Internal::Type::Boolean, nil?: true

              # @!attribute error_code
              #   Machine-readable error code. Present only when `success` is `false`.
              #
              #   @return [String, nil]
              optional :error_code, String

              # @!attribute message
              #   Human-readable explanation of the error and how to resolve it.
              #
              #   @return [String, nil]
              optional :message, String

              # @!method initialize(data:, requested:, success:, error_code: nil, message: nil)
              #   Some parameter documentations has been truncated, see
              #   {ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Product} for
              #   more details.
              #
              #   Product details found on the page.
              #
              #   @param data [ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Product::Data, nil]
              #
              #   @param requested [Boolean] Whether you requested this output in `formats`.
              #
              #   @param success [Boolean, nil] `true` when the output succeeded, `false` when it failed, `null` when it was not
              #
              #   @param error_code [String] Machine-readable error code. Present only when `success` is `false`.
              #
              #   @param message [String] Human-readable explanation of the error and how to resolve it.

              # @see ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Product#data
              class Data < ContextDev::Internal::Type::BaseModel
                # @!attribute is_product_page
                #   Whether the page is a product detail page.
                #
                #   @return [Boolean]
                required :is_product_page, ContextDev::Internal::Type::Boolean, api_name: :isProductPage

                # @!attribute product
                #   The extracted product. `null` when the page is not a product detail page.
                #
                #   @return [ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Product::Data::Product, nil]
                required :product,
                         -> { ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Product::Data::Product },
                         nil?: true

                # @!method initialize(is_product_page:, product:)
                #   @param is_product_page [Boolean] Whether the page is a product detail page.
                #
                #   @param product [ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Product::Data::Product, nil] The extracted product. `null` when the page is not a product detail page.

                # @see ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Product::Data#product
                class Product < ContextDev::Internal::Type::BaseModel
                  # @!attribute availability
                  #   Stock or ordering availability.
                  #
                  #   @return [Symbol, ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Product::Data::Product::Availability, nil]
                  required :availability,
                           enum: -> { ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Product::Data::Product::Availability },
                           nil?: true

                  # @!attribute brand
                  #   Brand or vendor.
                  #
                  #   @return [String, nil]
                  required :brand, String, nil?: true

                  # @!attribute category
                  #   Product category.
                  #
                  #   @return [String, nil]
                  required :category, String, nil?: true

                  # @!attribute currency
                  #   ISO 4217 currency code of `price`.
                  #
                  #   @return [String, nil]
                  required :currency, String, nil?: true

                  # @!attribute description
                  #   Product description.
                  #
                  #   @return [String, nil]
                  required :description, String, nil?: true

                  # @!attribute dimensions
                  #   Product dimensions as shown on the page.
                  #
                  #   @return [Array<String>]
                  required :dimensions, ContextDev::Internal::Type::ArrayOf[String]

                  # @!attribute features
                  #   Key features and specifications.
                  #
                  #   @return [Array<String>]
                  required :features, ContextDev::Internal::Type::ArrayOf[String]

                  # @!attribute images
                  #   Product image URLs, main image first.
                  #
                  #   @return [Array<String>]
                  required :images, ContextDev::Internal::Type::ArrayOf[String]

                  # @!attribute image_url
                  #   Main product image URL.
                  #
                  #   @return [String, nil]
                  required :image_url, String, api_name: :imageUrl, nil?: true

                  # @!attribute name
                  #   Product name.
                  #
                  #   @return [String]
                  required :name, String

                  # @!attribute price
                  #   Current price.
                  #
                  #   @return [Float, nil]
                  required :price, Float, nil?: true

                  # @!attribute regular_price
                  #   List price before any discount.
                  #
                  #   @return [Float, nil]
                  required :regular_price, Float, api_name: :regularPrice, nil?: true

                  # @!attribute sku
                  #   Product identifier such as a SKU or model number.
                  #
                  #   @return [String, nil]
                  required :sku, String, nil?: true

                  # @!attribute tags
                  #   Product tags.
                  #
                  #   @return [Array<String>]
                  required :tags, ContextDev::Internal::Type::ArrayOf[String]

                  # @!attribute target_audience
                  #   Intended audience.
                  #
                  #   @return [Array<String>]
                  required :target_audience,
                           ContextDev::Internal::Type::ArrayOf[String],
                           api_name: :targetAudience

                  # @!attribute variants
                  #   Product variants, such as colors or sizes. May not include every variant the
                  #   store offers.
                  #
                  #   @return [Array<ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Product::Data::Product::Variant>]
                  required :variants,
                           -> { ContextDev::Internal::Type::ArrayOf[ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Product::Data::Product::Variant] }

                  # @!method initialize(availability:, brand:, category:, currency:, description:, dimensions:, features:, images:, image_url:, name:, price:, regular_price:, sku:, tags:, target_audience:, variants:)
                  #   Some parameter documentations has been truncated, see
                  #   {ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Product::Data::Product}
                  #   for more details.
                  #
                  #   The extracted product. `null` when the page is not a product detail page.
                  #
                  #   @param availability [Symbol, ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Product::Data::Product::Availability, nil] Stock or ordering availability.
                  #
                  #   @param brand [String, nil] Brand or vendor.
                  #
                  #   @param category [String, nil] Product category.
                  #
                  #   @param currency [String, nil] ISO 4217 currency code of `price`.
                  #
                  #   @param description [String, nil] Product description.
                  #
                  #   @param dimensions [Array<String>] Product dimensions as shown on the page.
                  #
                  #   @param features [Array<String>] Key features and specifications.
                  #
                  #   @param images [Array<String>] Product image URLs, main image first.
                  #
                  #   @param image_url [String, nil] Main product image URL.
                  #
                  #   @param name [String] Product name.
                  #
                  #   @param price [Float, nil] Current price.
                  #
                  #   @param regular_price [Float, nil] List price before any discount.
                  #
                  #   @param sku [String, nil] Product identifier such as a SKU or model number.
                  #
                  #   @param tags [Array<String>] Product tags.
                  #
                  #   @param target_audience [Array<String>] Intended audience.
                  #
                  #   @param variants [Array<ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Product::Data::Product::Variant>] Product variants, such as colors or sizes. May not include every variant the sto

                  # Stock or ordering availability.
                  #
                  # @see ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Product::Data::Product#availability
                  module Availability
                    extend ContextDev::Internal::Type::Enum

                    IN_STOCK = :in_stock
                    OUT_OF_STOCK = :out_of_stock
                    LIMITED_AVAILABILITY = :limited_availability
                    PREORDER = :preorder
                    BACKORDER = :backorder
                    MADE_TO_ORDER = :made_to_order
                    DISCONTINUED = :discontinued

                    # @!method self.values
                    #   @return [Array<Symbol>]
                  end

                  class Variant < ContextDev::Internal::Type::BaseModel
                    # @!attribute attributes
                    #   What sets this variant apart, such as color, size, material, or pattern.
                    #
                    #   @return [Hash{Symbol=>String}]
                    required :attributes, ContextDev::Internal::Type::HashOf[String]

                    # @!attribute images
                    #   Image URLs for this variant.
                    #
                    #   @return [Array<String>]
                    required :images, ContextDev::Internal::Type::ArrayOf[String]

                    # @!attribute sku
                    #   SKU of this variant. `null` when not stated.
                    #
                    #   @return [String, nil]
                    required :sku, String, nil?: true

                    # @!attribute url
                    #   URL of this variant, when available. Variants can share a URL.
                    #
                    #   @return [String, nil]
                    required :url, String, nil?: true

                    # @!attribute availability
                    #   Stock or ordering availability of this variant.
                    #
                    #   @return [Symbol, ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Product::Data::Product::Variant::Availability, nil]
                    optional :availability,
                             enum: -> { ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Product::Data::Product::Variant::Availability },
                             nil?: true

                    # @!attribute currency
                    #   Currency code of `price`, such as `USD` or `EUR`, when stated.
                    #
                    #   @return [String, nil]
                    optional :currency, String, nil?: true

                    # @!attribute price
                    #   Price of this variant, when stated.
                    #
                    #   @return [Float, nil]
                    optional :price, Float, nil?: true

                    # @!method initialize(attributes:, images:, sku:, url:, availability: nil, currency: nil, price: nil)
                    #   @param attributes [Hash{Symbol=>String}] What sets this variant apart, such as color, size, material, or pattern.
                    #
                    #   @param images [Array<String>] Image URLs for this variant.
                    #
                    #   @param sku [String, nil] SKU of this variant. `null` when not stated.
                    #
                    #   @param url [String, nil] URL of this variant, when available. Variants can share a URL.
                    #
                    #   @param availability [Symbol, ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Product::Data::Product::Variant::Availability, nil] Stock or ordering availability of this variant.
                    #
                    #   @param currency [String, nil] Currency code of `price`, such as `USD` or `EUR`, when stated.
                    #
                    #   @param price [Float, nil] Price of this variant, when stated.

                    # Stock or ordering availability of this variant.
                    #
                    # @see ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Product::Data::Product::Variant#availability
                    module Availability
                      extend ContextDev::Internal::Type::Enum

                      IN_STOCK = :in_stock
                      OUT_OF_STOCK = :out_of_stock
                      LIMITED_AVAILABILITY = :limited_availability
                      PREORDER = :preorder
                      BACKORDER = :backorder
                      MADE_TO_ORDER = :made_to_order
                      DISCONTINUED = :discontinued

                      # @!method self.values
                      #   @return [Array<Symbol>]
                    end
                  end
                end
              end
            end

            # @see ContextDev::Models::BatchGetResultsResponse::Data::Error::Result#profile
            class Profile < ContextDev::Internal::Type::BaseModel
              # @!attribute id
              #   ID of the browser profile. Save it, then pass it as
              #   `sharedParams.profile.profileId` to scrape as this user again.
              #
              #   @return [String]
              required :id, String

              # @!method initialize(id:)
              #   Some parameter documentations has been truncated, see
              #   {ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Profile} for
              #   more details.
              #
              #   Browser profile used for this scrape. `null` when no profile was requested.
              #
              #   @param id [String] ID of the browser profile. Save it, then pass it as `sharedParams.profile.profil
            end

            # @see ContextDev::Models::BatchGetResultsResponse::Data::Error::Result#screenshot
            class Screenshot < ContextDev::Internal::Type::BaseModel
              # @!attribute data
              #
              #   @return [String, nil]
              required :data, String, nil?: true

              # @!attribute requested
              #   Whether you requested this output in `formats`.
              #
              #   @return [Boolean]
              required :requested, ContextDev::Internal::Type::Boolean

              # @!attribute success
              #   `true` when the output succeeded, `false` when it failed, `null` when it was not
              #   requested.
              #
              #   @return [Boolean, nil]
              required :success, ContextDev::Internal::Type::Boolean, nil?: true

              # @!attribute error_code
              #   Machine-readable error code. Present only when `success` is `false`.
              #
              #   @return [String, nil]
              optional :error_code, String

              # @!attribute message
              #   Human-readable explanation of the error and how to resolve it.
              #
              #   @return [String, nil]
              optional :message, String

              # @!method initialize(data:, requested:, success:, error_code: nil, message: nil)
              #   Some parameter documentations has been truncated, see
              #   {ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Screenshot}
              #   for more details.
              #
              #   Screenshot as a base64 image data URL.
              #
              #   @param data [String, nil]
              #
              #   @param requested [Boolean] Whether you requested this output in `formats`.
              #
              #   @param success [Boolean, nil] `true` when the output succeeded, `false` when it failed, `null` when it was not
              #
              #   @param error_code [String] Machine-readable error code. Present only when `success` is `false`.
              #
              #   @param message [String] Human-readable explanation of the error and how to resolve it.
            end

            class ActionsApplied < ContextDev::Internal::Type::BaseModel
              # @!attribute instruction
              #
              #   @return [String]
              required :instruction, String

              # @!attribute status
              #   `applied` when the result was confirmed on the page, `failed` when it wasn't,
              #   and `skipped` when the action never ran.
              #
              #   @return [Symbol, ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::ActionsApplied::Status]
              required :status,
                       enum: -> { ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::ActionsApplied::Status }

              # @!attribute completion_evidence
              #   What on the page confirmed the action worked.
              #
              #   @return [String, nil]
              optional :completion_evidence, String, api_name: :completionEvidence

              # @!attribute duration_ms
              #
              #   @return [Float, nil]
              optional :duration_ms, Float, api_name: :durationMs

              # @!attribute error
              #
              #   @return [String, nil]
              optional :error, String

              # @!attribute method_
              #
              #   @return [String, nil]
              optional :method_, String, api_name: :method

              # @!attribute target_description
              #
              #   @return [String, nil]
              optional :target_description, String, api_name: :targetDescription

              # @!method initialize(instruction:, status:, completion_evidence: nil, duration_ms: nil, error: nil, method_: nil, target_description: nil)
              #   Some parameter documentations has been truncated, see
              #   {ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::ActionsApplied}
              #   for more details.
              #
              #   @param instruction [String]
              #
              #   @param status [Symbol, ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::ActionsApplied::Status] `applied` when the result was confirmed on the page, `failed` when it wasn't, an
              #
              #   @param completion_evidence [String] What on the page confirmed the action worked.
              #
              #   @param duration_ms [Float]
              #
              #   @param error [String]
              #
              #   @param method_ [String]
              #
              #   @param target_description [String]

              # `applied` when the result was confirmed on the page, `failed` when it wasn't,
              # and `skipped` when the action never ran.
              #
              # @see ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::ActionsApplied#status
              module Status
                extend ContextDev::Internal::Type::Enum

                APPLIED = :applied
                FAILED = :failed
                SKIPPED = :skipped

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end

            # `true` when at least one output succeeded and the request was incomplete. This
            # includes a capture returned after a failed or skipped action, even if all
            # requested formats succeeded. Absent otherwise.
            #
            # @see ContextDev::Models::BatchGetResultsResponse::Data::Error::Result#is_partial
            module IsPartial
              extend ContextDev::Internal::Type::Enum

              TRUE = true

              # @!method self.values
              #   @return [Array<Boolean>]
            end

            # @see ContextDev::Models::BatchGetResultsResponse::Data::Error::Result#key_metadata
            class KeyMetadata < ContextDev::Internal::Type::BaseModel
              # @!attribute credits_consumed
              #   Credits charged for this request.
              #
              #   @return [Integer]
              required :credits_consumed, Integer

              # @!attribute credits_remaining
              #   Credits your organization has left after this request.
              #
              #   @return [Integer]
              required :credits_remaining, Integer

              # @!attribute burst
              #   True when this request ran above the normal concurrency limit at 2× the usual
              #   credit cost.
              #
              #   @return [Boolean, nil]
              optional :burst, ContextDev::Internal::Type::Boolean

              # @!method initialize(credits_consumed:, credits_remaining:, burst: nil)
              #   Some parameter documentations has been truncated, see
              #   {ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::KeyMetadata}
              #   for more details.
              #
              #   Credits this request used and your remaining balance.
              #
              #   @param credits_consumed [Integer] Credits charged for this request.
              #
              #   @param credits_remaining [Integer] Credits your organization has left after this request.
              #
              #   @param burst [Boolean] True when this request ran above the normal concurrency limit at 2× the usual cr
            end
          end
        end

        # @!method self.variants
        #   @return [Array(ContextDev::Models::BatchGetResultsResponse::Data::Ok, ContextDev::Models::BatchGetResultsResponse::Data::Error)]
      end

      # @see ContextDev::Models::BatchGetResultsResponse#key_metadata
      class KeyMetadata < ContextDev::Internal::Type::BaseModel
        # @!attribute credits_consumed
        #   Credits charged for this request.
        #
        #   @return [Integer]
        required :credits_consumed, Integer

        # @!attribute credits_remaining
        #   Credits your organization has left after this request.
        #
        #   @return [Integer]
        required :credits_remaining, Integer

        # @!attribute burst
        #   True when this request ran above the normal concurrency limit at 2× the usual
        #   credit cost.
        #
        #   @return [Boolean, nil]
        optional :burst, ContextDev::Internal::Type::Boolean

        # @!method initialize(credits_consumed:, credits_remaining:, burst: nil)
        #   Some parameter documentations has been truncated, see
        #   {ContextDev::Models::BatchGetResultsResponse::KeyMetadata} for more details.
        #
        #   Credits this request used and your remaining balance.
        #
        #   @param credits_consumed [Integer] Credits charged for this request.
        #
        #   @param credits_remaining [Integer] Credits your organization has left after this request.
        #
        #   @param burst [Boolean] True when this request ran above the normal concurrency limit at 2× the usual cr
      end
    end
  end
end
