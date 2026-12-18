# typed: strong

module ContextDev
  module Models
    class NewsSearchParams < ContextDev::Internal::Type::BaseModel
      extend ContextDev::Internal::Type::RequestParameters::Converter
      include ContextDev::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(ContextDev::NewsSearchParams, ContextDev::Internal::AnyHash)
        end

      # Search for news about one company, or search all news in plain language.
      sig do
        returns(
          T.any(
            ContextDev::NewsSearchParams::SearchBy::NaturalLanguage,
            ContextDev::NewsSearchParams::SearchBy::Entity
          )
        )
      end
      attr_accessor :search_by

      # Cursor from the previous page's `next_cursor`. Omit for the first page.
      sig { returns(T.nilable(String)) }
      attr_accessor :cursor

      # Narrow results by one of `sourceDomain`, `sourceCountry`, `articleLanguage`, or
      # `articleType`, plus an optional `date`.
      sig { returns(T.nilable(ContextDev::NewsSearchParams::FilterBy)) }
      attr_reader :filter_by

      sig do
        params(filter_by: ContextDev::NewsSearchParams::FilterBy::OrHash).void
      end
      attr_writer :filter_by

      # Maximum number of articles to return per page.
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

      # How to order results. Company searches default to `newest`; plain-language
      # searches always use `relevance`.
      sig { returns(T.nilable(ContextDev::NewsSearchParams::SortBy)) }
      attr_reader :sort_by

      sig { params(sort_by: ContextDev::NewsSearchParams::SortBy::OrHash).void }
      attr_writer :sort_by

      # Labels for this request. Filter usage and logs by them in the dashboard or with
      # `GET /org/logs`.
      sig { returns(T.nilable(T::Array[String])) }
      attr_reader :tags

      sig { params(tags: T::Array[String]).void }
      attr_writer :tags

      sig do
        params(
          search_by:
            T.any(
              ContextDev::NewsSearchParams::SearchBy::NaturalLanguage::OrHash,
              ContextDev::NewsSearchParams::SearchBy::Entity::OrHash
            ),
          cursor: T.nilable(String),
          filter_by: ContextDev::NewsSearchParams::FilterBy::OrHash,
          limit: Integer,
          policies: T::Array[String],
          sort_by: ContextDev::NewsSearchParams::SortBy::OrHash,
          tags: T::Array[String],
          request_options: ContextDev::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        # Search for news about one company, or search all news in plain language.
        search_by:,
        # Cursor from the previous page's `next_cursor`. Omit for the first page.
        cursor: nil,
        # Narrow results by one of `sourceDomain`, `sourceCountry`, `articleLanguage`, or
        # `articleType`, plus an optional `date`.
        filter_by: nil,
        # Maximum number of articles to return per page.
        limit: nil,
        # IDs of access policies to apply. A URL must pass all of them. Access policies
        # must be enabled for your organization.
        policies: nil,
        # How to order results. Company searches default to `newest`; plain-language
        # searches always use `relevance`.
        sort_by: nil,
        # Labels for this request. Filter usage and logs by them in the dashboard or with
        # `GET /org/logs`.
        tags: nil,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            search_by:
              T.any(
                ContextDev::NewsSearchParams::SearchBy::NaturalLanguage,
                ContextDev::NewsSearchParams::SearchBy::Entity
              ),
            cursor: T.nilable(String),
            filter_by: ContextDev::NewsSearchParams::FilterBy,
            limit: Integer,
            policies: T::Array[String],
            sort_by: ContextDev::NewsSearchParams::SortBy,
            tags: T::Array[String],
            request_options: ContextDev::RequestOptions
          }
        )
      end
      def to_hash
      end

      # Search for news about one company, or search all news in plain language.
      module SearchBy
        extend ContextDev::Internal::Type::Union

        Variants =
          T.type_alias do
            T.any(
              ContextDev::NewsSearchParams::SearchBy::NaturalLanguage,
              ContextDev::NewsSearchParams::SearchBy::Entity
            )
          end

        class NaturalLanguage < ContextDev::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                ContextDev::NewsSearchParams::SearchBy::NaturalLanguage,
                ContextDev::Internal::AnyHash
              )
            end

          # What to search for, in plain language, such as
          # `chip export restrictions to China`.
          sig { returns(String) }
          attr_accessor :query

          # Set to `natural_language` to search all news in plain language.
          sig { returns(Symbol) }
          attr_accessor :type

          # Search all news in plain language. Returns up to 100 matches, most relevant
          # first.
          sig { params(query: String, type: Symbol).returns(T.attached_class) }
          def self.new(
            # What to search for, in plain language, such as
            # `chip export restrictions to China`.
            query:,
            # Set to `natural_language` to search all news in plain language.
            type: :natural_language
          )
          end

          sig { override.returns({ query: String, type: Symbol }) }
          def to_hash
          end
        end

        class Entity < ContextDev::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                ContextDev::NewsSearchParams::SearchBy::Entity,
                ContextDev::Internal::AnyHash
              )
            end

          # Company to search for, by name, domain, ticker, or ISIN.
          sig do
            returns(
              T.any(
                ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Name,
                ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Domain,
                ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker,
                ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Isin
              )
            )
          end
          attr_accessor :entity

          # Set to `entity` to find news about a specific company.
          sig { returns(Symbol) }
          attr_accessor :type

          # Find news about a specific company.
          sig do
            params(
              entity:
                T.any(
                  ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Name::OrHash,
                  ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Domain::OrHash,
                  ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::OrHash,
                  ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Isin::OrHash
                ),
              type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # Company to search for, by name, domain, ticker, or ISIN.
            entity:,
            # Set to `entity` to find news about a specific company.
            type: :entity
          )
          end

          sig do
            override.returns(
              {
                entity:
                  T.any(
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Name,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Domain,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Isin
                  ),
                type: Symbol
              }
            )
          end
          def to_hash
          end

          # Company to search for, by name, domain, ticker, or ISIN.
          module Entity
            extend ContextDev::Internal::Type::Union

            Variants =
              T.type_alias do
                T.any(
                  ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Name,
                  ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Domain,
                  ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker,
                  ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Isin
                )
              end

            class Name < ContextDev::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Name,
                    ContextDev::Internal::AnyHash
                  )
                end

              # Company name, such as `Stripe`.
              sig { returns(String) }
              attr_accessor :name

              # Set to `name` to identify the company by name.
              sig { returns(Symbol) }
              attr_accessor :type

              # Identify the company by name.
              sig do
                params(name: String, type: Symbol).returns(T.attached_class)
              end
              def self.new(
                # Company name, such as `Stripe`.
                name:,
                # Set to `name` to identify the company by name.
                type: :name
              )
              end

              sig { override.returns({ name: String, type: Symbol }) }
              def to_hash
              end
            end

            class Domain < ContextDev::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Domain,
                    ContextDev::Internal::AnyHash
                  )
                end

              # Company website domain, such as `apple.com`.
              sig { returns(String) }
              attr_accessor :domain

              # Set to `domain` to identify the company by website domain.
              sig { returns(Symbol) }
              attr_accessor :type

              # Identify the company by website domain.
              sig do
                params(domain: String, type: Symbol).returns(T.attached_class)
              end
              def self.new(
                # Company website domain, such as `apple.com`.
                domain:,
                # Set to `domain` to identify the company by website domain.
                type: :domain
              )
              end

              sig { override.returns({ domain: String, type: Symbol }) }
              def to_hash
              end
            end

            class Ticker < ContextDev::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker,
                    ContextDev::Internal::AnyHash
                  )
                end

              # Stock ticker symbol, such as `AAPL`.
              sig { returns(String) }
              attr_accessor :ticker

              # Set to `ticker` to identify a publicly traded company.
              sig { returns(Symbol) }
              attr_accessor :type

              # Exchange the ticker trades on. Use it when a ticker is listed on more than one.
              sig do
                returns(
                  T.nilable(
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::OrSymbol
                  )
                )
              end
              attr_reader :exchange

              sig do
                params(
                  exchange:
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::OrSymbol
                ).void
              end
              attr_writer :exchange

              # Identify the company by stock ticker, optionally on a specific exchange.
              sig do
                params(
                  ticker: String,
                  exchange:
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::OrSymbol,
                  type: Symbol
                ).returns(T.attached_class)
              end
              def self.new(
                # Stock ticker symbol, such as `AAPL`.
                ticker:,
                # Exchange the ticker trades on. Use it when a ticker is listed on more than one.
                exchange: nil,
                # Set to `ticker` to identify a publicly traded company.
                type: :ticker
              )
              end

              sig do
                override.returns(
                  {
                    ticker: String,
                    type: Symbol,
                    exchange:
                      ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::OrSymbol
                  }
                )
              end
              def to_hash
              end

              # Exchange the ticker trades on. Use it when a ticker is listed on more than one.
              module Exchange
                extend ContextDev::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                AMEX =
                  T.let(
                    :AMEX,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )
                AMS =
                  T.let(
                    :AMS,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )
                AQS =
                  T.let(
                    :AQS,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )
                ASX =
                  T.let(
                    :ASX,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )
                ATH =
                  T.let(
                    :ATH,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )
                BER =
                  T.let(
                    :BER,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )
                BME =
                  T.let(
                    :BME,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )
                BRU =
                  T.let(
                    :BRU,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )
                BSE =
                  T.let(
                    :BSE,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )
                BUD =
                  T.let(
                    :BUD,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )
                BUE =
                  T.let(
                    :BUE,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )
                BVC =
                  T.let(
                    :BVC,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )
                CBOE =
                  T.let(
                    :CBOE,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )
                CNQ =
                  T.let(
                    :CNQ,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )
                CPH =
                  T.let(
                    :CPH,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )
                DFM =
                  T.let(
                    :DFM,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )
                DOH =
                  T.let(
                    :DOH,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )
                DUB =
                  T.let(
                    :DUB,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )
                DUS =
                  T.let(
                    :DUS,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )
                DXE =
                  T.let(
                    :DXE,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )
                EGX =
                  T.let(
                    :EGX,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )
                FSX =
                  T.let(
                    :FSX,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )
                HAM =
                  T.let(
                    :HAM,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )
                HEL =
                  T.let(
                    :HEL,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )
                HKSE =
                  T.let(
                    :HKSE,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )
                HOSE =
                  T.let(
                    :HOSE,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )
                ICE =
                  T.let(
                    :ICE,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )
                IOB =
                  T.let(
                    :IOB,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )
                IST =
                  T.let(
                    :IST,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )
                JKT =
                  T.let(
                    :JKT,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )
                JNB =
                  T.let(
                    :JNB,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )
                JPX =
                  T.let(
                    :JPX,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )
                KLS =
                  T.let(
                    :KLS,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )
                KOE =
                  T.let(
                    :KOE,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )
                KSC =
                  T.let(
                    :KSC,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )
                KUW =
                  T.let(
                    :KUW,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )
                LIS =
                  T.let(
                    :LIS,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )
                LSE =
                  T.let(
                    :LSE,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )
                MCX =
                  T.let(
                    :MCX,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )
                MEX =
                  T.let(
                    :MEX,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )
                MIL =
                  T.let(
                    :MIL,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )
                MUN =
                  T.let(
                    :MUN,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )
                NASDAQ =
                  T.let(
                    :NASDAQ,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )
                NEO =
                  T.let(
                    :NEO,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )
                NSE =
                  T.let(
                    :NSE,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )
                NYSE =
                  T.let(
                    :NYSE,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )
                NZE =
                  T.let(
                    :NZE,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )
                OSL =
                  T.let(
                    :OSL,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )
                OTC =
                  T.let(
                    :OTC,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )
                PAR =
                  T.let(
                    :PAR,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )
                PNK =
                  T.let(
                    :PNK,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )
                PRA =
                  T.let(
                    :PRA,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )
                RIS =
                  T.let(
                    :RIS,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )
                SAO =
                  T.let(
                    :SAO,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )
                SAU =
                  T.let(
                    :SAU,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )
                SES =
                  T.let(
                    :SES,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )
                SET =
                  T.let(
                    :SET,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )
                SGO =
                  T.let(
                    :SGO,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )
                SHH =
                  T.let(
                    :SHH,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )
                SHZ =
                  T.let(
                    :SHZ,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )
                SIX =
                  T.let(
                    :SIX,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )
                STO =
                  T.let(
                    :STO,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )
                STU =
                  T.let(
                    :STU,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )
                TAI =
                  T.let(
                    :TAI,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )
                TAL =
                  T.let(
                    :TAL,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )
                TLV =
                  T.let(
                    :TLV,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )
                TSX =
                  T.let(
                    :TSX,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )
                TSXV =
                  T.let(
                    :TSXV,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )
                TWO =
                  T.let(
                    :TWO,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )
                VIE =
                  T.let(
                    :VIE,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )
                WSE =
                  T.let(
                    :WSE,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )
                XETRA =
                  T.let(
                    :XETRA,
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Ticker::Exchange::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end
            end

            class Isin < ContextDev::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Isin,
                    ContextDev::Internal::AnyHash
                  )
                end

              # International Securities Identification Number, such as `US0378331005`.
              sig { returns(String) }
              attr_accessor :isin

              # Set to `isin` to identify the company by its International Securities
              # Identification Number.
              sig { returns(Symbol) }
              attr_accessor :type

              # Identify the company by International Securities Identification Number (ISIN).
              sig do
                params(isin: String, type: Symbol).returns(T.attached_class)
              end
              def self.new(
                # International Securities Identification Number, such as `US0378331005`.
                isin:,
                # Set to `isin` to identify the company by its International Securities
                # Identification Number.
                type: :isin
              )
              end

              sig { override.returns({ isin: String, type: Symbol }) }
              def to_hash
              end
            end

            sig do
              override.returns(
                T::Array[
                  ContextDev::NewsSearchParams::SearchBy::Entity::Entity::Variants
                ]
              )
            end
            def self.variants
            end
          end
        end

        sig do
          override.returns(
            T::Array[ContextDev::NewsSearchParams::SearchBy::Variants]
          )
        end
        def self.variants
        end
      end

      class FilterBy < ContextDev::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              ContextDev::NewsSearchParams::FilterBy,
              ContextDev::Internal::AnyHash
            )
          end

        # Only return articles in these languages, as ISO 639 codes such as `en`.
        sig do
          returns(
            T.nilable(
              T::Array[
                ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::OrSymbol
              ]
            )
          )
        end
        attr_reader :article_language

        sig do
          params(
            article_language:
              T::Array[
                ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::OrSymbol
              ]
          ).void
        end
        attr_writer :article_language

        # Only return these types of coverage, such as `press_release`.
        sig do
          returns(
            T.nilable(
              T::Array[
                ContextDev::NewsSearchParams::FilterBy::ArticleType::OrSymbol
              ]
            )
          )
        end
        attr_reader :article_type

        sig do
          params(
            article_type:
              T::Array[
                ContextDev::NewsSearchParams::FilterBy::ArticleType::OrSymbol
              ]
          ).void
        end
        attr_writer :article_type

        # Publish date range, in epoch milliseconds. `from` must not be later than `to`.
        sig { returns(T.nilable(ContextDev::NewsSearchParams::FilterBy::Date)) }
        attr_reader :date

        sig do
          params(
            date: ContextDev::NewsSearchParams::FilterBy::Date::OrHash
          ).void
        end
        attr_writer :date

        # For company searches, return only articles with `match.level` set to `primary`.
        # Defaults to false.
        sig { returns(T.nilable(T::Boolean)) }
        attr_reader :primary_only

        sig { params(primary_only: T::Boolean).void }
        attr_writer :primary_only

        # Only return articles from publishers in these countries, as ISO 3166-1 alpha-2
        # codes such as `us`.
        sig do
          returns(
            T.nilable(
              T::Array[
                ContextDev::NewsSearchParams::FilterBy::SourceCountry::OrSymbol
              ]
            )
          )
        end
        attr_reader :source_country

        sig do
          params(
            source_country:
              T::Array[
                ContextDev::NewsSearchParams::FilterBy::SourceCountry::OrSymbol
              ]
          ).void
        end
        attr_writer :source_country

        # Only return articles from these publisher domains, such as `reuters.com`.
        sig { returns(T.nilable(T::Array[String])) }
        attr_reader :source_domain

        sig { params(source_domain: T::Array[String]).void }
        attr_writer :source_domain

        # Narrow results by one of `sourceDomain`, `sourceCountry`, `articleLanguage`, or
        # `articleType`, plus an optional `date`.
        sig do
          params(
            article_language:
              T::Array[
                ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::OrSymbol
              ],
            article_type:
              T::Array[
                ContextDev::NewsSearchParams::FilterBy::ArticleType::OrSymbol
              ],
            date: ContextDev::NewsSearchParams::FilterBy::Date::OrHash,
            primary_only: T::Boolean,
            source_country:
              T::Array[
                ContextDev::NewsSearchParams::FilterBy::SourceCountry::OrSymbol
              ],
            source_domain: T::Array[String]
          ).returns(T.attached_class)
        end
        def self.new(
          # Only return articles in these languages, as ISO 639 codes such as `en`.
          article_language: nil,
          # Only return these types of coverage, such as `press_release`.
          article_type: nil,
          # Publish date range, in epoch milliseconds. `from` must not be later than `to`.
          date: nil,
          # For company searches, return only articles with `match.level` set to `primary`.
          # Defaults to false.
          primary_only: nil,
          # Only return articles from publishers in these countries, as ISO 3166-1 alpha-2
          # codes such as `us`.
          source_country: nil,
          # Only return articles from these publisher domains, such as `reuters.com`.
          source_domain: nil
        )
        end

        sig do
          override.returns(
            {
              article_language:
                T::Array[
                  ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::OrSymbol
                ],
              article_type:
                T::Array[
                  ContextDev::NewsSearchParams::FilterBy::ArticleType::OrSymbol
                ],
              date: ContextDev::NewsSearchParams::FilterBy::Date,
              primary_only: T::Boolean,
              source_country:
                T::Array[
                  ContextDev::NewsSearchParams::FilterBy::SourceCountry::OrSymbol
                ],
              source_domain: T::Array[String]
            }
          )
        end
        def to_hash
        end

        module ArticleLanguage
          extend ContextDev::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                ContextDev::NewsSearchParams::FilterBy::ArticleLanguage
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          AM =
            T.let(
              :am,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          AR =
            T.let(
              :ar,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          AZ =
            T.let(
              :az,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          BE =
            T.let(
              :be,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          BG =
            T.let(
              :bg,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          BN =
            T.let(
              :bn,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          CA =
            T.let(
              :ca,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          CEB =
            T.let(
              :ceb,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          CS =
            T.let(
              :cs,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          CY =
            T.let(
              :cy,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          DA =
            T.let(
              :da,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          DE =
            T.let(
              :de,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          EL =
            T.let(
              :el,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          EN =
            T.let(
              :en,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          ES =
            T.let(
              :es,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          ET =
            T.let(
              :et,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          EU =
            T.let(
              :eu,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          FA =
            T.let(
              :fa,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          FI =
            T.let(
              :fi,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          FR =
            T.let(
              :fr,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          GU =
            T.let(
              :gu,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          HA =
            T.let(
              :ha,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          HAW =
            T.let(
              :haw,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          HE =
            T.let(
              :he,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          HI =
            T.let(
              :hi,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          HR =
            T.let(
              :hr,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          HU =
            T.let(
              :hu,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          HY =
            T.let(
              :hy,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          ID =
            T.let(
              :id,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          IS =
            T.let(
              :is,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          IT =
            T.let(
              :it,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          JA =
            T.let(
              :ja,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          KA =
            T.let(
              :ka,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          KK =
            T.let(
              :kk,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          KN =
            T.let(
              :kn,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          KO =
            T.let(
              :ko,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          KU =
            T.let(
              :ku,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          KY =
            T.let(
              :ky,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          LO =
            T.let(
              :lo,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          LT =
            T.let(
              :lt,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          LV =
            T.let(
              :lv,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          MK =
            T.let(
              :mk,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          ML =
            T.let(
              :ml,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          MN =
            T.let(
              :mn,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          MR =
            T.let(
              :mr,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          MS =
            T.let(
              :ms,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          NE =
            T.let(
              :ne,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          NL =
            T.let(
              :nl,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          NO =
            T.let(
              :no,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          OR =
            T.let(
              :or,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          PA =
            T.let(
              :pa,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          PL =
            T.let(
              :pl,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          PS =
            T.let(
              :ps,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          PT =
            T.let(
              :pt,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          RO =
            T.let(
              :ro,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          RU =
            T.let(
              :ru,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          SK =
            T.let(
              :sk,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          SL =
            T.let(
              :sl,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          SO =
            T.let(
              :so,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          SQ =
            T.let(
              :sq,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          SR =
            T.let(
              :sr,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          SV =
            T.let(
              :sv,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          SW =
            T.let(
              :sw,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          TA =
            T.let(
              :ta,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          TE =
            T.let(
              :te,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          TH =
            T.let(
              :th,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          TL =
            T.let(
              :tl,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          TR =
            T.let(
              :tr,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          UK =
            T.let(
              :uk,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          UR =
            T.let(
              :ur,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          UZ =
            T.let(
              :uz,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          VI =
            T.let(
              :vi,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          YO =
            T.let(
              :yo,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )
          ZH =
            T.let(
              :zh,
              ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                ContextDev::NewsSearchParams::FilterBy::ArticleLanguage::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        module ArticleType
          extend ContextDev::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, ContextDev::NewsSearchParams::FilterBy::ArticleType)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          EDITORIAL =
            T.let(
              :editorial,
              ContextDev::NewsSearchParams::FilterBy::ArticleType::TaggedSymbol
            )
          PRESS_RELEASE =
            T.let(
              :press_release,
              ContextDev::NewsSearchParams::FilterBy::ArticleType::TaggedSymbol
            )
          REGULATORY_FILING =
            T.let(
              :regulatory_filing,
              ContextDev::NewsSearchParams::FilterBy::ArticleType::TaggedSymbol
            )
          ADVISORY =
            T.let(
              :advisory,
              ContextDev::NewsSearchParams::FilterBy::ArticleType::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                ContextDev::NewsSearchParams::FilterBy::ArticleType::TaggedSymbol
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
                ContextDev::NewsSearchParams::FilterBy::Date,
                ContextDev::Internal::AnyHash
              )
            end

          # Inclusive start of the publish date range, in epoch milliseconds.
          sig { returns(T.nilable(Integer)) }
          attr_reader :from

          sig { params(from: Integer).void }
          attr_writer :from

          # Inclusive end of the publish date range, in epoch milliseconds.
          sig { returns(T.nilable(Integer)) }
          attr_reader :to

          sig { params(to: Integer).void }
          attr_writer :to

          # Publish date range, in epoch milliseconds. `from` must not be later than `to`.
          sig { params(from: Integer, to: Integer).returns(T.attached_class) }
          def self.new(
            # Inclusive start of the publish date range, in epoch milliseconds.
            from: nil,
            # Inclusive end of the publish date range, in epoch milliseconds.
            to: nil
          )
          end

          sig { override.returns({ from: Integer, to: Integer }) }
          def to_hash
          end
        end

        module SourceCountry
          extend ContextDev::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                ContextDev::NewsSearchParams::FilterBy::SourceCountry
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          AE =
            T.let(
              :ae,
              ContextDev::NewsSearchParams::FilterBy::SourceCountry::TaggedSymbol
            )
          AR =
            T.let(
              :ar,
              ContextDev::NewsSearchParams::FilterBy::SourceCountry::TaggedSymbol
            )
          AU =
            T.let(
              :au,
              ContextDev::NewsSearchParams::FilterBy::SourceCountry::TaggedSymbol
            )
          BG =
            T.let(
              :bg,
              ContextDev::NewsSearchParams::FilterBy::SourceCountry::TaggedSymbol
            )
          BR =
            T.let(
              :br,
              ContextDev::NewsSearchParams::FilterBy::SourceCountry::TaggedSymbol
            )
          CA =
            T.let(
              :ca,
              ContextDev::NewsSearchParams::FilterBy::SourceCountry::TaggedSymbol
            )
          CG =
            T.let(
              :cg,
              ContextDev::NewsSearchParams::FilterBy::SourceCountry::TaggedSymbol
            )
          CH =
            T.let(
              :ch,
              ContextDev::NewsSearchParams::FilterBy::SourceCountry::TaggedSymbol
            )
          CL =
            T.let(
              :cl,
              ContextDev::NewsSearchParams::FilterBy::SourceCountry::TaggedSymbol
            )
          CN =
            T.let(
              :cn,
              ContextDev::NewsSearchParams::FilterBy::SourceCountry::TaggedSymbol
            )
          CZ =
            T.let(
              :cz,
              ContextDev::NewsSearchParams::FilterBy::SourceCountry::TaggedSymbol
            )
          DE =
            T.let(
              :de,
              ContextDev::NewsSearchParams::FilterBy::SourceCountry::TaggedSymbol
            )
          FI =
            T.let(
              :fi,
              ContextDev::NewsSearchParams::FilterBy::SourceCountry::TaggedSymbol
            )
          FR =
            T.let(
              :fr,
              ContextDev::NewsSearchParams::FilterBy::SourceCountry::TaggedSymbol
            )
          GB =
            T.let(
              :gb,
              ContextDev::NewsSearchParams::FilterBy::SourceCountry::TaggedSymbol
            )
          HK =
            T.let(
              :hk,
              ContextDev::NewsSearchParams::FilterBy::SourceCountry::TaggedSymbol
            )
          IE =
            T.let(
              :ie,
              ContextDev::NewsSearchParams::FilterBy::SourceCountry::TaggedSymbol
            )
          IL =
            T.let(
              :il,
              ContextDev::NewsSearchParams::FilterBy::SourceCountry::TaggedSymbol
            )
          IN =
            T.let(
              :in,
              ContextDev::NewsSearchParams::FilterBy::SourceCountry::TaggedSymbol
            )
          IT =
            T.let(
              :it,
              ContextDev::NewsSearchParams::FilterBy::SourceCountry::TaggedSymbol
            )
          JP =
            T.let(
              :jp,
              ContextDev::NewsSearchParams::FilterBy::SourceCountry::TaggedSymbol
            )
          KR =
            T.let(
              :kr,
              ContextDev::NewsSearchParams::FilterBy::SourceCountry::TaggedSymbol
            )
          MX =
            T.let(
              :mx,
              ContextDev::NewsSearchParams::FilterBy::SourceCountry::TaggedSymbol
            )
          NG =
            T.let(
              :ng,
              ContextDev::NewsSearchParams::FilterBy::SourceCountry::TaggedSymbol
            )
          NL =
            T.let(
              :nl,
              ContextDev::NewsSearchParams::FilterBy::SourceCountry::TaggedSymbol
            )
          PK =
            T.let(
              :pk,
              ContextDev::NewsSearchParams::FilterBy::SourceCountry::TaggedSymbol
            )
          QA =
            T.let(
              :qa,
              ContextDev::NewsSearchParams::FilterBy::SourceCountry::TaggedSymbol
            )
          SA =
            T.let(
              :sa,
              ContextDev::NewsSearchParams::FilterBy::SourceCountry::TaggedSymbol
            )
          SE =
            T.let(
              :se,
              ContextDev::NewsSearchParams::FilterBy::SourceCountry::TaggedSymbol
            )
          SG =
            T.let(
              :sg,
              ContextDev::NewsSearchParams::FilterBy::SourceCountry::TaggedSymbol
            )
          TR =
            T.let(
              :tr,
              ContextDev::NewsSearchParams::FilterBy::SourceCountry::TaggedSymbol
            )
          UA =
            T.let(
              :ua,
              ContextDev::NewsSearchParams::FilterBy::SourceCountry::TaggedSymbol
            )
          US =
            T.let(
              :us,
              ContextDev::NewsSearchParams::FilterBy::SourceCountry::TaggedSymbol
            )
          ZA =
            T.let(
              :za,
              ContextDev::NewsSearchParams::FilterBy::SourceCountry::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                ContextDev::NewsSearchParams::FilterBy::SourceCountry::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end
      end

      class SortBy < ContextDev::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              ContextDev::NewsSearchParams::SortBy,
              ContextDev::Internal::AnyHash
            )
          end

        # `newest` puts the most recently published articles first; `relevance` puts the
        # closest matches first.
        sig { returns(ContextDev::NewsSearchParams::SortBy::Type::OrSymbol) }
        attr_accessor :type

        # How to order results. Company searches default to `newest`; plain-language
        # searches always use `relevance`.
        sig do
          params(
            type: ContextDev::NewsSearchParams::SortBy::Type::OrSymbol
          ).returns(T.attached_class)
        end
        def self.new(
          # `newest` puts the most recently published articles first; `relevance` puts the
          # closest matches first.
          type:
        )
        end

        sig do
          override.returns(
            { type: ContextDev::NewsSearchParams::SortBy::Type::OrSymbol }
          )
        end
        def to_hash
        end

        # `newest` puts the most recently published articles first; `relevance` puts the
        # closest matches first.
        module Type
          extend ContextDev::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, ContextDev::NewsSearchParams::SortBy::Type)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          RELEVANCE =
            T.let(
              :relevance,
              ContextDev::NewsSearchParams::SortBy::Type::TaggedSymbol
            )
          NEWEST =
            T.let(
              :newest,
              ContextDev::NewsSearchParams::SortBy::Type::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[ContextDev::NewsSearchParams::SortBy::Type::TaggedSymbol]
            )
          end
          def self.values
          end
        end
      end
    end
  end
end
