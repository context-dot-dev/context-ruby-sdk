# typed: strong

module ContextDev
  module Models
    class BatchGetResultsResponse < ContextDev::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            ContextDev::Models::BatchGetResultsResponse,
            ContextDev::Internal::AnyHash
          )
        end

      # Unique ID of this request, also in `X-Request-Id`. Include it when contacting
      # support.
      sig { returns(String) }
      attr_accessor :request_id

      # Results on this page.
      sig do
        returns(
          T.nilable(
            T::Array[
              ContextDev::Models::BatchGetResultsResponse::Data::Variants
            ]
          )
        )
      end
      attr_reader :data

      sig do
        params(
          data:
            T::Array[
              T.any(
                ContextDev::Models::BatchGetResultsResponse::Data::Ok::OrHash,
                ContextDev::Models::BatchGetResultsResponse::Data::Error::OrHash
              )
            ]
        ).void
      end
      attr_writer :data

      # Whether more results are available after this page.
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :has_more

      sig { params(has_more: T::Boolean).void }
      attr_writer :has_more

      # Credits this request used and your remaining balance.
      sig do
        returns(
          T.nilable(ContextDev::Models::BatchGetResultsResponse::KeyMetadata)
        )
      end
      attr_reader :key_metadata

      sig do
        params(
          key_metadata:
            ContextDev::Models::BatchGetResultsResponse::KeyMetadata::OrHash
        ).void
      end
      attr_writer :key_metadata

      # Pass as `cursor` to fetch the next page. `null` on the last page.
      sig { returns(T.nilable(String)) }
      attr_accessor :next_cursor

      sig do
        params(
          request_id: String,
          data:
            T::Array[
              T.any(
                ContextDev::Models::BatchGetResultsResponse::Data::Ok::OrHash,
                ContextDev::Models::BatchGetResultsResponse::Data::Error::OrHash
              )
            ],
          has_more: T::Boolean,
          key_metadata:
            ContextDev::Models::BatchGetResultsResponse::KeyMetadata::OrHash,
          next_cursor: T.nilable(String)
        ).returns(T.attached_class)
      end
      def self.new(
        # Unique ID of this request, also in `X-Request-Id`. Include it when contacting
        # support.
        request_id:,
        # Results on this page.
        data: nil,
        # Whether more results are available after this page.
        has_more: nil,
        # Credits this request used and your remaining balance.
        key_metadata: nil,
        # Pass as `cursor` to fetch the next page. `null` on the last page.
        next_cursor: nil
      )
      end

      sig do
        override.returns(
          {
            request_id: String,
            data:
              T::Array[
                ContextDev::Models::BatchGetResultsResponse::Data::Variants
              ],
            has_more: T::Boolean,
            key_metadata:
              ContextDev::Models::BatchGetResultsResponse::KeyMetadata,
            next_cursor: T.nilable(String)
          }
        )
      end
      def to_hash
      end

      # The outcome for one page. `result` matches a `POST /web/scrape` response, and
      # `itemId` and `meta` echo your input.
      module Data
        extend ContextDev::Internal::Type::Union

        Variants =
          T.type_alias do
            T.any(
              ContextDev::Models::BatchGetResultsResponse::Data::Ok,
              ContextDev::Models::BatchGetResultsResponse::Data::Error
            )
          end

        class Ok < ContextDev::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                ContextDev::Models::BatchGetResultsResponse::Data::Ok,
                ContextDev::Internal::AnyHash
              )
            end

          # Credits charged for this page, including OCR.
          sig { returns(Integer) }
          attr_accessor :credits_used

          # Scrape output, in the same shape as a `POST /web/scrape` response.
          sig do
            returns(
              ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result
            )
          end
          attr_reader :result

          sig do
            params(
              result:
                ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::OrHash
            ).void
          end
          attr_writer :result

          # The page was scraped.
          sig { returns(Symbol) }
          attr_accessor :status

          # URL as submitted, or as discovered by the crawl.
          sig { returns(String) }
          attr_accessor :url

          # The `itemId` you submitted with this URL.
          sig { returns(T.nilable(String)) }
          attr_reader :item_id

          sig { params(item_id: String).void }
          attr_writer :item_id

          # The `meta` you submitted with this URL.
          sig { returns(T.nilable(T::Hash[Symbol, T.anything])) }
          attr_reader :meta

          sig { params(meta: T::Hash[Symbol, T.anything]).void }
          attr_writer :meta

          # Number of PDF pages read with OCR. Omitted when OCR did not run.
          sig { returns(T.nilable(Integer)) }
          attr_reader :ocr_pages

          sig { params(ocr_pages: Integer).void }
          attr_writer :ocr_pages

          # When the page was fetched, in UTC. For a cache hit, when the cached copy was
          # fetched; otherwise, when this batch finished fetching the page, including
          # attempts that failed. Omitted when the batch never attempted the page, such as
          # when it ran out of time or browser capacity first.
          sig { returns(T.nilable(Time)) }
          attr_reader :scraped_at

          sig { params(scraped_at: Time).void }
          attr_writer :scraped_at

          # A page where at least one requested format succeeded. Check `result.isPartial`
          # and each format's `success` for incomplete results.
          sig do
            params(
              credits_used: Integer,
              result:
                ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::OrHash,
              url: String,
              item_id: String,
              meta: T::Hash[Symbol, T.anything],
              ocr_pages: Integer,
              scraped_at: Time,
              status: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # Credits charged for this page, including OCR.
            credits_used:,
            # Scrape output, in the same shape as a `POST /web/scrape` response.
            result:,
            # URL as submitted, or as discovered by the crawl.
            url:,
            # The `itemId` you submitted with this URL.
            item_id: nil,
            # The `meta` you submitted with this URL.
            meta: nil,
            # Number of PDF pages read with OCR. Omitted when OCR did not run.
            ocr_pages: nil,
            # When the page was fetched, in UTC. For a cache hit, when the cached copy was
            # fetched; otherwise, when this batch finished fetching the page, including
            # attempts that failed. Omitted when the batch never attempted the page, such as
            # when it ran out of time or browser capacity first.
            scraped_at: nil,
            # The page was scraped.
            status: :ok
          )
          end

          sig do
            override.returns(
              {
                credits_used: Integer,
                result:
                  ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result,
                status: Symbol,
                url: String,
                item_id: String,
                meta: T::Hash[Symbol, T.anything],
                ocr_pages: Integer,
                scraped_at: Time
              }
            )
          end
          def to_hash
          end

          class Result < ContextDev::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result,
                  ContextDev::Internal::AnyHash
                )
              end

            # The original response body, untouched by waits, actions, and filters.
            sig do
              returns(
                ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Bytes
              )
            end
            attr_reader :bytes

            sig do
              params(
                bytes:
                  ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Bytes::OrHash
              ).void
            end
            attr_writer :bytes

            # Cache status of this response.
            sig do
              returns(
                ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::CacheMetadata
              )
            end
            attr_reader :cache_metadata

            sig do
              params(
                cache_metadata:
                  ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::CacheMetadata::OrHash
              ).void
            end
            attr_writer :cache_metadata

            # Whether the page's content changed since your last scrape with the same content
            # options. If the page appears incomplete, `changes` can fail with
            # `INCOMPLETE_CONTENT` even when Markdown succeeds. The previous baseline is
            # preserved. Retry the scrape.
            sig do
              returns(
                ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Changes
              )
            end
            attr_reader :changes

            sig do
              params(
                changes:
                  ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Changes::OrHash
              ).void
            end
            attr_writer :changes

            # Excerpts that best match your query, in page order. `[Heading]` adds context;
            # `…` marks skipped text.
            sig do
              returns(
                ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Highlights
              )
            end
            attr_reader :highlights

            sig do
              params(
                highlights:
                  ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Highlights::OrHash
              ).void
            end
            attr_writer :highlights

            # Rendered HTML of the page, after content filters.
            sig do
              returns(
                ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::HTML
              )
            end
            attr_reader :html

            sig do
              params(
                html:
                  ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::HTML::OrHash
              ).void
            end
            attr_writer :html

            # Images found on the page, after content filters. `[]` when there are none.
            sig do
              returns(
                ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Images
              )
            end
            attr_reader :images

            sig do
              params(
                images:
                  ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Images::OrHash
              ).void
            end
            attr_writer :images

            # Object matching `jsonParams.schema`.
            sig do
              returns(
                ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Json
              )
            end
            attr_reader :json

            sig do
              params(
                json:
                  ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Json::OrHash
              ).void
            end
            attr_writer :json

            # Page content as Markdown, after content filters.
            sig do
              returns(
                ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Markdown
              )
            end
            attr_reader :markdown

            sig do
              params(
                markdown:
                  ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Markdown::OrHash
              ).void
            end
            attr_writer :markdown

            # Page metadata. Fields are omitted when not found.
            sig do
              returns(
                ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Metadata
              )
            end
            attr_reader :metadata

            sig do
              params(
                metadata:
                  ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Metadata::OrHash
              ).void
            end
            attr_writer :metadata

            # Responses the page loaded from URLs matching `networkParams.urls`, in arrival
            # order. Up to 20, 2 MiB each.
            sig do
              returns(
                ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Network
              )
            end
            attr_reader :network

            sig do
              params(
                network:
                  ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Network::OrHash
              ).void
            end
            attr_writer :network

            # Fields extracted by `parseParams`. Custom rules return each field after content
            # filters, with `null` when nothing matches (`[]` for `list` rules). Prebuilt
            # parsers return the record or lists described under `parseParams.parser`.
            sig do
              returns(
                ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Parsed
              )
            end
            attr_reader :parsed

            sig do
              params(
                parsed:
                  ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Parsed::OrHash
              ).void
            end
            attr_writer :parsed

            # Product details found on the page.
            sig do
              returns(
                ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Product
              )
            end
            attr_reader :product

            sig do
              params(
                product:
                  ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Product::OrHash
              ).void
            end
            attr_writer :product

            # Browser profile used for this scrape. `null` when no profile was requested.
            sig do
              returns(
                T.nilable(
                  ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Profile
                )
              )
            end
            attr_reader :profile

            sig do
              params(
                profile:
                  T.nilable(
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Profile::OrHash
                  )
              ).void
            end
            attr_writer :profile

            # Unique ID of this request, also in `X-Request-Id`. Include it when contacting
            # support.
            sig { returns(String) }
            attr_accessor :request_id

            # Screenshot as a base64 image data URL.
            sig do
              returns(
                ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Screenshot
              )
            end
            attr_reader :screenshot

            sig do
              params(
                screenshot:
                  ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Screenshot::OrHash
              ).void
            end
            attr_writer :screenshot

            # Final URL after redirects and browser actions, or the last one reached when the
            # site blocks the request.
            sig { returns(String) }
            attr_accessor :url

            # One outcome per browser action, in order. If the browser reports a failed or
            # skipped step, synchronous POST /v1/web/scrape returns any available HTML or
            # screenshot you requested. Check `actionsApplied` before using the capture.
            # Delivering one or both captures incurs a single 2-credit base charge. Normal
            # burst pricing and exemptions apply. Failed extractions cost nothing. Other
            # requested outputs report `ACTION_FAILED` unless the page was missing or the
            # request timed out. Without a capture, the same charge applies if any step failed
            # and a `perform` step was applied or failed. On timeout, the same charge applies
            # if a `perform` step was applied or failed, or a browser request containing one
            # was still in flight. A reply without action outcomes does not count. If the
            # browser reports a page or action failure and no attempt captures the page, the
            # same charge applies when the API cancels another attempt containing a `perform`,
            # even before that step starts. Normal 404 billing still applies.
            sig do
              returns(
                T.nilable(
                  T::Array[
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::ActionsApplied
                  ]
                )
              )
            end
            attr_reader :actions_applied

            sig do
              params(
                actions_applied:
                  T::Array[
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::ActionsApplied::OrHash
                  ]
              ).void
            end
            attr_writer :actions_applied

            # `true` when at least one output succeeded and the request was incomplete. This
            # includes a capture returned after a failed or skipped action, even if all
            # requested formats succeeded. Absent otherwise.
            sig do
              returns(
                T.nilable(
                  ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::IsPartial::TaggedBoolean
                )
              )
            end
            attr_reader :is_partial

            sig do
              params(
                is_partial:
                  ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::IsPartial::OrBoolean
              ).void
            end
            attr_writer :is_partial

            # Credits this request used and your remaining balance.
            sig do
              returns(
                T.nilable(
                  ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::KeyMetadata
                )
              )
            end
            attr_reader :key_metadata

            sig do
              params(
                key_metadata:
                  ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::KeyMetadata::OrHash
              ).void
            end
            attr_writer :key_metadata

            # Scrape output, in the same shape as a `POST /web/scrape` response.
            sig do
              params(
                bytes:
                  ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Bytes::OrHash,
                cache_metadata:
                  ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::CacheMetadata::OrHash,
                changes:
                  ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Changes::OrHash,
                highlights:
                  ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Highlights::OrHash,
                html:
                  ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::HTML::OrHash,
                images:
                  ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Images::OrHash,
                json:
                  ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Json::OrHash,
                markdown:
                  ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Markdown::OrHash,
                metadata:
                  ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Metadata::OrHash,
                network:
                  ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Network::OrHash,
                parsed:
                  ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Parsed::OrHash,
                product:
                  ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Product::OrHash,
                profile:
                  T.nilable(
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Profile::OrHash
                  ),
                request_id: String,
                screenshot:
                  ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Screenshot::OrHash,
                url: String,
                actions_applied:
                  T::Array[
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::ActionsApplied::OrHash
                  ],
                is_partial:
                  ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::IsPartial::OrBoolean,
                key_metadata:
                  ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::KeyMetadata::OrHash
              ).returns(T.attached_class)
            end
            def self.new(
              # The original response body, untouched by waits, actions, and filters.
              bytes:,
              # Cache status of this response.
              cache_metadata:,
              # Whether the page's content changed since your last scrape with the same content
              # options. If the page appears incomplete, `changes` can fail with
              # `INCOMPLETE_CONTENT` even when Markdown succeeds. The previous baseline is
              # preserved. Retry the scrape.
              changes:,
              # Excerpts that best match your query, in page order. `[Heading]` adds context;
              # `…` marks skipped text.
              highlights:,
              # Rendered HTML of the page, after content filters.
              html:,
              # Images found on the page, after content filters. `[]` when there are none.
              images:,
              # Object matching `jsonParams.schema`.
              json:,
              # Page content as Markdown, after content filters.
              markdown:,
              # Page metadata. Fields are omitted when not found.
              metadata:,
              # Responses the page loaded from URLs matching `networkParams.urls`, in arrival
              # order. Up to 20, 2 MiB each.
              network:,
              # Fields extracted by `parseParams`. Custom rules return each field after content
              # filters, with `null` when nothing matches (`[]` for `list` rules). Prebuilt
              # parsers return the record or lists described under `parseParams.parser`.
              parsed:,
              # Product details found on the page.
              product:,
              # Browser profile used for this scrape. `null` when no profile was requested.
              profile:,
              # Unique ID of this request, also in `X-Request-Id`. Include it when contacting
              # support.
              request_id:,
              # Screenshot as a base64 image data URL.
              screenshot:,
              # Final URL after redirects and browser actions, or the last one reached when the
              # site blocks the request.
              url:,
              # One outcome per browser action, in order. If the browser reports a failed or
              # skipped step, synchronous POST /v1/web/scrape returns any available HTML or
              # screenshot you requested. Check `actionsApplied` before using the capture.
              # Delivering one or both captures incurs a single 2-credit base charge. Normal
              # burst pricing and exemptions apply. Failed extractions cost nothing. Other
              # requested outputs report `ACTION_FAILED` unless the page was missing or the
              # request timed out. Without a capture, the same charge applies if any step failed
              # and a `perform` step was applied or failed. On timeout, the same charge applies
              # if a `perform` step was applied or failed, or a browser request containing one
              # was still in flight. A reply without action outcomes does not count. If the
              # browser reports a page or action failure and no attempt captures the page, the
              # same charge applies when the API cancels another attempt containing a `perform`,
              # even before that step starts. Normal 404 billing still applies.
              actions_applied: nil,
              # `true` when at least one output succeeded and the request was incomplete. This
              # includes a capture returned after a failed or skipped action, even if all
              # requested formats succeeded. Absent otherwise.
              is_partial: nil,
              # Credits this request used and your remaining balance.
              key_metadata: nil
            )
            end

            sig do
              override.returns(
                {
                  bytes:
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Bytes,
                  cache_metadata:
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::CacheMetadata,
                  changes:
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Changes,
                  highlights:
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Highlights,
                  html:
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::HTML,
                  images:
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Images,
                  json:
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Json,
                  markdown:
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Markdown,
                  metadata:
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Metadata,
                  network:
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Network,
                  parsed:
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Parsed,
                  product:
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Product,
                  profile:
                    T.nilable(
                      ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Profile
                    ),
                  request_id: String,
                  screenshot:
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Screenshot,
                  url: String,
                  actions_applied:
                    T::Array[
                      ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::ActionsApplied
                    ],
                  is_partial:
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::IsPartial::TaggedBoolean,
                  key_metadata:
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::KeyMetadata
                }
              )
            end
            def to_hash
            end

            class Bytes < ContextDev::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Bytes,
                    ContextDev::Internal::AnyHash
                  )
                end

              sig do
                returns(
                  T.nilable(
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Bytes::Data
                  )
                )
              end
              attr_reader :data

              sig do
                params(
                  data:
                    T.nilable(
                      ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Bytes::Data::OrHash
                    )
                ).void
              end
              attr_writer :data

              # Whether you requested this output in `formats`.
              sig { returns(T::Boolean) }
              attr_accessor :requested

              # `true` when the output succeeded, `false` when it failed, `null` when it was not
              # requested.
              sig { returns(T.nilable(T::Boolean)) }
              attr_accessor :success

              # Machine-readable error code. Present only when `success` is `false`.
              sig { returns(T.nilable(String)) }
              attr_reader :error_code

              sig { params(error_code: String).void }
              attr_writer :error_code

              # Human-readable explanation of the error and how to resolve it.
              sig { returns(T.nilable(String)) }
              attr_reader :message

              sig { params(message: String).void }
              attr_writer :message

              # The original response body, untouched by waits, actions, and filters.
              sig do
                params(
                  data:
                    T.nilable(
                      ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Bytes::Data::OrHash
                    ),
                  requested: T::Boolean,
                  success: T.nilable(T::Boolean),
                  error_code: String,
                  message: String
                ).returns(T.attached_class)
              end
              def self.new(
                data:,
                # Whether you requested this output in `formats`.
                requested:,
                # `true` when the output succeeded, `false` when it failed, `null` when it was not
                # requested.
                success:,
                # Machine-readable error code. Present only when `success` is `false`.
                error_code: nil,
                # Human-readable explanation of the error and how to resolve it.
                message: nil
              )
              end

              sig do
                override.returns(
                  {
                    data:
                      T.nilable(
                        ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Bytes::Data
                      ),
                    requested: T::Boolean,
                    success: T.nilable(T::Boolean),
                    error_code: String,
                    message: String
                  }
                )
              end
              def to_hash
              end

              class Data < ContextDev::Internal::Type::BaseModel
                OrHash =
                  T.type_alias do
                    T.any(
                      ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Bytes::Data,
                      ContextDev::Internal::AnyHash
                    )
                  end

                # Response body as base64, after HTTP decompression. Up to 50 MiB decoded.
                sig { returns(String) }
                attr_accessor :base64

                # `Content-Type` of the response.
                sig { returns(String) }
                attr_accessor :content_type

                sig do
                  params(base64: String, content_type: String).returns(
                    T.attached_class
                  )
                end
                def self.new(
                  # Response body as base64, after HTTP decompression. Up to 50 MiB decoded.
                  base64:,
                  # `Content-Type` of the response.
                  content_type:
                )
                end

                sig do
                  override.returns({ base64: String, content_type: String })
                end
                def to_hash
                end
              end
            end

            class CacheMetadata < ContextDev::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::CacheMetadata,
                    ContextDev::Internal::AnyHash
                  )
                end

              # Age of the cached data, in milliseconds. `0` for `miss` and `zdr`.
              sig { returns(Integer) }
              attr_accessor :age_ms

              # `hit` when served from cache, `miss` when fetched fresh, `zdr` when zero data
              # retention bypassed the cache.
              sig do
                returns(
                  ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::CacheMetadata::Status::TaggedSymbol
                )
              end
              attr_accessor :status

              # Cache status of this response.
              sig do
                params(
                  age_ms: Integer,
                  status:
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::CacheMetadata::Status::OrSymbol
                ).returns(T.attached_class)
              end
              def self.new(
                # Age of the cached data, in milliseconds. `0` for `miss` and `zdr`.
                age_ms:,
                # `hit` when served from cache, `miss` when fetched fresh, `zdr` when zero data
                # retention bypassed the cache.
                status:
              )
              end

              sig do
                override.returns(
                  {
                    age_ms: Integer,
                    status:
                      ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::CacheMetadata::Status::TaggedSymbol
                  }
                )
              end
              def to_hash
              end

              # `hit` when served from cache, `miss` when fetched fresh, `zdr` when zero data
              # retention bypassed the cache.
              module Status
                extend ContextDev::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::CacheMetadata::Status
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                HIT =
                  T.let(
                    :hit,
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::CacheMetadata::Status::TaggedSymbol
                  )
                MISS =
                  T.let(
                    :miss,
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::CacheMetadata::Status::TaggedSymbol
                  )
                ZDR =
                  T.let(
                    :zdr,
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::CacheMetadata::Status::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::CacheMetadata::Status::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end
            end

            class Changes < ContextDev::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Changes,
                    ContextDev::Internal::AnyHash
                  )
                end

              # How the page compares with your last scrape of it.
              sig do
                returns(
                  T.nilable(
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Changes::Data
                  )
                )
              end
              attr_reader :data

              sig do
                params(
                  data:
                    T.nilable(
                      ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Changes::Data::OrHash
                    )
                ).void
              end
              attr_writer :data

              # Whether you requested this output in `formats`.
              sig { returns(T::Boolean) }
              attr_accessor :requested

              # `true` when the output succeeded, `false` when it failed, `null` when it was not
              # requested.
              sig { returns(T.nilable(T::Boolean)) }
              attr_accessor :success

              # Machine-readable error code. Present only when `success` is `false`.
              sig { returns(T.nilable(String)) }
              attr_reader :error_code

              sig { params(error_code: String).void }
              attr_writer :error_code

              # Human-readable explanation of the error and how to resolve it.
              sig { returns(T.nilable(String)) }
              attr_reader :message

              sig { params(message: String).void }
              attr_writer :message

              # Whether the page's content changed since your last scrape with the same content
              # options. If the page appears incomplete, `changes` can fail with
              # `INCOMPLETE_CONTENT` even when Markdown succeeds. The previous baseline is
              # preserved. Retry the scrape.
              sig do
                params(
                  data:
                    T.nilable(
                      ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Changes::Data::OrHash
                    ),
                  requested: T::Boolean,
                  success: T.nilable(T::Boolean),
                  error_code: String,
                  message: String
                ).returns(T.attached_class)
              end
              def self.new(
                # How the page compares with your last scrape of it.
                data:,
                # Whether you requested this output in `formats`.
                requested:,
                # `true` when the output succeeded, `false` when it failed, `null` when it was not
                # requested.
                success:,
                # Machine-readable error code. Present only when `success` is `false`.
                error_code: nil,
                # Human-readable explanation of the error and how to resolve it.
                message: nil
              )
              end

              sig do
                override.returns(
                  {
                    data:
                      T.nilable(
                        ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Changes::Data
                      ),
                    requested: T::Boolean,
                    success: T.nilable(T::Boolean),
                    error_code: String,
                    message: String
                  }
                )
              end
              def to_hash
              end

              class Data < ContextDev::Internal::Type::BaseModel
                OrHash =
                  T.type_alias do
                    T.any(
                      ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Changes::Data,
                      ContextDev::Internal::AnyHash
                    )
                  end

                # Each check on its own, whether or not `changesParams.compareBy` used it.
                sig do
                  returns(
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Changes::Data::Checks
                  )
                end
                attr_reader :checks

                sig do
                  params(
                    checks:
                      ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Changes::Data::Checks::OrHash
                  ).void
                end
                attr_writer :checks

                # Fingerprint of the page content. The same value means the same content.
                sig { returns(String) }
                attr_accessor :content_hash

                # Lines added (`+`) and removed (`-`) since your last scrape. Needs
                # `changesParams.diff`. `null` when nothing changed, or above 400 changed lines or
                # 200,000 characters.
                sig { returns(T.nilable(String)) }
                attr_accessor :diff

                # When you last scraped this page. `null` when `status` is `new`.
                sig { returns(T.nilable(Time)) }
                attr_accessor :previous_scrape_at

                # `new` on your first scrape of this page with these content options, `changed`
                # when it differs from your last scrape, `unchanged` otherwise.
                sig do
                  returns(
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Changes::Data::Status::TaggedSymbol
                  )
                end
                attr_accessor :status

                # How the page compares with your last scrape of it.
                sig do
                  params(
                    checks:
                      ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Changes::Data::Checks::OrHash,
                    content_hash: String,
                    diff: T.nilable(String),
                    previous_scrape_at: T.nilable(Time),
                    status:
                      ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Changes::Data::Status::OrSymbol
                  ).returns(T.attached_class)
                end
                def self.new(
                  # Each check on its own, whether or not `changesParams.compareBy` used it.
                  checks:,
                  # Fingerprint of the page content. The same value means the same content.
                  content_hash:,
                  # Lines added (`+`) and removed (`-`) since your last scrape. Needs
                  # `changesParams.diff`. `null` when nothing changed, or above 400 changed lines or
                  # 200,000 characters.
                  diff:,
                  # When you last scraped this page. `null` when `status` is `new`.
                  previous_scrape_at:,
                  # `new` on your first scrape of this page with these content options, `changed`
                  # when it differs from your last scrape, `unchanged` otherwise.
                  status:
                )
                end

                sig do
                  override.returns(
                    {
                      checks:
                        ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Changes::Data::Checks,
                      content_hash: String,
                      diff: T.nilable(String),
                      previous_scrape_at: T.nilable(Time),
                      status:
                        ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Changes::Data::Status::TaggedSymbol
                    }
                  )
                end
                def to_hash
                end

                class Checks < ContextDev::Internal::Type::BaseModel
                  OrHash =
                    T.type_alias do
                      T.any(
                        ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Changes::Data::Checks,
                        ContextDev::Internal::AnyHash
                      )
                    end

                  # Whether the page content changed since your last scrape. `null` when `status` is
                  # `new`.
                  sig do
                    returns(
                      T.nilable(
                        ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Changes::Data::Checks::Content::TaggedSymbol
                      )
                    )
                  end
                  attr_accessor :content

                  # Whether the page's `ETag` header changed since your last scrape. `null` when
                  # either scrape had none.
                  sig do
                    returns(
                      T.nilable(
                        ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Changes::Data::Checks::Etag::TaggedSymbol
                      )
                    )
                  end
                  attr_accessor :etag

                  # Each check on its own, whether or not `changesParams.compareBy` used it.
                  sig do
                    params(
                      content:
                        T.nilable(
                          ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Changes::Data::Checks::Content::OrSymbol
                        ),
                      etag:
                        T.nilable(
                          ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Changes::Data::Checks::Etag::OrSymbol
                        )
                    ).returns(T.attached_class)
                  end
                  def self.new(
                    # Whether the page content changed since your last scrape. `null` when `status` is
                    # `new`.
                    content:,
                    # Whether the page's `ETag` header changed since your last scrape. `null` when
                    # either scrape had none.
                    etag:
                  )
                  end

                  sig do
                    override.returns(
                      {
                        content:
                          T.nilable(
                            ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Changes::Data::Checks::Content::TaggedSymbol
                          ),
                        etag:
                          T.nilable(
                            ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Changes::Data::Checks::Etag::TaggedSymbol
                          )
                      }
                    )
                  end
                  def to_hash
                  end

                  # Whether the page content changed since your last scrape. `null` when `status` is
                  # `new`.
                  module Content
                    extend ContextDev::Internal::Type::Enum

                    TaggedSymbol =
                      T.type_alias do
                        T.all(
                          Symbol,
                          ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Changes::Data::Checks::Content
                        )
                      end
                    OrSymbol = T.type_alias { T.any(Symbol, String) }

                    CHANGED =
                      T.let(
                        :changed,
                        ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Changes::Data::Checks::Content::TaggedSymbol
                      )
                    UNCHANGED =
                      T.let(
                        :unchanged,
                        ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Changes::Data::Checks::Content::TaggedSymbol
                      )

                    sig do
                      override.returns(
                        T::Array[
                          ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Changes::Data::Checks::Content::TaggedSymbol
                        ]
                      )
                    end
                    def self.values
                    end
                  end

                  # Whether the page's `ETag` header changed since your last scrape. `null` when
                  # either scrape had none.
                  module Etag
                    extend ContextDev::Internal::Type::Enum

                    TaggedSymbol =
                      T.type_alias do
                        T.all(
                          Symbol,
                          ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Changes::Data::Checks::Etag
                        )
                      end
                    OrSymbol = T.type_alias { T.any(Symbol, String) }

                    CHANGED =
                      T.let(
                        :changed,
                        ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Changes::Data::Checks::Etag::TaggedSymbol
                      )
                    UNCHANGED =
                      T.let(
                        :unchanged,
                        ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Changes::Data::Checks::Etag::TaggedSymbol
                      )

                    sig do
                      override.returns(
                        T::Array[
                          ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Changes::Data::Checks::Etag::TaggedSymbol
                        ]
                      )
                    end
                    def self.values
                    end
                  end
                end

                # `new` on your first scrape of this page with these content options, `changed`
                # when it differs from your last scrape, `unchanged` otherwise.
                module Status
                  extend ContextDev::Internal::Type::Enum

                  TaggedSymbol =
                    T.type_alias do
                      T.all(
                        Symbol,
                        ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Changes::Data::Status
                      )
                    end
                  OrSymbol = T.type_alias { T.any(Symbol, String) }

                  NEW =
                    T.let(
                      :new,
                      ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Changes::Data::Status::TaggedSymbol
                    )
                  CHANGED =
                    T.let(
                      :changed,
                      ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Changes::Data::Status::TaggedSymbol
                    )
                  UNCHANGED =
                    T.let(
                      :unchanged,
                      ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Changes::Data::Status::TaggedSymbol
                    )

                  sig do
                    override.returns(
                      T::Array[
                        ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Changes::Data::Status::TaggedSymbol
                      ]
                    )
                  end
                  def self.values
                  end
                end
              end
            end

            class Highlights < ContextDev::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Highlights,
                    ContextDev::Internal::AnyHash
                  )
                end

              sig { returns(T.nilable(T::Array[String])) }
              attr_accessor :data

              # Whether you requested this output in `formats`.
              sig { returns(T::Boolean) }
              attr_accessor :requested

              # `true` when the output succeeded, `false` when it failed, `null` when it was not
              # requested.
              sig { returns(T.nilable(T::Boolean)) }
              attr_accessor :success

              # Machine-readable error code. Present only when `success` is `false`.
              sig { returns(T.nilable(String)) }
              attr_reader :error_code

              sig { params(error_code: String).void }
              attr_writer :error_code

              # Human-readable explanation of the error and how to resolve it.
              sig { returns(T.nilable(String)) }
              attr_reader :message

              sig { params(message: String).void }
              attr_writer :message

              # Excerpts that best match your query, in page order. `[Heading]` adds context;
              # `…` marks skipped text.
              sig do
                params(
                  data: T.nilable(T::Array[String]),
                  requested: T::Boolean,
                  success: T.nilable(T::Boolean),
                  error_code: String,
                  message: String
                ).returns(T.attached_class)
              end
              def self.new(
                data:,
                # Whether you requested this output in `formats`.
                requested:,
                # `true` when the output succeeded, `false` when it failed, `null` when it was not
                # requested.
                success:,
                # Machine-readable error code. Present only when `success` is `false`.
                error_code: nil,
                # Human-readable explanation of the error and how to resolve it.
                message: nil
              )
              end

              sig do
                override.returns(
                  {
                    data: T.nilable(T::Array[String]),
                    requested: T::Boolean,
                    success: T.nilable(T::Boolean),
                    error_code: String,
                    message: String
                  }
                )
              end
              def to_hash
              end
            end

            class HTML < ContextDev::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::HTML,
                    ContextDev::Internal::AnyHash
                  )
                end

              sig { returns(T.nilable(String)) }
              attr_accessor :data

              # Whether you requested this output in `formats`.
              sig { returns(T::Boolean) }
              attr_accessor :requested

              # `true` when the output succeeded, `false` when it failed, `null` when it was not
              # requested.
              sig { returns(T.nilable(T::Boolean)) }
              attr_accessor :success

              # Machine-readable error code. Present only when `success` is `false`.
              sig { returns(T.nilable(String)) }
              attr_reader :error_code

              sig { params(error_code: String).void }
              attr_writer :error_code

              # Human-readable explanation of the error and how to resolve it.
              sig { returns(T.nilable(String)) }
              attr_reader :message

              sig { params(message: String).void }
              attr_writer :message

              # Rendered HTML of the page, after content filters.
              sig do
                params(
                  data: T.nilable(String),
                  requested: T::Boolean,
                  success: T.nilable(T::Boolean),
                  error_code: String,
                  message: String
                ).returns(T.attached_class)
              end
              def self.new(
                data:,
                # Whether you requested this output in `formats`.
                requested:,
                # `true` when the output succeeded, `false` when it failed, `null` when it was not
                # requested.
                success:,
                # Machine-readable error code. Present only when `success` is `false`.
                error_code: nil,
                # Human-readable explanation of the error and how to resolve it.
                message: nil
              )
              end

              sig do
                override.returns(
                  {
                    data: T.nilable(String),
                    requested: T::Boolean,
                    success: T.nilable(T::Boolean),
                    error_code: String,
                    message: String
                  }
                )
              end
              def to_hash
              end
            end

            class Images < ContextDev::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Images,
                    ContextDev::Internal::AnyHash
                  )
                end

              sig do
                returns(
                  T.nilable(
                    T::Array[
                      ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Images::Data
                    ]
                  )
                )
              end
              attr_accessor :data

              # Whether you requested this output in `formats`.
              sig { returns(T::Boolean) }
              attr_accessor :requested

              # `true` when the output succeeded, `false` when it failed, `null` when it was not
              # requested.
              sig { returns(T.nilable(T::Boolean)) }
              attr_accessor :success

              # Machine-readable error code. Present only when `success` is `false`.
              sig { returns(T.nilable(String)) }
              attr_reader :error_code

              sig { params(error_code: String).void }
              attr_writer :error_code

              # Human-readable explanation of the error and how to resolve it.
              sig { returns(T.nilable(String)) }
              attr_reader :message

              sig { params(message: String).void }
              attr_writer :message

              # Images found on the page, after content filters. `[]` when there are none.
              sig do
                params(
                  data:
                    T.nilable(
                      T::Array[
                        ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Images::Data::OrHash
                      ]
                    ),
                  requested: T::Boolean,
                  success: T.nilable(T::Boolean),
                  error_code: String,
                  message: String
                ).returns(T.attached_class)
              end
              def self.new(
                data:,
                # Whether you requested this output in `formats`.
                requested:,
                # `true` when the output succeeded, `false` when it failed, `null` when it was not
                # requested.
                success:,
                # Machine-readable error code. Present only when `success` is `false`.
                error_code: nil,
                # Human-readable explanation of the error and how to resolve it.
                message: nil
              )
              end

              sig do
                override.returns(
                  {
                    data:
                      T.nilable(
                        T::Array[
                          ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Images::Data
                        ]
                      ),
                    requested: T::Boolean,
                    success: T.nilable(T::Boolean),
                    error_code: String,
                    message: String
                  }
                )
              end
              def to_hash
              end

              class Data < ContextDev::Internal::Type::BaseModel
                OrHash =
                  T.type_alias do
                    T.any(
                      ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Images::Data,
                      ContextDev::Internal::AnyHash
                    )
                  end

                # Alt text. `null` when the image has none.
                sig { returns(T.nilable(String)) }
                attr_accessor :alt

                # Image URL, or a data URI for inline images.
                sig { returns(String) }
                attr_accessor :url

                # What the image shows, such as a photo, logo, or icon. Requires `classification`
                # enrichment.
                sig do
                  returns(
                    T.nilable(
                      ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Images::Data::Classification::TaggedSymbol
                    )
                  )
                end
                attr_reader :classification

                sig do
                  params(
                    classification:
                      ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Images::Data::Classification::OrSymbol
                  ).void
                end
                attr_writer :classification

                # Hosted copy of the image, valid for 24 hours after capture. Requires `file`
                # enrichment; not returned with ZDR.
                sig { returns(T.nilable(String)) }
                attr_reader :file_url

                sig { params(file_url: String).void }
                attr_writer :file_url

                # Image height in pixels. Requires `dimensions` enrichment.
                sig { returns(T.nilable(Integer)) }
                attr_reader :height

                sig { params(height: Integer).void }
                attr_writer :height

                # Image width in pixels. Requires `dimensions` enrichment.
                sig { returns(T.nilable(Integer)) }
                attr_reader :width

                sig { params(width: Integer).void }
                attr_writer :width

                sig do
                  params(
                    alt: T.nilable(String),
                    url: String,
                    classification:
                      ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Images::Data::Classification::OrSymbol,
                    file_url: String,
                    height: Integer,
                    width: Integer
                  ).returns(T.attached_class)
                end
                def self.new(
                  # Alt text. `null` when the image has none.
                  alt:,
                  # Image URL, or a data URI for inline images.
                  url:,
                  # What the image shows, such as a photo, logo, or icon. Requires `classification`
                  # enrichment.
                  classification: nil,
                  # Hosted copy of the image, valid for 24 hours after capture. Requires `file`
                  # enrichment; not returned with ZDR.
                  file_url: nil,
                  # Image height in pixels. Requires `dimensions` enrichment.
                  height: nil,
                  # Image width in pixels. Requires `dimensions` enrichment.
                  width: nil
                )
                end

                sig do
                  override.returns(
                    {
                      alt: T.nilable(String),
                      url: String,
                      classification:
                        ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Images::Data::Classification::TaggedSymbol,
                      file_url: String,
                      height: Integer,
                      width: Integer
                    }
                  )
                end
                def to_hash
                end

                # What the image shows, such as a photo, logo, or icon. Requires `classification`
                # enrichment.
                module Classification
                  extend ContextDev::Internal::Type::Enum

                  TaggedSymbol =
                    T.type_alias do
                      T.all(
                        Symbol,
                        ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Images::Data::Classification
                      )
                    end
                  OrSymbol = T.type_alias { T.any(Symbol, String) }

                  PHOTOGRAPHY =
                    T.let(
                      :photography,
                      ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Images::Data::Classification::TaggedSymbol
                    )
                  ILLUSTRATION =
                    T.let(
                      :illustration,
                      ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Images::Data::Classification::TaggedSymbol
                    )
                  LOGO =
                    T.let(
                      :logo,
                      ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Images::Data::Classification::TaggedSymbol
                    )
                  WORDMARK =
                    T.let(
                      :wordmark,
                      ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Images::Data::Classification::TaggedSymbol
                    )
                  ICON =
                    T.let(
                      :icon,
                      ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Images::Data::Classification::TaggedSymbol
                    )
                  PATTERN =
                    T.let(
                      :pattern,
                      ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Images::Data::Classification::TaggedSymbol
                    )
                  GRAPHIC =
                    T.let(
                      :graphic,
                      ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Images::Data::Classification::TaggedSymbol
                    )
                  OTHER =
                    T.let(
                      :other,
                      ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Images::Data::Classification::TaggedSymbol
                    )

                  sig do
                    override.returns(
                      T::Array[
                        ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Images::Data::Classification::TaggedSymbol
                      ]
                    )
                  end
                  def self.values
                  end
                end
              end
            end

            class Json < ContextDev::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Json,
                    ContextDev::Internal::AnyHash
                  )
                end

              sig { returns(T.nilable(T::Hash[Symbol, T.anything])) }
              attr_accessor :data

              # Whether you requested this output in `formats`.
              sig { returns(T::Boolean) }
              attr_accessor :requested

              # `true` when the output succeeded, `false` when it failed, `null` when it was not
              # requested.
              sig { returns(T.nilable(T::Boolean)) }
              attr_accessor :success

              # Machine-readable error code. Present only when `success` is `false`.
              sig { returns(T.nilable(String)) }
              attr_reader :error_code

              sig { params(error_code: String).void }
              attr_writer :error_code

              # `true` when the page was too long to read in full, so some values may be
              # missing.
              sig do
                returns(
                  T.nilable(
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Json::IsTruncated::TaggedBoolean
                  )
                )
              end
              attr_reader :is_truncated

              sig do
                params(
                  is_truncated:
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Json::IsTruncated::OrBoolean
                ).void
              end
              attr_writer :is_truncated

              # Human-readable explanation of the error and how to resolve it.
              sig { returns(T.nilable(String)) }
              attr_reader :message

              sig { params(message: String).void }
              attr_writer :message

              # Object matching `jsonParams.schema`.
              sig do
                params(
                  data: T.nilable(T::Hash[Symbol, T.anything]),
                  requested: T::Boolean,
                  success: T.nilable(T::Boolean),
                  error_code: String,
                  is_truncated:
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Json::IsTruncated::OrBoolean,
                  message: String
                ).returns(T.attached_class)
              end
              def self.new(
                data:,
                # Whether you requested this output in `formats`.
                requested:,
                # `true` when the output succeeded, `false` when it failed, `null` when it was not
                # requested.
                success:,
                # Machine-readable error code. Present only when `success` is `false`.
                error_code: nil,
                # `true` when the page was too long to read in full, so some values may be
                # missing.
                is_truncated: nil,
                # Human-readable explanation of the error and how to resolve it.
                message: nil
              )
              end

              sig do
                override.returns(
                  {
                    data: T.nilable(T::Hash[Symbol, T.anything]),
                    requested: T::Boolean,
                    success: T.nilable(T::Boolean),
                    error_code: String,
                    is_truncated:
                      ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Json::IsTruncated::TaggedBoolean,
                    message: String
                  }
                )
              end
              def to_hash
              end

              # `true` when the page was too long to read in full, so some values may be
              # missing.
              module IsTruncated
                extend ContextDev::Internal::Type::Enum

                TaggedBoolean =
                  T.type_alias do
                    T.all(
                      T::Boolean,
                      ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Json::IsTruncated
                    )
                  end
                OrBoolean = T.type_alias { T::Boolean }

                TRUE =
                  T.let(
                    true,
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Json::IsTruncated::TaggedBoolean
                  )

                sig do
                  override.returns(
                    T::Array[
                      ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Json::IsTruncated::TaggedBoolean
                    ]
                  )
                end
                def self.values
                end
              end
            end

            class Markdown < ContextDev::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Markdown,
                    ContextDev::Internal::AnyHash
                  )
                end

              sig { returns(T.nilable(String)) }
              attr_accessor :data

              # Whether you requested this output in `formats`.
              sig { returns(T::Boolean) }
              attr_accessor :requested

              # `true` when the output succeeded, `false` when it failed, `null` when it was not
              # requested.
              sig { returns(T.nilable(T::Boolean)) }
              attr_accessor :success

              # Machine-readable error code. Present only when `success` is `false`.
              sig { returns(T.nilable(String)) }
              attr_reader :error_code

              sig { params(error_code: String).void }
              attr_writer :error_code

              # Human-readable explanation of the error and how to resolve it.
              sig { returns(T.nilable(String)) }
              attr_reader :message

              sig { params(message: String).void }
              attr_writer :message

              # Where the Markdown came from: `markdown-direct` (published by the site) or
              # `html-conversion` (converted from the page). Omitted for PDFs and other files.
              sig do
                returns(
                  T.nilable(
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Markdown::Source::TaggedSymbol
                  )
                )
              end
              attr_reader :source

              sig do
                params(
                  source:
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Markdown::Source::OrSymbol
                ).void
              end
              attr_writer :source

              # Page content as Markdown, after content filters.
              sig do
                params(
                  data: T.nilable(String),
                  requested: T::Boolean,
                  success: T.nilable(T::Boolean),
                  error_code: String,
                  message: String,
                  source:
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Markdown::Source::OrSymbol
                ).returns(T.attached_class)
              end
              def self.new(
                data:,
                # Whether you requested this output in `formats`.
                requested:,
                # `true` when the output succeeded, `false` when it failed, `null` when it was not
                # requested.
                success:,
                # Machine-readable error code. Present only when `success` is `false`.
                error_code: nil,
                # Human-readable explanation of the error and how to resolve it.
                message: nil,
                # Where the Markdown came from: `markdown-direct` (published by the site) or
                # `html-conversion` (converted from the page). Omitted for PDFs and other files.
                source: nil
              )
              end

              sig do
                override.returns(
                  {
                    data: T.nilable(String),
                    requested: T::Boolean,
                    success: T.nilable(T::Boolean),
                    error_code: String,
                    message: String,
                    source:
                      ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Markdown::Source::TaggedSymbol
                  }
                )
              end
              def to_hash
              end

              # Where the Markdown came from: `markdown-direct` (published by the site) or
              # `html-conversion` (converted from the page). Omitted for PDFs and other files.
              module Source
                extend ContextDev::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Markdown::Source
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                MARKDOWN_DIRECT =
                  T.let(
                    :"markdown-direct",
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Markdown::Source::TaggedSymbol
                  )
                HTML_CONVERSION =
                  T.let(
                    :"html-conversion",
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Markdown::Source::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Markdown::Source::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end
            end

            class Metadata < ContextDev::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Metadata,
                    ContextDev::Internal::AnyHash
                  )
                end

              # Other meta tags that don't have their own field.
              sig do
                returns(
                  T.nilable(
                    T::Hash[
                      Symbol,
                      ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Metadata::AdditionalMeta::Variants
                    ]
                  )
                )
              end
              attr_reader :additional_meta

              sig do
                params(
                  additional_meta:
                    T::Hash[
                      Symbol,
                      ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Metadata::AdditionalMeta::Variants
                    ]
                ).void
              end
              attr_writer :additional_meta

              # Alternate links from `link rel="alternate"` tags, as absolute URLs.
              sig do
                returns(
                  T.nilable(
                    T::Array[
                      ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Metadata::Alternate
                    ]
                  )
                )
              end
              attr_reader :alternates

              sig do
                params(
                  alternates:
                    T::Array[
                      ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Metadata::Alternate::OrHash
                    ]
                ).void
              end
              attr_writer :alternates

              # Author, when present.
              sig { returns(T.nilable(String)) }
              attr_reader :author

              sig { params(author: String).void }
              attr_writer :author

              # Absolute canonical URL, when present.
              sig { returns(T.nilable(String)) }
              attr_reader :canonical_url

              sig { params(canonical_url: String).void }
              attr_writer :canonical_url

              # Best description found on the page.
              sig { returns(T.nilable(String)) }
              attr_reader :description

              sig { params(description: String).void }
              attr_writer :description

              # Absolute favicon URL, when present.
              sig { returns(T.nilable(String)) }
              attr_reader :favicon

              sig { params(favicon: String).void }
              attr_writer :favicon

              # Headings (`h1` to `h6`) in page order, before any filtering. Up to 500.
              sig do
                returns(
                  T.nilable(
                    T::Array[
                      ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Metadata::Heading
                    ]
                  )
                )
              end
              attr_reader :headings

              sig do
                params(
                  headings:
                    T::Array[
                      ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Metadata::Heading::OrHash
                    ]
                ).void
              end
              attr_writer :headings

              # Main preview image URL.
              sig { returns(T.nilable(String)) }
              attr_reader :image

              sig { params(image: String).void }
              attr_writer :image

              # JSON-LD structured data blocks parsed from the page.
              sig { returns(T.nilable(T::Array[T::Hash[Symbol, T.anything]])) }
              attr_reader :json_ld

              sig do
                params(json_ld: T::Array[T::Hash[Symbol, T.anything]]).void
              end
              attr_writer :json_ld

              # Keywords from the page's `keywords` meta tag.
              sig { returns(T.nilable(T::Array[String])) }
              attr_reader :keywords

              sig { params(keywords: T::Array[String]).void }
              attr_writer :keywords

              # Page language, from the `html` `lang` attribute or language meta tags.
              sig { returns(T.nilable(String)) }
              attr_reader :language

              sig { params(language: String).void }
              attr_writer :language

              # When the page was last modified, when present.
              sig { returns(T.nilable(String)) }
              attr_reader :modified_time

              sig { params(modified_time: String).void }
              attr_writer :modified_time

              # Open Graph tags, with the `og:` prefix removed and keys in camelCase.
              sig do
                returns(
                  T.nilable(
                    T::Hash[
                      Symbol,
                      ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Metadata::OpenGraph::Variants
                    ]
                  )
                )
              end
              attr_reader :open_graph

              sig do
                params(
                  open_graph:
                    T::Hash[
                      Symbol,
                      ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Metadata::OpenGraph::Variants
                    ]
                ).void
              end
              attr_writer :open_graph

              # When the page was published, when present.
              sig { returns(T.nilable(String)) }
              attr_reader :published_time

              sig { params(published_time: String).void }
              attr_writer :published_time

              # `robots` meta directive, when present.
              sig { returns(T.nilable(String)) }
              attr_reader :robots

              sig { params(robots: String).void }
              attr_writer :robots

              # Name of the site or app.
              sig { returns(T.nilable(String)) }
              attr_reader :site_name

              sig { params(site_name: String).void }
              attr_writer :site_name

              # Best title found on the page.
              sig { returns(T.nilable(String)) }
              attr_reader :title

              sig { params(title: String).void }
              attr_writer :title

              # Twitter card tags, with the `twitter:` prefix removed and keys in camelCase.
              sig do
                returns(
                  T.nilable(
                    T::Hash[
                      Symbol,
                      ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Metadata::Twitter::Variants
                    ]
                  )
                )
              end
              attr_reader :twitter

              sig do
                params(
                  twitter:
                    T::Hash[
                      Symbol,
                      ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Metadata::Twitter::Variants
                    ]
                ).void
              end
              attr_writer :twitter

              # Page metadata. Fields are omitted when not found.
              sig do
                params(
                  additional_meta:
                    T::Hash[
                      Symbol,
                      ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Metadata::AdditionalMeta::Variants
                    ],
                  alternates:
                    T::Array[
                      ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Metadata::Alternate::OrHash
                    ],
                  author: String,
                  canonical_url: String,
                  description: String,
                  favicon: String,
                  headings:
                    T::Array[
                      ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Metadata::Heading::OrHash
                    ],
                  image: String,
                  json_ld: T::Array[T::Hash[Symbol, T.anything]],
                  keywords: T::Array[String],
                  language: String,
                  modified_time: String,
                  open_graph:
                    T::Hash[
                      Symbol,
                      ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Metadata::OpenGraph::Variants
                    ],
                  published_time: String,
                  robots: String,
                  site_name: String,
                  title: String,
                  twitter:
                    T::Hash[
                      Symbol,
                      ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Metadata::Twitter::Variants
                    ]
                ).returns(T.attached_class)
              end
              def self.new(
                # Other meta tags that don't have their own field.
                additional_meta: nil,
                # Alternate links from `link rel="alternate"` tags, as absolute URLs.
                alternates: nil,
                # Author, when present.
                author: nil,
                # Absolute canonical URL, when present.
                canonical_url: nil,
                # Best description found on the page.
                description: nil,
                # Absolute favicon URL, when present.
                favicon: nil,
                # Headings (`h1` to `h6`) in page order, before any filtering. Up to 500.
                headings: nil,
                # Main preview image URL.
                image: nil,
                # JSON-LD structured data blocks parsed from the page.
                json_ld: nil,
                # Keywords from the page's `keywords` meta tag.
                keywords: nil,
                # Page language, from the `html` `lang` attribute or language meta tags.
                language: nil,
                # When the page was last modified, when present.
                modified_time: nil,
                # Open Graph tags, with the `og:` prefix removed and keys in camelCase.
                open_graph: nil,
                # When the page was published, when present.
                published_time: nil,
                # `robots` meta directive, when present.
                robots: nil,
                # Name of the site or app.
                site_name: nil,
                # Best title found on the page.
                title: nil,
                # Twitter card tags, with the `twitter:` prefix removed and keys in camelCase.
                twitter: nil
              )
              end

              sig do
                override.returns(
                  {
                    additional_meta:
                      T::Hash[
                        Symbol,
                        ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Metadata::AdditionalMeta::Variants
                      ],
                    alternates:
                      T::Array[
                        ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Metadata::Alternate
                      ],
                    author: String,
                    canonical_url: String,
                    description: String,
                    favicon: String,
                    headings:
                      T::Array[
                        ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Metadata::Heading
                      ],
                    image: String,
                    json_ld: T::Array[T::Hash[Symbol, T.anything]],
                    keywords: T::Array[String],
                    language: String,
                    modified_time: String,
                    open_graph:
                      T::Hash[
                        Symbol,
                        ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Metadata::OpenGraph::Variants
                      ],
                    published_time: String,
                    robots: String,
                    site_name: String,
                    title: String,
                    twitter:
                      T::Hash[
                        Symbol,
                        ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Metadata::Twitter::Variants
                      ]
                  }
                )
              end
              def to_hash
              end

              module AdditionalMeta
                extend ContextDev::Internal::Type::Union

                Variants = T.type_alias { T.any(String, T::Array[String]) }

                sig do
                  override.returns(
                    T::Array[
                      ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Metadata::AdditionalMeta::Variants
                    ]
                  )
                end
                def self.variants
                end

                StringArray =
                  T.let(
                    ContextDev::Internal::Type::ArrayOf[String],
                    ContextDev::Internal::Type::Converter
                  )
              end

              class Alternate < ContextDev::Internal::Type::BaseModel
                OrHash =
                  T.type_alias do
                    T.any(
                      ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Metadata::Alternate,
                      ContextDev::Internal::AnyHash
                    )
                  end

                # Absolute URL of the alternate version.
                sig { returns(String) }
                attr_accessor :href

                # Language or locale of the alternate version, when present.
                sig { returns(T.nilable(String)) }
                attr_reader :hreflang

                sig { params(hreflang: String).void }
                attr_writer :hreflang

                # Title of the alternate version, when present.
                sig { returns(T.nilable(String)) }
                attr_reader :title

                sig { params(title: String).void }
                attr_writer :title

                # MIME type of the alternate version, when present.
                sig { returns(T.nilable(String)) }
                attr_reader :type

                sig { params(type: String).void }
                attr_writer :type

                sig do
                  params(
                    href: String,
                    hreflang: String,
                    title: String,
                    type: String
                  ).returns(T.attached_class)
                end
                def self.new(
                  # Absolute URL of the alternate version.
                  href:,
                  # Language or locale of the alternate version, when present.
                  hreflang: nil,
                  # Title of the alternate version, when present.
                  title: nil,
                  # MIME type of the alternate version, when present.
                  type: nil
                )
                end

                sig do
                  override.returns(
                    {
                      href: String,
                      hreflang: String,
                      title: String,
                      type: String
                    }
                  )
                end
                def to_hash
                end
              end

              class Heading < ContextDev::Internal::Type::BaseModel
                OrHash =
                  T.type_alias do
                    T.any(
                      ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Metadata::Heading,
                      ContextDev::Internal::AnyHash
                    )
                  end

                # Heading level, from 1 (`h1`) to 6 (`h6`).
                sig { returns(Integer) }
                attr_accessor :level

                # Heading text with whitespace collapsed, truncated to 1000 characters.
                sig { returns(String) }
                attr_accessor :text

                sig do
                  params(level: Integer, text: String).returns(T.attached_class)
                end
                def self.new(
                  # Heading level, from 1 (`h1`) to 6 (`h6`).
                  level:,
                  # Heading text with whitespace collapsed, truncated to 1000 characters.
                  text:
                )
                end

                sig { override.returns({ level: Integer, text: String }) }
                def to_hash
                end
              end

              module OpenGraph
                extend ContextDev::Internal::Type::Union

                Variants = T.type_alias { T.any(String, T::Array[String]) }

                sig do
                  override.returns(
                    T::Array[
                      ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Metadata::OpenGraph::Variants
                    ]
                  )
                end
                def self.variants
                end

                StringArray =
                  T.let(
                    ContextDev::Internal::Type::ArrayOf[String],
                    ContextDev::Internal::Type::Converter
                  )
              end

              module Twitter
                extend ContextDev::Internal::Type::Union

                Variants = T.type_alias { T.any(String, T::Array[String]) }

                sig do
                  override.returns(
                    T::Array[
                      ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Metadata::Twitter::Variants
                    ]
                  )
                end
                def self.variants
                end

                StringArray =
                  T.let(
                    ContextDev::Internal::Type::ArrayOf[String],
                    ContextDev::Internal::Type::Converter
                  )
              end
            end

            class Network < ContextDev::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Network,
                    ContextDev::Internal::AnyHash
                  )
                end

              sig do
                returns(
                  T.nilable(
                    T::Array[
                      ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Network::Data
                    ]
                  )
                )
              end
              attr_accessor :data

              # Whether you requested this output in `formats`.
              sig { returns(T::Boolean) }
              attr_accessor :requested

              # `true` when the output succeeded, `false` when it failed, `null` when it was not
              # requested.
              sig { returns(T.nilable(T::Boolean)) }
              attr_accessor :success

              # Machine-readable error code. Present only when `success` is `false`.
              sig { returns(T.nilable(String)) }
              attr_reader :error_code

              sig { params(error_code: String).void }
              attr_writer :error_code

              # Human-readable explanation of the error and how to resolve it.
              sig { returns(T.nilable(String)) }
              attr_reader :message

              sig { params(message: String).void }
              attr_writer :message

              # Responses the page loaded from URLs matching `networkParams.urls`, in arrival
              # order. Up to 20, 2 MiB each.
              sig do
                params(
                  data:
                    T.nilable(
                      T::Array[
                        ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Network::Data::OrHash
                      ]
                    ),
                  requested: T::Boolean,
                  success: T.nilable(T::Boolean),
                  error_code: String,
                  message: String
                ).returns(T.attached_class)
              end
              def self.new(
                data:,
                # Whether you requested this output in `formats`.
                requested:,
                # `true` when the output succeeded, `false` when it failed, `null` when it was not
                # requested.
                success:,
                # Machine-readable error code. Present only when `success` is `false`.
                error_code: nil,
                # Human-readable explanation of the error and how to resolve it.
                message: nil
              )
              end

              sig do
                override.returns(
                  {
                    data:
                      T.nilable(
                        T::Array[
                          ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Network::Data
                        ]
                      ),
                    requested: T::Boolean,
                    success: T.nilable(T::Boolean),
                    error_code: String,
                    message: String
                  }
                )
              end
              def to_hash
              end

              class Data < ContextDev::Internal::Type::BaseModel
                OrHash =
                  T.type_alias do
                    T.any(
                      ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Network::Data,
                      ContextDev::Internal::AnyHash
                    )
                  end

                # Response body after HTTP decompression, as text or base64 per `encoding`.
                sig { returns(String) }
                attr_accessor :body

                # `utf8` for text, JSON, XML, and HTML bodies; `base64` for others.
                sig do
                  returns(
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Network::Data::Encoding::TaggedSymbol
                  )
                end
                attr_accessor :encoding

                # HTTP status code.
                sig { returns(Integer) }
                attr_accessor :status

                # URL of the request.
                sig { returns(String) }
                attr_accessor :url

                # `Content-Type` of the response. Absent when the response has none.
                sig { returns(T.nilable(String)) }
                attr_reader :content_type

                sig { params(content_type: String).void }
                attr_writer :content_type

                sig do
                  params(
                    body: String,
                    encoding:
                      ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Network::Data::Encoding::OrSymbol,
                    status: Integer,
                    url: String,
                    content_type: String
                  ).returns(T.attached_class)
                end
                def self.new(
                  # Response body after HTTP decompression, as text or base64 per `encoding`.
                  body:,
                  # `utf8` for text, JSON, XML, and HTML bodies; `base64` for others.
                  encoding:,
                  # HTTP status code.
                  status:,
                  # URL of the request.
                  url:,
                  # `Content-Type` of the response. Absent when the response has none.
                  content_type: nil
                )
                end

                sig do
                  override.returns(
                    {
                      body: String,
                      encoding:
                        ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Network::Data::Encoding::TaggedSymbol,
                      status: Integer,
                      url: String,
                      content_type: String
                    }
                  )
                end
                def to_hash
                end

                # `utf8` for text, JSON, XML, and HTML bodies; `base64` for others.
                module Encoding
                  extend ContextDev::Internal::Type::Enum

                  TaggedSymbol =
                    T.type_alias do
                      T.all(
                        Symbol,
                        ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Network::Data::Encoding
                      )
                    end
                  OrSymbol = T.type_alias { T.any(Symbol, String) }

                  UTF8 =
                    T.let(
                      :utf8,
                      ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Network::Data::Encoding::TaggedSymbol
                    )
                  BASE64 =
                    T.let(
                      :base64,
                      ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Network::Data::Encoding::TaggedSymbol
                    )

                  sig do
                    override.returns(
                      T::Array[
                        ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Network::Data::Encoding::TaggedSymbol
                      ]
                    )
                  end
                  def self.values
                  end
                end
              end
            end

            class Parsed < ContextDev::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Parsed,
                    ContextDev::Internal::AnyHash
                  )
                end

              sig { returns(T.nilable(T::Hash[Symbol, T.anything])) }
              attr_accessor :data

              # Whether you requested this output in `formats`.
              sig { returns(T::Boolean) }
              attr_accessor :requested

              # `true` when the output succeeded, `false` when it failed, `null` when it was not
              # requested.
              sig { returns(T.nilable(T::Boolean)) }
              attr_accessor :success

              # Prebuilt parser that ran, or `custom` for custom rules or when `parse` was not
              # requested.
              sig do
                returns(
                  ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Parsed::Type::TaggedSymbol
                )
              end
              attr_accessor :type

              # Machine-readable error code. Present only when `success` is `false`.
              sig { returns(T.nilable(String)) }
              attr_reader :error_code

              sig { params(error_code: String).void }
              attr_writer :error_code

              # Human-readable explanation of the error and how to resolve it.
              sig { returns(T.nilable(String)) }
              attr_reader :message

              sig { params(message: String).void }
              attr_writer :message

              # Fields extracted by `parseParams`. Custom rules return each field after content
              # filters, with `null` when nothing matches (`[]` for `list` rules). Prebuilt
              # parsers return the record or lists described under `parseParams.parser`.
              sig do
                params(
                  data: T.nilable(T::Hash[Symbol, T.anything]),
                  requested: T::Boolean,
                  success: T.nilable(T::Boolean),
                  type:
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Parsed::Type::OrSymbol,
                  error_code: String,
                  message: String
                ).returns(T.attached_class)
              end
              def self.new(
                data:,
                # Whether you requested this output in `formats`.
                requested:,
                # `true` when the output succeeded, `false` when it failed, `null` when it was not
                # requested.
                success:,
                # Prebuilt parser that ran, or `custom` for custom rules or when `parse` was not
                # requested.
                type:,
                # Machine-readable error code. Present only when `success` is `false`.
                error_code: nil,
                # Human-readable explanation of the error and how to resolve it.
                message: nil
              )
              end

              sig do
                override.returns(
                  {
                    data: T.nilable(T::Hash[Symbol, T.anything]),
                    requested: T::Boolean,
                    success: T.nilable(T::Boolean),
                    type:
                      ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Parsed::Type::TaggedSymbol,
                    error_code: String,
                    message: String
                  }
                )
              end
              def to_hash
              end

              # Prebuilt parser that ran, or `custom` for custom rules or when `parse` was not
              # requested.
              module Type
                extend ContextDev::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Parsed::Type
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                CUSTOM =
                  T.let(
                    :custom,
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Parsed::Type::TaggedSymbol
                  )
                GOOGLE_MAPS =
                  T.let(
                    :"google-maps",
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Parsed::Type::TaggedSymbol
                  )
                GOOGLE_MAPS_REVIEWS =
                  T.let(
                    :"google-maps-reviews",
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Parsed::Type::TaggedSymbol
                  )
                GOOGLE_PLAY =
                  T.let(
                    :"google-play",
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Parsed::Type::TaggedSymbol
                  )
                GOOGLE_PLAY_REVIEWS =
                  T.let(
                    :"google-play-reviews",
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Parsed::Type::TaggedSymbol
                  )
                APP_STORE =
                  T.let(
                    :"app-store",
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Parsed::Type::TaggedSymbol
                  )
                APP_STORE_REVIEWS =
                  T.let(
                    :"app-store-reviews",
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Parsed::Type::TaggedSymbol
                  )
                G2_REVIEWS =
                  T.let(
                    :"g2-reviews",
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Parsed::Type::TaggedSymbol
                  )
                INSTAGRAM_PROFILE =
                  T.let(
                    :"instagram-profile",
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Parsed::Type::TaggedSymbol
                  )
                INSTAGRAM_POST =
                  T.let(
                    :"instagram-post",
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Parsed::Type::TaggedSymbol
                  )
                INSTAGRAM_FEED =
                  T.let(
                    :"instagram-feed",
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Parsed::Type::TaggedSymbol
                  )
                TIKTOK_PROFILE =
                  T.let(
                    :"tiktok-profile",
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Parsed::Type::TaggedSymbol
                  )
                TIKTOK_VIDEO =
                  T.let(
                    :"tiktok-video",
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Parsed::Type::TaggedSymbol
                  )
                TIKTOK_FEED =
                  T.let(
                    :"tiktok-feed",
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Parsed::Type::TaggedSymbol
                  )
                TIKTOK_COMMENTS =
                  T.let(
                    :"tiktok-comments",
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Parsed::Type::TaggedSymbol
                  )
                TIKTOK_FOLLOWERS =
                  T.let(
                    :"tiktok-followers",
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Parsed::Type::TaggedSymbol
                  )
                TIKTOK_FOLLOWING =
                  T.let(
                    :"tiktok-following",
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Parsed::Type::TaggedSymbol
                  )
                TIKTOK_USER_SEARCH =
                  T.let(
                    :"tiktok-user-search",
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Parsed::Type::TaggedSymbol
                  )
                REDDIT_POST =
                  T.let(
                    :"reddit-post",
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Parsed::Type::TaggedSymbol
                  )
                REDDIT_SEARCH =
                  T.let(
                    :"reddit-search",
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Parsed::Type::TaggedSymbol
                  )
                REDDIT_SUBREDDIT =
                  T.let(
                    :"reddit-subreddit",
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Parsed::Type::TaggedSymbol
                  )
                REDDIT_USER =
                  T.let(
                    :"reddit-user",
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Parsed::Type::TaggedSymbol
                  )
                YELP_SEARCH =
                  T.let(
                    :"yelp-search",
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Parsed::Type::TaggedSymbol
                  )
                YELP_REVIEWS =
                  T.let(
                    :"yelp-reviews",
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Parsed::Type::TaggedSymbol
                  )
                TRIPADVISOR_REVIEWS =
                  T.let(
                    :"tripadvisor-reviews",
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Parsed::Type::TaggedSymbol
                  )
                AMAZON_SEARCH =
                  T.let(
                    :"amazon-search",
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Parsed::Type::TaggedSymbol
                  )
                AMAZON_PRODUCT =
                  T.let(
                    :"amazon-product",
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Parsed::Type::TaggedSymbol
                  )
                AMAZON_PRICING =
                  T.let(
                    :"amazon-pricing",
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Parsed::Type::TaggedSymbol
                  )
                AMAZON_BESTSELLERS =
                  T.let(
                    :"amazon-bestsellers",
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Parsed::Type::TaggedSymbol
                  )
                AMAZON_SELLER =
                  T.let(
                    :"amazon-seller",
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Parsed::Type::TaggedSymbol
                  )
                AMAZON_REVIEWS =
                  T.let(
                    :"amazon-reviews",
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Parsed::Type::TaggedSymbol
                  )
                POSHMARK_LISTING =
                  T.let(
                    :"poshmark-listing",
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Parsed::Type::TaggedSymbol
                  )
                POSHMARK_SEARCH =
                  T.let(
                    :"poshmark-search",
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Parsed::Type::TaggedSymbol
                  )
                SHOPGOODWILL_ITEM =
                  T.let(
                    :"shopgoodwill-item",
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Parsed::Type::TaggedSymbol
                  )
                SHOPGOODWILL_SEARCH =
                  T.let(
                    :"shopgoodwill-search",
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Parsed::Type::TaggedSymbol
                  )
                GOAT_PRODUCT =
                  T.let(
                    :"goat-product",
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Parsed::Type::TaggedSymbol
                  )
                GOAT_SEARCH =
                  T.let(
                    :"goat-search",
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Parsed::Type::TaggedSymbol
                  )
                STOCKX_PRODUCT =
                  T.let(
                    :"stockx-product",
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Parsed::Type::TaggedSymbol
                  )
                STOCKX_SEARCH =
                  T.let(
                    :"stockx-search",
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Parsed::Type::TaggedSymbol
                  )
                FARFETCH_PRODUCT =
                  T.let(
                    :"farfetch-product",
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Parsed::Type::TaggedSymbol
                  )
                FARFETCH_SEARCH =
                  T.let(
                    :"farfetch-search",
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Parsed::Type::TaggedSymbol
                  )
                EBAY_LISTING =
                  T.let(
                    :"ebay-listing",
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Parsed::Type::TaggedSymbol
                  )
                EBAY_SEARCH =
                  T.let(
                    :"ebay-search",
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Parsed::Type::TaggedSymbol
                  )
                EMAILS =
                  T.let(
                    :emails,
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Parsed::Type::TaggedSymbol
                  )
                PHONE_NUMBERS =
                  T.let(
                    :"phone-numbers",
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Parsed::Type::TaggedSymbol
                  )
                LINKS =
                  T.let(
                    :links,
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Parsed::Type::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Parsed::Type::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end
            end

            class Product < ContextDev::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Product,
                    ContextDev::Internal::AnyHash
                  )
                end

              sig do
                returns(
                  T.nilable(
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Product::Data
                  )
                )
              end
              attr_reader :data

              sig do
                params(
                  data:
                    T.nilable(
                      ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Product::Data::OrHash
                    )
                ).void
              end
              attr_writer :data

              # Whether you requested this output in `formats`.
              sig { returns(T::Boolean) }
              attr_accessor :requested

              # `true` when the output succeeded, `false` when it failed, `null` when it was not
              # requested.
              sig { returns(T.nilable(T::Boolean)) }
              attr_accessor :success

              # Machine-readable error code. Present only when `success` is `false`.
              sig { returns(T.nilable(String)) }
              attr_reader :error_code

              sig { params(error_code: String).void }
              attr_writer :error_code

              # Human-readable explanation of the error and how to resolve it.
              sig { returns(T.nilable(String)) }
              attr_reader :message

              sig { params(message: String).void }
              attr_writer :message

              # Product details found on the page.
              sig do
                params(
                  data:
                    T.nilable(
                      ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Product::Data::OrHash
                    ),
                  requested: T::Boolean,
                  success: T.nilable(T::Boolean),
                  error_code: String,
                  message: String
                ).returns(T.attached_class)
              end
              def self.new(
                data:,
                # Whether you requested this output in `formats`.
                requested:,
                # `true` when the output succeeded, `false` when it failed, `null` when it was not
                # requested.
                success:,
                # Machine-readable error code. Present only when `success` is `false`.
                error_code: nil,
                # Human-readable explanation of the error and how to resolve it.
                message: nil
              )
              end

              sig do
                override.returns(
                  {
                    data:
                      T.nilable(
                        ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Product::Data
                      ),
                    requested: T::Boolean,
                    success: T.nilable(T::Boolean),
                    error_code: String,
                    message: String
                  }
                )
              end
              def to_hash
              end

              class Data < ContextDev::Internal::Type::BaseModel
                OrHash =
                  T.type_alias do
                    T.any(
                      ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Product::Data,
                      ContextDev::Internal::AnyHash
                    )
                  end

                # Whether the page is a product detail page.
                sig { returns(T::Boolean) }
                attr_accessor :is_product_page

                # The extracted product. `null` when the page is not a product detail page.
                sig do
                  returns(
                    T.nilable(
                      ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Product::Data::Product
                    )
                  )
                end
                attr_reader :product

                sig do
                  params(
                    product:
                      T.nilable(
                        ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Product::Data::Product::OrHash
                      )
                  ).void
                end
                attr_writer :product

                sig do
                  params(
                    is_product_page: T::Boolean,
                    product:
                      T.nilable(
                        ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Product::Data::Product::OrHash
                      )
                  ).returns(T.attached_class)
                end
                def self.new(
                  # Whether the page is a product detail page.
                  is_product_page:,
                  # The extracted product. `null` when the page is not a product detail page.
                  product:
                )
                end

                sig do
                  override.returns(
                    {
                      is_product_page: T::Boolean,
                      product:
                        T.nilable(
                          ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Product::Data::Product
                        )
                    }
                  )
                end
                def to_hash
                end

                class Product < ContextDev::Internal::Type::BaseModel
                  OrHash =
                    T.type_alias do
                      T.any(
                        ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Product::Data::Product,
                        ContextDev::Internal::AnyHash
                      )
                    end

                  # Stock or ordering availability.
                  sig do
                    returns(
                      T.nilable(
                        ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Product::Data::Product::Availability::TaggedSymbol
                      )
                    )
                  end
                  attr_accessor :availability

                  # Brand or vendor.
                  sig { returns(T.nilable(String)) }
                  attr_accessor :brand

                  # Product category.
                  sig { returns(T.nilable(String)) }
                  attr_accessor :category

                  # ISO 4217 currency code of `price`.
                  sig { returns(T.nilable(String)) }
                  attr_accessor :currency

                  # Product description.
                  sig { returns(T.nilable(String)) }
                  attr_accessor :description

                  # Product dimensions as shown on the page.
                  sig { returns(T::Array[String]) }
                  attr_accessor :dimensions

                  # Key features and specifications.
                  sig { returns(T::Array[String]) }
                  attr_accessor :features

                  # Product image URLs, main image first.
                  sig { returns(T::Array[String]) }
                  attr_accessor :images

                  # Main product image URL.
                  sig { returns(T.nilable(String)) }
                  attr_accessor :image_url

                  # Product name.
                  sig { returns(String) }
                  attr_accessor :name

                  # Current price.
                  sig { returns(T.nilable(Float)) }
                  attr_accessor :price

                  # List price before any discount.
                  sig { returns(T.nilable(Float)) }
                  attr_accessor :regular_price

                  # Product identifier such as a SKU or model number.
                  sig { returns(T.nilable(String)) }
                  attr_accessor :sku

                  # Product tags.
                  sig { returns(T::Array[String]) }
                  attr_accessor :tags

                  # Intended audience.
                  sig { returns(T::Array[String]) }
                  attr_accessor :target_audience

                  # Product variants, such as colors or sizes. May not include every variant the
                  # store offers.
                  sig do
                    returns(
                      T::Array[
                        ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Product::Data::Product::Variant
                      ]
                    )
                  end
                  attr_accessor :variants

                  # The extracted product. `null` when the page is not a product detail page.
                  sig do
                    params(
                      availability:
                        T.nilable(
                          ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Product::Data::Product::Availability::OrSymbol
                        ),
                      brand: T.nilable(String),
                      category: T.nilable(String),
                      currency: T.nilable(String),
                      description: T.nilable(String),
                      dimensions: T::Array[String],
                      features: T::Array[String],
                      images: T::Array[String],
                      image_url: T.nilable(String),
                      name: String,
                      price: T.nilable(Float),
                      regular_price: T.nilable(Float),
                      sku: T.nilable(String),
                      tags: T::Array[String],
                      target_audience: T::Array[String],
                      variants:
                        T::Array[
                          ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Product::Data::Product::Variant::OrHash
                        ]
                    ).returns(T.attached_class)
                  end
                  def self.new(
                    # Stock or ordering availability.
                    availability:,
                    # Brand or vendor.
                    brand:,
                    # Product category.
                    category:,
                    # ISO 4217 currency code of `price`.
                    currency:,
                    # Product description.
                    description:,
                    # Product dimensions as shown on the page.
                    dimensions:,
                    # Key features and specifications.
                    features:,
                    # Product image URLs, main image first.
                    images:,
                    # Main product image URL.
                    image_url:,
                    # Product name.
                    name:,
                    # Current price.
                    price:,
                    # List price before any discount.
                    regular_price:,
                    # Product identifier such as a SKU or model number.
                    sku:,
                    # Product tags.
                    tags:,
                    # Intended audience.
                    target_audience:,
                    # Product variants, such as colors or sizes. May not include every variant the
                    # store offers.
                    variants:
                  )
                  end

                  sig do
                    override.returns(
                      {
                        availability:
                          T.nilable(
                            ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Product::Data::Product::Availability::TaggedSymbol
                          ),
                        brand: T.nilable(String),
                        category: T.nilable(String),
                        currency: T.nilable(String),
                        description: T.nilable(String),
                        dimensions: T::Array[String],
                        features: T::Array[String],
                        images: T::Array[String],
                        image_url: T.nilable(String),
                        name: String,
                        price: T.nilable(Float),
                        regular_price: T.nilable(Float),
                        sku: T.nilable(String),
                        tags: T::Array[String],
                        target_audience: T::Array[String],
                        variants:
                          T::Array[
                            ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Product::Data::Product::Variant
                          ]
                      }
                    )
                  end
                  def to_hash
                  end

                  # Stock or ordering availability.
                  module Availability
                    extend ContextDev::Internal::Type::Enum

                    TaggedSymbol =
                      T.type_alias do
                        T.all(
                          Symbol,
                          ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Product::Data::Product::Availability
                        )
                      end
                    OrSymbol = T.type_alias { T.any(Symbol, String) }

                    IN_STOCK =
                      T.let(
                        :in_stock,
                        ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Product::Data::Product::Availability::TaggedSymbol
                      )
                    OUT_OF_STOCK =
                      T.let(
                        :out_of_stock,
                        ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Product::Data::Product::Availability::TaggedSymbol
                      )
                    LIMITED_AVAILABILITY =
                      T.let(
                        :limited_availability,
                        ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Product::Data::Product::Availability::TaggedSymbol
                      )
                    PREORDER =
                      T.let(
                        :preorder,
                        ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Product::Data::Product::Availability::TaggedSymbol
                      )
                    BACKORDER =
                      T.let(
                        :backorder,
                        ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Product::Data::Product::Availability::TaggedSymbol
                      )
                    MADE_TO_ORDER =
                      T.let(
                        :made_to_order,
                        ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Product::Data::Product::Availability::TaggedSymbol
                      )
                    DISCONTINUED =
                      T.let(
                        :discontinued,
                        ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Product::Data::Product::Availability::TaggedSymbol
                      )

                    sig do
                      override.returns(
                        T::Array[
                          ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Product::Data::Product::Availability::TaggedSymbol
                        ]
                      )
                    end
                    def self.values
                    end
                  end

                  class Variant < ContextDev::Internal::Type::BaseModel
                    OrHash =
                      T.type_alias do
                        T.any(
                          ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Product::Data::Product::Variant,
                          ContextDev::Internal::AnyHash
                        )
                      end

                    # What sets this variant apart, such as color, size, material, or pattern.
                    sig { returns(T::Hash[Symbol, String]) }
                    attr_accessor :attributes

                    # Image URLs for this variant.
                    sig { returns(T::Array[String]) }
                    attr_accessor :images

                    # SKU of this variant. `null` when not stated.
                    sig { returns(T.nilable(String)) }
                    attr_accessor :sku

                    # URL of this variant, when available. Variants can share a URL.
                    sig { returns(T.nilable(String)) }
                    attr_accessor :url

                    # Stock or ordering availability of this variant.
                    sig do
                      returns(
                        T.nilable(
                          ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Product::Data::Product::Variant::Availability::TaggedSymbol
                        )
                      )
                    end
                    attr_accessor :availability

                    # Currency code of `price`, such as `USD` or `EUR`, when stated.
                    sig { returns(T.nilable(String)) }
                    attr_accessor :currency

                    # Price of this variant, when stated.
                    sig { returns(T.nilable(Float)) }
                    attr_accessor :price

                    sig do
                      params(
                        attributes: T::Hash[Symbol, String],
                        images: T::Array[String],
                        sku: T.nilable(String),
                        url: T.nilable(String),
                        availability:
                          T.nilable(
                            ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Product::Data::Product::Variant::Availability::OrSymbol
                          ),
                        currency: T.nilable(String),
                        price: T.nilable(Float)
                      ).returns(T.attached_class)
                    end
                    def self.new(
                      # What sets this variant apart, such as color, size, material, or pattern.
                      attributes:,
                      # Image URLs for this variant.
                      images:,
                      # SKU of this variant. `null` when not stated.
                      sku:,
                      # URL of this variant, when available. Variants can share a URL.
                      url:,
                      # Stock or ordering availability of this variant.
                      availability: nil,
                      # Currency code of `price`, such as `USD` or `EUR`, when stated.
                      currency: nil,
                      # Price of this variant, when stated.
                      price: nil
                    )
                    end

                    sig do
                      override.returns(
                        {
                          attributes: T::Hash[Symbol, String],
                          images: T::Array[String],
                          sku: T.nilable(String),
                          url: T.nilable(String),
                          availability:
                            T.nilable(
                              ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Product::Data::Product::Variant::Availability::TaggedSymbol
                            ),
                          currency: T.nilable(String),
                          price: T.nilable(Float)
                        }
                      )
                    end
                    def to_hash
                    end

                    # Stock or ordering availability of this variant.
                    module Availability
                      extend ContextDev::Internal::Type::Enum

                      TaggedSymbol =
                        T.type_alias do
                          T.all(
                            Symbol,
                            ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Product::Data::Product::Variant::Availability
                          )
                        end
                      OrSymbol = T.type_alias { T.any(Symbol, String) }

                      IN_STOCK =
                        T.let(
                          :in_stock,
                          ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Product::Data::Product::Variant::Availability::TaggedSymbol
                        )
                      OUT_OF_STOCK =
                        T.let(
                          :out_of_stock,
                          ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Product::Data::Product::Variant::Availability::TaggedSymbol
                        )
                      LIMITED_AVAILABILITY =
                        T.let(
                          :limited_availability,
                          ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Product::Data::Product::Variant::Availability::TaggedSymbol
                        )
                      PREORDER =
                        T.let(
                          :preorder,
                          ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Product::Data::Product::Variant::Availability::TaggedSymbol
                        )
                      BACKORDER =
                        T.let(
                          :backorder,
                          ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Product::Data::Product::Variant::Availability::TaggedSymbol
                        )
                      MADE_TO_ORDER =
                        T.let(
                          :made_to_order,
                          ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Product::Data::Product::Variant::Availability::TaggedSymbol
                        )
                      DISCONTINUED =
                        T.let(
                          :discontinued,
                          ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Product::Data::Product::Variant::Availability::TaggedSymbol
                        )

                      sig do
                        override.returns(
                          T::Array[
                            ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Product::Data::Product::Variant::Availability::TaggedSymbol
                          ]
                        )
                      end
                      def self.values
                      end
                    end
                  end
                end
              end
            end

            class Profile < ContextDev::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Profile,
                    ContextDev::Internal::AnyHash
                  )
                end

              # ID of the browser profile. Save it, then pass it as
              # `sharedParams.profile.profileId` to scrape as this user again.
              sig { returns(String) }
              attr_accessor :id

              # Browser profile used for this scrape. `null` when no profile was requested.
              sig { params(id: String).returns(T.attached_class) }
              def self.new(
                # ID of the browser profile. Save it, then pass it as
                # `sharedParams.profile.profileId` to scrape as this user again.
                id:
              )
              end

              sig { override.returns({ id: String }) }
              def to_hash
              end
            end

            class Screenshot < ContextDev::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::Screenshot,
                    ContextDev::Internal::AnyHash
                  )
                end

              sig { returns(T.nilable(String)) }
              attr_accessor :data

              # Whether you requested this output in `formats`.
              sig { returns(T::Boolean) }
              attr_accessor :requested

              # `true` when the output succeeded, `false` when it failed, `null` when it was not
              # requested.
              sig { returns(T.nilable(T::Boolean)) }
              attr_accessor :success

              # Machine-readable error code. Present only when `success` is `false`.
              sig { returns(T.nilable(String)) }
              attr_reader :error_code

              sig { params(error_code: String).void }
              attr_writer :error_code

              # Human-readable explanation of the error and how to resolve it.
              sig { returns(T.nilable(String)) }
              attr_reader :message

              sig { params(message: String).void }
              attr_writer :message

              # Screenshot as a base64 image data URL.
              sig do
                params(
                  data: T.nilable(String),
                  requested: T::Boolean,
                  success: T.nilable(T::Boolean),
                  error_code: String,
                  message: String
                ).returns(T.attached_class)
              end
              def self.new(
                data:,
                # Whether you requested this output in `formats`.
                requested:,
                # `true` when the output succeeded, `false` when it failed, `null` when it was not
                # requested.
                success:,
                # Machine-readable error code. Present only when `success` is `false`.
                error_code: nil,
                # Human-readable explanation of the error and how to resolve it.
                message: nil
              )
              end

              sig do
                override.returns(
                  {
                    data: T.nilable(String),
                    requested: T::Boolean,
                    success: T.nilable(T::Boolean),
                    error_code: String,
                    message: String
                  }
                )
              end
              def to_hash
              end
            end

            class ActionsApplied < ContextDev::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::ActionsApplied,
                    ContextDev::Internal::AnyHash
                  )
                end

              sig { returns(String) }
              attr_accessor :instruction

              # `applied` when the result was confirmed on the page, `failed` when it wasn't,
              # and `skipped` when the action never ran.
              sig do
                returns(
                  ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::ActionsApplied::Status::TaggedSymbol
                )
              end
              attr_accessor :status

              # What on the page confirmed the action worked.
              sig { returns(T.nilable(String)) }
              attr_reader :completion_evidence

              sig { params(completion_evidence: String).void }
              attr_writer :completion_evidence

              sig { returns(T.nilable(Float)) }
              attr_reader :duration_ms

              sig { params(duration_ms: Float).void }
              attr_writer :duration_ms

              sig { returns(T.nilable(String)) }
              attr_reader :error

              sig { params(error: String).void }
              attr_writer :error

              sig { returns(T.nilable(String)) }
              attr_reader :method_

              sig { params(method_: String).void }
              attr_writer :method_

              sig { returns(T.nilable(String)) }
              attr_reader :target_description

              sig { params(target_description: String).void }
              attr_writer :target_description

              sig do
                params(
                  instruction: String,
                  status:
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::ActionsApplied::Status::OrSymbol,
                  completion_evidence: String,
                  duration_ms: Float,
                  error: String,
                  method_: String,
                  target_description: String
                ).returns(T.attached_class)
              end
              def self.new(
                instruction:,
                # `applied` when the result was confirmed on the page, `failed` when it wasn't,
                # and `skipped` when the action never ran.
                status:,
                # What on the page confirmed the action worked.
                completion_evidence: nil,
                duration_ms: nil,
                error: nil,
                method_: nil,
                target_description: nil
              )
              end

              sig do
                override.returns(
                  {
                    instruction: String,
                    status:
                      ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::ActionsApplied::Status::TaggedSymbol,
                    completion_evidence: String,
                    duration_ms: Float,
                    error: String,
                    method_: String,
                    target_description: String
                  }
                )
              end
              def to_hash
              end

              # `applied` when the result was confirmed on the page, `failed` when it wasn't,
              # and `skipped` when the action never ran.
              module Status
                extend ContextDev::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::ActionsApplied::Status
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                APPLIED =
                  T.let(
                    :applied,
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::ActionsApplied::Status::TaggedSymbol
                  )
                FAILED =
                  T.let(
                    :failed,
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::ActionsApplied::Status::TaggedSymbol
                  )
                SKIPPED =
                  T.let(
                    :skipped,
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::ActionsApplied::Status::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::ActionsApplied::Status::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end
            end

            # `true` when at least one output succeeded and the request was incomplete. This
            # includes a capture returned after a failed or skipped action, even if all
            # requested formats succeeded. Absent otherwise.
            module IsPartial
              extend ContextDev::Internal::Type::Enum

              TaggedBoolean =
                T.type_alias do
                  T.all(
                    T::Boolean,
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::IsPartial
                  )
                end
              OrBoolean = T.type_alias { T::Boolean }

              TRUE =
                T.let(
                  true,
                  ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::IsPartial::TaggedBoolean
                )

              sig do
                override.returns(
                  T::Array[
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::IsPartial::TaggedBoolean
                  ]
                )
              end
              def self.values
              end
            end

            class KeyMetadata < ContextDev::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    ContextDev::Models::BatchGetResultsResponse::Data::Ok::Result::KeyMetadata,
                    ContextDev::Internal::AnyHash
                  )
                end

              # Credits charged for this request.
              sig { returns(Integer) }
              attr_accessor :credits_consumed

              # Credits your organization has left after this request.
              sig { returns(Integer) }
              attr_accessor :credits_remaining

              # True when this request ran above the normal concurrency limit at 2× the usual
              # credit cost.
              sig { returns(T.nilable(T::Boolean)) }
              attr_reader :burst

              sig { params(burst: T::Boolean).void }
              attr_writer :burst

              # Credits this request used and your remaining balance.
              sig do
                params(
                  credits_consumed: Integer,
                  credits_remaining: Integer,
                  burst: T::Boolean
                ).returns(T.attached_class)
              end
              def self.new(
                # Credits charged for this request.
                credits_consumed:,
                # Credits your organization has left after this request.
                credits_remaining:,
                # True when this request ran above the normal concurrency limit at 2× the usual
                # credit cost.
                burst: nil
              )
              end

              sig do
                override.returns(
                  {
                    credits_consumed: Integer,
                    credits_remaining: Integer,
                    burst: T::Boolean
                  }
                )
              end
              def to_hash
              end
            end
          end
        end

        class Error < ContextDev::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                ContextDev::Models::BatchGetResultsResponse::Data::Error,
                ContextDev::Internal::AnyHash
              )
            end

          # Machine-readable error code, such as `NOT_FOUND`.
          sig { returns(String) }
          attr_accessor :error_code

          # Human-readable explanation of the error.
          sig { returns(String) }
          attr_accessor :message

          # The page could not be scraped.
          sig { returns(Symbol) }
          attr_accessor :status

          # URL as submitted, or as discovered by the crawl.
          sig { returns(String) }
          attr_accessor :url

          # Credits charged for this page, including OCR.
          sig { returns(T.nilable(Integer)) }
          attr_reader :credits_used

          sig { params(credits_used: Integer).void }
          attr_writer :credits_used

          # The `itemId` you submitted with this URL.
          sig { returns(T.nilable(String)) }
          attr_reader :item_id

          sig { params(item_id: String).void }
          attr_writer :item_id

          # The `meta` you submitted with this URL.
          sig { returns(T.nilable(T::Hash[Symbol, T.anything])) }
          attr_reader :meta

          sig { params(meta: T::Hash[Symbol, T.anything]).void }
          attr_writer :meta

          # Number of PDF pages read with OCR. Omitted when OCR did not run.
          sig { returns(T.nilable(Integer)) }
          attr_reader :ocr_pages

          sig { params(ocr_pages: Integer).void }
          attr_writer :ocr_pages

          # Errors for each format. Omitted when the page couldn't be scraped at all.
          sig do
            returns(
              T.nilable(
                ContextDev::Models::BatchGetResultsResponse::Data::Error::Result
              )
            )
          end
          attr_reader :result

          sig do
            params(
              result:
                ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::OrHash
            ).void
          end
          attr_writer :result

          # When the page was fetched, in UTC. For a cache hit, when the cached copy was
          # fetched; otherwise, when this batch finished fetching the page, including
          # attempts that failed. Omitted when the batch never attempted the page, such as
          # when it ran out of time or browser capacity first.
          sig { returns(T.nilable(Time)) }
          attr_reader :scraped_at

          sig { params(scraped_at: Time).void }
          attr_writer :scraped_at

          # A page that could not be scraped.
          sig do
            params(
              error_code: String,
              message: String,
              url: String,
              credits_used: Integer,
              item_id: String,
              meta: T::Hash[Symbol, T.anything],
              ocr_pages: Integer,
              result:
                ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::OrHash,
              scraped_at: Time,
              status: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # Machine-readable error code, such as `NOT_FOUND`.
            error_code:,
            # Human-readable explanation of the error.
            message:,
            # URL as submitted, or as discovered by the crawl.
            url:,
            # Credits charged for this page, including OCR.
            credits_used: nil,
            # The `itemId` you submitted with this URL.
            item_id: nil,
            # The `meta` you submitted with this URL.
            meta: nil,
            # Number of PDF pages read with OCR. Omitted when OCR did not run.
            ocr_pages: nil,
            # Errors for each format. Omitted when the page couldn't be scraped at all.
            result: nil,
            # When the page was fetched, in UTC. For a cache hit, when the cached copy was
            # fetched; otherwise, when this batch finished fetching the page, including
            # attempts that failed. Omitted when the batch never attempted the page, such as
            # when it ran out of time or browser capacity first.
            scraped_at: nil,
            # The page could not be scraped.
            status: :error
          )
          end

          sig do
            override.returns(
              {
                error_code: String,
                message: String,
                status: Symbol,
                url: String,
                credits_used: Integer,
                item_id: String,
                meta: T::Hash[Symbol, T.anything],
                ocr_pages: Integer,
                result:
                  ContextDev::Models::BatchGetResultsResponse::Data::Error::Result,
                scraped_at: Time
              }
            )
          end
          def to_hash
          end

          class Result < ContextDev::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  ContextDev::Models::BatchGetResultsResponse::Data::Error::Result,
                  ContextDev::Internal::AnyHash
                )
              end

            # The original response body, untouched by waits, actions, and filters.
            sig do
              returns(
                ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Bytes
              )
            end
            attr_reader :bytes

            sig do
              params(
                bytes:
                  ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Bytes::OrHash
              ).void
            end
            attr_writer :bytes

            # Cache status of this response.
            sig do
              returns(
                ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::CacheMetadata
              )
            end
            attr_reader :cache_metadata

            sig do
              params(
                cache_metadata:
                  ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::CacheMetadata::OrHash
              ).void
            end
            attr_writer :cache_metadata

            # Whether the page's content changed since your last scrape with the same content
            # options. If the page appears incomplete, `changes` can fail with
            # `INCOMPLETE_CONTENT` even when Markdown succeeds. The previous baseline is
            # preserved. Retry the scrape.
            sig do
              returns(
                ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Changes
              )
            end
            attr_reader :changes

            sig do
              params(
                changes:
                  ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Changes::OrHash
              ).void
            end
            attr_writer :changes

            # Excerpts that best match your query, in page order. `[Heading]` adds context;
            # `…` marks skipped text.
            sig do
              returns(
                ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Highlights
              )
            end
            attr_reader :highlights

            sig do
              params(
                highlights:
                  ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Highlights::OrHash
              ).void
            end
            attr_writer :highlights

            # Rendered HTML of the page, after content filters.
            sig do
              returns(
                ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::HTML
              )
            end
            attr_reader :html

            sig do
              params(
                html:
                  ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::HTML::OrHash
              ).void
            end
            attr_writer :html

            # Images found on the page, after content filters. `[]` when there are none.
            sig do
              returns(
                ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Images
              )
            end
            attr_reader :images

            sig do
              params(
                images:
                  ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Images::OrHash
              ).void
            end
            attr_writer :images

            # Object matching `jsonParams.schema`.
            sig do
              returns(
                ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Json
              )
            end
            attr_reader :json

            sig do
              params(
                json:
                  ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Json::OrHash
              ).void
            end
            attr_writer :json

            # Page content as Markdown, after content filters.
            sig do
              returns(
                ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Markdown
              )
            end
            attr_reader :markdown

            sig do
              params(
                markdown:
                  ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Markdown::OrHash
              ).void
            end
            attr_writer :markdown

            # Page metadata. Fields are omitted when not found.
            sig do
              returns(
                ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Metadata
              )
            end
            attr_reader :metadata

            sig do
              params(
                metadata:
                  ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Metadata::OrHash
              ).void
            end
            attr_writer :metadata

            # Responses the page loaded from URLs matching `networkParams.urls`, in arrival
            # order. Up to 20, 2 MiB each.
            sig do
              returns(
                ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Network
              )
            end
            attr_reader :network

            sig do
              params(
                network:
                  ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Network::OrHash
              ).void
            end
            attr_writer :network

            # Fields extracted by `parseParams`. Custom rules return each field after content
            # filters, with `null` when nothing matches (`[]` for `list` rules). Prebuilt
            # parsers return the record or lists described under `parseParams.parser`.
            sig do
              returns(
                ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Parsed
              )
            end
            attr_reader :parsed

            sig do
              params(
                parsed:
                  ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Parsed::OrHash
              ).void
            end
            attr_writer :parsed

            # Product details found on the page.
            sig do
              returns(
                ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Product
              )
            end
            attr_reader :product

            sig do
              params(
                product:
                  ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Product::OrHash
              ).void
            end
            attr_writer :product

            # Browser profile used for this scrape. `null` when no profile was requested.
            sig do
              returns(
                T.nilable(
                  ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Profile
                )
              )
            end
            attr_reader :profile

            sig do
              params(
                profile:
                  T.nilable(
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Profile::OrHash
                  )
              ).void
            end
            attr_writer :profile

            # Unique ID of this request, also in `X-Request-Id`. Include it when contacting
            # support.
            sig { returns(String) }
            attr_accessor :request_id

            # Screenshot as a base64 image data URL.
            sig do
              returns(
                ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Screenshot
              )
            end
            attr_reader :screenshot

            sig do
              params(
                screenshot:
                  ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Screenshot::OrHash
              ).void
            end
            attr_writer :screenshot

            # Final URL after redirects and browser actions, or the last one reached when the
            # site blocks the request.
            sig { returns(String) }
            attr_accessor :url

            # One outcome per browser action, in order. If the browser reports a failed or
            # skipped step, synchronous POST /v1/web/scrape returns any available HTML or
            # screenshot you requested. Check `actionsApplied` before using the capture.
            # Delivering one or both captures incurs a single 2-credit base charge. Normal
            # burst pricing and exemptions apply. Failed extractions cost nothing. Other
            # requested outputs report `ACTION_FAILED` unless the page was missing or the
            # request timed out. Without a capture, the same charge applies if any step failed
            # and a `perform` step was applied or failed. On timeout, the same charge applies
            # if a `perform` step was applied or failed, or a browser request containing one
            # was still in flight. A reply without action outcomes does not count. If the
            # browser reports a page or action failure and no attempt captures the page, the
            # same charge applies when the API cancels another attempt containing a `perform`,
            # even before that step starts. Normal 404 billing still applies.
            sig do
              returns(
                T.nilable(
                  T::Array[
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::ActionsApplied
                  ]
                )
              )
            end
            attr_reader :actions_applied

            sig do
              params(
                actions_applied:
                  T::Array[
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::ActionsApplied::OrHash
                  ]
              ).void
            end
            attr_writer :actions_applied

            # `true` when at least one output succeeded and the request was incomplete. This
            # includes a capture returned after a failed or skipped action, even if all
            # requested formats succeeded. Absent otherwise.
            sig do
              returns(
                T.nilable(
                  ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::IsPartial::TaggedBoolean
                )
              )
            end
            attr_reader :is_partial

            sig do
              params(
                is_partial:
                  ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::IsPartial::OrBoolean
              ).void
            end
            attr_writer :is_partial

            # Credits this request used and your remaining balance.
            sig do
              returns(
                T.nilable(
                  ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::KeyMetadata
                )
              )
            end
            attr_reader :key_metadata

            sig do
              params(
                key_metadata:
                  ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::KeyMetadata::OrHash
              ).void
            end
            attr_writer :key_metadata

            # Errors for each format. Omitted when the page couldn't be scraped at all.
            sig do
              params(
                bytes:
                  ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Bytes::OrHash,
                cache_metadata:
                  ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::CacheMetadata::OrHash,
                changes:
                  ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Changes::OrHash,
                highlights:
                  ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Highlights::OrHash,
                html:
                  ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::HTML::OrHash,
                images:
                  ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Images::OrHash,
                json:
                  ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Json::OrHash,
                markdown:
                  ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Markdown::OrHash,
                metadata:
                  ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Metadata::OrHash,
                network:
                  ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Network::OrHash,
                parsed:
                  ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Parsed::OrHash,
                product:
                  ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Product::OrHash,
                profile:
                  T.nilable(
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Profile::OrHash
                  ),
                request_id: String,
                screenshot:
                  ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Screenshot::OrHash,
                url: String,
                actions_applied:
                  T::Array[
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::ActionsApplied::OrHash
                  ],
                is_partial:
                  ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::IsPartial::OrBoolean,
                key_metadata:
                  ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::KeyMetadata::OrHash
              ).returns(T.attached_class)
            end
            def self.new(
              # The original response body, untouched by waits, actions, and filters.
              bytes:,
              # Cache status of this response.
              cache_metadata:,
              # Whether the page's content changed since your last scrape with the same content
              # options. If the page appears incomplete, `changes` can fail with
              # `INCOMPLETE_CONTENT` even when Markdown succeeds. The previous baseline is
              # preserved. Retry the scrape.
              changes:,
              # Excerpts that best match your query, in page order. `[Heading]` adds context;
              # `…` marks skipped text.
              highlights:,
              # Rendered HTML of the page, after content filters.
              html:,
              # Images found on the page, after content filters. `[]` when there are none.
              images:,
              # Object matching `jsonParams.schema`.
              json:,
              # Page content as Markdown, after content filters.
              markdown:,
              # Page metadata. Fields are omitted when not found.
              metadata:,
              # Responses the page loaded from URLs matching `networkParams.urls`, in arrival
              # order. Up to 20, 2 MiB each.
              network:,
              # Fields extracted by `parseParams`. Custom rules return each field after content
              # filters, with `null` when nothing matches (`[]` for `list` rules). Prebuilt
              # parsers return the record or lists described under `parseParams.parser`.
              parsed:,
              # Product details found on the page.
              product:,
              # Browser profile used for this scrape. `null` when no profile was requested.
              profile:,
              # Unique ID of this request, also in `X-Request-Id`. Include it when contacting
              # support.
              request_id:,
              # Screenshot as a base64 image data URL.
              screenshot:,
              # Final URL after redirects and browser actions, or the last one reached when the
              # site blocks the request.
              url:,
              # One outcome per browser action, in order. If the browser reports a failed or
              # skipped step, synchronous POST /v1/web/scrape returns any available HTML or
              # screenshot you requested. Check `actionsApplied` before using the capture.
              # Delivering one or both captures incurs a single 2-credit base charge. Normal
              # burst pricing and exemptions apply. Failed extractions cost nothing. Other
              # requested outputs report `ACTION_FAILED` unless the page was missing or the
              # request timed out. Without a capture, the same charge applies if any step failed
              # and a `perform` step was applied or failed. On timeout, the same charge applies
              # if a `perform` step was applied or failed, or a browser request containing one
              # was still in flight. A reply without action outcomes does not count. If the
              # browser reports a page or action failure and no attempt captures the page, the
              # same charge applies when the API cancels another attempt containing a `perform`,
              # even before that step starts. Normal 404 billing still applies.
              actions_applied: nil,
              # `true` when at least one output succeeded and the request was incomplete. This
              # includes a capture returned after a failed or skipped action, even if all
              # requested formats succeeded. Absent otherwise.
              is_partial: nil,
              # Credits this request used and your remaining balance.
              key_metadata: nil
            )
            end

            sig do
              override.returns(
                {
                  bytes:
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Bytes,
                  cache_metadata:
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::CacheMetadata,
                  changes:
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Changes,
                  highlights:
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Highlights,
                  html:
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::HTML,
                  images:
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Images,
                  json:
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Json,
                  markdown:
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Markdown,
                  metadata:
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Metadata,
                  network:
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Network,
                  parsed:
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Parsed,
                  product:
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Product,
                  profile:
                    T.nilable(
                      ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Profile
                    ),
                  request_id: String,
                  screenshot:
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Screenshot,
                  url: String,
                  actions_applied:
                    T::Array[
                      ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::ActionsApplied
                    ],
                  is_partial:
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::IsPartial::TaggedBoolean,
                  key_metadata:
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::KeyMetadata
                }
              )
            end
            def to_hash
            end

            class Bytes < ContextDev::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Bytes,
                    ContextDev::Internal::AnyHash
                  )
                end

              sig do
                returns(
                  T.nilable(
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Bytes::Data
                  )
                )
              end
              attr_reader :data

              sig do
                params(
                  data:
                    T.nilable(
                      ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Bytes::Data::OrHash
                    )
                ).void
              end
              attr_writer :data

              # Whether you requested this output in `formats`.
              sig { returns(T::Boolean) }
              attr_accessor :requested

              # `true` when the output succeeded, `false` when it failed, `null` when it was not
              # requested.
              sig { returns(T.nilable(T::Boolean)) }
              attr_accessor :success

              # Machine-readable error code. Present only when `success` is `false`.
              sig { returns(T.nilable(String)) }
              attr_reader :error_code

              sig { params(error_code: String).void }
              attr_writer :error_code

              # Human-readable explanation of the error and how to resolve it.
              sig { returns(T.nilable(String)) }
              attr_reader :message

              sig { params(message: String).void }
              attr_writer :message

              # The original response body, untouched by waits, actions, and filters.
              sig do
                params(
                  data:
                    T.nilable(
                      ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Bytes::Data::OrHash
                    ),
                  requested: T::Boolean,
                  success: T.nilable(T::Boolean),
                  error_code: String,
                  message: String
                ).returns(T.attached_class)
              end
              def self.new(
                data:,
                # Whether you requested this output in `formats`.
                requested:,
                # `true` when the output succeeded, `false` when it failed, `null` when it was not
                # requested.
                success:,
                # Machine-readable error code. Present only when `success` is `false`.
                error_code: nil,
                # Human-readable explanation of the error and how to resolve it.
                message: nil
              )
              end

              sig do
                override.returns(
                  {
                    data:
                      T.nilable(
                        ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Bytes::Data
                      ),
                    requested: T::Boolean,
                    success: T.nilable(T::Boolean),
                    error_code: String,
                    message: String
                  }
                )
              end
              def to_hash
              end

              class Data < ContextDev::Internal::Type::BaseModel
                OrHash =
                  T.type_alias do
                    T.any(
                      ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Bytes::Data,
                      ContextDev::Internal::AnyHash
                    )
                  end

                # Response body as base64, after HTTP decompression. Up to 50 MiB decoded.
                sig { returns(String) }
                attr_accessor :base64

                # `Content-Type` of the response.
                sig { returns(String) }
                attr_accessor :content_type

                sig do
                  params(base64: String, content_type: String).returns(
                    T.attached_class
                  )
                end
                def self.new(
                  # Response body as base64, after HTTP decompression. Up to 50 MiB decoded.
                  base64:,
                  # `Content-Type` of the response.
                  content_type:
                )
                end

                sig do
                  override.returns({ base64: String, content_type: String })
                end
                def to_hash
                end
              end
            end

            class CacheMetadata < ContextDev::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::CacheMetadata,
                    ContextDev::Internal::AnyHash
                  )
                end

              # Age of the cached data, in milliseconds. `0` for `miss` and `zdr`.
              sig { returns(Integer) }
              attr_accessor :age_ms

              # `hit` when served from cache, `miss` when fetched fresh, `zdr` when zero data
              # retention bypassed the cache.
              sig do
                returns(
                  ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::CacheMetadata::Status::TaggedSymbol
                )
              end
              attr_accessor :status

              # Cache status of this response.
              sig do
                params(
                  age_ms: Integer,
                  status:
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::CacheMetadata::Status::OrSymbol
                ).returns(T.attached_class)
              end
              def self.new(
                # Age of the cached data, in milliseconds. `0` for `miss` and `zdr`.
                age_ms:,
                # `hit` when served from cache, `miss` when fetched fresh, `zdr` when zero data
                # retention bypassed the cache.
                status:
              )
              end

              sig do
                override.returns(
                  {
                    age_ms: Integer,
                    status:
                      ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::CacheMetadata::Status::TaggedSymbol
                  }
                )
              end
              def to_hash
              end

              # `hit` when served from cache, `miss` when fetched fresh, `zdr` when zero data
              # retention bypassed the cache.
              module Status
                extend ContextDev::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::CacheMetadata::Status
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                HIT =
                  T.let(
                    :hit,
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::CacheMetadata::Status::TaggedSymbol
                  )
                MISS =
                  T.let(
                    :miss,
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::CacheMetadata::Status::TaggedSymbol
                  )
                ZDR =
                  T.let(
                    :zdr,
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::CacheMetadata::Status::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::CacheMetadata::Status::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end
            end

            class Changes < ContextDev::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Changes,
                    ContextDev::Internal::AnyHash
                  )
                end

              # How the page compares with your last scrape of it.
              sig do
                returns(
                  T.nilable(
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Changes::Data
                  )
                )
              end
              attr_reader :data

              sig do
                params(
                  data:
                    T.nilable(
                      ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Changes::Data::OrHash
                    )
                ).void
              end
              attr_writer :data

              # Whether you requested this output in `formats`.
              sig { returns(T::Boolean) }
              attr_accessor :requested

              # `true` when the output succeeded, `false` when it failed, `null` when it was not
              # requested.
              sig { returns(T.nilable(T::Boolean)) }
              attr_accessor :success

              # Machine-readable error code. Present only when `success` is `false`.
              sig { returns(T.nilable(String)) }
              attr_reader :error_code

              sig { params(error_code: String).void }
              attr_writer :error_code

              # Human-readable explanation of the error and how to resolve it.
              sig { returns(T.nilable(String)) }
              attr_reader :message

              sig { params(message: String).void }
              attr_writer :message

              # Whether the page's content changed since your last scrape with the same content
              # options. If the page appears incomplete, `changes` can fail with
              # `INCOMPLETE_CONTENT` even when Markdown succeeds. The previous baseline is
              # preserved. Retry the scrape.
              sig do
                params(
                  data:
                    T.nilable(
                      ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Changes::Data::OrHash
                    ),
                  requested: T::Boolean,
                  success: T.nilable(T::Boolean),
                  error_code: String,
                  message: String
                ).returns(T.attached_class)
              end
              def self.new(
                # How the page compares with your last scrape of it.
                data:,
                # Whether you requested this output in `formats`.
                requested:,
                # `true` when the output succeeded, `false` when it failed, `null` when it was not
                # requested.
                success:,
                # Machine-readable error code. Present only when `success` is `false`.
                error_code: nil,
                # Human-readable explanation of the error and how to resolve it.
                message: nil
              )
              end

              sig do
                override.returns(
                  {
                    data:
                      T.nilable(
                        ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Changes::Data
                      ),
                    requested: T::Boolean,
                    success: T.nilable(T::Boolean),
                    error_code: String,
                    message: String
                  }
                )
              end
              def to_hash
              end

              class Data < ContextDev::Internal::Type::BaseModel
                OrHash =
                  T.type_alias do
                    T.any(
                      ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Changes::Data,
                      ContextDev::Internal::AnyHash
                    )
                  end

                # Each check on its own, whether or not `changesParams.compareBy` used it.
                sig do
                  returns(
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Changes::Data::Checks
                  )
                end
                attr_reader :checks

                sig do
                  params(
                    checks:
                      ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Changes::Data::Checks::OrHash
                  ).void
                end
                attr_writer :checks

                # Fingerprint of the page content. The same value means the same content.
                sig { returns(String) }
                attr_accessor :content_hash

                # Lines added (`+`) and removed (`-`) since your last scrape. Needs
                # `changesParams.diff`. `null` when nothing changed, or above 400 changed lines or
                # 200,000 characters.
                sig { returns(T.nilable(String)) }
                attr_accessor :diff

                # When you last scraped this page. `null` when `status` is `new`.
                sig { returns(T.nilable(Time)) }
                attr_accessor :previous_scrape_at

                # `new` on your first scrape of this page with these content options, `changed`
                # when it differs from your last scrape, `unchanged` otherwise.
                sig do
                  returns(
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Changes::Data::Status::TaggedSymbol
                  )
                end
                attr_accessor :status

                # How the page compares with your last scrape of it.
                sig do
                  params(
                    checks:
                      ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Changes::Data::Checks::OrHash,
                    content_hash: String,
                    diff: T.nilable(String),
                    previous_scrape_at: T.nilable(Time),
                    status:
                      ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Changes::Data::Status::OrSymbol
                  ).returns(T.attached_class)
                end
                def self.new(
                  # Each check on its own, whether or not `changesParams.compareBy` used it.
                  checks:,
                  # Fingerprint of the page content. The same value means the same content.
                  content_hash:,
                  # Lines added (`+`) and removed (`-`) since your last scrape. Needs
                  # `changesParams.diff`. `null` when nothing changed, or above 400 changed lines or
                  # 200,000 characters.
                  diff:,
                  # When you last scraped this page. `null` when `status` is `new`.
                  previous_scrape_at:,
                  # `new` on your first scrape of this page with these content options, `changed`
                  # when it differs from your last scrape, `unchanged` otherwise.
                  status:
                )
                end

                sig do
                  override.returns(
                    {
                      checks:
                        ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Changes::Data::Checks,
                      content_hash: String,
                      diff: T.nilable(String),
                      previous_scrape_at: T.nilable(Time),
                      status:
                        ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Changes::Data::Status::TaggedSymbol
                    }
                  )
                end
                def to_hash
                end

                class Checks < ContextDev::Internal::Type::BaseModel
                  OrHash =
                    T.type_alias do
                      T.any(
                        ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Changes::Data::Checks,
                        ContextDev::Internal::AnyHash
                      )
                    end

                  # Whether the page content changed since your last scrape. `null` when `status` is
                  # `new`.
                  sig do
                    returns(
                      T.nilable(
                        ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Changes::Data::Checks::Content::TaggedSymbol
                      )
                    )
                  end
                  attr_accessor :content

                  # Whether the page's `ETag` header changed since your last scrape. `null` when
                  # either scrape had none.
                  sig do
                    returns(
                      T.nilable(
                        ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Changes::Data::Checks::Etag::TaggedSymbol
                      )
                    )
                  end
                  attr_accessor :etag

                  # Each check on its own, whether or not `changesParams.compareBy` used it.
                  sig do
                    params(
                      content:
                        T.nilable(
                          ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Changes::Data::Checks::Content::OrSymbol
                        ),
                      etag:
                        T.nilable(
                          ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Changes::Data::Checks::Etag::OrSymbol
                        )
                    ).returns(T.attached_class)
                  end
                  def self.new(
                    # Whether the page content changed since your last scrape. `null` when `status` is
                    # `new`.
                    content:,
                    # Whether the page's `ETag` header changed since your last scrape. `null` when
                    # either scrape had none.
                    etag:
                  )
                  end

                  sig do
                    override.returns(
                      {
                        content:
                          T.nilable(
                            ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Changes::Data::Checks::Content::TaggedSymbol
                          ),
                        etag:
                          T.nilable(
                            ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Changes::Data::Checks::Etag::TaggedSymbol
                          )
                      }
                    )
                  end
                  def to_hash
                  end

                  # Whether the page content changed since your last scrape. `null` when `status` is
                  # `new`.
                  module Content
                    extend ContextDev::Internal::Type::Enum

                    TaggedSymbol =
                      T.type_alias do
                        T.all(
                          Symbol,
                          ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Changes::Data::Checks::Content
                        )
                      end
                    OrSymbol = T.type_alias { T.any(Symbol, String) }

                    CHANGED =
                      T.let(
                        :changed,
                        ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Changes::Data::Checks::Content::TaggedSymbol
                      )
                    UNCHANGED =
                      T.let(
                        :unchanged,
                        ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Changes::Data::Checks::Content::TaggedSymbol
                      )

                    sig do
                      override.returns(
                        T::Array[
                          ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Changes::Data::Checks::Content::TaggedSymbol
                        ]
                      )
                    end
                    def self.values
                    end
                  end

                  # Whether the page's `ETag` header changed since your last scrape. `null` when
                  # either scrape had none.
                  module Etag
                    extend ContextDev::Internal::Type::Enum

                    TaggedSymbol =
                      T.type_alias do
                        T.all(
                          Symbol,
                          ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Changes::Data::Checks::Etag
                        )
                      end
                    OrSymbol = T.type_alias { T.any(Symbol, String) }

                    CHANGED =
                      T.let(
                        :changed,
                        ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Changes::Data::Checks::Etag::TaggedSymbol
                      )
                    UNCHANGED =
                      T.let(
                        :unchanged,
                        ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Changes::Data::Checks::Etag::TaggedSymbol
                      )

                    sig do
                      override.returns(
                        T::Array[
                          ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Changes::Data::Checks::Etag::TaggedSymbol
                        ]
                      )
                    end
                    def self.values
                    end
                  end
                end

                # `new` on your first scrape of this page with these content options, `changed`
                # when it differs from your last scrape, `unchanged` otherwise.
                module Status
                  extend ContextDev::Internal::Type::Enum

                  TaggedSymbol =
                    T.type_alias do
                      T.all(
                        Symbol,
                        ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Changes::Data::Status
                      )
                    end
                  OrSymbol = T.type_alias { T.any(Symbol, String) }

                  NEW =
                    T.let(
                      :new,
                      ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Changes::Data::Status::TaggedSymbol
                    )
                  CHANGED =
                    T.let(
                      :changed,
                      ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Changes::Data::Status::TaggedSymbol
                    )
                  UNCHANGED =
                    T.let(
                      :unchanged,
                      ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Changes::Data::Status::TaggedSymbol
                    )

                  sig do
                    override.returns(
                      T::Array[
                        ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Changes::Data::Status::TaggedSymbol
                      ]
                    )
                  end
                  def self.values
                  end
                end
              end
            end

            class Highlights < ContextDev::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Highlights,
                    ContextDev::Internal::AnyHash
                  )
                end

              sig { returns(T.nilable(T::Array[String])) }
              attr_accessor :data

              # Whether you requested this output in `formats`.
              sig { returns(T::Boolean) }
              attr_accessor :requested

              # `true` when the output succeeded, `false` when it failed, `null` when it was not
              # requested.
              sig { returns(T.nilable(T::Boolean)) }
              attr_accessor :success

              # Machine-readable error code. Present only when `success` is `false`.
              sig { returns(T.nilable(String)) }
              attr_reader :error_code

              sig { params(error_code: String).void }
              attr_writer :error_code

              # Human-readable explanation of the error and how to resolve it.
              sig { returns(T.nilable(String)) }
              attr_reader :message

              sig { params(message: String).void }
              attr_writer :message

              # Excerpts that best match your query, in page order. `[Heading]` adds context;
              # `…` marks skipped text.
              sig do
                params(
                  data: T.nilable(T::Array[String]),
                  requested: T::Boolean,
                  success: T.nilable(T::Boolean),
                  error_code: String,
                  message: String
                ).returns(T.attached_class)
              end
              def self.new(
                data:,
                # Whether you requested this output in `formats`.
                requested:,
                # `true` when the output succeeded, `false` when it failed, `null` when it was not
                # requested.
                success:,
                # Machine-readable error code. Present only when `success` is `false`.
                error_code: nil,
                # Human-readable explanation of the error and how to resolve it.
                message: nil
              )
              end

              sig do
                override.returns(
                  {
                    data: T.nilable(T::Array[String]),
                    requested: T::Boolean,
                    success: T.nilable(T::Boolean),
                    error_code: String,
                    message: String
                  }
                )
              end
              def to_hash
              end
            end

            class HTML < ContextDev::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::HTML,
                    ContextDev::Internal::AnyHash
                  )
                end

              sig { returns(T.nilable(String)) }
              attr_accessor :data

              # Whether you requested this output in `formats`.
              sig { returns(T::Boolean) }
              attr_accessor :requested

              # `true` when the output succeeded, `false` when it failed, `null` when it was not
              # requested.
              sig { returns(T.nilable(T::Boolean)) }
              attr_accessor :success

              # Machine-readable error code. Present only when `success` is `false`.
              sig { returns(T.nilable(String)) }
              attr_reader :error_code

              sig { params(error_code: String).void }
              attr_writer :error_code

              # Human-readable explanation of the error and how to resolve it.
              sig { returns(T.nilable(String)) }
              attr_reader :message

              sig { params(message: String).void }
              attr_writer :message

              # Rendered HTML of the page, after content filters.
              sig do
                params(
                  data: T.nilable(String),
                  requested: T::Boolean,
                  success: T.nilable(T::Boolean),
                  error_code: String,
                  message: String
                ).returns(T.attached_class)
              end
              def self.new(
                data:,
                # Whether you requested this output in `formats`.
                requested:,
                # `true` when the output succeeded, `false` when it failed, `null` when it was not
                # requested.
                success:,
                # Machine-readable error code. Present only when `success` is `false`.
                error_code: nil,
                # Human-readable explanation of the error and how to resolve it.
                message: nil
              )
              end

              sig do
                override.returns(
                  {
                    data: T.nilable(String),
                    requested: T::Boolean,
                    success: T.nilable(T::Boolean),
                    error_code: String,
                    message: String
                  }
                )
              end
              def to_hash
              end
            end

            class Images < ContextDev::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Images,
                    ContextDev::Internal::AnyHash
                  )
                end

              sig do
                returns(
                  T.nilable(
                    T::Array[
                      ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Images::Data
                    ]
                  )
                )
              end
              attr_accessor :data

              # Whether you requested this output in `formats`.
              sig { returns(T::Boolean) }
              attr_accessor :requested

              # `true` when the output succeeded, `false` when it failed, `null` when it was not
              # requested.
              sig { returns(T.nilable(T::Boolean)) }
              attr_accessor :success

              # Machine-readable error code. Present only when `success` is `false`.
              sig { returns(T.nilable(String)) }
              attr_reader :error_code

              sig { params(error_code: String).void }
              attr_writer :error_code

              # Human-readable explanation of the error and how to resolve it.
              sig { returns(T.nilable(String)) }
              attr_reader :message

              sig { params(message: String).void }
              attr_writer :message

              # Images found on the page, after content filters. `[]` when there are none.
              sig do
                params(
                  data:
                    T.nilable(
                      T::Array[
                        ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Images::Data::OrHash
                      ]
                    ),
                  requested: T::Boolean,
                  success: T.nilable(T::Boolean),
                  error_code: String,
                  message: String
                ).returns(T.attached_class)
              end
              def self.new(
                data:,
                # Whether you requested this output in `formats`.
                requested:,
                # `true` when the output succeeded, `false` when it failed, `null` when it was not
                # requested.
                success:,
                # Machine-readable error code. Present only when `success` is `false`.
                error_code: nil,
                # Human-readable explanation of the error and how to resolve it.
                message: nil
              )
              end

              sig do
                override.returns(
                  {
                    data:
                      T.nilable(
                        T::Array[
                          ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Images::Data
                        ]
                      ),
                    requested: T::Boolean,
                    success: T.nilable(T::Boolean),
                    error_code: String,
                    message: String
                  }
                )
              end
              def to_hash
              end

              class Data < ContextDev::Internal::Type::BaseModel
                OrHash =
                  T.type_alias do
                    T.any(
                      ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Images::Data,
                      ContextDev::Internal::AnyHash
                    )
                  end

                # Alt text. `null` when the image has none.
                sig { returns(T.nilable(String)) }
                attr_accessor :alt

                # Image URL, or a data URI for inline images.
                sig { returns(String) }
                attr_accessor :url

                # What the image shows, such as a photo, logo, or icon. Requires `classification`
                # enrichment.
                sig do
                  returns(
                    T.nilable(
                      ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Images::Data::Classification::TaggedSymbol
                    )
                  )
                end
                attr_reader :classification

                sig do
                  params(
                    classification:
                      ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Images::Data::Classification::OrSymbol
                  ).void
                end
                attr_writer :classification

                # Hosted copy of the image, valid for 24 hours after capture. Requires `file`
                # enrichment; not returned with ZDR.
                sig { returns(T.nilable(String)) }
                attr_reader :file_url

                sig { params(file_url: String).void }
                attr_writer :file_url

                # Image height in pixels. Requires `dimensions` enrichment.
                sig { returns(T.nilable(Integer)) }
                attr_reader :height

                sig { params(height: Integer).void }
                attr_writer :height

                # Image width in pixels. Requires `dimensions` enrichment.
                sig { returns(T.nilable(Integer)) }
                attr_reader :width

                sig { params(width: Integer).void }
                attr_writer :width

                sig do
                  params(
                    alt: T.nilable(String),
                    url: String,
                    classification:
                      ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Images::Data::Classification::OrSymbol,
                    file_url: String,
                    height: Integer,
                    width: Integer
                  ).returns(T.attached_class)
                end
                def self.new(
                  # Alt text. `null` when the image has none.
                  alt:,
                  # Image URL, or a data URI for inline images.
                  url:,
                  # What the image shows, such as a photo, logo, or icon. Requires `classification`
                  # enrichment.
                  classification: nil,
                  # Hosted copy of the image, valid for 24 hours after capture. Requires `file`
                  # enrichment; not returned with ZDR.
                  file_url: nil,
                  # Image height in pixels. Requires `dimensions` enrichment.
                  height: nil,
                  # Image width in pixels. Requires `dimensions` enrichment.
                  width: nil
                )
                end

                sig do
                  override.returns(
                    {
                      alt: T.nilable(String),
                      url: String,
                      classification:
                        ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Images::Data::Classification::TaggedSymbol,
                      file_url: String,
                      height: Integer,
                      width: Integer
                    }
                  )
                end
                def to_hash
                end

                # What the image shows, such as a photo, logo, or icon. Requires `classification`
                # enrichment.
                module Classification
                  extend ContextDev::Internal::Type::Enum

                  TaggedSymbol =
                    T.type_alias do
                      T.all(
                        Symbol,
                        ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Images::Data::Classification
                      )
                    end
                  OrSymbol = T.type_alias { T.any(Symbol, String) }

                  PHOTOGRAPHY =
                    T.let(
                      :photography,
                      ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Images::Data::Classification::TaggedSymbol
                    )
                  ILLUSTRATION =
                    T.let(
                      :illustration,
                      ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Images::Data::Classification::TaggedSymbol
                    )
                  LOGO =
                    T.let(
                      :logo,
                      ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Images::Data::Classification::TaggedSymbol
                    )
                  WORDMARK =
                    T.let(
                      :wordmark,
                      ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Images::Data::Classification::TaggedSymbol
                    )
                  ICON =
                    T.let(
                      :icon,
                      ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Images::Data::Classification::TaggedSymbol
                    )
                  PATTERN =
                    T.let(
                      :pattern,
                      ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Images::Data::Classification::TaggedSymbol
                    )
                  GRAPHIC =
                    T.let(
                      :graphic,
                      ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Images::Data::Classification::TaggedSymbol
                    )
                  OTHER =
                    T.let(
                      :other,
                      ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Images::Data::Classification::TaggedSymbol
                    )

                  sig do
                    override.returns(
                      T::Array[
                        ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Images::Data::Classification::TaggedSymbol
                      ]
                    )
                  end
                  def self.values
                  end
                end
              end
            end

            class Json < ContextDev::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Json,
                    ContextDev::Internal::AnyHash
                  )
                end

              sig { returns(T.nilable(T::Hash[Symbol, T.anything])) }
              attr_accessor :data

              # Whether you requested this output in `formats`.
              sig { returns(T::Boolean) }
              attr_accessor :requested

              # `true` when the output succeeded, `false` when it failed, `null` when it was not
              # requested.
              sig { returns(T.nilable(T::Boolean)) }
              attr_accessor :success

              # Machine-readable error code. Present only when `success` is `false`.
              sig { returns(T.nilable(String)) }
              attr_reader :error_code

              sig { params(error_code: String).void }
              attr_writer :error_code

              # `true` when the page was too long to read in full, so some values may be
              # missing.
              sig do
                returns(
                  T.nilable(
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Json::IsTruncated::TaggedBoolean
                  )
                )
              end
              attr_reader :is_truncated

              sig do
                params(
                  is_truncated:
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Json::IsTruncated::OrBoolean
                ).void
              end
              attr_writer :is_truncated

              # Human-readable explanation of the error and how to resolve it.
              sig { returns(T.nilable(String)) }
              attr_reader :message

              sig { params(message: String).void }
              attr_writer :message

              # Object matching `jsonParams.schema`.
              sig do
                params(
                  data: T.nilable(T::Hash[Symbol, T.anything]),
                  requested: T::Boolean,
                  success: T.nilable(T::Boolean),
                  error_code: String,
                  is_truncated:
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Json::IsTruncated::OrBoolean,
                  message: String
                ).returns(T.attached_class)
              end
              def self.new(
                data:,
                # Whether you requested this output in `formats`.
                requested:,
                # `true` when the output succeeded, `false` when it failed, `null` when it was not
                # requested.
                success:,
                # Machine-readable error code. Present only when `success` is `false`.
                error_code: nil,
                # `true` when the page was too long to read in full, so some values may be
                # missing.
                is_truncated: nil,
                # Human-readable explanation of the error and how to resolve it.
                message: nil
              )
              end

              sig do
                override.returns(
                  {
                    data: T.nilable(T::Hash[Symbol, T.anything]),
                    requested: T::Boolean,
                    success: T.nilable(T::Boolean),
                    error_code: String,
                    is_truncated:
                      ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Json::IsTruncated::TaggedBoolean,
                    message: String
                  }
                )
              end
              def to_hash
              end

              # `true` when the page was too long to read in full, so some values may be
              # missing.
              module IsTruncated
                extend ContextDev::Internal::Type::Enum

                TaggedBoolean =
                  T.type_alias do
                    T.all(
                      T::Boolean,
                      ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Json::IsTruncated
                    )
                  end
                OrBoolean = T.type_alias { T::Boolean }

                TRUE =
                  T.let(
                    true,
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Json::IsTruncated::TaggedBoolean
                  )

                sig do
                  override.returns(
                    T::Array[
                      ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Json::IsTruncated::TaggedBoolean
                    ]
                  )
                end
                def self.values
                end
              end
            end

            class Markdown < ContextDev::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Markdown,
                    ContextDev::Internal::AnyHash
                  )
                end

              sig { returns(T.nilable(String)) }
              attr_accessor :data

              # Whether you requested this output in `formats`.
              sig { returns(T::Boolean) }
              attr_accessor :requested

              # `true` when the output succeeded, `false` when it failed, `null` when it was not
              # requested.
              sig { returns(T.nilable(T::Boolean)) }
              attr_accessor :success

              # Machine-readable error code. Present only when `success` is `false`.
              sig { returns(T.nilable(String)) }
              attr_reader :error_code

              sig { params(error_code: String).void }
              attr_writer :error_code

              # Human-readable explanation of the error and how to resolve it.
              sig { returns(T.nilable(String)) }
              attr_reader :message

              sig { params(message: String).void }
              attr_writer :message

              # Where the Markdown came from: `markdown-direct` (published by the site) or
              # `html-conversion` (converted from the page). Omitted for PDFs and other files.
              sig do
                returns(
                  T.nilable(
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Markdown::Source::TaggedSymbol
                  )
                )
              end
              attr_reader :source

              sig do
                params(
                  source:
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Markdown::Source::OrSymbol
                ).void
              end
              attr_writer :source

              # Page content as Markdown, after content filters.
              sig do
                params(
                  data: T.nilable(String),
                  requested: T::Boolean,
                  success: T.nilable(T::Boolean),
                  error_code: String,
                  message: String,
                  source:
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Markdown::Source::OrSymbol
                ).returns(T.attached_class)
              end
              def self.new(
                data:,
                # Whether you requested this output in `formats`.
                requested:,
                # `true` when the output succeeded, `false` when it failed, `null` when it was not
                # requested.
                success:,
                # Machine-readable error code. Present only when `success` is `false`.
                error_code: nil,
                # Human-readable explanation of the error and how to resolve it.
                message: nil,
                # Where the Markdown came from: `markdown-direct` (published by the site) or
                # `html-conversion` (converted from the page). Omitted for PDFs and other files.
                source: nil
              )
              end

              sig do
                override.returns(
                  {
                    data: T.nilable(String),
                    requested: T::Boolean,
                    success: T.nilable(T::Boolean),
                    error_code: String,
                    message: String,
                    source:
                      ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Markdown::Source::TaggedSymbol
                  }
                )
              end
              def to_hash
              end

              # Where the Markdown came from: `markdown-direct` (published by the site) or
              # `html-conversion` (converted from the page). Omitted for PDFs and other files.
              module Source
                extend ContextDev::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Markdown::Source
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                MARKDOWN_DIRECT =
                  T.let(
                    :"markdown-direct",
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Markdown::Source::TaggedSymbol
                  )
                HTML_CONVERSION =
                  T.let(
                    :"html-conversion",
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Markdown::Source::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Markdown::Source::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end
            end

            class Metadata < ContextDev::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Metadata,
                    ContextDev::Internal::AnyHash
                  )
                end

              # Other meta tags that don't have their own field.
              sig do
                returns(
                  T.nilable(
                    T::Hash[
                      Symbol,
                      ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Metadata::AdditionalMeta::Variants
                    ]
                  )
                )
              end
              attr_reader :additional_meta

              sig do
                params(
                  additional_meta:
                    T::Hash[
                      Symbol,
                      ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Metadata::AdditionalMeta::Variants
                    ]
                ).void
              end
              attr_writer :additional_meta

              # Alternate links from `link rel="alternate"` tags, as absolute URLs.
              sig do
                returns(
                  T.nilable(
                    T::Array[
                      ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Metadata::Alternate
                    ]
                  )
                )
              end
              attr_reader :alternates

              sig do
                params(
                  alternates:
                    T::Array[
                      ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Metadata::Alternate::OrHash
                    ]
                ).void
              end
              attr_writer :alternates

              # Author, when present.
              sig { returns(T.nilable(String)) }
              attr_reader :author

              sig { params(author: String).void }
              attr_writer :author

              # Absolute canonical URL, when present.
              sig { returns(T.nilable(String)) }
              attr_reader :canonical_url

              sig { params(canonical_url: String).void }
              attr_writer :canonical_url

              # Best description found on the page.
              sig { returns(T.nilable(String)) }
              attr_reader :description

              sig { params(description: String).void }
              attr_writer :description

              # Absolute favicon URL, when present.
              sig { returns(T.nilable(String)) }
              attr_reader :favicon

              sig { params(favicon: String).void }
              attr_writer :favicon

              # Headings (`h1` to `h6`) in page order, before any filtering. Up to 500.
              sig do
                returns(
                  T.nilable(
                    T::Array[
                      ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Metadata::Heading
                    ]
                  )
                )
              end
              attr_reader :headings

              sig do
                params(
                  headings:
                    T::Array[
                      ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Metadata::Heading::OrHash
                    ]
                ).void
              end
              attr_writer :headings

              # Main preview image URL.
              sig { returns(T.nilable(String)) }
              attr_reader :image

              sig { params(image: String).void }
              attr_writer :image

              # JSON-LD structured data blocks parsed from the page.
              sig { returns(T.nilable(T::Array[T::Hash[Symbol, T.anything]])) }
              attr_reader :json_ld

              sig do
                params(json_ld: T::Array[T::Hash[Symbol, T.anything]]).void
              end
              attr_writer :json_ld

              # Keywords from the page's `keywords` meta tag.
              sig { returns(T.nilable(T::Array[String])) }
              attr_reader :keywords

              sig { params(keywords: T::Array[String]).void }
              attr_writer :keywords

              # Page language, from the `html` `lang` attribute or language meta tags.
              sig { returns(T.nilable(String)) }
              attr_reader :language

              sig { params(language: String).void }
              attr_writer :language

              # When the page was last modified, when present.
              sig { returns(T.nilable(String)) }
              attr_reader :modified_time

              sig { params(modified_time: String).void }
              attr_writer :modified_time

              # Open Graph tags, with the `og:` prefix removed and keys in camelCase.
              sig do
                returns(
                  T.nilable(
                    T::Hash[
                      Symbol,
                      ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Metadata::OpenGraph::Variants
                    ]
                  )
                )
              end
              attr_reader :open_graph

              sig do
                params(
                  open_graph:
                    T::Hash[
                      Symbol,
                      ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Metadata::OpenGraph::Variants
                    ]
                ).void
              end
              attr_writer :open_graph

              # When the page was published, when present.
              sig { returns(T.nilable(String)) }
              attr_reader :published_time

              sig { params(published_time: String).void }
              attr_writer :published_time

              # `robots` meta directive, when present.
              sig { returns(T.nilable(String)) }
              attr_reader :robots

              sig { params(robots: String).void }
              attr_writer :robots

              # Name of the site or app.
              sig { returns(T.nilable(String)) }
              attr_reader :site_name

              sig { params(site_name: String).void }
              attr_writer :site_name

              # Best title found on the page.
              sig { returns(T.nilable(String)) }
              attr_reader :title

              sig { params(title: String).void }
              attr_writer :title

              # Twitter card tags, with the `twitter:` prefix removed and keys in camelCase.
              sig do
                returns(
                  T.nilable(
                    T::Hash[
                      Symbol,
                      ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Metadata::Twitter::Variants
                    ]
                  )
                )
              end
              attr_reader :twitter

              sig do
                params(
                  twitter:
                    T::Hash[
                      Symbol,
                      ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Metadata::Twitter::Variants
                    ]
                ).void
              end
              attr_writer :twitter

              # Page metadata. Fields are omitted when not found.
              sig do
                params(
                  additional_meta:
                    T::Hash[
                      Symbol,
                      ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Metadata::AdditionalMeta::Variants
                    ],
                  alternates:
                    T::Array[
                      ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Metadata::Alternate::OrHash
                    ],
                  author: String,
                  canonical_url: String,
                  description: String,
                  favicon: String,
                  headings:
                    T::Array[
                      ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Metadata::Heading::OrHash
                    ],
                  image: String,
                  json_ld: T::Array[T::Hash[Symbol, T.anything]],
                  keywords: T::Array[String],
                  language: String,
                  modified_time: String,
                  open_graph:
                    T::Hash[
                      Symbol,
                      ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Metadata::OpenGraph::Variants
                    ],
                  published_time: String,
                  robots: String,
                  site_name: String,
                  title: String,
                  twitter:
                    T::Hash[
                      Symbol,
                      ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Metadata::Twitter::Variants
                    ]
                ).returns(T.attached_class)
              end
              def self.new(
                # Other meta tags that don't have their own field.
                additional_meta: nil,
                # Alternate links from `link rel="alternate"` tags, as absolute URLs.
                alternates: nil,
                # Author, when present.
                author: nil,
                # Absolute canonical URL, when present.
                canonical_url: nil,
                # Best description found on the page.
                description: nil,
                # Absolute favicon URL, when present.
                favicon: nil,
                # Headings (`h1` to `h6`) in page order, before any filtering. Up to 500.
                headings: nil,
                # Main preview image URL.
                image: nil,
                # JSON-LD structured data blocks parsed from the page.
                json_ld: nil,
                # Keywords from the page's `keywords` meta tag.
                keywords: nil,
                # Page language, from the `html` `lang` attribute or language meta tags.
                language: nil,
                # When the page was last modified, when present.
                modified_time: nil,
                # Open Graph tags, with the `og:` prefix removed and keys in camelCase.
                open_graph: nil,
                # When the page was published, when present.
                published_time: nil,
                # `robots` meta directive, when present.
                robots: nil,
                # Name of the site or app.
                site_name: nil,
                # Best title found on the page.
                title: nil,
                # Twitter card tags, with the `twitter:` prefix removed and keys in camelCase.
                twitter: nil
              )
              end

              sig do
                override.returns(
                  {
                    additional_meta:
                      T::Hash[
                        Symbol,
                        ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Metadata::AdditionalMeta::Variants
                      ],
                    alternates:
                      T::Array[
                        ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Metadata::Alternate
                      ],
                    author: String,
                    canonical_url: String,
                    description: String,
                    favicon: String,
                    headings:
                      T::Array[
                        ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Metadata::Heading
                      ],
                    image: String,
                    json_ld: T::Array[T::Hash[Symbol, T.anything]],
                    keywords: T::Array[String],
                    language: String,
                    modified_time: String,
                    open_graph:
                      T::Hash[
                        Symbol,
                        ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Metadata::OpenGraph::Variants
                      ],
                    published_time: String,
                    robots: String,
                    site_name: String,
                    title: String,
                    twitter:
                      T::Hash[
                        Symbol,
                        ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Metadata::Twitter::Variants
                      ]
                  }
                )
              end
              def to_hash
              end

              module AdditionalMeta
                extend ContextDev::Internal::Type::Union

                Variants = T.type_alias { T.any(String, T::Array[String]) }

                sig do
                  override.returns(
                    T::Array[
                      ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Metadata::AdditionalMeta::Variants
                    ]
                  )
                end
                def self.variants
                end

                StringArray =
                  T.let(
                    ContextDev::Internal::Type::ArrayOf[String],
                    ContextDev::Internal::Type::Converter
                  )
              end

              class Alternate < ContextDev::Internal::Type::BaseModel
                OrHash =
                  T.type_alias do
                    T.any(
                      ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Metadata::Alternate,
                      ContextDev::Internal::AnyHash
                    )
                  end

                # Absolute URL of the alternate version.
                sig { returns(String) }
                attr_accessor :href

                # Language or locale of the alternate version, when present.
                sig { returns(T.nilable(String)) }
                attr_reader :hreflang

                sig { params(hreflang: String).void }
                attr_writer :hreflang

                # Title of the alternate version, when present.
                sig { returns(T.nilable(String)) }
                attr_reader :title

                sig { params(title: String).void }
                attr_writer :title

                # MIME type of the alternate version, when present.
                sig { returns(T.nilable(String)) }
                attr_reader :type

                sig { params(type: String).void }
                attr_writer :type

                sig do
                  params(
                    href: String,
                    hreflang: String,
                    title: String,
                    type: String
                  ).returns(T.attached_class)
                end
                def self.new(
                  # Absolute URL of the alternate version.
                  href:,
                  # Language or locale of the alternate version, when present.
                  hreflang: nil,
                  # Title of the alternate version, when present.
                  title: nil,
                  # MIME type of the alternate version, when present.
                  type: nil
                )
                end

                sig do
                  override.returns(
                    {
                      href: String,
                      hreflang: String,
                      title: String,
                      type: String
                    }
                  )
                end
                def to_hash
                end
              end

              class Heading < ContextDev::Internal::Type::BaseModel
                OrHash =
                  T.type_alias do
                    T.any(
                      ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Metadata::Heading,
                      ContextDev::Internal::AnyHash
                    )
                  end

                # Heading level, from 1 (`h1`) to 6 (`h6`).
                sig { returns(Integer) }
                attr_accessor :level

                # Heading text with whitespace collapsed, truncated to 1000 characters.
                sig { returns(String) }
                attr_accessor :text

                sig do
                  params(level: Integer, text: String).returns(T.attached_class)
                end
                def self.new(
                  # Heading level, from 1 (`h1`) to 6 (`h6`).
                  level:,
                  # Heading text with whitespace collapsed, truncated to 1000 characters.
                  text:
                )
                end

                sig { override.returns({ level: Integer, text: String }) }
                def to_hash
                end
              end

              module OpenGraph
                extend ContextDev::Internal::Type::Union

                Variants = T.type_alias { T.any(String, T::Array[String]) }

                sig do
                  override.returns(
                    T::Array[
                      ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Metadata::OpenGraph::Variants
                    ]
                  )
                end
                def self.variants
                end

                StringArray =
                  T.let(
                    ContextDev::Internal::Type::ArrayOf[String],
                    ContextDev::Internal::Type::Converter
                  )
              end

              module Twitter
                extend ContextDev::Internal::Type::Union

                Variants = T.type_alias { T.any(String, T::Array[String]) }

                sig do
                  override.returns(
                    T::Array[
                      ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Metadata::Twitter::Variants
                    ]
                  )
                end
                def self.variants
                end

                StringArray =
                  T.let(
                    ContextDev::Internal::Type::ArrayOf[String],
                    ContextDev::Internal::Type::Converter
                  )
              end
            end

            class Network < ContextDev::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Network,
                    ContextDev::Internal::AnyHash
                  )
                end

              sig do
                returns(
                  T.nilable(
                    T::Array[
                      ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Network::Data
                    ]
                  )
                )
              end
              attr_accessor :data

              # Whether you requested this output in `formats`.
              sig { returns(T::Boolean) }
              attr_accessor :requested

              # `true` when the output succeeded, `false` when it failed, `null` when it was not
              # requested.
              sig { returns(T.nilable(T::Boolean)) }
              attr_accessor :success

              # Machine-readable error code. Present only when `success` is `false`.
              sig { returns(T.nilable(String)) }
              attr_reader :error_code

              sig { params(error_code: String).void }
              attr_writer :error_code

              # Human-readable explanation of the error and how to resolve it.
              sig { returns(T.nilable(String)) }
              attr_reader :message

              sig { params(message: String).void }
              attr_writer :message

              # Responses the page loaded from URLs matching `networkParams.urls`, in arrival
              # order. Up to 20, 2 MiB each.
              sig do
                params(
                  data:
                    T.nilable(
                      T::Array[
                        ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Network::Data::OrHash
                      ]
                    ),
                  requested: T::Boolean,
                  success: T.nilable(T::Boolean),
                  error_code: String,
                  message: String
                ).returns(T.attached_class)
              end
              def self.new(
                data:,
                # Whether you requested this output in `formats`.
                requested:,
                # `true` when the output succeeded, `false` when it failed, `null` when it was not
                # requested.
                success:,
                # Machine-readable error code. Present only when `success` is `false`.
                error_code: nil,
                # Human-readable explanation of the error and how to resolve it.
                message: nil
              )
              end

              sig do
                override.returns(
                  {
                    data:
                      T.nilable(
                        T::Array[
                          ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Network::Data
                        ]
                      ),
                    requested: T::Boolean,
                    success: T.nilable(T::Boolean),
                    error_code: String,
                    message: String
                  }
                )
              end
              def to_hash
              end

              class Data < ContextDev::Internal::Type::BaseModel
                OrHash =
                  T.type_alias do
                    T.any(
                      ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Network::Data,
                      ContextDev::Internal::AnyHash
                    )
                  end

                # Response body after HTTP decompression, as text or base64 per `encoding`.
                sig { returns(String) }
                attr_accessor :body

                # `utf8` for text, JSON, XML, and HTML bodies; `base64` for others.
                sig do
                  returns(
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Network::Data::Encoding::TaggedSymbol
                  )
                end
                attr_accessor :encoding

                # HTTP status code.
                sig { returns(Integer) }
                attr_accessor :status

                # URL of the request.
                sig { returns(String) }
                attr_accessor :url

                # `Content-Type` of the response. Absent when the response has none.
                sig { returns(T.nilable(String)) }
                attr_reader :content_type

                sig { params(content_type: String).void }
                attr_writer :content_type

                sig do
                  params(
                    body: String,
                    encoding:
                      ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Network::Data::Encoding::OrSymbol,
                    status: Integer,
                    url: String,
                    content_type: String
                  ).returns(T.attached_class)
                end
                def self.new(
                  # Response body after HTTP decompression, as text or base64 per `encoding`.
                  body:,
                  # `utf8` for text, JSON, XML, and HTML bodies; `base64` for others.
                  encoding:,
                  # HTTP status code.
                  status:,
                  # URL of the request.
                  url:,
                  # `Content-Type` of the response. Absent when the response has none.
                  content_type: nil
                )
                end

                sig do
                  override.returns(
                    {
                      body: String,
                      encoding:
                        ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Network::Data::Encoding::TaggedSymbol,
                      status: Integer,
                      url: String,
                      content_type: String
                    }
                  )
                end
                def to_hash
                end

                # `utf8` for text, JSON, XML, and HTML bodies; `base64` for others.
                module Encoding
                  extend ContextDev::Internal::Type::Enum

                  TaggedSymbol =
                    T.type_alias do
                      T.all(
                        Symbol,
                        ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Network::Data::Encoding
                      )
                    end
                  OrSymbol = T.type_alias { T.any(Symbol, String) }

                  UTF8 =
                    T.let(
                      :utf8,
                      ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Network::Data::Encoding::TaggedSymbol
                    )
                  BASE64 =
                    T.let(
                      :base64,
                      ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Network::Data::Encoding::TaggedSymbol
                    )

                  sig do
                    override.returns(
                      T::Array[
                        ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Network::Data::Encoding::TaggedSymbol
                      ]
                    )
                  end
                  def self.values
                  end
                end
              end
            end

            class Parsed < ContextDev::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Parsed,
                    ContextDev::Internal::AnyHash
                  )
                end

              sig { returns(T.nilable(T::Hash[Symbol, T.anything])) }
              attr_accessor :data

              # Whether you requested this output in `formats`.
              sig { returns(T::Boolean) }
              attr_accessor :requested

              # `true` when the output succeeded, `false` when it failed, `null` when it was not
              # requested.
              sig { returns(T.nilable(T::Boolean)) }
              attr_accessor :success

              # Prebuilt parser that ran, or `custom` for custom rules or when `parse` was not
              # requested.
              sig do
                returns(
                  ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Parsed::Type::TaggedSymbol
                )
              end
              attr_accessor :type

              # Machine-readable error code. Present only when `success` is `false`.
              sig { returns(T.nilable(String)) }
              attr_reader :error_code

              sig { params(error_code: String).void }
              attr_writer :error_code

              # Human-readable explanation of the error and how to resolve it.
              sig { returns(T.nilable(String)) }
              attr_reader :message

              sig { params(message: String).void }
              attr_writer :message

              # Fields extracted by `parseParams`. Custom rules return each field after content
              # filters, with `null` when nothing matches (`[]` for `list` rules). Prebuilt
              # parsers return the record or lists described under `parseParams.parser`.
              sig do
                params(
                  data: T.nilable(T::Hash[Symbol, T.anything]),
                  requested: T::Boolean,
                  success: T.nilable(T::Boolean),
                  type:
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Parsed::Type::OrSymbol,
                  error_code: String,
                  message: String
                ).returns(T.attached_class)
              end
              def self.new(
                data:,
                # Whether you requested this output in `formats`.
                requested:,
                # `true` when the output succeeded, `false` when it failed, `null` when it was not
                # requested.
                success:,
                # Prebuilt parser that ran, or `custom` for custom rules or when `parse` was not
                # requested.
                type:,
                # Machine-readable error code. Present only when `success` is `false`.
                error_code: nil,
                # Human-readable explanation of the error and how to resolve it.
                message: nil
              )
              end

              sig do
                override.returns(
                  {
                    data: T.nilable(T::Hash[Symbol, T.anything]),
                    requested: T::Boolean,
                    success: T.nilable(T::Boolean),
                    type:
                      ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Parsed::Type::TaggedSymbol,
                    error_code: String,
                    message: String
                  }
                )
              end
              def to_hash
              end

              # Prebuilt parser that ran, or `custom` for custom rules or when `parse` was not
              # requested.
              module Type
                extend ContextDev::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Parsed::Type
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                CUSTOM =
                  T.let(
                    :custom,
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Parsed::Type::TaggedSymbol
                  )
                GOOGLE_MAPS =
                  T.let(
                    :"google-maps",
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Parsed::Type::TaggedSymbol
                  )
                GOOGLE_MAPS_REVIEWS =
                  T.let(
                    :"google-maps-reviews",
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Parsed::Type::TaggedSymbol
                  )
                GOOGLE_PLAY =
                  T.let(
                    :"google-play",
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Parsed::Type::TaggedSymbol
                  )
                GOOGLE_PLAY_REVIEWS =
                  T.let(
                    :"google-play-reviews",
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Parsed::Type::TaggedSymbol
                  )
                APP_STORE =
                  T.let(
                    :"app-store",
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Parsed::Type::TaggedSymbol
                  )
                APP_STORE_REVIEWS =
                  T.let(
                    :"app-store-reviews",
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Parsed::Type::TaggedSymbol
                  )
                G2_REVIEWS =
                  T.let(
                    :"g2-reviews",
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Parsed::Type::TaggedSymbol
                  )
                INSTAGRAM_PROFILE =
                  T.let(
                    :"instagram-profile",
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Parsed::Type::TaggedSymbol
                  )
                INSTAGRAM_POST =
                  T.let(
                    :"instagram-post",
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Parsed::Type::TaggedSymbol
                  )
                INSTAGRAM_FEED =
                  T.let(
                    :"instagram-feed",
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Parsed::Type::TaggedSymbol
                  )
                TIKTOK_PROFILE =
                  T.let(
                    :"tiktok-profile",
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Parsed::Type::TaggedSymbol
                  )
                TIKTOK_VIDEO =
                  T.let(
                    :"tiktok-video",
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Parsed::Type::TaggedSymbol
                  )
                TIKTOK_FEED =
                  T.let(
                    :"tiktok-feed",
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Parsed::Type::TaggedSymbol
                  )
                TIKTOK_COMMENTS =
                  T.let(
                    :"tiktok-comments",
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Parsed::Type::TaggedSymbol
                  )
                TIKTOK_FOLLOWERS =
                  T.let(
                    :"tiktok-followers",
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Parsed::Type::TaggedSymbol
                  )
                TIKTOK_FOLLOWING =
                  T.let(
                    :"tiktok-following",
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Parsed::Type::TaggedSymbol
                  )
                TIKTOK_USER_SEARCH =
                  T.let(
                    :"tiktok-user-search",
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Parsed::Type::TaggedSymbol
                  )
                REDDIT_POST =
                  T.let(
                    :"reddit-post",
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Parsed::Type::TaggedSymbol
                  )
                REDDIT_SEARCH =
                  T.let(
                    :"reddit-search",
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Parsed::Type::TaggedSymbol
                  )
                REDDIT_SUBREDDIT =
                  T.let(
                    :"reddit-subreddit",
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Parsed::Type::TaggedSymbol
                  )
                REDDIT_USER =
                  T.let(
                    :"reddit-user",
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Parsed::Type::TaggedSymbol
                  )
                YELP_SEARCH =
                  T.let(
                    :"yelp-search",
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Parsed::Type::TaggedSymbol
                  )
                YELP_REVIEWS =
                  T.let(
                    :"yelp-reviews",
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Parsed::Type::TaggedSymbol
                  )
                TRIPADVISOR_REVIEWS =
                  T.let(
                    :"tripadvisor-reviews",
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Parsed::Type::TaggedSymbol
                  )
                AMAZON_SEARCH =
                  T.let(
                    :"amazon-search",
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Parsed::Type::TaggedSymbol
                  )
                AMAZON_PRODUCT =
                  T.let(
                    :"amazon-product",
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Parsed::Type::TaggedSymbol
                  )
                AMAZON_PRICING =
                  T.let(
                    :"amazon-pricing",
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Parsed::Type::TaggedSymbol
                  )
                AMAZON_BESTSELLERS =
                  T.let(
                    :"amazon-bestsellers",
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Parsed::Type::TaggedSymbol
                  )
                AMAZON_SELLER =
                  T.let(
                    :"amazon-seller",
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Parsed::Type::TaggedSymbol
                  )
                AMAZON_REVIEWS =
                  T.let(
                    :"amazon-reviews",
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Parsed::Type::TaggedSymbol
                  )
                POSHMARK_LISTING =
                  T.let(
                    :"poshmark-listing",
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Parsed::Type::TaggedSymbol
                  )
                POSHMARK_SEARCH =
                  T.let(
                    :"poshmark-search",
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Parsed::Type::TaggedSymbol
                  )
                SHOPGOODWILL_ITEM =
                  T.let(
                    :"shopgoodwill-item",
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Parsed::Type::TaggedSymbol
                  )
                SHOPGOODWILL_SEARCH =
                  T.let(
                    :"shopgoodwill-search",
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Parsed::Type::TaggedSymbol
                  )
                GOAT_PRODUCT =
                  T.let(
                    :"goat-product",
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Parsed::Type::TaggedSymbol
                  )
                GOAT_SEARCH =
                  T.let(
                    :"goat-search",
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Parsed::Type::TaggedSymbol
                  )
                STOCKX_PRODUCT =
                  T.let(
                    :"stockx-product",
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Parsed::Type::TaggedSymbol
                  )
                STOCKX_SEARCH =
                  T.let(
                    :"stockx-search",
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Parsed::Type::TaggedSymbol
                  )
                FARFETCH_PRODUCT =
                  T.let(
                    :"farfetch-product",
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Parsed::Type::TaggedSymbol
                  )
                FARFETCH_SEARCH =
                  T.let(
                    :"farfetch-search",
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Parsed::Type::TaggedSymbol
                  )
                EBAY_LISTING =
                  T.let(
                    :"ebay-listing",
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Parsed::Type::TaggedSymbol
                  )
                EBAY_SEARCH =
                  T.let(
                    :"ebay-search",
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Parsed::Type::TaggedSymbol
                  )
                EMAILS =
                  T.let(
                    :emails,
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Parsed::Type::TaggedSymbol
                  )
                PHONE_NUMBERS =
                  T.let(
                    :"phone-numbers",
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Parsed::Type::TaggedSymbol
                  )
                LINKS =
                  T.let(
                    :links,
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Parsed::Type::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Parsed::Type::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end
            end

            class Product < ContextDev::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Product,
                    ContextDev::Internal::AnyHash
                  )
                end

              sig do
                returns(
                  T.nilable(
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Product::Data
                  )
                )
              end
              attr_reader :data

              sig do
                params(
                  data:
                    T.nilable(
                      ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Product::Data::OrHash
                    )
                ).void
              end
              attr_writer :data

              # Whether you requested this output in `formats`.
              sig { returns(T::Boolean) }
              attr_accessor :requested

              # `true` when the output succeeded, `false` when it failed, `null` when it was not
              # requested.
              sig { returns(T.nilable(T::Boolean)) }
              attr_accessor :success

              # Machine-readable error code. Present only when `success` is `false`.
              sig { returns(T.nilable(String)) }
              attr_reader :error_code

              sig { params(error_code: String).void }
              attr_writer :error_code

              # Human-readable explanation of the error and how to resolve it.
              sig { returns(T.nilable(String)) }
              attr_reader :message

              sig { params(message: String).void }
              attr_writer :message

              # Product details found on the page.
              sig do
                params(
                  data:
                    T.nilable(
                      ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Product::Data::OrHash
                    ),
                  requested: T::Boolean,
                  success: T.nilable(T::Boolean),
                  error_code: String,
                  message: String
                ).returns(T.attached_class)
              end
              def self.new(
                data:,
                # Whether you requested this output in `formats`.
                requested:,
                # `true` when the output succeeded, `false` when it failed, `null` when it was not
                # requested.
                success:,
                # Machine-readable error code. Present only when `success` is `false`.
                error_code: nil,
                # Human-readable explanation of the error and how to resolve it.
                message: nil
              )
              end

              sig do
                override.returns(
                  {
                    data:
                      T.nilable(
                        ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Product::Data
                      ),
                    requested: T::Boolean,
                    success: T.nilable(T::Boolean),
                    error_code: String,
                    message: String
                  }
                )
              end
              def to_hash
              end

              class Data < ContextDev::Internal::Type::BaseModel
                OrHash =
                  T.type_alias do
                    T.any(
                      ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Product::Data,
                      ContextDev::Internal::AnyHash
                    )
                  end

                # Whether the page is a product detail page.
                sig { returns(T::Boolean) }
                attr_accessor :is_product_page

                # The extracted product. `null` when the page is not a product detail page.
                sig do
                  returns(
                    T.nilable(
                      ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Product::Data::Product
                    )
                  )
                end
                attr_reader :product

                sig do
                  params(
                    product:
                      T.nilable(
                        ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Product::Data::Product::OrHash
                      )
                  ).void
                end
                attr_writer :product

                sig do
                  params(
                    is_product_page: T::Boolean,
                    product:
                      T.nilable(
                        ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Product::Data::Product::OrHash
                      )
                  ).returns(T.attached_class)
                end
                def self.new(
                  # Whether the page is a product detail page.
                  is_product_page:,
                  # The extracted product. `null` when the page is not a product detail page.
                  product:
                )
                end

                sig do
                  override.returns(
                    {
                      is_product_page: T::Boolean,
                      product:
                        T.nilable(
                          ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Product::Data::Product
                        )
                    }
                  )
                end
                def to_hash
                end

                class Product < ContextDev::Internal::Type::BaseModel
                  OrHash =
                    T.type_alias do
                      T.any(
                        ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Product::Data::Product,
                        ContextDev::Internal::AnyHash
                      )
                    end

                  # Stock or ordering availability.
                  sig do
                    returns(
                      T.nilable(
                        ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Product::Data::Product::Availability::TaggedSymbol
                      )
                    )
                  end
                  attr_accessor :availability

                  # Brand or vendor.
                  sig { returns(T.nilable(String)) }
                  attr_accessor :brand

                  # Product category.
                  sig { returns(T.nilable(String)) }
                  attr_accessor :category

                  # ISO 4217 currency code of `price`.
                  sig { returns(T.nilable(String)) }
                  attr_accessor :currency

                  # Product description.
                  sig { returns(T.nilable(String)) }
                  attr_accessor :description

                  # Product dimensions as shown on the page.
                  sig { returns(T::Array[String]) }
                  attr_accessor :dimensions

                  # Key features and specifications.
                  sig { returns(T::Array[String]) }
                  attr_accessor :features

                  # Product image URLs, main image first.
                  sig { returns(T::Array[String]) }
                  attr_accessor :images

                  # Main product image URL.
                  sig { returns(T.nilable(String)) }
                  attr_accessor :image_url

                  # Product name.
                  sig { returns(String) }
                  attr_accessor :name

                  # Current price.
                  sig { returns(T.nilable(Float)) }
                  attr_accessor :price

                  # List price before any discount.
                  sig { returns(T.nilable(Float)) }
                  attr_accessor :regular_price

                  # Product identifier such as a SKU or model number.
                  sig { returns(T.nilable(String)) }
                  attr_accessor :sku

                  # Product tags.
                  sig { returns(T::Array[String]) }
                  attr_accessor :tags

                  # Intended audience.
                  sig { returns(T::Array[String]) }
                  attr_accessor :target_audience

                  # Product variants, such as colors or sizes. May not include every variant the
                  # store offers.
                  sig do
                    returns(
                      T::Array[
                        ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Product::Data::Product::Variant
                      ]
                    )
                  end
                  attr_accessor :variants

                  # The extracted product. `null` when the page is not a product detail page.
                  sig do
                    params(
                      availability:
                        T.nilable(
                          ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Product::Data::Product::Availability::OrSymbol
                        ),
                      brand: T.nilable(String),
                      category: T.nilable(String),
                      currency: T.nilable(String),
                      description: T.nilable(String),
                      dimensions: T::Array[String],
                      features: T::Array[String],
                      images: T::Array[String],
                      image_url: T.nilable(String),
                      name: String,
                      price: T.nilable(Float),
                      regular_price: T.nilable(Float),
                      sku: T.nilable(String),
                      tags: T::Array[String],
                      target_audience: T::Array[String],
                      variants:
                        T::Array[
                          ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Product::Data::Product::Variant::OrHash
                        ]
                    ).returns(T.attached_class)
                  end
                  def self.new(
                    # Stock or ordering availability.
                    availability:,
                    # Brand or vendor.
                    brand:,
                    # Product category.
                    category:,
                    # ISO 4217 currency code of `price`.
                    currency:,
                    # Product description.
                    description:,
                    # Product dimensions as shown on the page.
                    dimensions:,
                    # Key features and specifications.
                    features:,
                    # Product image URLs, main image first.
                    images:,
                    # Main product image URL.
                    image_url:,
                    # Product name.
                    name:,
                    # Current price.
                    price:,
                    # List price before any discount.
                    regular_price:,
                    # Product identifier such as a SKU or model number.
                    sku:,
                    # Product tags.
                    tags:,
                    # Intended audience.
                    target_audience:,
                    # Product variants, such as colors or sizes. May not include every variant the
                    # store offers.
                    variants:
                  )
                  end

                  sig do
                    override.returns(
                      {
                        availability:
                          T.nilable(
                            ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Product::Data::Product::Availability::TaggedSymbol
                          ),
                        brand: T.nilable(String),
                        category: T.nilable(String),
                        currency: T.nilable(String),
                        description: T.nilable(String),
                        dimensions: T::Array[String],
                        features: T::Array[String],
                        images: T::Array[String],
                        image_url: T.nilable(String),
                        name: String,
                        price: T.nilable(Float),
                        regular_price: T.nilable(Float),
                        sku: T.nilable(String),
                        tags: T::Array[String],
                        target_audience: T::Array[String],
                        variants:
                          T::Array[
                            ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Product::Data::Product::Variant
                          ]
                      }
                    )
                  end
                  def to_hash
                  end

                  # Stock or ordering availability.
                  module Availability
                    extend ContextDev::Internal::Type::Enum

                    TaggedSymbol =
                      T.type_alias do
                        T.all(
                          Symbol,
                          ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Product::Data::Product::Availability
                        )
                      end
                    OrSymbol = T.type_alias { T.any(Symbol, String) }

                    IN_STOCK =
                      T.let(
                        :in_stock,
                        ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Product::Data::Product::Availability::TaggedSymbol
                      )
                    OUT_OF_STOCK =
                      T.let(
                        :out_of_stock,
                        ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Product::Data::Product::Availability::TaggedSymbol
                      )
                    LIMITED_AVAILABILITY =
                      T.let(
                        :limited_availability,
                        ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Product::Data::Product::Availability::TaggedSymbol
                      )
                    PREORDER =
                      T.let(
                        :preorder,
                        ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Product::Data::Product::Availability::TaggedSymbol
                      )
                    BACKORDER =
                      T.let(
                        :backorder,
                        ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Product::Data::Product::Availability::TaggedSymbol
                      )
                    MADE_TO_ORDER =
                      T.let(
                        :made_to_order,
                        ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Product::Data::Product::Availability::TaggedSymbol
                      )
                    DISCONTINUED =
                      T.let(
                        :discontinued,
                        ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Product::Data::Product::Availability::TaggedSymbol
                      )

                    sig do
                      override.returns(
                        T::Array[
                          ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Product::Data::Product::Availability::TaggedSymbol
                        ]
                      )
                    end
                    def self.values
                    end
                  end

                  class Variant < ContextDev::Internal::Type::BaseModel
                    OrHash =
                      T.type_alias do
                        T.any(
                          ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Product::Data::Product::Variant,
                          ContextDev::Internal::AnyHash
                        )
                      end

                    # What sets this variant apart, such as color, size, material, or pattern.
                    sig { returns(T::Hash[Symbol, String]) }
                    attr_accessor :attributes

                    # Image URLs for this variant.
                    sig { returns(T::Array[String]) }
                    attr_accessor :images

                    # SKU of this variant. `null` when not stated.
                    sig { returns(T.nilable(String)) }
                    attr_accessor :sku

                    # URL of this variant, when available. Variants can share a URL.
                    sig { returns(T.nilable(String)) }
                    attr_accessor :url

                    # Stock or ordering availability of this variant.
                    sig do
                      returns(
                        T.nilable(
                          ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Product::Data::Product::Variant::Availability::TaggedSymbol
                        )
                      )
                    end
                    attr_accessor :availability

                    # Currency code of `price`, such as `USD` or `EUR`, when stated.
                    sig { returns(T.nilable(String)) }
                    attr_accessor :currency

                    # Price of this variant, when stated.
                    sig { returns(T.nilable(Float)) }
                    attr_accessor :price

                    sig do
                      params(
                        attributes: T::Hash[Symbol, String],
                        images: T::Array[String],
                        sku: T.nilable(String),
                        url: T.nilable(String),
                        availability:
                          T.nilable(
                            ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Product::Data::Product::Variant::Availability::OrSymbol
                          ),
                        currency: T.nilable(String),
                        price: T.nilable(Float)
                      ).returns(T.attached_class)
                    end
                    def self.new(
                      # What sets this variant apart, such as color, size, material, or pattern.
                      attributes:,
                      # Image URLs for this variant.
                      images:,
                      # SKU of this variant. `null` when not stated.
                      sku:,
                      # URL of this variant, when available. Variants can share a URL.
                      url:,
                      # Stock or ordering availability of this variant.
                      availability: nil,
                      # Currency code of `price`, such as `USD` or `EUR`, when stated.
                      currency: nil,
                      # Price of this variant, when stated.
                      price: nil
                    )
                    end

                    sig do
                      override.returns(
                        {
                          attributes: T::Hash[Symbol, String],
                          images: T::Array[String],
                          sku: T.nilable(String),
                          url: T.nilable(String),
                          availability:
                            T.nilable(
                              ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Product::Data::Product::Variant::Availability::TaggedSymbol
                            ),
                          currency: T.nilable(String),
                          price: T.nilable(Float)
                        }
                      )
                    end
                    def to_hash
                    end

                    # Stock or ordering availability of this variant.
                    module Availability
                      extend ContextDev::Internal::Type::Enum

                      TaggedSymbol =
                        T.type_alias do
                          T.all(
                            Symbol,
                            ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Product::Data::Product::Variant::Availability
                          )
                        end
                      OrSymbol = T.type_alias { T.any(Symbol, String) }

                      IN_STOCK =
                        T.let(
                          :in_stock,
                          ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Product::Data::Product::Variant::Availability::TaggedSymbol
                        )
                      OUT_OF_STOCK =
                        T.let(
                          :out_of_stock,
                          ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Product::Data::Product::Variant::Availability::TaggedSymbol
                        )
                      LIMITED_AVAILABILITY =
                        T.let(
                          :limited_availability,
                          ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Product::Data::Product::Variant::Availability::TaggedSymbol
                        )
                      PREORDER =
                        T.let(
                          :preorder,
                          ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Product::Data::Product::Variant::Availability::TaggedSymbol
                        )
                      BACKORDER =
                        T.let(
                          :backorder,
                          ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Product::Data::Product::Variant::Availability::TaggedSymbol
                        )
                      MADE_TO_ORDER =
                        T.let(
                          :made_to_order,
                          ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Product::Data::Product::Variant::Availability::TaggedSymbol
                        )
                      DISCONTINUED =
                        T.let(
                          :discontinued,
                          ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Product::Data::Product::Variant::Availability::TaggedSymbol
                        )

                      sig do
                        override.returns(
                          T::Array[
                            ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Product::Data::Product::Variant::Availability::TaggedSymbol
                          ]
                        )
                      end
                      def self.values
                      end
                    end
                  end
                end
              end
            end

            class Profile < ContextDev::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Profile,
                    ContextDev::Internal::AnyHash
                  )
                end

              # ID of the browser profile. Save it, then pass it as
              # `sharedParams.profile.profileId` to scrape as this user again.
              sig { returns(String) }
              attr_accessor :id

              # Browser profile used for this scrape. `null` when no profile was requested.
              sig { params(id: String).returns(T.attached_class) }
              def self.new(
                # ID of the browser profile. Save it, then pass it as
                # `sharedParams.profile.profileId` to scrape as this user again.
                id:
              )
              end

              sig { override.returns({ id: String }) }
              def to_hash
              end
            end

            class Screenshot < ContextDev::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::Screenshot,
                    ContextDev::Internal::AnyHash
                  )
                end

              sig { returns(T.nilable(String)) }
              attr_accessor :data

              # Whether you requested this output in `formats`.
              sig { returns(T::Boolean) }
              attr_accessor :requested

              # `true` when the output succeeded, `false` when it failed, `null` when it was not
              # requested.
              sig { returns(T.nilable(T::Boolean)) }
              attr_accessor :success

              # Machine-readable error code. Present only when `success` is `false`.
              sig { returns(T.nilable(String)) }
              attr_reader :error_code

              sig { params(error_code: String).void }
              attr_writer :error_code

              # Human-readable explanation of the error and how to resolve it.
              sig { returns(T.nilable(String)) }
              attr_reader :message

              sig { params(message: String).void }
              attr_writer :message

              # Screenshot as a base64 image data URL.
              sig do
                params(
                  data: T.nilable(String),
                  requested: T::Boolean,
                  success: T.nilable(T::Boolean),
                  error_code: String,
                  message: String
                ).returns(T.attached_class)
              end
              def self.new(
                data:,
                # Whether you requested this output in `formats`.
                requested:,
                # `true` when the output succeeded, `false` when it failed, `null` when it was not
                # requested.
                success:,
                # Machine-readable error code. Present only when `success` is `false`.
                error_code: nil,
                # Human-readable explanation of the error and how to resolve it.
                message: nil
              )
              end

              sig do
                override.returns(
                  {
                    data: T.nilable(String),
                    requested: T::Boolean,
                    success: T.nilable(T::Boolean),
                    error_code: String,
                    message: String
                  }
                )
              end
              def to_hash
              end
            end

            class ActionsApplied < ContextDev::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::ActionsApplied,
                    ContextDev::Internal::AnyHash
                  )
                end

              sig { returns(String) }
              attr_accessor :instruction

              # `applied` when the result was confirmed on the page, `failed` when it wasn't,
              # and `skipped` when the action never ran.
              sig do
                returns(
                  ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::ActionsApplied::Status::TaggedSymbol
                )
              end
              attr_accessor :status

              # What on the page confirmed the action worked.
              sig { returns(T.nilable(String)) }
              attr_reader :completion_evidence

              sig { params(completion_evidence: String).void }
              attr_writer :completion_evidence

              sig { returns(T.nilable(Float)) }
              attr_reader :duration_ms

              sig { params(duration_ms: Float).void }
              attr_writer :duration_ms

              sig { returns(T.nilable(String)) }
              attr_reader :error

              sig { params(error: String).void }
              attr_writer :error

              sig { returns(T.nilable(String)) }
              attr_reader :method_

              sig { params(method_: String).void }
              attr_writer :method_

              sig { returns(T.nilable(String)) }
              attr_reader :target_description

              sig { params(target_description: String).void }
              attr_writer :target_description

              sig do
                params(
                  instruction: String,
                  status:
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::ActionsApplied::Status::OrSymbol,
                  completion_evidence: String,
                  duration_ms: Float,
                  error: String,
                  method_: String,
                  target_description: String
                ).returns(T.attached_class)
              end
              def self.new(
                instruction:,
                # `applied` when the result was confirmed on the page, `failed` when it wasn't,
                # and `skipped` when the action never ran.
                status:,
                # What on the page confirmed the action worked.
                completion_evidence: nil,
                duration_ms: nil,
                error: nil,
                method_: nil,
                target_description: nil
              )
              end

              sig do
                override.returns(
                  {
                    instruction: String,
                    status:
                      ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::ActionsApplied::Status::TaggedSymbol,
                    completion_evidence: String,
                    duration_ms: Float,
                    error: String,
                    method_: String,
                    target_description: String
                  }
                )
              end
              def to_hash
              end

              # `applied` when the result was confirmed on the page, `failed` when it wasn't,
              # and `skipped` when the action never ran.
              module Status
                extend ContextDev::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::ActionsApplied::Status
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                APPLIED =
                  T.let(
                    :applied,
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::ActionsApplied::Status::TaggedSymbol
                  )
                FAILED =
                  T.let(
                    :failed,
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::ActionsApplied::Status::TaggedSymbol
                  )
                SKIPPED =
                  T.let(
                    :skipped,
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::ActionsApplied::Status::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::ActionsApplied::Status::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end
            end

            # `true` when at least one output succeeded and the request was incomplete. This
            # includes a capture returned after a failed or skipped action, even if all
            # requested formats succeeded. Absent otherwise.
            module IsPartial
              extend ContextDev::Internal::Type::Enum

              TaggedBoolean =
                T.type_alias do
                  T.all(
                    T::Boolean,
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::IsPartial
                  )
                end
              OrBoolean = T.type_alias { T::Boolean }

              TRUE =
                T.let(
                  true,
                  ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::IsPartial::TaggedBoolean
                )

              sig do
                override.returns(
                  T::Array[
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::IsPartial::TaggedBoolean
                  ]
                )
              end
              def self.values
              end
            end

            class KeyMetadata < ContextDev::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    ContextDev::Models::BatchGetResultsResponse::Data::Error::Result::KeyMetadata,
                    ContextDev::Internal::AnyHash
                  )
                end

              # Credits charged for this request.
              sig { returns(Integer) }
              attr_accessor :credits_consumed

              # Credits your organization has left after this request.
              sig { returns(Integer) }
              attr_accessor :credits_remaining

              # True when this request ran above the normal concurrency limit at 2× the usual
              # credit cost.
              sig { returns(T.nilable(T::Boolean)) }
              attr_reader :burst

              sig { params(burst: T::Boolean).void }
              attr_writer :burst

              # Credits this request used and your remaining balance.
              sig do
                params(
                  credits_consumed: Integer,
                  credits_remaining: Integer,
                  burst: T::Boolean
                ).returns(T.attached_class)
              end
              def self.new(
                # Credits charged for this request.
                credits_consumed:,
                # Credits your organization has left after this request.
                credits_remaining:,
                # True when this request ran above the normal concurrency limit at 2× the usual
                # credit cost.
                burst: nil
              )
              end

              sig do
                override.returns(
                  {
                    credits_consumed: Integer,
                    credits_remaining: Integer,
                    burst: T::Boolean
                  }
                )
              end
              def to_hash
              end
            end
          end
        end

        sig do
          override.returns(
            T::Array[
              ContextDev::Models::BatchGetResultsResponse::Data::Variants
            ]
          )
        end
        def self.variants
        end
      end

      class KeyMetadata < ContextDev::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              ContextDev::Models::BatchGetResultsResponse::KeyMetadata,
              ContextDev::Internal::AnyHash
            )
          end

        # Credits charged for this request.
        sig { returns(Integer) }
        attr_accessor :credits_consumed

        # Credits your organization has left after this request.
        sig { returns(Integer) }
        attr_accessor :credits_remaining

        # True when this request ran above the normal concurrency limit at 2× the usual
        # credit cost.
        sig { returns(T.nilable(T::Boolean)) }
        attr_reader :burst

        sig { params(burst: T::Boolean).void }
        attr_writer :burst

        # Credits this request used and your remaining balance.
        sig do
          params(
            credits_consumed: Integer,
            credits_remaining: Integer,
            burst: T::Boolean
          ).returns(T.attached_class)
        end
        def self.new(
          # Credits charged for this request.
          credits_consumed:,
          # Credits your organization has left after this request.
          credits_remaining:,
          # True when this request ran above the normal concurrency limit at 2× the usual
          # credit cost.
          burst: nil
        )
        end

        sig do
          override.returns(
            {
              credits_consumed: Integer,
              credits_remaining: Integer,
              burst: T::Boolean
            }
          )
        end
        def to_hash
        end
      end
    end
  end
end
