# typed: strong

module ContextDev
  module Models
    class ClientSearchParams < ContextDev::Internal::Type::BaseModel
      extend ContextDev::Internal::Type::RequestParameters::Converter
      include ContextDev::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(ContextDev::ClientSearchParams, ContextDev::Internal::AnyHash)
        end

      # What to search for, in plain language. Up to 500 characters, or 5000 in `ultra`
      # mode.
      sig { returns(String) }
      attr_accessor :query

      # `next_cursor` from the previous page. Keep the same `query`, `index`, and
      # `limit`. Not available on `web`, which returns every result in one page.
      sig { returns(T.nilable(String)) }
      attr_reader :cursor

      sig { params(cursor: String).void }
      attr_writer :cursor

      # What to search: `web`, `news`, `scholar`, `people`, or `companies`, each with
      # its own filters. Defaults to `web`.
      sig do
        returns(
          T.nilable(
            T.any(
              ContextDev::ClientSearchParams::Index::Web,
              ContextDev::ClientSearchParams::Index::News,
              ContextDev::ClientSearchParams::Index::Scholar,
              ContextDev::ClientSearchParams::Index::People,
              ContextDev::ClientSearchParams::Index::Companies
            )
          )
        )
      end
      attr_reader :index

      sig do
        params(
          index:
            T.any(
              ContextDev::ClientSearchParams::Index::Web::OrHash,
              ContextDev::ClientSearchParams::Index::News::OrHash,
              ContextDev::ClientSearchParams::Index::Scholar::OrHash,
              ContextDev::ClientSearchParams::Index::People::OrHash,
              ContextDev::ClientSearchParams::Index::Companies::OrHash
            )
        ).void
      end
      attr_writer :index

      # Results per page.
      sig { returns(T.nilable(Integer)) }
      attr_reader :limit

      sig { params(limit: Integer).void }
      attr_writer :limit

      # IDs of access policies to apply. A URL must pass all of them. Access policies
      # must be enabled for your organization.
      sig { returns(T.nilable(T::Array[String])) }
      attr_reader :policies

      sig { params(policies: T::Array[String]).void }
      attr_writer :policies

      # Return only results not yet claimed by this swarm in the last 24 hours. Requires
      # authentication and is unavailable with zero data retention.
      sig { returns(T.nilable(ContextDev::ClientSearchParams::Swarm)) }
      attr_reader :swarm

      sig { params(swarm: ContextDev::ClientSearchParams::Swarm::OrHash).void }
      attr_writer :swarm

      # Labels for this request. Filter usage and logs by them in the dashboard or with
      # `GET /org/logs`.
      sig { returns(T.nilable(T::Array[String])) }
      attr_reader :tags

      sig { params(tags: T::Array[String]).void }
      attr_writer :tags

      # Time limit for the request. It fails with 408 when time runs out.
      sig { returns(T.nilable(ContextDev::ClientSearchParams::TimeoutOpts)) }
      attr_reader :timeout_opts

      sig do
        params(
          timeout_opts: ContextDev::ClientSearchParams::TimeoutOpts::OrHash
        ).void
      end
      attr_writer :timeout_opts

      # `enabled` turns on zero data retention. Returns 403 `ZDR_NOT_ENABLED` unless
      # your organization has ZDR.
      sig { returns(T.nilable(ContextDev::ClientSearchParams::Zdr::OrSymbol)) }
      attr_reader :zdr

      sig { params(zdr: ContextDev::ClientSearchParams::Zdr::OrSymbol).void }
      attr_writer :zdr

      sig do
        params(
          query: String,
          cursor: String,
          index:
            T.any(
              ContextDev::ClientSearchParams::Index::Web::OrHash,
              ContextDev::ClientSearchParams::Index::News::OrHash,
              ContextDev::ClientSearchParams::Index::Scholar::OrHash,
              ContextDev::ClientSearchParams::Index::People::OrHash,
              ContextDev::ClientSearchParams::Index::Companies::OrHash
            ),
          limit: Integer,
          policies: T::Array[String],
          swarm: ContextDev::ClientSearchParams::Swarm::OrHash,
          tags: T::Array[String],
          timeout_opts: ContextDev::ClientSearchParams::TimeoutOpts::OrHash,
          zdr: ContextDev::ClientSearchParams::Zdr::OrSymbol,
          request_options: ContextDev::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        # What to search for, in plain language. Up to 500 characters, or 5000 in `ultra`
        # mode.
        query:,
        # `next_cursor` from the previous page. Keep the same `query`, `index`, and
        # `limit`. Not available on `web`, which returns every result in one page.
        cursor: nil,
        # What to search: `web`, `news`, `scholar`, `people`, or `companies`, each with
        # its own filters. Defaults to `web`.
        index: nil,
        # Results per page.
        limit: nil,
        # IDs of access policies to apply. A URL must pass all of them. Access policies
        # must be enabled for your organization.
        policies: nil,
        # Return only results not yet claimed by this swarm in the last 24 hours. Requires
        # authentication and is unavailable with zero data retention.
        swarm: nil,
        # Labels for this request. Filter usage and logs by them in the dashboard or with
        # `GET /org/logs`.
        tags: nil,
        # Time limit for the request. It fails with 408 when time runs out.
        timeout_opts: nil,
        # `enabled` turns on zero data retention. Returns 403 `ZDR_NOT_ENABLED` unless
        # your organization has ZDR.
        zdr: nil,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            query: String,
            cursor: String,
            index:
              T.any(
                ContextDev::ClientSearchParams::Index::Web,
                ContextDev::ClientSearchParams::Index::News,
                ContextDev::ClientSearchParams::Index::Scholar,
                ContextDev::ClientSearchParams::Index::People,
                ContextDev::ClientSearchParams::Index::Companies
              ),
            limit: Integer,
            policies: T::Array[String],
            swarm: ContextDev::ClientSearchParams::Swarm,
            tags: T::Array[String],
            timeout_opts: ContextDev::ClientSearchParams::TimeoutOpts,
            zdr: ContextDev::ClientSearchParams::Zdr::OrSymbol,
            request_options: ContextDev::RequestOptions
          }
        )
      end
      def to_hash
      end

      # What to search: `web`, `news`, `scholar`, `people`, or `companies`, each with
      # its own filters. Defaults to `web`.
      module Index
        extend ContextDev::Internal::Type::Union

        Variants =
          T.type_alias do
            T.any(
              ContextDev::ClientSearchParams::Index::Web,
              ContextDev::ClientSearchParams::Index::News,
              ContextDev::ClientSearchParams::Index::Scholar,
              ContextDev::ClientSearchParams::Index::People,
              ContextDev::ClientSearchParams::Index::Companies
            )
          end

        class Web < ContextDev::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                ContextDev::ClientSearchParams::Index::Web,
                ContextDev::Internal::AnyHash
              )
            end

          # The entire internet: pages, articles, papers, and docs. 1 credit per 10 results.
          sig { returns(Symbol) }
          attr_accessor :id

          # Publish date range. Pages with no known publish date are left out.
          sig do
            returns(T.nilable(ContextDev::ClientSearchParams::Index::Web::Date))
          end
          attr_reader :date

          sig do
            params(
              date: ContextDev::ClientSearchParams::Index::Web::Date::OrHash
            ).void
          end
          attr_writer :date

          # Leave out results from these domains, such as `pinterest.com`.
          sig { returns(T.nilable(T::Array[String])) }
          attr_reader :exclude_domains

          sig { params(exclude_domains: T::Array[String]).void }
          attr_writer :exclude_domains

          # Also return the passages that best match your query. Send `{}` for the defaults.
          # Adds 1 credit per 10 results.
          sig do
            returns(
              T.nilable(ContextDev::ClientSearchParams::Index::Web::Highlights)
            )
          end
          attr_reader :highlights

          sig do
            params(
              highlights:
                ContextDev::ClientSearchParams::Index::Web::Highlights::OrHash
            ).void
          end
          attr_writer :highlights

          # Only return results from these domains, such as `arxiv.org`.
          sig { returns(T.nilable(T::Array[String])) }
          attr_reader :include_domains

          sig { params(include_domains: T::Array[String]).void }
          attr_writer :include_domains

          # Only return results in these languages, as codes such as `en` or `de`.
          sig do
            returns(
              T.nilable(
                T::Array[
                  ContextDev::ClientSearchParams::Index::Web::Language::OrSymbol
                ]
              )
            )
          end
          attr_reader :languages

          sig do
            params(
              languages:
                T::Array[
                  ContextDev::ClientSearchParams::Index::Web::Language::OrSymbol
                ]
            ).void
          end
          attr_writer :languages

          sig do
            params(
              date: ContextDev::ClientSearchParams::Index::Web::Date::OrHash,
              exclude_domains: T::Array[String],
              highlights:
                ContextDev::ClientSearchParams::Index::Web::Highlights::OrHash,
              include_domains: T::Array[String],
              languages:
                T::Array[
                  ContextDev::ClientSearchParams::Index::Web::Language::OrSymbol
                ],
              id: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # Publish date range. Pages with no known publish date are left out.
            date: nil,
            # Leave out results from these domains, such as `pinterest.com`.
            exclude_domains: nil,
            # Also return the passages that best match your query. Send `{}` for the defaults.
            # Adds 1 credit per 10 results.
            highlights: nil,
            # Only return results from these domains, such as `arxiv.org`.
            include_domains: nil,
            # Only return results in these languages, as codes such as `en` or `de`.
            languages: nil,
            # The entire internet: pages, articles, papers, and docs. 1 credit per 10 results.
            id: :web
          )
          end

          sig do
            override.returns(
              {
                id: Symbol,
                date: ContextDev::ClientSearchParams::Index::Web::Date,
                exclude_domains: T::Array[String],
                highlights:
                  ContextDev::ClientSearchParams::Index::Web::Highlights,
                include_domains: T::Array[String],
                languages:
                  T::Array[
                    ContextDev::ClientSearchParams::Index::Web::Language::OrSymbol
                  ]
              }
            )
          end
          def to_hash
          end

          class Date < ContextDev::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  ContextDev::ClientSearchParams::Index::Web::Date,
                  ContextDev::Internal::AnyHash
                )
              end

            # Earliest publish date, such as `2026-11-01`. Accepts an ISO 8601 date or
            # date-time.
            sig do
              returns(
                T.nilable(
                  ContextDev::ClientSearchParams::Index::Web::Date::From::Variants
                )
              )
            end
            attr_reader :from

            sig do
              params(
                from:
                  ContextDev::ClientSearchParams::Index::Web::Date::From::Variants
              ).void
            end
            attr_writer :from

            # Latest publish date, such as `2026-11-30`. A date alone includes that whole day
            # (UTC).
            sig do
              returns(
                T.nilable(
                  ContextDev::ClientSearchParams::Index::Web::Date::To::Variants
                )
              )
            end
            attr_reader :to

            sig do
              params(
                to:
                  ContextDev::ClientSearchParams::Index::Web::Date::To::Variants
              ).void
            end
            attr_writer :to

            # Publish date range. Pages with no known publish date are left out.
            sig do
              params(
                from:
                  ContextDev::ClientSearchParams::Index::Web::Date::From::Variants,
                to:
                  ContextDev::ClientSearchParams::Index::Web::Date::To::Variants
              ).returns(T.attached_class)
            end
            def self.new(
              # Earliest publish date, such as `2026-11-01`. Accepts an ISO 8601 date or
              # date-time.
              from: nil,
              # Latest publish date, such as `2026-11-30`. A date alone includes that whole day
              # (UTC).
              to: nil
            )
            end

            sig do
              override.returns(
                {
                  from:
                    ContextDev::ClientSearchParams::Index::Web::Date::From::Variants,
                  to:
                    ContextDev::ClientSearchParams::Index::Web::Date::To::Variants
                }
              )
            end
            def to_hash
            end

            # Earliest publish date, such as `2026-11-01`. Accepts an ISO 8601 date or
            # date-time.
            module From
              extend ContextDev::Internal::Type::Union

              Variants = T.type_alias { T.any(Date, Time) }

              sig do
                override.returns(
                  T::Array[
                    ContextDev::ClientSearchParams::Index::Web::Date::From::Variants
                  ]
                )
              end
              def self.variants
              end
            end

            # Latest publish date, such as `2026-11-30`. A date alone includes that whole day
            # (UTC).
            module To
              extend ContextDev::Internal::Type::Union

              Variants = T.type_alias { T.any(Date, Time) }

              sig do
                override.returns(
                  T::Array[
                    ContextDev::ClientSearchParams::Index::Web::Date::To::Variants
                  ]
                )
              end
              def self.variants
              end
            end
          end

          class Highlights < ContextDev::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  ContextDev::ClientSearchParams::Index::Web::Highlights,
                  ContextDev::Internal::AnyHash
                )
              end

            # Maximum combined length of the passages per result, in characters.
            sig { returns(T.nilable(Integer)) }
            attr_reader :max_characters

            sig { params(max_characters: Integer).void }
            attr_writer :max_characters

            # Also return the passages that best match your query. Send `{}` for the defaults.
            # Adds 1 credit per 10 results.
            sig { params(max_characters: Integer).returns(T.attached_class) }
            def self.new(
              # Maximum combined length of the passages per result, in characters.
              max_characters: nil
            )
            end

            sig { override.returns({ max_characters: Integer }) }
            def to_hash
            end
          end

          module Language
            extend ContextDev::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  ContextDev::ClientSearchParams::Index::Web::Language
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            AM =
              T.let(
                :am,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            AR =
              T.let(
                :ar,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            AZ =
              T.let(
                :az,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            BE =
              T.let(
                :be,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            BG =
              T.let(
                :bg,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            BN =
              T.let(
                :bn,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            CA =
              T.let(
                :ca,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            CEB =
              T.let(
                :ceb,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            CS =
              T.let(
                :cs,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            CY =
              T.let(
                :cy,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            DA =
              T.let(
                :da,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            DE =
              T.let(
                :de,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            EL =
              T.let(
                :el,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            EN =
              T.let(
                :en,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            ES =
              T.let(
                :es,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            ET =
              T.let(
                :et,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            EU =
              T.let(
                :eu,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            FA =
              T.let(
                :fa,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            FI =
              T.let(
                :fi,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            FR =
              T.let(
                :fr,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            GU =
              T.let(
                :gu,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            HA =
              T.let(
                :ha,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            HAW =
              T.let(
                :haw,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            HE =
              T.let(
                :he,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            HI =
              T.let(
                :hi,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            HR =
              T.let(
                :hr,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            HU =
              T.let(
                :hu,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            HY =
              T.let(
                :hy,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            ID =
              T.let(
                :id,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            IS =
              T.let(
                :is,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            IT =
              T.let(
                :it,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            JA =
              T.let(
                :ja,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            KA =
              T.let(
                :ka,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            KK =
              T.let(
                :kk,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            KN =
              T.let(
                :kn,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            KO =
              T.let(
                :ko,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            KU =
              T.let(
                :ku,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            KY =
              T.let(
                :ky,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            LO =
              T.let(
                :lo,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            LT =
              T.let(
                :lt,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            LV =
              T.let(
                :lv,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            MK =
              T.let(
                :mk,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            ML =
              T.let(
                :ml,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            MN =
              T.let(
                :mn,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            MR =
              T.let(
                :mr,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            MS =
              T.let(
                :ms,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            NE =
              T.let(
                :ne,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            NL =
              T.let(
                :nl,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            NO =
              T.let(
                :no,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            OR =
              T.let(
                :or,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            PA =
              T.let(
                :pa,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            PL =
              T.let(
                :pl,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            PS =
              T.let(
                :ps,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            PT =
              T.let(
                :pt,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            RO =
              T.let(
                :ro,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            RU =
              T.let(
                :ru,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            SK =
              T.let(
                :sk,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            SL =
              T.let(
                :sl,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            SO =
              T.let(
                :so,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            SQ =
              T.let(
                :sq,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            SR =
              T.let(
                :sr,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            SV =
              T.let(
                :sv,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            SW =
              T.let(
                :sw,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            TA =
              T.let(
                :ta,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            TE =
              T.let(
                :te,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            TH =
              T.let(
                :th,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            TL =
              T.let(
                :tl,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            TR =
              T.let(
                :tr,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            UK =
              T.let(
                :uk,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            UR =
              T.let(
                :ur,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            UZ =
              T.let(
                :uz,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            VI =
              T.let(
                :vi,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            YO =
              T.let(
                :yo,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )
            ZH =
              T.let(
                :zh,
                ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  ContextDev::ClientSearchParams::Index::Web::Language::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class News < ContextDev::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                ContextDev::ClientSearchParams::Index::News,
                ContextDev::Internal::AnyHash
              )
            end

          # News articles from publishers worldwide. 1 credit per 10 results.
          sig { returns(Symbol) }
          attr_accessor :id

          # Only return articles from publishers in these countries (up to 3), as ISO 3166-1
          # alpha-2 codes such as `us`.
          sig do
            returns(
              T.nilable(
                T::Array[
                  ContextDev::ClientSearchParams::Index::News::Country::OrSymbol
                ]
              )
            )
          end
          attr_reader :countries

          sig do
            params(
              countries:
                T::Array[
                  ContextDev::ClientSearchParams::Index::News::Country::OrSymbol
                ]
            ).void
          end
          attr_writer :countries

          # Publish date range.
          sig do
            returns(
              T.nilable(ContextDev::ClientSearchParams::Index::News::Date)
            )
          end
          attr_reader :date

          sig do
            params(
              date: ContextDev::ClientSearchParams::Index::News::Date::OrHash
            ).void
          end
          attr_writer :date

          # Also return the passages that best match your query. Send `{}` for the defaults.
          # Adds 1 credit per 10 results.
          sig do
            returns(
              T.nilable(ContextDev::ClientSearchParams::Index::News::Highlights)
            )
          end
          attr_reader :highlights

          sig do
            params(
              highlights:
                ContextDev::ClientSearchParams::Index::News::Highlights::OrHash
            ).void
          end
          attr_writer :highlights

          # Only return articles from these publisher domains (up to 3), such as
          # `reuters.com`.
          sig { returns(T.nilable(T::Array[String])) }
          attr_reader :include_domains

          sig { params(include_domains: T::Array[String]).void }
          attr_writer :include_domains

          # Only return articles in these languages (up to 3), as codes such as `en`.
          sig do
            returns(
              T.nilable(
                T::Array[
                  ContextDev::ClientSearchParams::Index::News::Language::OrSymbol
                ]
              )
            )
          end
          attr_reader :languages

          sig do
            params(
              languages:
                T::Array[
                  ContextDev::ClientSearchParams::Index::News::Language::OrSymbol
                ]
            ).void
          end
          attr_writer :languages

          # Only return these types of coverage (up to 3), such as `press_release`.
          sig do
            returns(
              T.nilable(
                T::Array[
                  ContextDev::ClientSearchParams::Index::News::Type::OrSymbol
                ]
              )
            )
          end
          attr_reader :types

          sig do
            params(
              types:
                T::Array[
                  ContextDev::ClientSearchParams::Index::News::Type::OrSymbol
                ]
            ).void
          end
          attr_writer :types

          # Filter by one of `includeDomains`, `countries`, `languages`, or `types`, plus an
          # optional `date`.
          sig do
            params(
              countries:
                T::Array[
                  ContextDev::ClientSearchParams::Index::News::Country::OrSymbol
                ],
              date: ContextDev::ClientSearchParams::Index::News::Date::OrHash,
              highlights:
                ContextDev::ClientSearchParams::Index::News::Highlights::OrHash,
              include_domains: T::Array[String],
              languages:
                T::Array[
                  ContextDev::ClientSearchParams::Index::News::Language::OrSymbol
                ],
              types:
                T::Array[
                  ContextDev::ClientSearchParams::Index::News::Type::OrSymbol
                ],
              id: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # Only return articles from publishers in these countries (up to 3), as ISO 3166-1
            # alpha-2 codes such as `us`.
            countries: nil,
            # Publish date range.
            date: nil,
            # Also return the passages that best match your query. Send `{}` for the defaults.
            # Adds 1 credit per 10 results.
            highlights: nil,
            # Only return articles from these publisher domains (up to 3), such as
            # `reuters.com`.
            include_domains: nil,
            # Only return articles in these languages (up to 3), as codes such as `en`.
            languages: nil,
            # Only return these types of coverage (up to 3), such as `press_release`.
            types: nil,
            # News articles from publishers worldwide. 1 credit per 10 results.
            id: :news
          )
          end

          sig do
            override.returns(
              {
                id: Symbol,
                countries:
                  T::Array[
                    ContextDev::ClientSearchParams::Index::News::Country::OrSymbol
                  ],
                date: ContextDev::ClientSearchParams::Index::News::Date,
                highlights:
                  ContextDev::ClientSearchParams::Index::News::Highlights,
                include_domains: T::Array[String],
                languages:
                  T::Array[
                    ContextDev::ClientSearchParams::Index::News::Language::OrSymbol
                  ],
                types:
                  T::Array[
                    ContextDev::ClientSearchParams::Index::News::Type::OrSymbol
                  ]
              }
            )
          end
          def to_hash
          end

          module Country
            extend ContextDev::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  ContextDev::ClientSearchParams::Index::News::Country
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            AE =
              T.let(
                :ae,
                ContextDev::ClientSearchParams::Index::News::Country::TaggedSymbol
              )
            AR =
              T.let(
                :ar,
                ContextDev::ClientSearchParams::Index::News::Country::TaggedSymbol
              )
            AU =
              T.let(
                :au,
                ContextDev::ClientSearchParams::Index::News::Country::TaggedSymbol
              )
            BG =
              T.let(
                :bg,
                ContextDev::ClientSearchParams::Index::News::Country::TaggedSymbol
              )
            BR =
              T.let(
                :br,
                ContextDev::ClientSearchParams::Index::News::Country::TaggedSymbol
              )
            CA =
              T.let(
                :ca,
                ContextDev::ClientSearchParams::Index::News::Country::TaggedSymbol
              )
            CG =
              T.let(
                :cg,
                ContextDev::ClientSearchParams::Index::News::Country::TaggedSymbol
              )
            CH =
              T.let(
                :ch,
                ContextDev::ClientSearchParams::Index::News::Country::TaggedSymbol
              )
            CL =
              T.let(
                :cl,
                ContextDev::ClientSearchParams::Index::News::Country::TaggedSymbol
              )
            CN =
              T.let(
                :cn,
                ContextDev::ClientSearchParams::Index::News::Country::TaggedSymbol
              )
            CZ =
              T.let(
                :cz,
                ContextDev::ClientSearchParams::Index::News::Country::TaggedSymbol
              )
            DE =
              T.let(
                :de,
                ContextDev::ClientSearchParams::Index::News::Country::TaggedSymbol
              )
            FI =
              T.let(
                :fi,
                ContextDev::ClientSearchParams::Index::News::Country::TaggedSymbol
              )
            FR =
              T.let(
                :fr,
                ContextDev::ClientSearchParams::Index::News::Country::TaggedSymbol
              )
            GB =
              T.let(
                :gb,
                ContextDev::ClientSearchParams::Index::News::Country::TaggedSymbol
              )
            HK =
              T.let(
                :hk,
                ContextDev::ClientSearchParams::Index::News::Country::TaggedSymbol
              )
            IE =
              T.let(
                :ie,
                ContextDev::ClientSearchParams::Index::News::Country::TaggedSymbol
              )
            IL =
              T.let(
                :il,
                ContextDev::ClientSearchParams::Index::News::Country::TaggedSymbol
              )
            IN =
              T.let(
                :in,
                ContextDev::ClientSearchParams::Index::News::Country::TaggedSymbol
              )
            IT =
              T.let(
                :it,
                ContextDev::ClientSearchParams::Index::News::Country::TaggedSymbol
              )
            JP =
              T.let(
                :jp,
                ContextDev::ClientSearchParams::Index::News::Country::TaggedSymbol
              )
            KR =
              T.let(
                :kr,
                ContextDev::ClientSearchParams::Index::News::Country::TaggedSymbol
              )
            MX =
              T.let(
                :mx,
                ContextDev::ClientSearchParams::Index::News::Country::TaggedSymbol
              )
            NG =
              T.let(
                :ng,
                ContextDev::ClientSearchParams::Index::News::Country::TaggedSymbol
              )
            NL =
              T.let(
                :nl,
                ContextDev::ClientSearchParams::Index::News::Country::TaggedSymbol
              )
            PK =
              T.let(
                :pk,
                ContextDev::ClientSearchParams::Index::News::Country::TaggedSymbol
              )
            QA =
              T.let(
                :qa,
                ContextDev::ClientSearchParams::Index::News::Country::TaggedSymbol
              )
            SA =
              T.let(
                :sa,
                ContextDev::ClientSearchParams::Index::News::Country::TaggedSymbol
              )
            SE =
              T.let(
                :se,
                ContextDev::ClientSearchParams::Index::News::Country::TaggedSymbol
              )
            SG =
              T.let(
                :sg,
                ContextDev::ClientSearchParams::Index::News::Country::TaggedSymbol
              )
            TR =
              T.let(
                :tr,
                ContextDev::ClientSearchParams::Index::News::Country::TaggedSymbol
              )
            UA =
              T.let(
                :ua,
                ContextDev::ClientSearchParams::Index::News::Country::TaggedSymbol
              )
            US =
              T.let(
                :us,
                ContextDev::ClientSearchParams::Index::News::Country::TaggedSymbol
              )
            ZA =
              T.let(
                :za,
                ContextDev::ClientSearchParams::Index::News::Country::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  ContextDev::ClientSearchParams::Index::News::Country::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          class Date < ContextDev::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  ContextDev::ClientSearchParams::Index::News::Date,
                  ContextDev::Internal::AnyHash
                )
              end

            # Earliest publish date, such as `2026-11-01`. Accepts an ISO 8601 date or
            # date-time.
            sig do
              returns(
                T.nilable(
                  ContextDev::ClientSearchParams::Index::News::Date::From::Variants
                )
              )
            end
            attr_reader :from

            sig do
              params(
                from:
                  ContextDev::ClientSearchParams::Index::News::Date::From::Variants
              ).void
            end
            attr_writer :from

            # Latest publish date, such as `2026-11-30`. A date alone includes that whole day
            # (UTC).
            sig do
              returns(
                T.nilable(
                  ContextDev::ClientSearchParams::Index::News::Date::To::Variants
                )
              )
            end
            attr_reader :to

            sig do
              params(
                to:
                  ContextDev::ClientSearchParams::Index::News::Date::To::Variants
              ).void
            end
            attr_writer :to

            # Publish date range.
            sig do
              params(
                from:
                  ContextDev::ClientSearchParams::Index::News::Date::From::Variants,
                to:
                  ContextDev::ClientSearchParams::Index::News::Date::To::Variants
              ).returns(T.attached_class)
            end
            def self.new(
              # Earliest publish date, such as `2026-11-01`. Accepts an ISO 8601 date or
              # date-time.
              from: nil,
              # Latest publish date, such as `2026-11-30`. A date alone includes that whole day
              # (UTC).
              to: nil
            )
            end

            sig do
              override.returns(
                {
                  from:
                    ContextDev::ClientSearchParams::Index::News::Date::From::Variants,
                  to:
                    ContextDev::ClientSearchParams::Index::News::Date::To::Variants
                }
              )
            end
            def to_hash
            end

            # Earliest publish date, such as `2026-11-01`. Accepts an ISO 8601 date or
            # date-time.
            module From
              extend ContextDev::Internal::Type::Union

              Variants = T.type_alias { T.any(Date, Time) }

              sig do
                override.returns(
                  T::Array[
                    ContextDev::ClientSearchParams::Index::News::Date::From::Variants
                  ]
                )
              end
              def self.variants
              end
            end

            # Latest publish date, such as `2026-11-30`. A date alone includes that whole day
            # (UTC).
            module To
              extend ContextDev::Internal::Type::Union

              Variants = T.type_alias { T.any(Date, Time) }

              sig do
                override.returns(
                  T::Array[
                    ContextDev::ClientSearchParams::Index::News::Date::To::Variants
                  ]
                )
              end
              def self.variants
              end
            end
          end

          class Highlights < ContextDev::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  ContextDev::ClientSearchParams::Index::News::Highlights,
                  ContextDev::Internal::AnyHash
                )
              end

            # Maximum combined length of the passages per result, in characters.
            sig { returns(T.nilable(Integer)) }
            attr_reader :max_characters

            sig { params(max_characters: Integer).void }
            attr_writer :max_characters

            # Also return the passages that best match your query. Send `{}` for the defaults.
            # Adds 1 credit per 10 results.
            sig { params(max_characters: Integer).returns(T.attached_class) }
            def self.new(
              # Maximum combined length of the passages per result, in characters.
              max_characters: nil
            )
            end

            sig { override.returns({ max_characters: Integer }) }
            def to_hash
            end
          end

          module Language
            extend ContextDev::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  ContextDev::ClientSearchParams::Index::News::Language
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            AM =
              T.let(
                :am,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            AR =
              T.let(
                :ar,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            AZ =
              T.let(
                :az,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            BE =
              T.let(
                :be,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            BG =
              T.let(
                :bg,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            BN =
              T.let(
                :bn,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            CA =
              T.let(
                :ca,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            CEB =
              T.let(
                :ceb,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            CS =
              T.let(
                :cs,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            CY =
              T.let(
                :cy,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            DA =
              T.let(
                :da,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            DE =
              T.let(
                :de,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            EL =
              T.let(
                :el,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            EN =
              T.let(
                :en,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            ES =
              T.let(
                :es,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            ET =
              T.let(
                :et,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            EU =
              T.let(
                :eu,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            FA =
              T.let(
                :fa,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            FI =
              T.let(
                :fi,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            FR =
              T.let(
                :fr,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            GU =
              T.let(
                :gu,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            HA =
              T.let(
                :ha,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            HAW =
              T.let(
                :haw,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            HE =
              T.let(
                :he,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            HI =
              T.let(
                :hi,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            HR =
              T.let(
                :hr,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            HU =
              T.let(
                :hu,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            HY =
              T.let(
                :hy,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            ID =
              T.let(
                :id,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            IS =
              T.let(
                :is,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            IT =
              T.let(
                :it,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            JA =
              T.let(
                :ja,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            KA =
              T.let(
                :ka,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            KK =
              T.let(
                :kk,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            KN =
              T.let(
                :kn,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            KO =
              T.let(
                :ko,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            KU =
              T.let(
                :ku,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            KY =
              T.let(
                :ky,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            LO =
              T.let(
                :lo,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            LT =
              T.let(
                :lt,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            LV =
              T.let(
                :lv,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            MK =
              T.let(
                :mk,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            ML =
              T.let(
                :ml,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            MN =
              T.let(
                :mn,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            MR =
              T.let(
                :mr,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            MS =
              T.let(
                :ms,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            NE =
              T.let(
                :ne,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            NL =
              T.let(
                :nl,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            NO =
              T.let(
                :no,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            OR =
              T.let(
                :or,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            PA =
              T.let(
                :pa,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            PL =
              T.let(
                :pl,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            PS =
              T.let(
                :ps,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            PT =
              T.let(
                :pt,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            RO =
              T.let(
                :ro,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            RU =
              T.let(
                :ru,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            SK =
              T.let(
                :sk,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            SL =
              T.let(
                :sl,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            SO =
              T.let(
                :so,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            SQ =
              T.let(
                :sq,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            SR =
              T.let(
                :sr,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            SV =
              T.let(
                :sv,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            SW =
              T.let(
                :sw,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            TA =
              T.let(
                :ta,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            TE =
              T.let(
                :te,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            TH =
              T.let(
                :th,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            TL =
              T.let(
                :tl,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            TR =
              T.let(
                :tr,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            UK =
              T.let(
                :uk,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            UR =
              T.let(
                :ur,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            UZ =
              T.let(
                :uz,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            VI =
              T.let(
                :vi,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            YO =
              T.let(
                :yo,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )
            ZH =
              T.let(
                :zh,
                ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  ContextDev::ClientSearchParams::Index::News::Language::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          module Type
            extend ContextDev::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(Symbol, ContextDev::ClientSearchParams::Index::News::Type)
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            EDITORIAL =
              T.let(
                :editorial,
                ContextDev::ClientSearchParams::Index::News::Type::TaggedSymbol
              )
            PRESS_RELEASE =
              T.let(
                :press_release,
                ContextDev::ClientSearchParams::Index::News::Type::TaggedSymbol
              )
            REGULATORY_FILING =
              T.let(
                :regulatory_filing,
                ContextDev::ClientSearchParams::Index::News::Type::TaggedSymbol
              )
            ADVISORY =
              T.let(
                :advisory,
                ContextDev::ClientSearchParams::Index::News::Type::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  ContextDev::ClientSearchParams::Index::News::Type::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class Scholar < ContextDev::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                ContextDev::ClientSearchParams::Index::Scholar,
                ContextDev::Internal::AnyHash
              )
            end

          # Research papers from arXiv, Europe PMC, bioRxiv, medRxiv, ChemRxiv and PubMed. 1
          # credit per 10 results.
          sig { returns(Symbol) }
          attr_accessor :id

          # Publication date range. Undated papers are left out.
          sig do
            returns(
              T.nilable(ContextDev::ClientSearchParams::Index::Scholar::Date)
            )
          end
          attr_reader :date

          sig do
            params(
              date: ContextDev::ClientSearchParams::Index::Scholar::Date::OrHash
            ).void
          end
          attr_writer :date

          # `relevance` puts the closest matches first. `date_desc` puts the newest first
          # and undated papers last. Both cover the top 250 matches.
          sig do
            returns(
              T.nilable(
                ContextDev::ClientSearchParams::Index::Scholar::Sort::OrSymbol
              )
            )
          end
          attr_reader :sort

          sig do
            params(
              sort:
                ContextDev::ClientSearchParams::Index::Scholar::Sort::OrSymbol
            ).void
          end
          attr_writer :sort

          sig do
            params(
              date:
                ContextDev::ClientSearchParams::Index::Scholar::Date::OrHash,
              sort:
                ContextDev::ClientSearchParams::Index::Scholar::Sort::OrSymbol,
              id: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # Publication date range. Undated papers are left out.
            date: nil,
            # `relevance` puts the closest matches first. `date_desc` puts the newest first
            # and undated papers last. Both cover the top 250 matches.
            sort: nil,
            # Research papers from arXiv, Europe PMC, bioRxiv, medRxiv, ChemRxiv and PubMed. 1
            # credit per 10 results.
            id: :scholar
          )
          end

          sig do
            override.returns(
              {
                id: Symbol,
                date: ContextDev::ClientSearchParams::Index::Scholar::Date,
                sort:
                  ContextDev::ClientSearchParams::Index::Scholar::Sort::OrSymbol
              }
            )
          end
          def to_hash
          end

          class Date < ContextDev::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  ContextDev::ClientSearchParams::Index::Scholar::Date,
                  ContextDev::Internal::AnyHash
                )
              end

            # Earliest publish date, such as `2026-11-01`. Accepts an ISO 8601 date or
            # date-time.
            sig do
              returns(
                T.nilable(
                  ContextDev::ClientSearchParams::Index::Scholar::Date::From::Variants
                )
              )
            end
            attr_reader :from

            sig do
              params(
                from:
                  ContextDev::ClientSearchParams::Index::Scholar::Date::From::Variants
              ).void
            end
            attr_writer :from

            # Latest publish date, such as `2026-11-30`. A date alone includes that whole day
            # (UTC).
            sig do
              returns(
                T.nilable(
                  ContextDev::ClientSearchParams::Index::Scholar::Date::To::Variants
                )
              )
            end
            attr_reader :to

            sig do
              params(
                to:
                  ContextDev::ClientSearchParams::Index::Scholar::Date::To::Variants
              ).void
            end
            attr_writer :to

            # Publication date range. Undated papers are left out.
            sig do
              params(
                from:
                  ContextDev::ClientSearchParams::Index::Scholar::Date::From::Variants,
                to:
                  ContextDev::ClientSearchParams::Index::Scholar::Date::To::Variants
              ).returns(T.attached_class)
            end
            def self.new(
              # Earliest publish date, such as `2026-11-01`. Accepts an ISO 8601 date or
              # date-time.
              from: nil,
              # Latest publish date, such as `2026-11-30`. A date alone includes that whole day
              # (UTC).
              to: nil
            )
            end

            sig do
              override.returns(
                {
                  from:
                    ContextDev::ClientSearchParams::Index::Scholar::Date::From::Variants,
                  to:
                    ContextDev::ClientSearchParams::Index::Scholar::Date::To::Variants
                }
              )
            end
            def to_hash
            end

            # Earliest publish date, such as `2026-11-01`. Accepts an ISO 8601 date or
            # date-time.
            module From
              extend ContextDev::Internal::Type::Union

              Variants = T.type_alias { T.any(Date, Time) }

              sig do
                override.returns(
                  T::Array[
                    ContextDev::ClientSearchParams::Index::Scholar::Date::From::Variants
                  ]
                )
              end
              def self.variants
              end
            end

            # Latest publish date, such as `2026-11-30`. A date alone includes that whole day
            # (UTC).
            module To
              extend ContextDev::Internal::Type::Union

              Variants = T.type_alias { T.any(Date, Time) }

              sig do
                override.returns(
                  T::Array[
                    ContextDev::ClientSearchParams::Index::Scholar::Date::To::Variants
                  ]
                )
              end
              def self.variants
              end
            end
          end

          # `relevance` puts the closest matches first. `date_desc` puts the newest first
          # and undated papers last. Both cover the top 250 matches.
          module Sort
            extend ContextDev::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  ContextDev::ClientSearchParams::Index::Scholar::Sort
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            RELEVANCE =
              T.let(
                :relevance,
                ContextDev::ClientSearchParams::Index::Scholar::Sort::TaggedSymbol
              )
            DATE_DESC =
              T.let(
                :date_desc,
                ContextDev::ClientSearchParams::Index::Scholar::Sort::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  ContextDev::ClientSearchParams::Index::Scholar::Sort::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class People < ContextDev::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                ContextDev::ClientSearchParams::Index::People,
                ContextDev::Internal::AnyHash
              )
            end

          # 1 billion professional profiles. 10 credits per 10 results, or 50 in `ultra`
          # mode.
          sig { returns(Symbol) }
          attr_accessor :id

          # `fast` matches role, location, and background in seconds. `ultra` checks every
          # person against each part of your query and adds a `match` score; it can take up
          # to 30 seconds.
          sig do
            returns(
              T.nilable(
                ContextDev::ClientSearchParams::Index::People::Mode::OrSymbol
              )
            )
          end
          attr_reader :mode

          sig do
            params(
              mode:
                ContextDev::ClientSearchParams::Index::People::Mode::OrSymbol
            ).void
          end
          attr_writer :mode

          sig do
            params(
              mode:
                ContextDev::ClientSearchParams::Index::People::Mode::OrSymbol,
              id: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # `fast` matches role, location, and background in seconds. `ultra` checks every
            # person against each part of your query and adds a `match` score; it can take up
            # to 30 seconds.
            mode: nil,
            # 1 billion professional profiles. 10 credits per 10 results, or 50 in `ultra`
            # mode.
            id: :people
          )
          end

          sig do
            override.returns(
              {
                id: Symbol,
                mode:
                  ContextDev::ClientSearchParams::Index::People::Mode::OrSymbol
              }
            )
          end
          def to_hash
          end

          # `fast` matches role, location, and background in seconds. `ultra` checks every
          # person against each part of your query and adds a `match` score; it can take up
          # to 30 seconds.
          module Mode
            extend ContextDev::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  ContextDev::ClientSearchParams::Index::People::Mode
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            FAST =
              T.let(
                :fast,
                ContextDev::ClientSearchParams::Index::People::Mode::TaggedSymbol
              )
            ULTRA =
              T.let(
                :ultra,
                ContextDev::ClientSearchParams::Index::People::Mode::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  ContextDev::ClientSearchParams::Index::People::Mode::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class Companies < ContextDev::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                ContextDev::ClientSearchParams::Index::Companies,
                ContextDev::Internal::AnyHash
              )
            end

          # 100 million company profiles. 2 credits per 10 results, or 10 in `ultra` mode.
          sig { returns(Symbol) }
          attr_accessor :id

          # `fast` returns in about 2 seconds. `ultra` checks every company against each
          # part of your query; it can take up to 20 seconds.
          sig do
            returns(
              T.nilable(
                ContextDev::ClientSearchParams::Index::Companies::Mode::OrSymbol
              )
            )
          end
          attr_reader :mode

          sig do
            params(
              mode:
                ContextDev::ClientSearchParams::Index::Companies::Mode::OrSymbol
            ).void
          end
          attr_writer :mode

          sig do
            params(
              mode:
                ContextDev::ClientSearchParams::Index::Companies::Mode::OrSymbol,
              id: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # `fast` returns in about 2 seconds. `ultra` checks every company against each
            # part of your query; it can take up to 20 seconds.
            mode: nil,
            # 100 million company profiles. 2 credits per 10 results, or 10 in `ultra` mode.
            id: :companies
          )
          end

          sig do
            override.returns(
              {
                id: Symbol,
                mode:
                  ContextDev::ClientSearchParams::Index::Companies::Mode::OrSymbol
              }
            )
          end
          def to_hash
          end

          # `fast` returns in about 2 seconds. `ultra` checks every company against each
          # part of your query; it can take up to 20 seconds.
          module Mode
            extend ContextDev::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  ContextDev::ClientSearchParams::Index::Companies::Mode
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            FAST =
              T.let(
                :fast,
                ContextDev::ClientSearchParams::Index::Companies::Mode::TaggedSymbol
              )
            ULTRA =
              T.let(
                :ultra,
                ContextDev::ClientSearchParams::Index::Companies::Mode::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  ContextDev::ClientSearchParams::Index::Companies::Mode::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        sig do
          override.returns(
            T::Array[ContextDev::ClientSearchParams::Index::Variants]
          )
        end
        def self.variants
        end
      end

      class Swarm < ContextDev::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              ContextDev::ClientSearchParams::Swarm,
              ContextDev::Internal::AnyHash
            )
          end

        # Share this ID across agents in the same organization. Use a new ID for each
        # research run.
        sig { returns(String) }
        attr_accessor :id

        # Return only results not yet claimed by this swarm in the last 24 hours. Requires
        # authentication and is unavailable with zero data retention.
        sig { params(id: String).returns(T.attached_class) }
        def self.new(
          # Share this ID across agents in the same organization. Use a new ID for each
          # research run.
          id:
        )
        end

        sig { override.returns({ id: String }) }
        def to_hash
        end
      end

      class TimeoutOpts < ContextDev::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              ContextDev::ClientSearchParams::TimeoutOpts,
              ContextDev::Internal::AnyHash
            )
          end

        # Time limit in milliseconds.
        sig { returns(Integer) }
        attr_accessor :milliseconds

        # Only `fail` is supported: the request returns 408 at the deadline.
        sig do
          returns(
            T.nilable(
              ContextDev::ClientSearchParams::TimeoutOpts::Behavior::OrSymbol
            )
          )
        end
        attr_reader :behavior

        sig do
          params(
            behavior:
              ContextDev::ClientSearchParams::TimeoutOpts::Behavior::OrSymbol
          ).void
        end
        attr_writer :behavior

        # Time limit for the request. It fails with 408 when time runs out.
        sig do
          params(
            milliseconds: Integer,
            behavior:
              ContextDev::ClientSearchParams::TimeoutOpts::Behavior::OrSymbol
          ).returns(T.attached_class)
        end
        def self.new(
          # Time limit in milliseconds.
          milliseconds:,
          # Only `fail` is supported: the request returns 408 at the deadline.
          behavior: nil
        )
        end

        sig do
          override.returns(
            {
              milliseconds: Integer,
              behavior:
                ContextDev::ClientSearchParams::TimeoutOpts::Behavior::OrSymbol
            }
          )
        end
        def to_hash
        end

        # Only `fail` is supported: the request returns 408 at the deadline.
        module Behavior
          extend ContextDev::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                ContextDev::ClientSearchParams::TimeoutOpts::Behavior
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          FAIL =
            T.let(
              :fail,
              ContextDev::ClientSearchParams::TimeoutOpts::Behavior::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                ContextDev::ClientSearchParams::TimeoutOpts::Behavior::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end
      end

      # `enabled` turns on zero data retention. Returns 403 `ZDR_NOT_ENABLED` unless
      # your organization has ZDR.
      module Zdr
        extend ContextDev::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias { T.all(Symbol, ContextDev::ClientSearchParams::Zdr) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        ENABLED =
          T.let(:enabled, ContextDev::ClientSearchParams::Zdr::TaggedSymbol)
        DISABLED =
          T.let(:disabled, ContextDev::ClientSearchParams::Zdr::TaggedSymbol)

        sig do
          override.returns(
            T::Array[ContextDev::ClientSearchParams::Zdr::TaggedSymbol]
          )
        end
        def self.values
        end
      end
    end
  end
end
