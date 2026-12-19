# frozen_string_literal: true

module ContextDev
  module Models
    # @see ContextDev::Resources::Batch#list
    class BatchListResponse < ContextDev::Internal::Type::BaseModel
      # @!attribute request_id
      #   Unique ID of this request, also in `X-Request-Id`. Include it when contacting
      #   support.
      #
      #   @return [String]
      required :request_id, String

      # @!attribute data
      #   Batches on this page.
      #
      #   @return [Array<ContextDev::Models::BatchListResponse::Data>, nil]
      optional :data, -> { ContextDev::Internal::Type::ArrayOf[ContextDev::Models::BatchListResponse::Data] }

      # @!attribute has_more
      #   Whether more results are available after this page.
      #
      #   @return [Boolean, nil]
      optional :has_more, ContextDev::Internal::Type::Boolean

      # @!attribute key_metadata
      #   Credits this request used and your remaining balance.
      #
      #   @return [ContextDev::Models::BatchListResponse::KeyMetadata, nil]
      optional :key_metadata, -> { ContextDev::Models::BatchListResponse::KeyMetadata }

      # @!attribute next_cursor
      #   Pass as `cursor` to fetch the next page. `null` on the last page.
      #
      #   @return [String, nil]
      optional :next_cursor, String, nil?: true

      # @!method initialize(request_id:, data: nil, has_more: nil, key_metadata: nil, next_cursor: nil)
      #   Some parameter documentations has been truncated, see
      #   {ContextDev::Models::BatchListResponse} for more details.
      #
      #   @param request_id [String] Unique ID of this request, also in `X-Request-Id`. Include it when contacting su
      #
      #   @param data [Array<ContextDev::Models::BatchListResponse::Data>] Batches on this page.
      #
      #   @param has_more [Boolean] Whether more results are available after this page.
      #
      #   @param key_metadata [ContextDev::Models::BatchListResponse::KeyMetadata] Credits this request used and your remaining balance.
      #
      #   @param next_cursor [String, nil] Pass as `cursor` to fetch the next page. `null` on the last page.

      class Data < ContextDev::Internal::Type::BaseModel
        # @!attribute id
        #   Unique ID of the batch.
        #
        #   @return [String]
        required :id, String

        # @!attribute crawl
        #   Crawl settings as submitted.
        #
        #   @return [ContextDev::Models::CrawlControls, nil]
        required :crawl, -> { ContextDev::CrawlControls }, nil?: true

        # @!attribute credits
        #   Credits reserved, refunded, and charged for the batch.
        #
        #   @return [ContextDev::Models::BatchListResponse::Data::Credits]
        required :credits, -> { ContextDev::Models::BatchListResponse::Data::Credits }

        # @!attribute failure
        #   Why the whole batch failed. Single page failures are counted in `page_errors`.
        #
        #   @return [ContextDev::Models::Failure, nil]
        required :failure, -> { ContextDev::Failure }, nil?: true

        # @!attribute formats
        #   Formats requested for each page, as submitted in `input.data.formats`.
        #
        #   @return [ContextDev::Models::BatchListResponse::Data::Formats]
        required :formats, -> { ContextDev::Models::BatchListResponse::Data::Formats }

        # @!attribute input
        #   Page counts from your submission.
        #
        #   @return [ContextDev::Models::Intake]
        required :input, -> { ContextDev::Intake }

        # @!attribute mode
        #   `scrape` for a URL list, `crawl` for a site crawl.
        #
        #   @return [Symbol, ContextDev::Models::BatchListResponse::Data::Mode]
        required :mode, enum: -> { ContextDev::Models::BatchListResponse::Data::Mode }

        # @!attribute page_errors
        #   Page failures grouped by error code, most common first. For the batch itself
        #   failing, see `failure`.
        #
        #   @return [Array<ContextDev::Models::PageErrorCount>]
        required :page_errors, -> { ContextDev::Internal::Type::ArrayOf[ContextDev::PageErrorCount] }

        # @!attribute progress
        #   Page counts so far. Check `status` to know when the batch is done.
        #
        #   @return [ContextDev::Models::BatchListResponse::Data::Progress]
        required :progress, -> { ContextDev::Models::BatchListResponse::Data::Progress }

        # @!attribute results
        #   Links to download the results. `null` until the batch finishes. Files are
        #   deleted after 180 days.
        #
        #   @return [ContextDev::Models::BatchListResponse::Data::Results, nil]
        required :results, -> { ContextDev::Models::BatchListResponse::Data::Results }, nil?: true

        # @!attribute status
        #   `pending` is being validated or waiting for a slot, `queued` is ready to start,
        #   and `running` is scraping. `completed`, `cancelled`, and `failed` are final.
        #
        #   @return [Symbol, ContextDev::Models::BatchListResponse::Data::Status]
        required :status, enum: -> { ContextDev::Models::BatchListResponse::Data::Status }

        # @!attribute tags
        #   Tags set when the batch was submitted.
        #
        #   @return [Array<String>]
        required :tags, ContextDev::Internal::Type::ArrayOf[String]

        # @!attribute timing
        #   When the batch was created, started, and finished.
        #
        #   @return [ContextDev::Models::BatchListResponse::Data::Timing]
        required :timing, -> { ContextDev::Models::BatchListResponse::Data::Timing }

        # @!attribute policies
        #   Access policy IDs applied to every page.
        #
        #   @return [Array<String>, nil]
        optional :policies, ContextDev::Internal::Type::ArrayOf[String]

        # @!method initialize(id:, crawl:, credits:, failure:, formats:, input:, mode:, page_errors:, progress:, results:, status:, tags:, timing:, policies: nil)
        #   Some parameter documentations has been truncated, see
        #   {ContextDev::Models::BatchListResponse::Data} for more details.
        #
        #   An asynchronous scrape or crawl job.
        #
        #   @param id [String] Unique ID of the batch.
        #
        #   @param crawl [ContextDev::Models::CrawlControls, nil] Crawl settings as submitted.
        #
        #   @param credits [ContextDev::Models::BatchListResponse::Data::Credits] Credits reserved, refunded, and charged for the batch.
        #
        #   @param failure [ContextDev::Models::Failure, nil] Why the whole batch failed. Single page failures are counted in `page_errors`.
        #
        #   @param formats [ContextDev::Models::BatchListResponse::Data::Formats] Formats requested for each page, as submitted in `input.data.formats`.
        #
        #   @param input [ContextDev::Models::Intake] Page counts from your submission.
        #
        #   @param mode [Symbol, ContextDev::Models::BatchListResponse::Data::Mode] `scrape` for a URL list, `crawl` for a site crawl.
        #
        #   @param page_errors [Array<ContextDev::Models::PageErrorCount>] Page failures grouped by error code, most common first. For the batch itself fai
        #
        #   @param progress [ContextDev::Models::BatchListResponse::Data::Progress] Page counts so far. Check `status` to know when the batch is done.
        #
        #   @param results [ContextDev::Models::BatchListResponse::Data::Results, nil] Links to download the results. `null` until the batch finishes. Files are delete
        #
        #   @param status [Symbol, ContextDev::Models::BatchListResponse::Data::Status] `pending` is being validated or waiting for a slot, `queued` is ready to start,
        #
        #   @param tags [Array<String>] Tags set when the batch was submitted.
        #
        #   @param timing [ContextDev::Models::BatchListResponse::Data::Timing] When the batch was created, started, and finished.
        #
        #   @param policies [Array<String>] Access policy IDs applied to every page.

        # @see ContextDev::Models::BatchListResponse::Data#credits
        class Credits < ContextDev::Internal::Type::BaseModel
          # @!attribute net
          #   `reserved` minus `refunded` plus `ocr_charged`.
          #
          #   @return [Integer]
          required :net, Integer

          # @!attribute ocr_charged
          #   Credits charged for OCR when the batch finishes.
          #
          #   @return [Integer]
          required :ocr_charged, Integer

          # @!attribute refunded
          #   Credits returned when the batch finishes, such as for failed or skipped pages.
          #
          #   @return [Integer]
          required :refunded, Integer

          # @!attribute reserved
          #   Credits reserved before scraping starts. `0` while `pending`.
          #
          #   @return [Integer]
          required :reserved, Integer

          # @!method initialize(net:, ocr_charged:, refunded:, reserved:)
          #   Credits reserved, refunded, and charged for the batch.
          #
          #   @param net [Integer] `reserved` minus `refunded` plus `ocr_charged`.
          #
          #   @param ocr_charged [Integer] Credits charged for OCR when the batch finishes.
          #
          #   @param refunded [Integer] Credits returned when the batch finishes, such as for failed or skipped pages.
          #
          #   @param reserved [Integer] Credits reserved before scraping starts. `0` while `pending`.
        end

        # @see ContextDev::Models::BatchListResponse::Data#formats
        class Formats < ContextDev::Internal::Type::BaseModel
          # @!attribute bytes
          #   Return the original file or response body, untouched.
          #
          #   @return [Boolean, nil]
          optional :bytes, ContextDev::Internal::Type::Boolean

          # @!attribute changes
          #   Report whether the page changed since your last scrape. Always reads the live
          #   page, so `maxAgeMs` is ignored. Not available with ZDR.
          #
          #   @return [Boolean, nil]
          optional :changes, ContextDev::Internal::Type::Boolean

          # @!attribute highlights
          #   Return Markdown excerpts relevant to `highlightsParams.query`.
          #
          #   @return [Boolean, nil]
          optional :highlights, ContextDev::Internal::Type::Boolean

          # @!attribute html
          #   Return the rendered HTML.
          #
          #   @return [Boolean, nil]
          optional :html, ContextDev::Internal::Type::Boolean

          # @!attribute images
          #   Return the images found on the page.
          #
          #   @return [Boolean, nil]
          optional :images, ContextDev::Internal::Type::Boolean

          # @!attribute json
          #   Return structured data that matches your own schema (`jsonParams.schema`).
          #
          #   @return [Boolean, nil]
          optional :json, ContextDev::Internal::Type::Boolean

          # @!attribute markdown
          #   Return clean Markdown of the page, or a video's transcript.
          #
          #   @return [Boolean, nil]
          optional :markdown, ContextDev::Internal::Type::Boolean

          # @!attribute network
          #   Return the API responses a page loads, such as the JSON behind prices, from URLs
          #   matching `networkParams.urls`. Raise `sharedParams.waitFor` for late data. Adds
          #   1 credit and skips the cache.
          #
          #   @return [Boolean, nil]
          optional :network, ContextDev::Internal::Type::Boolean

          # @!attribute parse
          #   Return fields extracted with your CSS rules or a prebuilt parser, as `parsed`.
          #
          #   @return [Boolean, nil]
          optional :parse, ContextDev::Internal::Type::Boolean

          # @!attribute product
          #   Return product details such as name, price, and availability.
          #
          #   @return [Boolean, nil]
          optional :product, ContextDev::Internal::Type::Boolean

          # @!attribute screenshot
          #   Return a screenshot of the page.
          #
          #   @return [Boolean, nil]
          optional :screenshot, ContextDev::Internal::Type::Boolean

          # @!method initialize(bytes: nil, changes: nil, highlights: nil, html: nil, images: nil, json: nil, markdown: nil, network: nil, parse: nil, product: nil, screenshot: nil)
          #   Some parameter documentations has been truncated, see
          #   {ContextDev::Models::BatchListResponse::Data::Formats} for more details.
          #
          #   Formats requested for each page, as submitted in `input.data.formats`.
          #
          #   @param bytes [Boolean] Return the original file or response body, untouched.
          #
          #   @param changes [Boolean] Report whether the page changed since your last scrape. Always reads the live pa
          #
          #   @param highlights [Boolean] Return Markdown excerpts relevant to `highlightsParams.query`.
          #
          #   @param html [Boolean] Return the rendered HTML.
          #
          #   @param images [Boolean] Return the images found on the page.
          #
          #   @param json [Boolean] Return structured data that matches your own schema (`jsonParams.schema`).
          #
          #   @param markdown [Boolean] Return clean Markdown of the page, or a video's transcript.
          #
          #   @param network [Boolean] Return the API responses a page loads, such as the JSON behind prices, from URLs
          #
          #   @param parse [Boolean] Return fields extracted with your CSS rules or a prebuilt parser, as `parsed`.
          #
          #   @param product [Boolean] Return product details such as name, price, and availability.
          #
          #   @param screenshot [Boolean] Return a screenshot of the page.
        end

        # `scrape` for a URL list, `crawl` for a site crawl.
        #
        # @see ContextDev::Models::BatchListResponse::Data#mode
        module Mode
          extend ContextDev::Internal::Type::Enum

          SCRAPE = :scrape
          CRAWL = :crawl

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see ContextDev::Models::BatchListResponse::Data#progress
        class Progress < ContextDev::Internal::Type::BaseModel
          # @!attribute failed
          #   Pages that could not be scraped.
          #
          #   @return [Integer]
          required :failed, Integer

          # @!attribute pending
          #   Pages not attempted yet. A link-following crawl reports `0` once it finishes.
          #
          #   @return [Integer]
          required :pending, Integer

          # @!attribute succeeded
          #   Pages scraped successfully.
          #
          #   @return [Integer]
          required :succeeded, Integer

          # @!method initialize(failed:, pending:, succeeded:)
          #   Page counts so far. Check `status` to know when the batch is done.
          #
          #   @param failed [Integer] Pages that could not be scraped.
          #
          #   @param pending [Integer] Pages not attempted yet. A link-following crawl reports `0` once it finishes.
          #
          #   @param succeeded [Integer] Pages scraped successfully.
        end

        # @see ContextDev::Models::BatchListResponse::Data#results
        class Results < ContextDev::Internal::Type::BaseModel
          # @!attribute expires_at
          #   When these links expire, 24 hours after this response. Retrieve the batch again
          #   for fresh ones.
          #
          #   @return [String]
          required :expires_at, String

          # @!attribute files
          #   Result files, in no particular order.
          #
          #   @return [Array<ContextDev::Models::BatchListResponse::Data::Results::File>]
          required :files,
                   -> { ContextDev::Internal::Type::ArrayOf[ContextDev::Models::BatchListResponse::Data::Results::File] }

          # @!method initialize(expires_at:, files:)
          #   Some parameter documentations has been truncated, see
          #   {ContextDev::Models::BatchListResponse::Data::Results} for more details.
          #
          #   Links to download the results. `null` until the batch finishes. Files are
          #   deleted after 180 days.
          #
          #   @param expires_at [String] When these links expire, 24 hours after this response. Retrieve the batch again
          #
          #   @param files [Array<ContextDev::Models::BatchListResponse::Data::Results::File>] Result files, in no particular order.

          class File < ContextDev::Internal::Type::BaseModel
            # @!attribute bytes
            #   Compressed file size in bytes.
            #
            #   @return [Integer]
            required :bytes, Integer

            # @!attribute items
            #   Number of result records in this file.
            #
            #   @return [Integer]
            required :items, Integer

            # @!attribute url
            #   Temporary download URL for a gzipped NDJSON file of result records.
            #
            #   @return [String]
            required :url, String

            # @!method initialize(bytes:, items:, url:)
            #   @param bytes [Integer] Compressed file size in bytes.
            #
            #   @param items [Integer] Number of result records in this file.
            #
            #   @param url [String] Temporary download URL for a gzipped NDJSON file of result records.
          end
        end

        # `pending` is being validated or waiting for a slot, `queued` is ready to start,
        # and `running` is scraping. `completed`, `cancelled`, and `failed` are final.
        #
        # @see ContextDev::Models::BatchListResponse::Data#status
        module Status
          extend ContextDev::Internal::Type::Enum

          PENDING = :pending
          QUEUED = :queued
          RUNNING = :running
          CANCELLING = :cancelling
          COMPLETED = :completed
          CANCELLED = :cancelled
          FAILED = :failed

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see ContextDev::Models::BatchListResponse::Data#timing
        class Timing < ContextDev::Internal::Type::BaseModel
          # @!attribute completed_at
          #   When the batch reached a final status. `null` until then.
          #
          #   @return [String, nil]
          required :completed_at, String, nil?: true

          # @!attribute created_at
          #   When the batch was created.
          #
          #   @return [String]
          required :created_at, String

          # @!attribute started_at
          #   When scraping started. `null` until the batch is `running`.
          #
          #   @return [String, nil]
          required :started_at, String, nil?: true

          # @!method initialize(completed_at:, created_at:, started_at:)
          #   When the batch was created, started, and finished.
          #
          #   @param completed_at [String, nil] When the batch reached a final status. `null` until then.
          #
          #   @param created_at [String] When the batch was created.
          #
          #   @param started_at [String, nil] When scraping started. `null` until the batch is `running`.
        end
      end

      # @see ContextDev::Models::BatchListResponse#key_metadata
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
        #   {ContextDev::Models::BatchListResponse::KeyMetadata} for more details.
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
