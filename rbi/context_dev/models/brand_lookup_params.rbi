# typed: strong

module ContextDev
  module Models
    class BrandLookupParams < ContextDev::Internal::Type::BaseModel
      extend ContextDev::Internal::Type::RequestParameters::Converter
      include ContextDev::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(ContextDev::BrandLookupParams, ContextDev::Internal::AnyHash)
        end

      # Brand lookup. Set `type` to choose how to identify the brand.
      sig do
        returns(
          T.any(
            ContextDev::BrandLookupParams::Body::ByDomain,
            ContextDev::BrandLookupParams::Body::ByName,
            ContextDev::BrandLookupParams::Body::ByEmail,
            ContextDev::BrandLookupParams::Body::ByTicker,
            ContextDev::BrandLookupParams::Body::ByDirectURL,
            ContextDev::BrandLookupParams::Body::ByTransaction
          )
        )
      end
      attr_accessor :body

      sig do
        params(
          body:
            T.any(
              ContextDev::BrandLookupParams::Body::ByDomain::OrHash,
              ContextDev::BrandLookupParams::Body::ByName::OrHash,
              ContextDev::BrandLookupParams::Body::ByEmail::OrHash,
              ContextDev::BrandLookupParams::Body::ByTicker::OrHash,
              ContextDev::BrandLookupParams::Body::ByDirectURL::OrHash,
              ContextDev::BrandLookupParams::Body::ByTransaction::OrHash
            ),
          request_options: ContextDev::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        # Brand lookup. Set `type` to choose how to identify the brand.
        body:,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            body:
              T.any(
                ContextDev::BrandLookupParams::Body::ByDomain,
                ContextDev::BrandLookupParams::Body::ByName,
                ContextDev::BrandLookupParams::Body::ByEmail,
                ContextDev::BrandLookupParams::Body::ByTicker,
                ContextDev::BrandLookupParams::Body::ByDirectURL,
                ContextDev::BrandLookupParams::Body::ByTransaction
              ),
            request_options: ContextDev::RequestOptions
          }
        )
      end
      def to_hash
      end

      # Brand lookup. Set `type` to choose how to identify the brand.
      module Body
        extend ContextDev::Internal::Type::Union

        Variants =
          T.type_alias do
            T.any(
              ContextDev::BrandLookupParams::Body::ByDomain,
              ContextDev::BrandLookupParams::Body::ByName,
              ContextDev::BrandLookupParams::Body::ByEmail,
              ContextDev::BrandLookupParams::Body::ByTicker,
              ContextDev::BrandLookupParams::Body::ByDirectURL,
              ContextDev::BrandLookupParams::Body::ByTransaction
            )
          end

        class ByDomain < ContextDev::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                ContextDev::BrandLookupParams::Body::ByDomain,
                ContextDev::Internal::AnyHash
              )
            end

          # Domain of the brand, such as `stripe.com`.
          sig { returns(String) }
          attr_accessor :domain

          # Set to `by_domain` to look up a brand by domain.
          sig { returns(Symbol) }
          attr_accessor :type

          # Translate the brand's `title`, `description`, and `slogan` into this language.
          sig do
            returns(
              T.nilable(
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::OrSymbol
              )
            )
          end
          attr_accessor :force_language

          # Maximum age of cached brand data, in milliseconds. `0` always fetches fresh.
          # Defaults to 90 days (7776000000 ms). Values above 1 year (31536000000 ms) are
          # capped at 1 year.
          sig { returns(T.nilable(Integer)) }
          attr_reader :max_age_ms

          sig { params(max_age_ms: Integer).void }
          attr_writer :max_age_ms

          # Skip slower enrichment steps for a faster, less detailed response.
          sig { returns(T.nilable(T::Boolean)) }
          attr_reader :max_speed

          sig { params(max_speed: T::Boolean).void }
          attr_writer :max_speed

          # Access policy IDs to apply; each URL must pass all of them. Requires access
          # policies enabled for your organization; otherwise returns
          # `ACCESS_POLICIES_NOT_ENABLED`.
          sig { returns(T.nilable(T::Array[String])) }
          attr_reader :policies

          sig { params(policies: T::Array[String]).void }
          attr_writer :policies

          # Labels for this request. Filter usage and request logs by them in the dashboard
          # or with `GET /org/logs`.
          sig { returns(T.nilable(T::Array[String])) }
          attr_reader :tags

          sig { params(tags: T::Array[String]).void }
          attr_writer :tags

          # Request deadline and what to return when it passes.
          sig do
            returns(
              T.nilable(
                ContextDev::BrandLookupParams::Body::ByDomain::TimeoutOpts
              )
            )
          end
          attr_reader :timeout_opts

          sig do
            params(
              timeout_opts:
                ContextDev::BrandLookupParams::Body::ByDomain::TimeoutOpts::OrHash
            ).void
          end
          attr_writer :timeout_opts

          # `enabled` turns off request logs and traces and keeps request and response
          # content out of usage logs. Brand data and hosted assets may still be stored.
          # Returns 403 `ZDR_NOT_ENABLED` unless your organization has ZDR.
          sig do
            returns(
              T.nilable(
                ContextDev::BrandLookupParams::Body::ByDomain::Zdr::OrSymbol
              )
            )
          end
          attr_reader :zdr

          sig do
            params(
              zdr: ContextDev::BrandLookupParams::Body::ByDomain::Zdr::OrSymbol
            ).void
          end
          attr_writer :zdr

          # Look up a brand by its domain.
          sig do
            params(
              domain: String,
              force_language:
                T.nilable(
                  ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::OrSymbol
                ),
              max_age_ms: Integer,
              max_speed: T::Boolean,
              policies: T::Array[String],
              tags: T::Array[String],
              timeout_opts:
                ContextDev::BrandLookupParams::Body::ByDomain::TimeoutOpts::OrHash,
              zdr: ContextDev::BrandLookupParams::Body::ByDomain::Zdr::OrSymbol,
              type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # Domain of the brand, such as `stripe.com`.
            domain:,
            # Translate the brand's `title`, `description`, and `slogan` into this language.
            force_language: nil,
            # Maximum age of cached brand data, in milliseconds. `0` always fetches fresh.
            # Defaults to 90 days (7776000000 ms). Values above 1 year (31536000000 ms) are
            # capped at 1 year.
            max_age_ms: nil,
            # Skip slower enrichment steps for a faster, less detailed response.
            max_speed: nil,
            # Access policy IDs to apply; each URL must pass all of them. Requires access
            # policies enabled for your organization; otherwise returns
            # `ACCESS_POLICIES_NOT_ENABLED`.
            policies: nil,
            # Labels for this request. Filter usage and request logs by them in the dashboard
            # or with `GET /org/logs`.
            tags: nil,
            # Request deadline and what to return when it passes.
            timeout_opts: nil,
            # `enabled` turns off request logs and traces and keeps request and response
            # content out of usage logs. Brand data and hosted assets may still be stored.
            # Returns 403 `ZDR_NOT_ENABLED` unless your organization has ZDR.
            zdr: nil,
            # Set to `by_domain` to look up a brand by domain.
            type: :by_domain
          )
          end

          sig do
            override.returns(
              {
                domain: String,
                type: Symbol,
                force_language:
                  T.nilable(
                    ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::OrSymbol
                  ),
                max_age_ms: Integer,
                max_speed: T::Boolean,
                policies: T::Array[String],
                tags: T::Array[String],
                timeout_opts:
                  ContextDev::BrandLookupParams::Body::ByDomain::TimeoutOpts,
                zdr:
                  ContextDev::BrandLookupParams::Body::ByDomain::Zdr::OrSymbol
              }
            )
          end
          def to_hash
          end

          # Translate the brand's `title`, `description`, and `slogan` into this language.
          module ForceLanguage
            extend ContextDev::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            AFRIKAANS =
              T.let(
                :afrikaans,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            ALBANIAN =
              T.let(
                :albanian,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            AMHARIC =
              T.let(
                :amharic,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            ARABIC =
              T.let(
                :arabic,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            ARMENIAN =
              T.let(
                :armenian,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            ASSAMESE =
              T.let(
                :assamese,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            AYMARA =
              T.let(
                :aymara,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            AZERI =
              T.let(
                :azeri,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            BASQUE =
              T.let(
                :basque,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            BELARUSIAN =
              T.let(
                :belarusian,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            BENGALI =
              T.let(
                :bengali,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            BOSNIAN =
              T.let(
                :bosnian,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            BULGARIAN =
              T.let(
                :bulgarian,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            BURMESE =
              T.let(
                :burmese,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            CANTONESE =
              T.let(
                :cantonese,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            CATALAN =
              T.let(
                :catalan,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            CEBUANO =
              T.let(
                :cebuano,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            CHINESE =
              T.let(
                :chinese,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            CORSICAN =
              T.let(
                :corsican,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            CROATIAN =
              T.let(
                :croatian,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            CZECH =
              T.let(
                :czech,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            DANISH =
              T.let(
                :danish,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            DUTCH =
              T.let(
                :dutch,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            ENGLISH =
              T.let(
                :english,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            ESPERANTO =
              T.let(
                :esperanto,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            ESTONIAN =
              T.let(
                :estonian,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            FARSI =
              T.let(
                :farsi,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            FIJIAN =
              T.let(
                :fijian,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            FINNISH =
              T.let(
                :finnish,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            FRENCH =
              T.let(
                :french,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            GALICIAN =
              T.let(
                :galician,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            GEORGIAN =
              T.let(
                :georgian,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            GERMAN =
              T.let(
                :german,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            GREEK =
              T.let(
                :greek,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            GUARANI =
              T.let(
                :guarani,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            GUJARATI =
              T.let(
                :gujarati,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            HAITIAN_CREOLE =
              T.let(
                :"haitian-creole",
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            HAUSA =
              T.let(
                :hausa,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            HAWAIIAN =
              T.let(
                :hawaiian,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            HEBREW =
              T.let(
                :hebrew,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            HINDI =
              T.let(
                :hindi,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            HMONG =
              T.let(
                :hmong,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            HUNGARIAN =
              T.let(
                :hungarian,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            ICELANDIC =
              T.let(
                :icelandic,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            IGBO =
              T.let(
                :igbo,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            INDONESIAN =
              T.let(
                :indonesian,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            IRISH =
              T.let(
                :irish,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            ITALIAN =
              T.let(
                :italian,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            JAPANESE =
              T.let(
                :japanese,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            JAVANESE =
              T.let(
                :javanese,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            KANNADA =
              T.let(
                :kannada,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            KAZAKH =
              T.let(
                :kazakh,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            KHMER =
              T.let(
                :khmer,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            KINYARWANDA =
              T.let(
                :kinyarwanda,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            KOREAN =
              T.let(
                :korean,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            KURDISH =
              T.let(
                :kurdish,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            KYRGYZ =
              T.let(
                :kyrgyz,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            LAO =
              T.let(
                :lao,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            LATIN =
              T.let(
                :latin,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            LATVIAN =
              T.let(
                :latvian,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            LINGALA =
              T.let(
                :lingala,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            LITHUANIAN =
              T.let(
                :lithuanian,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            LUXEMBOURGISH =
              T.let(
                :luxembourgish,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            MACEDONIAN =
              T.let(
                :macedonian,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            MALAGASY =
              T.let(
                :malagasy,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            MALAY =
              T.let(
                :malay,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            MALAYALAM =
              T.let(
                :malayalam,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            MALTESE =
              T.let(
                :maltese,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            MAORI =
              T.let(
                :maori,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            MARATHI =
              T.let(
                :marathi,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            MONGOLIAN =
              T.let(
                :mongolian,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            NEPALI =
              T.let(
                :nepali,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            NORWEGIAN =
              T.let(
                :norwegian,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            ODIA =
              T.let(
                :odia,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            OROMO =
              T.let(
                :oromo,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            PASHTO =
              T.let(
                :pashto,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            PIDGIN =
              T.let(
                :pidgin,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            POLISH =
              T.let(
                :polish,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            PORTUGUESE =
              T.let(
                :portuguese,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            PUNJABI =
              T.let(
                :punjabi,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            QUECHUA =
              T.let(
                :quechua,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            ROMANIAN =
              T.let(
                :romanian,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            RUSSIAN =
              T.let(
                :russian,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            SAMOAN =
              T.let(
                :samoan,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            SCOTTISH_GAELIC =
              T.let(
                :"scottish-gaelic",
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            SERBIAN =
              T.let(
                :serbian,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            SESOTHO =
              T.let(
                :sesotho,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            SHONA =
              T.let(
                :shona,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            SINDHI =
              T.let(
                :sindhi,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            SINHALA =
              T.let(
                :sinhala,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            SLOVAK =
              T.let(
                :slovak,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            SLOVENE =
              T.let(
                :slovene,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            SOMALI =
              T.let(
                :somali,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            SPANISH =
              T.let(
                :spanish,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            SUNDANESE =
              T.let(
                :sundanese,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            SWAHILI =
              T.let(
                :swahili,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            SWEDISH =
              T.let(
                :swedish,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            TAGALOG =
              T.let(
                :tagalog,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            TAJIK =
              T.let(
                :tajik,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            TAMIL =
              T.let(
                :tamil,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            TATAR =
              T.let(
                :tatar,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            TELUGU =
              T.let(
                :telugu,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            THAI =
              T.let(
                :thai,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            TIBETAN =
              T.let(
                :tibetan,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            TIGRINYA =
              T.let(
                :tigrinya,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            TONGAN =
              T.let(
                :tongan,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            TSWANA =
              T.let(
                :tswana,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            TURKISH =
              T.let(
                :turkish,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            TURKMEN =
              T.let(
                :turkmen,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            UKRAINIAN =
              T.let(
                :ukrainian,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            URDU =
              T.let(
                :urdu,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            UYGHUR =
              T.let(
                :uyghur,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            UZBEK =
              T.let(
                :uzbek,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            VIETNAMESE =
              T.let(
                :vietnamese,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            WELSH =
              T.let(
                :welsh,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            WOLOF =
              T.let(
                :wolof,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            XHOSA =
              T.let(
                :xhosa,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            YIDDISH =
              T.let(
                :yiddish,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            YORUBA =
              T.let(
                :yoruba,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )
            ZULU =
              T.let(
                :zulu,
                ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  ContextDev::BrandLookupParams::Body::ByDomain::ForceLanguage::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          class TimeoutOpts < ContextDev::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  ContextDev::BrandLookupParams::Body::ByDomain::TimeoutOpts,
                  ContextDev::Internal::AnyHash
                )
              end

            # Deadline in milliseconds.
            sig { returns(Integer) }
            attr_accessor :milliseconds

            # `fail` returns 408 at the deadline. `return-partial` returns the results
            # collected so far and marks the response as partial.
            sig do
              returns(
                T.nilable(
                  ContextDev::BrandLookupParams::Body::ByDomain::TimeoutOpts::Behavior::OrSymbol
                )
              )
            end
            attr_reader :behavior

            sig do
              params(
                behavior:
                  ContextDev::BrandLookupParams::Body::ByDomain::TimeoutOpts::Behavior::OrSymbol
              ).void
            end
            attr_writer :behavior

            # Request deadline and what to return when it passes.
            sig do
              params(
                milliseconds: Integer,
                behavior:
                  ContextDev::BrandLookupParams::Body::ByDomain::TimeoutOpts::Behavior::OrSymbol
              ).returns(T.attached_class)
            end
            def self.new(
              # Deadline in milliseconds.
              milliseconds:,
              # `fail` returns 408 at the deadline. `return-partial` returns the results
              # collected so far and marks the response as partial.
              behavior: nil
            )
            end

            sig do
              override.returns(
                {
                  milliseconds: Integer,
                  behavior:
                    ContextDev::BrandLookupParams::Body::ByDomain::TimeoutOpts::Behavior::OrSymbol
                }
              )
            end
            def to_hash
            end

            # `fail` returns 408 at the deadline. `return-partial` returns the results
            # collected so far and marks the response as partial.
            module Behavior
              extend ContextDev::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    ContextDev::BrandLookupParams::Body::ByDomain::TimeoutOpts::Behavior
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              FAIL =
                T.let(
                  :fail,
                  ContextDev::BrandLookupParams::Body::ByDomain::TimeoutOpts::Behavior::TaggedSymbol
                )
              RETURN_PARTIAL =
                T.let(
                  :"return-partial",
                  ContextDev::BrandLookupParams::Body::ByDomain::TimeoutOpts::Behavior::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    ContextDev::BrandLookupParams::Body::ByDomain::TimeoutOpts::Behavior::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          # `enabled` turns off request logs and traces and keeps request and response
          # content out of usage logs. Brand data and hosted assets may still be stored.
          # Returns 403 `ZDR_NOT_ENABLED` unless your organization has ZDR.
          module Zdr
            extend ContextDev::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  ContextDev::BrandLookupParams::Body::ByDomain::Zdr
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            ENABLED =
              T.let(
                :enabled,
                ContextDev::BrandLookupParams::Body::ByDomain::Zdr::TaggedSymbol
              )
            DISABLED =
              T.let(
                :disabled,
                ContextDev::BrandLookupParams::Body::ByDomain::Zdr::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  ContextDev::BrandLookupParams::Body::ByDomain::Zdr::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class ByName < ContextDev::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                ContextDev::BrandLookupParams::Body::ByName,
                ContextDev::Internal::AnyHash
              )
            end

          # Company name, such as `Apple Inc`.
          sig { returns(String) }
          attr_accessor :name

          # Set to `by_name` to look up a brand by company name.
          sig { returns(Symbol) }
          attr_accessor :type

          # Lowercase ISO 3166-1 alpha-2 country code, such as `us`.
          sig do
            returns(
              T.nilable(
                ContextDev::BrandLookupParams::Body::ByName::Country::OrSymbol
              )
            )
          end
          attr_reader :country

          sig do
            params(
              country:
                ContextDev::BrandLookupParams::Body::ByName::Country::OrSymbol
            ).void
          end
          attr_writer :country

          # Translate the brand's `title`, `description`, and `slogan` into this language.
          sig do
            returns(
              T.nilable(
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::OrSymbol
              )
            )
          end
          attr_accessor :force_language

          # Maximum age of cached brand data, in milliseconds. `0` always fetches fresh.
          # Defaults to 90 days (7776000000 ms). Values above 1 year (31536000000 ms) are
          # capped at 1 year.
          sig { returns(T.nilable(Integer)) }
          attr_reader :max_age_ms

          sig { params(max_age_ms: Integer).void }
          attr_writer :max_age_ms

          # Skip slower enrichment steps for a faster, less detailed response.
          sig { returns(T.nilable(T::Boolean)) }
          attr_reader :max_speed

          sig { params(max_speed: T::Boolean).void }
          attr_writer :max_speed

          # Access policy IDs to apply; each URL must pass all of them. Requires access
          # policies enabled for your organization; otherwise returns
          # `ACCESS_POLICIES_NOT_ENABLED`.
          sig { returns(T.nilable(T::Array[String])) }
          attr_reader :policies

          sig { params(policies: T::Array[String]).void }
          attr_writer :policies

          # Labels for this request. Filter usage and request logs by them in the dashboard
          # or with `GET /org/logs`.
          sig { returns(T.nilable(T::Array[String])) }
          attr_reader :tags

          sig { params(tags: T::Array[String]).void }
          attr_writer :tags

          # Request deadline and what to return when it passes.
          sig do
            returns(
              T.nilable(
                ContextDev::BrandLookupParams::Body::ByName::TimeoutOpts
              )
            )
          end
          attr_reader :timeout_opts

          sig do
            params(
              timeout_opts:
                ContextDev::BrandLookupParams::Body::ByName::TimeoutOpts::OrHash
            ).void
          end
          attr_writer :timeout_opts

          # `enabled` turns off request logs and traces and keeps request and response
          # content out of usage logs. Brand data and hosted assets may still be stored.
          # Returns 403 `ZDR_NOT_ENABLED` unless your organization has ZDR.
          sig do
            returns(
              T.nilable(
                ContextDev::BrandLookupParams::Body::ByName::Zdr::OrSymbol
              )
            )
          end
          attr_reader :zdr

          sig do
            params(
              zdr: ContextDev::BrandLookupParams::Body::ByName::Zdr::OrSymbol
            ).void
          end
          attr_writer :zdr

          # Look up a brand by company name.
          sig do
            params(
              name: String,
              country:
                ContextDev::BrandLookupParams::Body::ByName::Country::OrSymbol,
              force_language:
                T.nilable(
                  ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::OrSymbol
                ),
              max_age_ms: Integer,
              max_speed: T::Boolean,
              policies: T::Array[String],
              tags: T::Array[String],
              timeout_opts:
                ContextDev::BrandLookupParams::Body::ByName::TimeoutOpts::OrHash,
              zdr: ContextDev::BrandLookupParams::Body::ByName::Zdr::OrSymbol,
              type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # Company name, such as `Apple Inc`.
            name:,
            # Lowercase ISO 3166-1 alpha-2 country code, such as `us`.
            country: nil,
            # Translate the brand's `title`, `description`, and `slogan` into this language.
            force_language: nil,
            # Maximum age of cached brand data, in milliseconds. `0` always fetches fresh.
            # Defaults to 90 days (7776000000 ms). Values above 1 year (31536000000 ms) are
            # capped at 1 year.
            max_age_ms: nil,
            # Skip slower enrichment steps for a faster, less detailed response.
            max_speed: nil,
            # Access policy IDs to apply; each URL must pass all of them. Requires access
            # policies enabled for your organization; otherwise returns
            # `ACCESS_POLICIES_NOT_ENABLED`.
            policies: nil,
            # Labels for this request. Filter usage and request logs by them in the dashboard
            # or with `GET /org/logs`.
            tags: nil,
            # Request deadline and what to return when it passes.
            timeout_opts: nil,
            # `enabled` turns off request logs and traces and keeps request and response
            # content out of usage logs. Brand data and hosted assets may still be stored.
            # Returns 403 `ZDR_NOT_ENABLED` unless your organization has ZDR.
            zdr: nil,
            # Set to `by_name` to look up a brand by company name.
            type: :by_name
          )
          end

          sig do
            override.returns(
              {
                name: String,
                type: Symbol,
                country:
                  ContextDev::BrandLookupParams::Body::ByName::Country::OrSymbol,
                force_language:
                  T.nilable(
                    ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::OrSymbol
                  ),
                max_age_ms: Integer,
                max_speed: T::Boolean,
                policies: T::Array[String],
                tags: T::Array[String],
                timeout_opts:
                  ContextDev::BrandLookupParams::Body::ByName::TimeoutOpts,
                zdr: ContextDev::BrandLookupParams::Body::ByName::Zdr::OrSymbol
              }
            )
          end
          def to_hash
          end

          # Lowercase ISO 3166-1 alpha-2 country code, such as `us`.
          module Country
            extend ContextDev::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  ContextDev::BrandLookupParams::Body::ByName::Country
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            AF =
              T.let(
                :af,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            AL =
              T.let(
                :al,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            DZ =
              T.let(
                :dz,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            AS =
              T.let(
                :as,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            AD =
              T.let(
                :ad,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            AO =
              T.let(
                :ao,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            AI =
              T.let(
                :ai,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            AQ =
              T.let(
                :aq,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            AG =
              T.let(
                :ag,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            AR =
              T.let(
                :ar,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            AM =
              T.let(
                :am,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            AW =
              T.let(
                :aw,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            AU =
              T.let(
                :au,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            AT =
              T.let(
                :at,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            AZ =
              T.let(
                :az,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            BS =
              T.let(
                :bs,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            BH =
              T.let(
                :bh,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            BD =
              T.let(
                :bd,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            BB =
              T.let(
                :bb,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            BY =
              T.let(
                :by,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            BE =
              T.let(
                :be,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            BZ =
              T.let(
                :bz,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            BJ =
              T.let(
                :bj,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            BM =
              T.let(
                :bm,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            BT =
              T.let(
                :bt,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            BO =
              T.let(
                :bo,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            BA =
              T.let(
                :ba,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            BW =
              T.let(
                :bw,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            BV =
              T.let(
                :bv,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            BR =
              T.let(
                :br,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            IO =
              T.let(
                :io,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            BN =
              T.let(
                :bn,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            BG =
              T.let(
                :bg,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            BF =
              T.let(
                :bf,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            BI =
              T.let(
                :bi,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            KH =
              T.let(
                :kh,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            CM =
              T.let(
                :cm,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            CA =
              T.let(
                :ca,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            CV =
              T.let(
                :cv,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            KY =
              T.let(
                :ky,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            CF =
              T.let(
                :cf,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            TD =
              T.let(
                :td,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            CL =
              T.let(
                :cl,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            CN =
              T.let(
                :cn,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            CX =
              T.let(
                :cx,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            CC =
              T.let(
                :cc,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            CO =
              T.let(
                :co,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            KM =
              T.let(
                :km,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            CG =
              T.let(
                :cg,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            CD =
              T.let(
                :cd,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            CK =
              T.let(
                :ck,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            CR =
              T.let(
                :cr,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            CI =
              T.let(
                :ci,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            HR =
              T.let(
                :hr,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            CU =
              T.let(
                :cu,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            CY =
              T.let(
                :cy,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            CZ =
              T.let(
                :cz,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            DK =
              T.let(
                :dk,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            DJ =
              T.let(
                :dj,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            DM =
              T.let(
                :dm,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            DO =
              T.let(
                :do,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            EC =
              T.let(
                :ec,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            EG =
              T.let(
                :eg,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            SV =
              T.let(
                :sv,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            GQ =
              T.let(
                :gq,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            ER =
              T.let(
                :er,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            EE =
              T.let(
                :ee,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            ET =
              T.let(
                :et,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            FK =
              T.let(
                :fk,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            FO =
              T.let(
                :fo,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            FJ =
              T.let(
                :fj,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            FI =
              T.let(
                :fi,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            FR =
              T.let(
                :fr,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            GF =
              T.let(
                :gf,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            PF =
              T.let(
                :pf,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            TF =
              T.let(
                :tf,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            GA =
              T.let(
                :ga,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            GM =
              T.let(
                :gm,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            GE =
              T.let(
                :ge,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            DE =
              T.let(
                :de,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            GH =
              T.let(
                :gh,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            GI =
              T.let(
                :gi,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            GR =
              T.let(
                :gr,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            GL =
              T.let(
                :gl,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            GD =
              T.let(
                :gd,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            GP =
              T.let(
                :gp,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            GU =
              T.let(
                :gu,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            GT =
              T.let(
                :gt,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            GN =
              T.let(
                :gn,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            GW =
              T.let(
                :gw,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            GY =
              T.let(
                :gy,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            HT =
              T.let(
                :ht,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            HM =
              T.let(
                :hm,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            VA =
              T.let(
                :va,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            HN =
              T.let(
                :hn,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            HK =
              T.let(
                :hk,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            HU =
              T.let(
                :hu,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            IS =
              T.let(
                :is,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            IN =
              T.let(
                :in,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            ID =
              T.let(
                :id,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            IR =
              T.let(
                :ir,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            IQ =
              T.let(
                :iq,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            IE =
              T.let(
                :ie,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            IL =
              T.let(
                :il,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            IT =
              T.let(
                :it,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            JM =
              T.let(
                :jm,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            JP =
              T.let(
                :jp,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            JO =
              T.let(
                :jo,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            KZ =
              T.let(
                :kz,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            KE =
              T.let(
                :ke,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            KI =
              T.let(
                :ki,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            KP =
              T.let(
                :kp,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            KR =
              T.let(
                :kr,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            KW =
              T.let(
                :kw,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            KG =
              T.let(
                :kg,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            LA =
              T.let(
                :la,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            LV =
              T.let(
                :lv,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            LB =
              T.let(
                :lb,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            LS =
              T.let(
                :ls,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            LR =
              T.let(
                :lr,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            LY =
              T.let(
                :ly,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            LI =
              T.let(
                :li,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            LT =
              T.let(
                :lt,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            LU =
              T.let(
                :lu,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            MO =
              T.let(
                :mo,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            MK =
              T.let(
                :mk,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            MG =
              T.let(
                :mg,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            MW =
              T.let(
                :mw,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            MY =
              T.let(
                :my,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            MV =
              T.let(
                :mv,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            ML =
              T.let(
                :ml,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            MT =
              T.let(
                :mt,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            MH =
              T.let(
                :mh,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            MQ =
              T.let(
                :mq,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            MR =
              T.let(
                :mr,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            MU =
              T.let(
                :mu,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            YT =
              T.let(
                :yt,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            MX =
              T.let(
                :mx,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            FM =
              T.let(
                :fm,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            MD =
              T.let(
                :md,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            MC =
              T.let(
                :mc,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            MN =
              T.let(
                :mn,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            MS =
              T.let(
                :ms,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            MA =
              T.let(
                :ma,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            MZ =
              T.let(
                :mz,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            MM =
              T.let(
                :mm,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            NA =
              T.let(
                :na,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            NR =
              T.let(
                :nr,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            NP =
              T.let(
                :np,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            NL =
              T.let(
                :nl,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            AN =
              T.let(
                :an,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            NC =
              T.let(
                :nc,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            NZ =
              T.let(
                :nz,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            NI =
              T.let(
                :ni,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            NE =
              T.let(
                :ne,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            NG =
              T.let(
                :ng,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            NU =
              T.let(
                :nu,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            NF =
              T.let(
                :nf,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            MP =
              T.let(
                :mp,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            NO =
              T.let(
                :no,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            OM =
              T.let(
                :om,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            PK =
              T.let(
                :pk,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            PW =
              T.let(
                :pw,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            PS =
              T.let(
                :ps,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            PA =
              T.let(
                :pa,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            PG =
              T.let(
                :pg,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            PY =
              T.let(
                :py,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            PE =
              T.let(
                :pe,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            PH =
              T.let(
                :ph,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            PN =
              T.let(
                :pn,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            PL =
              T.let(
                :pl,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            PT =
              T.let(
                :pt,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            PR =
              T.let(
                :pr,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            QA =
              T.let(
                :qa,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            RE =
              T.let(
                :re,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            RO =
              T.let(
                :ro,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            RU =
              T.let(
                :ru,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            RW =
              T.let(
                :rw,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            SH =
              T.let(
                :sh,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            KN =
              T.let(
                :kn,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            LC =
              T.let(
                :lc,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            PM =
              T.let(
                :pm,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            VC =
              T.let(
                :vc,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            WS =
              T.let(
                :ws,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            SM =
              T.let(
                :sm,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            ST =
              T.let(
                :st,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            SA =
              T.let(
                :sa,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            SN =
              T.let(
                :sn,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            RS =
              T.let(
                :rs,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            SC =
              T.let(
                :sc,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            SL =
              T.let(
                :sl,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            SG =
              T.let(
                :sg,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            SK =
              T.let(
                :sk,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            SI =
              T.let(
                :si,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            SB =
              T.let(
                :sb,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            SO =
              T.let(
                :so,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            ZA =
              T.let(
                :za,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            GS =
              T.let(
                :gs,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            ES =
              T.let(
                :es,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            LK =
              T.let(
                :lk,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            SD =
              T.let(
                :sd,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            SR =
              T.let(
                :sr,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            SJ =
              T.let(
                :sj,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            SZ =
              T.let(
                :sz,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            SE =
              T.let(
                :se,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            CH =
              T.let(
                :ch,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            SY =
              T.let(
                :sy,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            TW =
              T.let(
                :tw,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            TJ =
              T.let(
                :tj,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            TZ =
              T.let(
                :tz,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            TH =
              T.let(
                :th,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            TL =
              T.let(
                :tl,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            TG =
              T.let(
                :tg,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            TK =
              T.let(
                :tk,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            TO =
              T.let(
                :to,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            TT =
              T.let(
                :tt,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            TN =
              T.let(
                :tn,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            TR =
              T.let(
                :tr,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            TM =
              T.let(
                :tm,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            TC =
              T.let(
                :tc,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            TV =
              T.let(
                :tv,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            UG =
              T.let(
                :ug,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            UA =
              T.let(
                :ua,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            AE =
              T.let(
                :ae,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            GB =
              T.let(
                :gb,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            US =
              T.let(
                :us,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            UM =
              T.let(
                :um,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            UY =
              T.let(
                :uy,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            UZ =
              T.let(
                :uz,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            VU =
              T.let(
                :vu,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            VE =
              T.let(
                :ve,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            VN =
              T.let(
                :vn,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            VG =
              T.let(
                :vg,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            VI =
              T.let(
                :vi,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            WF =
              T.let(
                :wf,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            EH =
              T.let(
                :eh,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            YE =
              T.let(
                :ye,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            ZM =
              T.let(
                :zm,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )
            ZW =
              T.let(
                :zw,
                ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  ContextDev::BrandLookupParams::Body::ByName::Country::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          # Translate the brand's `title`, `description`, and `slogan` into this language.
          module ForceLanguage
            extend ContextDev::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  ContextDev::BrandLookupParams::Body::ByName::ForceLanguage
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            AFRIKAANS =
              T.let(
                :afrikaans,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            ALBANIAN =
              T.let(
                :albanian,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            AMHARIC =
              T.let(
                :amharic,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            ARABIC =
              T.let(
                :arabic,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            ARMENIAN =
              T.let(
                :armenian,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            ASSAMESE =
              T.let(
                :assamese,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            AYMARA =
              T.let(
                :aymara,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            AZERI =
              T.let(
                :azeri,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            BASQUE =
              T.let(
                :basque,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            BELARUSIAN =
              T.let(
                :belarusian,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            BENGALI =
              T.let(
                :bengali,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            BOSNIAN =
              T.let(
                :bosnian,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            BULGARIAN =
              T.let(
                :bulgarian,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            BURMESE =
              T.let(
                :burmese,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            CANTONESE =
              T.let(
                :cantonese,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            CATALAN =
              T.let(
                :catalan,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            CEBUANO =
              T.let(
                :cebuano,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            CHINESE =
              T.let(
                :chinese,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            CORSICAN =
              T.let(
                :corsican,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            CROATIAN =
              T.let(
                :croatian,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            CZECH =
              T.let(
                :czech,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            DANISH =
              T.let(
                :danish,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            DUTCH =
              T.let(
                :dutch,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            ENGLISH =
              T.let(
                :english,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            ESPERANTO =
              T.let(
                :esperanto,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            ESTONIAN =
              T.let(
                :estonian,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            FARSI =
              T.let(
                :farsi,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            FIJIAN =
              T.let(
                :fijian,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            FINNISH =
              T.let(
                :finnish,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            FRENCH =
              T.let(
                :french,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            GALICIAN =
              T.let(
                :galician,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            GEORGIAN =
              T.let(
                :georgian,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            GERMAN =
              T.let(
                :german,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            GREEK =
              T.let(
                :greek,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            GUARANI =
              T.let(
                :guarani,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            GUJARATI =
              T.let(
                :gujarati,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            HAITIAN_CREOLE =
              T.let(
                :"haitian-creole",
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            HAUSA =
              T.let(
                :hausa,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            HAWAIIAN =
              T.let(
                :hawaiian,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            HEBREW =
              T.let(
                :hebrew,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            HINDI =
              T.let(
                :hindi,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            HMONG =
              T.let(
                :hmong,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            HUNGARIAN =
              T.let(
                :hungarian,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            ICELANDIC =
              T.let(
                :icelandic,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            IGBO =
              T.let(
                :igbo,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            INDONESIAN =
              T.let(
                :indonesian,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            IRISH =
              T.let(
                :irish,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            ITALIAN =
              T.let(
                :italian,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            JAPANESE =
              T.let(
                :japanese,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            JAVANESE =
              T.let(
                :javanese,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            KANNADA =
              T.let(
                :kannada,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            KAZAKH =
              T.let(
                :kazakh,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            KHMER =
              T.let(
                :khmer,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            KINYARWANDA =
              T.let(
                :kinyarwanda,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            KOREAN =
              T.let(
                :korean,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            KURDISH =
              T.let(
                :kurdish,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            KYRGYZ =
              T.let(
                :kyrgyz,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            LAO =
              T.let(
                :lao,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            LATIN =
              T.let(
                :latin,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            LATVIAN =
              T.let(
                :latvian,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            LINGALA =
              T.let(
                :lingala,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            LITHUANIAN =
              T.let(
                :lithuanian,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            LUXEMBOURGISH =
              T.let(
                :luxembourgish,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            MACEDONIAN =
              T.let(
                :macedonian,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            MALAGASY =
              T.let(
                :malagasy,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            MALAY =
              T.let(
                :malay,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            MALAYALAM =
              T.let(
                :malayalam,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            MALTESE =
              T.let(
                :maltese,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            MAORI =
              T.let(
                :maori,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            MARATHI =
              T.let(
                :marathi,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            MONGOLIAN =
              T.let(
                :mongolian,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            NEPALI =
              T.let(
                :nepali,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            NORWEGIAN =
              T.let(
                :norwegian,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            ODIA =
              T.let(
                :odia,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            OROMO =
              T.let(
                :oromo,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            PASHTO =
              T.let(
                :pashto,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            PIDGIN =
              T.let(
                :pidgin,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            POLISH =
              T.let(
                :polish,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            PORTUGUESE =
              T.let(
                :portuguese,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            PUNJABI =
              T.let(
                :punjabi,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            QUECHUA =
              T.let(
                :quechua,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            ROMANIAN =
              T.let(
                :romanian,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            RUSSIAN =
              T.let(
                :russian,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            SAMOAN =
              T.let(
                :samoan,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            SCOTTISH_GAELIC =
              T.let(
                :"scottish-gaelic",
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            SERBIAN =
              T.let(
                :serbian,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            SESOTHO =
              T.let(
                :sesotho,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            SHONA =
              T.let(
                :shona,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            SINDHI =
              T.let(
                :sindhi,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            SINHALA =
              T.let(
                :sinhala,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            SLOVAK =
              T.let(
                :slovak,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            SLOVENE =
              T.let(
                :slovene,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            SOMALI =
              T.let(
                :somali,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            SPANISH =
              T.let(
                :spanish,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            SUNDANESE =
              T.let(
                :sundanese,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            SWAHILI =
              T.let(
                :swahili,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            SWEDISH =
              T.let(
                :swedish,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            TAGALOG =
              T.let(
                :tagalog,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            TAJIK =
              T.let(
                :tajik,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            TAMIL =
              T.let(
                :tamil,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            TATAR =
              T.let(
                :tatar,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            TELUGU =
              T.let(
                :telugu,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            THAI =
              T.let(
                :thai,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            TIBETAN =
              T.let(
                :tibetan,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            TIGRINYA =
              T.let(
                :tigrinya,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            TONGAN =
              T.let(
                :tongan,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            TSWANA =
              T.let(
                :tswana,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            TURKISH =
              T.let(
                :turkish,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            TURKMEN =
              T.let(
                :turkmen,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            UKRAINIAN =
              T.let(
                :ukrainian,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            URDU =
              T.let(
                :urdu,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            UYGHUR =
              T.let(
                :uyghur,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            UZBEK =
              T.let(
                :uzbek,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            VIETNAMESE =
              T.let(
                :vietnamese,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            WELSH =
              T.let(
                :welsh,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            WOLOF =
              T.let(
                :wolof,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            XHOSA =
              T.let(
                :xhosa,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            YIDDISH =
              T.let(
                :yiddish,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            YORUBA =
              T.let(
                :yoruba,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )
            ZULU =
              T.let(
                :zulu,
                ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  ContextDev::BrandLookupParams::Body::ByName::ForceLanguage::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          class TimeoutOpts < ContextDev::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  ContextDev::BrandLookupParams::Body::ByName::TimeoutOpts,
                  ContextDev::Internal::AnyHash
                )
              end

            # Deadline in milliseconds.
            sig { returns(Integer) }
            attr_accessor :milliseconds

            # `fail` returns 408 at the deadline. `return-partial` returns the results
            # collected so far and marks the response as partial.
            sig do
              returns(
                T.nilable(
                  ContextDev::BrandLookupParams::Body::ByName::TimeoutOpts::Behavior::OrSymbol
                )
              )
            end
            attr_reader :behavior

            sig do
              params(
                behavior:
                  ContextDev::BrandLookupParams::Body::ByName::TimeoutOpts::Behavior::OrSymbol
              ).void
            end
            attr_writer :behavior

            # Request deadline and what to return when it passes.
            sig do
              params(
                milliseconds: Integer,
                behavior:
                  ContextDev::BrandLookupParams::Body::ByName::TimeoutOpts::Behavior::OrSymbol
              ).returns(T.attached_class)
            end
            def self.new(
              # Deadline in milliseconds.
              milliseconds:,
              # `fail` returns 408 at the deadline. `return-partial` returns the results
              # collected so far and marks the response as partial.
              behavior: nil
            )
            end

            sig do
              override.returns(
                {
                  milliseconds: Integer,
                  behavior:
                    ContextDev::BrandLookupParams::Body::ByName::TimeoutOpts::Behavior::OrSymbol
                }
              )
            end
            def to_hash
            end

            # `fail` returns 408 at the deadline. `return-partial` returns the results
            # collected so far and marks the response as partial.
            module Behavior
              extend ContextDev::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    ContextDev::BrandLookupParams::Body::ByName::TimeoutOpts::Behavior
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              FAIL =
                T.let(
                  :fail,
                  ContextDev::BrandLookupParams::Body::ByName::TimeoutOpts::Behavior::TaggedSymbol
                )
              RETURN_PARTIAL =
                T.let(
                  :"return-partial",
                  ContextDev::BrandLookupParams::Body::ByName::TimeoutOpts::Behavior::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    ContextDev::BrandLookupParams::Body::ByName::TimeoutOpts::Behavior::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          # `enabled` turns off request logs and traces and keeps request and response
          # content out of usage logs. Brand data and hosted assets may still be stored.
          # Returns 403 `ZDR_NOT_ENABLED` unless your organization has ZDR.
          module Zdr
            extend ContextDev::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(Symbol, ContextDev::BrandLookupParams::Body::ByName::Zdr)
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            ENABLED =
              T.let(
                :enabled,
                ContextDev::BrandLookupParams::Body::ByName::Zdr::TaggedSymbol
              )
            DISABLED =
              T.let(
                :disabled,
                ContextDev::BrandLookupParams::Body::ByName::Zdr::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  ContextDev::BrandLookupParams::Body::ByName::Zdr::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class ByEmail < ContextDev::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                ContextDev::BrandLookupParams::Body::ByEmail,
                ContextDev::Internal::AnyHash
              )
            end

          # Work email address, such as `jane@stripe.com`. The brand is looked up from its
          # domain.
          sig { returns(String) }
          attr_accessor :email

          # Set to `by_email` to look up a brand from a work email address.
          sig { returns(Symbol) }
          attr_accessor :type

          # Translate the brand's `title`, `description`, and `slogan` into this language.
          sig do
            returns(
              T.nilable(
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::OrSymbol
              )
            )
          end
          attr_accessor :force_language

          # Maximum age of cached brand data, in milliseconds. `0` always fetches fresh.
          # Defaults to 90 days (7776000000 ms). Values above 1 year (31536000000 ms) are
          # capped at 1 year.
          sig { returns(T.nilable(Integer)) }
          attr_reader :max_age_ms

          sig { params(max_age_ms: Integer).void }
          attr_writer :max_age_ms

          # Skip slower enrichment steps for a faster, less detailed response.
          sig { returns(T.nilable(T::Boolean)) }
          attr_reader :max_speed

          sig { params(max_speed: T::Boolean).void }
          attr_writer :max_speed

          # Access policy IDs to apply; each URL must pass all of them. Requires access
          # policies enabled for your organization; otherwise returns
          # `ACCESS_POLICIES_NOT_ENABLED`.
          sig { returns(T.nilable(T::Array[String])) }
          attr_reader :policies

          sig { params(policies: T::Array[String]).void }
          attr_writer :policies

          # Labels for this request. Filter usage and request logs by them in the dashboard
          # or with `GET /org/logs`.
          sig { returns(T.nilable(T::Array[String])) }
          attr_reader :tags

          sig { params(tags: T::Array[String]).void }
          attr_writer :tags

          # Request deadline and what to return when it passes.
          sig do
            returns(
              T.nilable(
                ContextDev::BrandLookupParams::Body::ByEmail::TimeoutOpts
              )
            )
          end
          attr_reader :timeout_opts

          sig do
            params(
              timeout_opts:
                ContextDev::BrandLookupParams::Body::ByEmail::TimeoutOpts::OrHash
            ).void
          end
          attr_writer :timeout_opts

          # `enabled` turns off request logs and traces and keeps request and response
          # content out of usage logs. Brand data and hosted assets may still be stored.
          # Returns 403 `ZDR_NOT_ENABLED` unless your organization has ZDR.
          sig do
            returns(
              T.nilable(
                ContextDev::BrandLookupParams::Body::ByEmail::Zdr::OrSymbol
              )
            )
          end
          attr_reader :zdr

          sig do
            params(
              zdr: ContextDev::BrandLookupParams::Body::ByEmail::Zdr::OrSymbol
            ).void
          end
          attr_writer :zdr

          # Look up a brand from a work email address. Free and disposable email providers
          # return 422.
          sig do
            params(
              email: String,
              force_language:
                T.nilable(
                  ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::OrSymbol
                ),
              max_age_ms: Integer,
              max_speed: T::Boolean,
              policies: T::Array[String],
              tags: T::Array[String],
              timeout_opts:
                ContextDev::BrandLookupParams::Body::ByEmail::TimeoutOpts::OrHash,
              zdr: ContextDev::BrandLookupParams::Body::ByEmail::Zdr::OrSymbol,
              type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # Work email address, such as `jane@stripe.com`. The brand is looked up from its
            # domain.
            email:,
            # Translate the brand's `title`, `description`, and `slogan` into this language.
            force_language: nil,
            # Maximum age of cached brand data, in milliseconds. `0` always fetches fresh.
            # Defaults to 90 days (7776000000 ms). Values above 1 year (31536000000 ms) are
            # capped at 1 year.
            max_age_ms: nil,
            # Skip slower enrichment steps for a faster, less detailed response.
            max_speed: nil,
            # Access policy IDs to apply; each URL must pass all of them. Requires access
            # policies enabled for your organization; otherwise returns
            # `ACCESS_POLICIES_NOT_ENABLED`.
            policies: nil,
            # Labels for this request. Filter usage and request logs by them in the dashboard
            # or with `GET /org/logs`.
            tags: nil,
            # Request deadline and what to return when it passes.
            timeout_opts: nil,
            # `enabled` turns off request logs and traces and keeps request and response
            # content out of usage logs. Brand data and hosted assets may still be stored.
            # Returns 403 `ZDR_NOT_ENABLED` unless your organization has ZDR.
            zdr: nil,
            # Set to `by_email` to look up a brand from a work email address.
            type: :by_email
          )
          end

          sig do
            override.returns(
              {
                email: String,
                type: Symbol,
                force_language:
                  T.nilable(
                    ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::OrSymbol
                  ),
                max_age_ms: Integer,
                max_speed: T::Boolean,
                policies: T::Array[String],
                tags: T::Array[String],
                timeout_opts:
                  ContextDev::BrandLookupParams::Body::ByEmail::TimeoutOpts,
                zdr: ContextDev::BrandLookupParams::Body::ByEmail::Zdr::OrSymbol
              }
            )
          end
          def to_hash
          end

          # Translate the brand's `title`, `description`, and `slogan` into this language.
          module ForceLanguage
            extend ContextDev::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            AFRIKAANS =
              T.let(
                :afrikaans,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            ALBANIAN =
              T.let(
                :albanian,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            AMHARIC =
              T.let(
                :amharic,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            ARABIC =
              T.let(
                :arabic,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            ARMENIAN =
              T.let(
                :armenian,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            ASSAMESE =
              T.let(
                :assamese,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            AYMARA =
              T.let(
                :aymara,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            AZERI =
              T.let(
                :azeri,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            BASQUE =
              T.let(
                :basque,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            BELARUSIAN =
              T.let(
                :belarusian,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            BENGALI =
              T.let(
                :bengali,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            BOSNIAN =
              T.let(
                :bosnian,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            BULGARIAN =
              T.let(
                :bulgarian,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            BURMESE =
              T.let(
                :burmese,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            CANTONESE =
              T.let(
                :cantonese,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            CATALAN =
              T.let(
                :catalan,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            CEBUANO =
              T.let(
                :cebuano,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            CHINESE =
              T.let(
                :chinese,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            CORSICAN =
              T.let(
                :corsican,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            CROATIAN =
              T.let(
                :croatian,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            CZECH =
              T.let(
                :czech,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            DANISH =
              T.let(
                :danish,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            DUTCH =
              T.let(
                :dutch,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            ENGLISH =
              T.let(
                :english,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            ESPERANTO =
              T.let(
                :esperanto,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            ESTONIAN =
              T.let(
                :estonian,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            FARSI =
              T.let(
                :farsi,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            FIJIAN =
              T.let(
                :fijian,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            FINNISH =
              T.let(
                :finnish,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            FRENCH =
              T.let(
                :french,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            GALICIAN =
              T.let(
                :galician,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            GEORGIAN =
              T.let(
                :georgian,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            GERMAN =
              T.let(
                :german,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            GREEK =
              T.let(
                :greek,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            GUARANI =
              T.let(
                :guarani,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            GUJARATI =
              T.let(
                :gujarati,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            HAITIAN_CREOLE =
              T.let(
                :"haitian-creole",
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            HAUSA =
              T.let(
                :hausa,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            HAWAIIAN =
              T.let(
                :hawaiian,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            HEBREW =
              T.let(
                :hebrew,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            HINDI =
              T.let(
                :hindi,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            HMONG =
              T.let(
                :hmong,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            HUNGARIAN =
              T.let(
                :hungarian,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            ICELANDIC =
              T.let(
                :icelandic,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            IGBO =
              T.let(
                :igbo,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            INDONESIAN =
              T.let(
                :indonesian,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            IRISH =
              T.let(
                :irish,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            ITALIAN =
              T.let(
                :italian,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            JAPANESE =
              T.let(
                :japanese,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            JAVANESE =
              T.let(
                :javanese,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            KANNADA =
              T.let(
                :kannada,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            KAZAKH =
              T.let(
                :kazakh,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            KHMER =
              T.let(
                :khmer,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            KINYARWANDA =
              T.let(
                :kinyarwanda,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            KOREAN =
              T.let(
                :korean,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            KURDISH =
              T.let(
                :kurdish,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            KYRGYZ =
              T.let(
                :kyrgyz,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            LAO =
              T.let(
                :lao,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            LATIN =
              T.let(
                :latin,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            LATVIAN =
              T.let(
                :latvian,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            LINGALA =
              T.let(
                :lingala,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            LITHUANIAN =
              T.let(
                :lithuanian,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            LUXEMBOURGISH =
              T.let(
                :luxembourgish,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            MACEDONIAN =
              T.let(
                :macedonian,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            MALAGASY =
              T.let(
                :malagasy,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            MALAY =
              T.let(
                :malay,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            MALAYALAM =
              T.let(
                :malayalam,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            MALTESE =
              T.let(
                :maltese,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            MAORI =
              T.let(
                :maori,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            MARATHI =
              T.let(
                :marathi,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            MONGOLIAN =
              T.let(
                :mongolian,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            NEPALI =
              T.let(
                :nepali,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            NORWEGIAN =
              T.let(
                :norwegian,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            ODIA =
              T.let(
                :odia,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            OROMO =
              T.let(
                :oromo,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            PASHTO =
              T.let(
                :pashto,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            PIDGIN =
              T.let(
                :pidgin,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            POLISH =
              T.let(
                :polish,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            PORTUGUESE =
              T.let(
                :portuguese,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            PUNJABI =
              T.let(
                :punjabi,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            QUECHUA =
              T.let(
                :quechua,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            ROMANIAN =
              T.let(
                :romanian,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            RUSSIAN =
              T.let(
                :russian,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            SAMOAN =
              T.let(
                :samoan,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            SCOTTISH_GAELIC =
              T.let(
                :"scottish-gaelic",
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            SERBIAN =
              T.let(
                :serbian,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            SESOTHO =
              T.let(
                :sesotho,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            SHONA =
              T.let(
                :shona,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            SINDHI =
              T.let(
                :sindhi,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            SINHALA =
              T.let(
                :sinhala,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            SLOVAK =
              T.let(
                :slovak,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            SLOVENE =
              T.let(
                :slovene,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            SOMALI =
              T.let(
                :somali,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            SPANISH =
              T.let(
                :spanish,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            SUNDANESE =
              T.let(
                :sundanese,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            SWAHILI =
              T.let(
                :swahili,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            SWEDISH =
              T.let(
                :swedish,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            TAGALOG =
              T.let(
                :tagalog,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            TAJIK =
              T.let(
                :tajik,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            TAMIL =
              T.let(
                :tamil,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            TATAR =
              T.let(
                :tatar,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            TELUGU =
              T.let(
                :telugu,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            THAI =
              T.let(
                :thai,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            TIBETAN =
              T.let(
                :tibetan,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            TIGRINYA =
              T.let(
                :tigrinya,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            TONGAN =
              T.let(
                :tongan,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            TSWANA =
              T.let(
                :tswana,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            TURKISH =
              T.let(
                :turkish,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            TURKMEN =
              T.let(
                :turkmen,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            UKRAINIAN =
              T.let(
                :ukrainian,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            URDU =
              T.let(
                :urdu,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            UYGHUR =
              T.let(
                :uyghur,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            UZBEK =
              T.let(
                :uzbek,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            VIETNAMESE =
              T.let(
                :vietnamese,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            WELSH =
              T.let(
                :welsh,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            WOLOF =
              T.let(
                :wolof,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            XHOSA =
              T.let(
                :xhosa,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            YIDDISH =
              T.let(
                :yiddish,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            YORUBA =
              T.let(
                :yoruba,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )
            ZULU =
              T.let(
                :zulu,
                ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  ContextDev::BrandLookupParams::Body::ByEmail::ForceLanguage::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          class TimeoutOpts < ContextDev::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  ContextDev::BrandLookupParams::Body::ByEmail::TimeoutOpts,
                  ContextDev::Internal::AnyHash
                )
              end

            # Deadline in milliseconds.
            sig { returns(Integer) }
            attr_accessor :milliseconds

            # `fail` returns 408 at the deadline. `return-partial` returns the results
            # collected so far and marks the response as partial.
            sig do
              returns(
                T.nilable(
                  ContextDev::BrandLookupParams::Body::ByEmail::TimeoutOpts::Behavior::OrSymbol
                )
              )
            end
            attr_reader :behavior

            sig do
              params(
                behavior:
                  ContextDev::BrandLookupParams::Body::ByEmail::TimeoutOpts::Behavior::OrSymbol
              ).void
            end
            attr_writer :behavior

            # Request deadline and what to return when it passes.
            sig do
              params(
                milliseconds: Integer,
                behavior:
                  ContextDev::BrandLookupParams::Body::ByEmail::TimeoutOpts::Behavior::OrSymbol
              ).returns(T.attached_class)
            end
            def self.new(
              # Deadline in milliseconds.
              milliseconds:,
              # `fail` returns 408 at the deadline. `return-partial` returns the results
              # collected so far and marks the response as partial.
              behavior: nil
            )
            end

            sig do
              override.returns(
                {
                  milliseconds: Integer,
                  behavior:
                    ContextDev::BrandLookupParams::Body::ByEmail::TimeoutOpts::Behavior::OrSymbol
                }
              )
            end
            def to_hash
            end

            # `fail` returns 408 at the deadline. `return-partial` returns the results
            # collected so far and marks the response as partial.
            module Behavior
              extend ContextDev::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    ContextDev::BrandLookupParams::Body::ByEmail::TimeoutOpts::Behavior
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              FAIL =
                T.let(
                  :fail,
                  ContextDev::BrandLookupParams::Body::ByEmail::TimeoutOpts::Behavior::TaggedSymbol
                )
              RETURN_PARTIAL =
                T.let(
                  :"return-partial",
                  ContextDev::BrandLookupParams::Body::ByEmail::TimeoutOpts::Behavior::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    ContextDev::BrandLookupParams::Body::ByEmail::TimeoutOpts::Behavior::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          # `enabled` turns off request logs and traces and keeps request and response
          # content out of usage logs. Brand data and hosted assets may still be stored.
          # Returns 403 `ZDR_NOT_ENABLED` unless your organization has ZDR.
          module Zdr
            extend ContextDev::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(Symbol, ContextDev::BrandLookupParams::Body::ByEmail::Zdr)
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            ENABLED =
              T.let(
                :enabled,
                ContextDev::BrandLookupParams::Body::ByEmail::Zdr::TaggedSymbol
              )
            DISABLED =
              T.let(
                :disabled,
                ContextDev::BrandLookupParams::Body::ByEmail::Zdr::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  ContextDev::BrandLookupParams::Body::ByEmail::Zdr::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class ByTicker < ContextDev::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                ContextDev::BrandLookupParams::Body::ByTicker,
                ContextDev::Internal::AnyHash
              )
            end

          # Stock ticker symbol, such as `AAPL`.
          sig { returns(String) }
          attr_accessor :ticker

          # Set to `by_ticker` to look up a brand by stock ticker.
          sig { returns(Symbol) }
          attr_accessor :type

          # Translate the brand's `title`, `description`, and `slogan` into this language.
          sig do
            returns(
              T.nilable(
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::OrSymbol
              )
            )
          end
          attr_accessor :force_language

          # Maximum age of cached brand data, in milliseconds. `0` always fetches fresh.
          # Defaults to 90 days (7776000000 ms). Values above 1 year (31536000000 ms) are
          # capped at 1 year.
          sig { returns(T.nilable(Integer)) }
          attr_reader :max_age_ms

          sig { params(max_age_ms: Integer).void }
          attr_writer :max_age_ms

          # Skip slower enrichment steps for a faster, less detailed response.
          sig { returns(T.nilable(T::Boolean)) }
          attr_reader :max_speed

          sig { params(max_speed: T::Boolean).void }
          attr_writer :max_speed

          # Access policy IDs to apply; each URL must pass all of them. Requires access
          # policies enabled for your organization; otherwise returns
          # `ACCESS_POLICIES_NOT_ENABLED`.
          sig { returns(T.nilable(T::Array[String])) }
          attr_reader :policies

          sig { params(policies: T::Array[String]).void }
          attr_writer :policies

          # Labels for this request. Filter usage and request logs by them in the dashboard
          # or with `GET /org/logs`.
          sig { returns(T.nilable(T::Array[String])) }
          attr_reader :tags

          sig { params(tags: T::Array[String]).void }
          attr_writer :tags

          # Stock exchange code, such as `NASDAQ` or `LSE`.
          sig do
            returns(
              T.nilable(
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::OrSymbol
              )
            )
          end
          attr_reader :ticker_exchange

          sig do
            params(
              ticker_exchange:
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::OrSymbol
            ).void
          end
          attr_writer :ticker_exchange

          # Request deadline and what to return when it passes.
          sig do
            returns(
              T.nilable(
                ContextDev::BrandLookupParams::Body::ByTicker::TimeoutOpts
              )
            )
          end
          attr_reader :timeout_opts

          sig do
            params(
              timeout_opts:
                ContextDev::BrandLookupParams::Body::ByTicker::TimeoutOpts::OrHash
            ).void
          end
          attr_writer :timeout_opts

          # `enabled` turns off request logs and traces and keeps request and response
          # content out of usage logs. Brand data and hosted assets may still be stored.
          # Returns 403 `ZDR_NOT_ENABLED` unless your organization has ZDR.
          sig do
            returns(
              T.nilable(
                ContextDev::BrandLookupParams::Body::ByTicker::Zdr::OrSymbol
              )
            )
          end
          attr_reader :zdr

          sig do
            params(
              zdr: ContextDev::BrandLookupParams::Body::ByTicker::Zdr::OrSymbol
            ).void
          end
          attr_writer :zdr

          # Look up a publicly traded company by stock ticker.
          sig do
            params(
              ticker: String,
              force_language:
                T.nilable(
                  ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::OrSymbol
                ),
              max_age_ms: Integer,
              max_speed: T::Boolean,
              policies: T::Array[String],
              tags: T::Array[String],
              ticker_exchange:
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::OrSymbol,
              timeout_opts:
                ContextDev::BrandLookupParams::Body::ByTicker::TimeoutOpts::OrHash,
              zdr: ContextDev::BrandLookupParams::Body::ByTicker::Zdr::OrSymbol,
              type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # Stock ticker symbol, such as `AAPL`.
            ticker:,
            # Translate the brand's `title`, `description`, and `slogan` into this language.
            force_language: nil,
            # Maximum age of cached brand data, in milliseconds. `0` always fetches fresh.
            # Defaults to 90 days (7776000000 ms). Values above 1 year (31536000000 ms) are
            # capped at 1 year.
            max_age_ms: nil,
            # Skip slower enrichment steps for a faster, less detailed response.
            max_speed: nil,
            # Access policy IDs to apply; each URL must pass all of them. Requires access
            # policies enabled for your organization; otherwise returns
            # `ACCESS_POLICIES_NOT_ENABLED`.
            policies: nil,
            # Labels for this request. Filter usage and request logs by them in the dashboard
            # or with `GET /org/logs`.
            tags: nil,
            # Stock exchange code, such as `NASDAQ` or `LSE`.
            ticker_exchange: nil,
            # Request deadline and what to return when it passes.
            timeout_opts: nil,
            # `enabled` turns off request logs and traces and keeps request and response
            # content out of usage logs. Brand data and hosted assets may still be stored.
            # Returns 403 `ZDR_NOT_ENABLED` unless your organization has ZDR.
            zdr: nil,
            # Set to `by_ticker` to look up a brand by stock ticker.
            type: :by_ticker
          )
          end

          sig do
            override.returns(
              {
                ticker: String,
                type: Symbol,
                force_language:
                  T.nilable(
                    ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::OrSymbol
                  ),
                max_age_ms: Integer,
                max_speed: T::Boolean,
                policies: T::Array[String],
                tags: T::Array[String],
                ticker_exchange:
                  ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::OrSymbol,
                timeout_opts:
                  ContextDev::BrandLookupParams::Body::ByTicker::TimeoutOpts,
                zdr:
                  ContextDev::BrandLookupParams::Body::ByTicker::Zdr::OrSymbol
              }
            )
          end
          def to_hash
          end

          # Translate the brand's `title`, `description`, and `slogan` into this language.
          module ForceLanguage
            extend ContextDev::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            AFRIKAANS =
              T.let(
                :afrikaans,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            ALBANIAN =
              T.let(
                :albanian,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            AMHARIC =
              T.let(
                :amharic,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            ARABIC =
              T.let(
                :arabic,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            ARMENIAN =
              T.let(
                :armenian,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            ASSAMESE =
              T.let(
                :assamese,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            AYMARA =
              T.let(
                :aymara,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            AZERI =
              T.let(
                :azeri,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            BASQUE =
              T.let(
                :basque,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            BELARUSIAN =
              T.let(
                :belarusian,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            BENGALI =
              T.let(
                :bengali,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            BOSNIAN =
              T.let(
                :bosnian,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            BULGARIAN =
              T.let(
                :bulgarian,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            BURMESE =
              T.let(
                :burmese,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            CANTONESE =
              T.let(
                :cantonese,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            CATALAN =
              T.let(
                :catalan,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            CEBUANO =
              T.let(
                :cebuano,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            CHINESE =
              T.let(
                :chinese,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            CORSICAN =
              T.let(
                :corsican,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            CROATIAN =
              T.let(
                :croatian,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            CZECH =
              T.let(
                :czech,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            DANISH =
              T.let(
                :danish,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            DUTCH =
              T.let(
                :dutch,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            ENGLISH =
              T.let(
                :english,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            ESPERANTO =
              T.let(
                :esperanto,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            ESTONIAN =
              T.let(
                :estonian,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            FARSI =
              T.let(
                :farsi,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            FIJIAN =
              T.let(
                :fijian,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            FINNISH =
              T.let(
                :finnish,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            FRENCH =
              T.let(
                :french,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            GALICIAN =
              T.let(
                :galician,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            GEORGIAN =
              T.let(
                :georgian,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            GERMAN =
              T.let(
                :german,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            GREEK =
              T.let(
                :greek,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            GUARANI =
              T.let(
                :guarani,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            GUJARATI =
              T.let(
                :gujarati,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            HAITIAN_CREOLE =
              T.let(
                :"haitian-creole",
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            HAUSA =
              T.let(
                :hausa,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            HAWAIIAN =
              T.let(
                :hawaiian,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            HEBREW =
              T.let(
                :hebrew,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            HINDI =
              T.let(
                :hindi,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            HMONG =
              T.let(
                :hmong,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            HUNGARIAN =
              T.let(
                :hungarian,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            ICELANDIC =
              T.let(
                :icelandic,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            IGBO =
              T.let(
                :igbo,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            INDONESIAN =
              T.let(
                :indonesian,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            IRISH =
              T.let(
                :irish,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            ITALIAN =
              T.let(
                :italian,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            JAPANESE =
              T.let(
                :japanese,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            JAVANESE =
              T.let(
                :javanese,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            KANNADA =
              T.let(
                :kannada,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            KAZAKH =
              T.let(
                :kazakh,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            KHMER =
              T.let(
                :khmer,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            KINYARWANDA =
              T.let(
                :kinyarwanda,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            KOREAN =
              T.let(
                :korean,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            KURDISH =
              T.let(
                :kurdish,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            KYRGYZ =
              T.let(
                :kyrgyz,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            LAO =
              T.let(
                :lao,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            LATIN =
              T.let(
                :latin,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            LATVIAN =
              T.let(
                :latvian,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            LINGALA =
              T.let(
                :lingala,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            LITHUANIAN =
              T.let(
                :lithuanian,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            LUXEMBOURGISH =
              T.let(
                :luxembourgish,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            MACEDONIAN =
              T.let(
                :macedonian,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            MALAGASY =
              T.let(
                :malagasy,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            MALAY =
              T.let(
                :malay,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            MALAYALAM =
              T.let(
                :malayalam,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            MALTESE =
              T.let(
                :maltese,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            MAORI =
              T.let(
                :maori,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            MARATHI =
              T.let(
                :marathi,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            MONGOLIAN =
              T.let(
                :mongolian,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            NEPALI =
              T.let(
                :nepali,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            NORWEGIAN =
              T.let(
                :norwegian,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            ODIA =
              T.let(
                :odia,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            OROMO =
              T.let(
                :oromo,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            PASHTO =
              T.let(
                :pashto,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            PIDGIN =
              T.let(
                :pidgin,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            POLISH =
              T.let(
                :polish,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            PORTUGUESE =
              T.let(
                :portuguese,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            PUNJABI =
              T.let(
                :punjabi,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            QUECHUA =
              T.let(
                :quechua,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            ROMANIAN =
              T.let(
                :romanian,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            RUSSIAN =
              T.let(
                :russian,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            SAMOAN =
              T.let(
                :samoan,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            SCOTTISH_GAELIC =
              T.let(
                :"scottish-gaelic",
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            SERBIAN =
              T.let(
                :serbian,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            SESOTHO =
              T.let(
                :sesotho,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            SHONA =
              T.let(
                :shona,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            SINDHI =
              T.let(
                :sindhi,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            SINHALA =
              T.let(
                :sinhala,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            SLOVAK =
              T.let(
                :slovak,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            SLOVENE =
              T.let(
                :slovene,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            SOMALI =
              T.let(
                :somali,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            SPANISH =
              T.let(
                :spanish,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            SUNDANESE =
              T.let(
                :sundanese,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            SWAHILI =
              T.let(
                :swahili,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            SWEDISH =
              T.let(
                :swedish,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            TAGALOG =
              T.let(
                :tagalog,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            TAJIK =
              T.let(
                :tajik,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            TAMIL =
              T.let(
                :tamil,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            TATAR =
              T.let(
                :tatar,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            TELUGU =
              T.let(
                :telugu,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            THAI =
              T.let(
                :thai,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            TIBETAN =
              T.let(
                :tibetan,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            TIGRINYA =
              T.let(
                :tigrinya,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            TONGAN =
              T.let(
                :tongan,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            TSWANA =
              T.let(
                :tswana,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            TURKISH =
              T.let(
                :turkish,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            TURKMEN =
              T.let(
                :turkmen,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            UKRAINIAN =
              T.let(
                :ukrainian,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            URDU =
              T.let(
                :urdu,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            UYGHUR =
              T.let(
                :uyghur,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            UZBEK =
              T.let(
                :uzbek,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            VIETNAMESE =
              T.let(
                :vietnamese,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            WELSH =
              T.let(
                :welsh,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            WOLOF =
              T.let(
                :wolof,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            XHOSA =
              T.let(
                :xhosa,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            YIDDISH =
              T.let(
                :yiddish,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            YORUBA =
              T.let(
                :yoruba,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )
            ZULU =
              T.let(
                :zulu,
                ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  ContextDev::BrandLookupParams::Body::ByTicker::ForceLanguage::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          # Stock exchange code, such as `NASDAQ` or `LSE`.
          module TickerExchange
            extend ContextDev::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            AMEX =
              T.let(
                :AMEX,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )
            AMS =
              T.let(
                :AMS,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )
            AQS =
              T.let(
                :AQS,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )
            ASX =
              T.let(
                :ASX,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )
            ATH =
              T.let(
                :ATH,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )
            BER =
              T.let(
                :BER,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )
            BME =
              T.let(
                :BME,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )
            BRU =
              T.let(
                :BRU,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )
            BSE =
              T.let(
                :BSE,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )
            BUD =
              T.let(
                :BUD,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )
            BUE =
              T.let(
                :BUE,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )
            BVC =
              T.let(
                :BVC,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )
            CBOE =
              T.let(
                :CBOE,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )
            CNQ =
              T.let(
                :CNQ,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )
            CPH =
              T.let(
                :CPH,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )
            DFM =
              T.let(
                :DFM,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )
            DOH =
              T.let(
                :DOH,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )
            DUB =
              T.let(
                :DUB,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )
            DUS =
              T.let(
                :DUS,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )
            DXE =
              T.let(
                :DXE,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )
            EGX =
              T.let(
                :EGX,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )
            FSX =
              T.let(
                :FSX,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )
            HAM =
              T.let(
                :HAM,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )
            HEL =
              T.let(
                :HEL,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )
            HKSE =
              T.let(
                :HKSE,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )
            HOSE =
              T.let(
                :HOSE,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )
            ICE =
              T.let(
                :ICE,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )
            IOB =
              T.let(
                :IOB,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )
            IST =
              T.let(
                :IST,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )
            JKT =
              T.let(
                :JKT,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )
            JNB =
              T.let(
                :JNB,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )
            JPX =
              T.let(
                :JPX,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )
            KLS =
              T.let(
                :KLS,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )
            KOE =
              T.let(
                :KOE,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )
            KSC =
              T.let(
                :KSC,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )
            KUW =
              T.let(
                :KUW,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )
            LIS =
              T.let(
                :LIS,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )
            LSE =
              T.let(
                :LSE,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )
            MCX =
              T.let(
                :MCX,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )
            MEX =
              T.let(
                :MEX,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )
            MIL =
              T.let(
                :MIL,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )
            MUN =
              T.let(
                :MUN,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )
            NASDAQ =
              T.let(
                :NASDAQ,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )
            NEO =
              T.let(
                :NEO,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )
            NSE =
              T.let(
                :NSE,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )
            NYSE =
              T.let(
                :NYSE,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )
            NZE =
              T.let(
                :NZE,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )
            OSL =
              T.let(
                :OSL,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )
            OTC =
              T.let(
                :OTC,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )
            PAR =
              T.let(
                :PAR,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )
            PNK =
              T.let(
                :PNK,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )
            PRA =
              T.let(
                :PRA,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )
            RIS =
              T.let(
                :RIS,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )
            SAO =
              T.let(
                :SAO,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )
            SAU =
              T.let(
                :SAU,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )
            SES =
              T.let(
                :SES,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )
            SET =
              T.let(
                :SET,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )
            SGO =
              T.let(
                :SGO,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )
            SHH =
              T.let(
                :SHH,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )
            SHZ =
              T.let(
                :SHZ,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )
            SIX =
              T.let(
                :SIX,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )
            STO =
              T.let(
                :STO,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )
            STU =
              T.let(
                :STU,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )
            TAI =
              T.let(
                :TAI,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )
            TAL =
              T.let(
                :TAL,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )
            TLV =
              T.let(
                :TLV,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )
            TSX =
              T.let(
                :TSX,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )
            TSXV =
              T.let(
                :TSXV,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )
            TWO =
              T.let(
                :TWO,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )
            VIE =
              T.let(
                :VIE,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )
            WSE =
              T.let(
                :WSE,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )
            XETRA =
              T.let(
                :XETRA,
                ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  ContextDev::BrandLookupParams::Body::ByTicker::TickerExchange::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          class TimeoutOpts < ContextDev::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  ContextDev::BrandLookupParams::Body::ByTicker::TimeoutOpts,
                  ContextDev::Internal::AnyHash
                )
              end

            # Deadline in milliseconds.
            sig { returns(Integer) }
            attr_accessor :milliseconds

            # `fail` returns 408 at the deadline. `return-partial` returns the results
            # collected so far and marks the response as partial.
            sig do
              returns(
                T.nilable(
                  ContextDev::BrandLookupParams::Body::ByTicker::TimeoutOpts::Behavior::OrSymbol
                )
              )
            end
            attr_reader :behavior

            sig do
              params(
                behavior:
                  ContextDev::BrandLookupParams::Body::ByTicker::TimeoutOpts::Behavior::OrSymbol
              ).void
            end
            attr_writer :behavior

            # Request deadline and what to return when it passes.
            sig do
              params(
                milliseconds: Integer,
                behavior:
                  ContextDev::BrandLookupParams::Body::ByTicker::TimeoutOpts::Behavior::OrSymbol
              ).returns(T.attached_class)
            end
            def self.new(
              # Deadline in milliseconds.
              milliseconds:,
              # `fail` returns 408 at the deadline. `return-partial` returns the results
              # collected so far and marks the response as partial.
              behavior: nil
            )
            end

            sig do
              override.returns(
                {
                  milliseconds: Integer,
                  behavior:
                    ContextDev::BrandLookupParams::Body::ByTicker::TimeoutOpts::Behavior::OrSymbol
                }
              )
            end
            def to_hash
            end

            # `fail` returns 408 at the deadline. `return-partial` returns the results
            # collected so far and marks the response as partial.
            module Behavior
              extend ContextDev::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    ContextDev::BrandLookupParams::Body::ByTicker::TimeoutOpts::Behavior
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              FAIL =
                T.let(
                  :fail,
                  ContextDev::BrandLookupParams::Body::ByTicker::TimeoutOpts::Behavior::TaggedSymbol
                )
              RETURN_PARTIAL =
                T.let(
                  :"return-partial",
                  ContextDev::BrandLookupParams::Body::ByTicker::TimeoutOpts::Behavior::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    ContextDev::BrandLookupParams::Body::ByTicker::TimeoutOpts::Behavior::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          # `enabled` turns off request logs and traces and keeps request and response
          # content out of usage logs. Brand data and hosted assets may still be stored.
          # Returns 403 `ZDR_NOT_ENABLED` unless your organization has ZDR.
          module Zdr
            extend ContextDev::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  ContextDev::BrandLookupParams::Body::ByTicker::Zdr
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            ENABLED =
              T.let(
                :enabled,
                ContextDev::BrandLookupParams::Body::ByTicker::Zdr::TaggedSymbol
              )
            DISABLED =
              T.let(
                :disabled,
                ContextDev::BrandLookupParams::Body::ByTicker::Zdr::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  ContextDev::BrandLookupParams::Body::ByTicker::Zdr::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class ByDirectURL < ContextDev::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                ContextDev::BrandLookupParams::Body::ByDirectURL,
                ContextDev::Internal::AnyHash
              )
            end

          # Full `http` or `https` URL of the page to read, such as
          # `https://stripe.com/enterprise`. Only this page is fetched.
          sig { returns(String) }
          attr_accessor :direct_url

          # Set to `by_direct_url` to extract brand data from a single page.
          sig { returns(Symbol) }
          attr_accessor :type

          # Access policy IDs to apply; each URL must pass all of them. Requires access
          # policies enabled for your organization; otherwise returns
          # `ACCESS_POLICIES_NOT_ENABLED`.
          sig { returns(T.nilable(T::Array[String])) }
          attr_reader :policies

          sig { params(policies: T::Array[String]).void }
          attr_writer :policies

          # Labels for this request. Filter usage and request logs by them in the dashboard
          # or with `GET /org/logs`.
          sig { returns(T.nilable(T::Array[String])) }
          attr_reader :tags

          sig { params(tags: T::Array[String]).void }
          attr_writer :tags

          # Request deadline and what to return when it passes.
          sig do
            returns(
              T.nilable(
                ContextDev::BrandLookupParams::Body::ByDirectURL::TimeoutOpts
              )
            )
          end
          attr_reader :timeout_opts

          sig do
            params(
              timeout_opts:
                ContextDev::BrandLookupParams::Body::ByDirectURL::TimeoutOpts::OrHash
            ).void
          end
          attr_writer :timeout_opts

          # `enabled` turns off request logs and traces and keeps request and response
          # content out of usage logs. Brand data and hosted assets may still be stored.
          # Returns 403 `ZDR_NOT_ENABLED` unless your organization has ZDR.
          sig do
            returns(
              T.nilable(
                ContextDev::BrandLookupParams::Body::ByDirectURL::Zdr::OrSymbol
              )
            )
          end
          attr_reader :zdr

          sig do
            params(
              zdr:
                ContextDev::BrandLookupParams::Body::ByDirectURL::Zdr::OrSymbol
            ).void
          end
          attr_writer :zdr

          # Extract brand data from a single page. Only that URL is read, and no data from
          # other sources is added.
          sig do
            params(
              direct_url: String,
              policies: T::Array[String],
              tags: T::Array[String],
              timeout_opts:
                ContextDev::BrandLookupParams::Body::ByDirectURL::TimeoutOpts::OrHash,
              zdr:
                ContextDev::BrandLookupParams::Body::ByDirectURL::Zdr::OrSymbol,
              type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # Full `http` or `https` URL of the page to read, such as
            # `https://stripe.com/enterprise`. Only this page is fetched.
            direct_url:,
            # Access policy IDs to apply; each URL must pass all of them. Requires access
            # policies enabled for your organization; otherwise returns
            # `ACCESS_POLICIES_NOT_ENABLED`.
            policies: nil,
            # Labels for this request. Filter usage and request logs by them in the dashboard
            # or with `GET /org/logs`.
            tags: nil,
            # Request deadline and what to return when it passes.
            timeout_opts: nil,
            # `enabled` turns off request logs and traces and keeps request and response
            # content out of usage logs. Brand data and hosted assets may still be stored.
            # Returns 403 `ZDR_NOT_ENABLED` unless your organization has ZDR.
            zdr: nil,
            # Set to `by_direct_url` to extract brand data from a single page.
            type: :by_direct_url
          )
          end

          sig do
            override.returns(
              {
                direct_url: String,
                type: Symbol,
                policies: T::Array[String],
                tags: T::Array[String],
                timeout_opts:
                  ContextDev::BrandLookupParams::Body::ByDirectURL::TimeoutOpts,
                zdr:
                  ContextDev::BrandLookupParams::Body::ByDirectURL::Zdr::OrSymbol
              }
            )
          end
          def to_hash
          end

          class TimeoutOpts < ContextDev::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  ContextDev::BrandLookupParams::Body::ByDirectURL::TimeoutOpts,
                  ContextDev::Internal::AnyHash
                )
              end

            # Deadline in milliseconds.
            sig { returns(Integer) }
            attr_accessor :milliseconds

            # `fail` returns 408 at the deadline. `return-partial` returns the results
            # collected so far and marks the response as partial.
            sig do
              returns(
                T.nilable(
                  ContextDev::BrandLookupParams::Body::ByDirectURL::TimeoutOpts::Behavior::OrSymbol
                )
              )
            end
            attr_reader :behavior

            sig do
              params(
                behavior:
                  ContextDev::BrandLookupParams::Body::ByDirectURL::TimeoutOpts::Behavior::OrSymbol
              ).void
            end
            attr_writer :behavior

            # Request deadline and what to return when it passes.
            sig do
              params(
                milliseconds: Integer,
                behavior:
                  ContextDev::BrandLookupParams::Body::ByDirectURL::TimeoutOpts::Behavior::OrSymbol
              ).returns(T.attached_class)
            end
            def self.new(
              # Deadline in milliseconds.
              milliseconds:,
              # `fail` returns 408 at the deadline. `return-partial` returns the results
              # collected so far and marks the response as partial.
              behavior: nil
            )
            end

            sig do
              override.returns(
                {
                  milliseconds: Integer,
                  behavior:
                    ContextDev::BrandLookupParams::Body::ByDirectURL::TimeoutOpts::Behavior::OrSymbol
                }
              )
            end
            def to_hash
            end

            # `fail` returns 408 at the deadline. `return-partial` returns the results
            # collected so far and marks the response as partial.
            module Behavior
              extend ContextDev::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    ContextDev::BrandLookupParams::Body::ByDirectURL::TimeoutOpts::Behavior
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              FAIL =
                T.let(
                  :fail,
                  ContextDev::BrandLookupParams::Body::ByDirectURL::TimeoutOpts::Behavior::TaggedSymbol
                )
              RETURN_PARTIAL =
                T.let(
                  :"return-partial",
                  ContextDev::BrandLookupParams::Body::ByDirectURL::TimeoutOpts::Behavior::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    ContextDev::BrandLookupParams::Body::ByDirectURL::TimeoutOpts::Behavior::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          # `enabled` turns off request logs and traces and keeps request and response
          # content out of usage logs. Brand data and hosted assets may still be stored.
          # Returns 403 `ZDR_NOT_ENABLED` unless your organization has ZDR.
          module Zdr
            extend ContextDev::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  ContextDev::BrandLookupParams::Body::ByDirectURL::Zdr
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            ENABLED =
              T.let(
                :enabled,
                ContextDev::BrandLookupParams::Body::ByDirectURL::Zdr::TaggedSymbol
              )
            DISABLED =
              T.let(
                :disabled,
                ContextDev::BrandLookupParams::Body::ByDirectURL::Zdr::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  ContextDev::BrandLookupParams::Body::ByDirectURL::Zdr::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class ByTransaction < ContextDev::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                ContextDev::BrandLookupParams::Body::ByTransaction,
                ContextDev::Internal::AnyHash
              )
            end

          # Transaction descriptor from a card or bank statement, such as `SQ *COFFEE SHOP`.
          sig { returns(String) }
          attr_accessor :transaction_info

          # Set to `by_transaction` to identify the merchant behind a transaction
          # descriptor.
          sig { returns(Symbol) }
          attr_accessor :type

          # City where the transaction took place. Brands in this city are preferred.
          sig { returns(T.nilable(String)) }
          attr_reader :city

          sig { params(city: String).void }
          attr_writer :city

          # Lowercase ISO 3166-1 alpha-2 country code, such as `us`.
          sig do
            returns(
              T.nilable(
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::OrSymbol
              )
            )
          end
          attr_reader :country

          sig do
            params(
              country:
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::OrSymbol
            ).void
          end
          attr_writer :country

          # Translate the brand's `title`, `description`, and `slogan` into this language.
          sig do
            returns(
              T.nilable(
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::OrSymbol
              )
            )
          end
          attr_accessor :force_language

          # Run extra verification so the returned brand matches the transaction with high
          # confidence.
          sig { returns(T.nilable(T::Boolean)) }
          attr_reader :high_confidence_only

          sig { params(high_confidence_only: T::Boolean).void }
          attr_writer :high_confidence_only

          # Skip slower enrichment steps for a faster, less detailed response.
          sig { returns(T.nilable(T::Boolean)) }
          attr_reader :max_speed

          sig { params(max_speed: T::Boolean).void }
          attr_writer :max_speed

          # Merchant Category Code (MCC) from the transaction. Helps identify the type of
          # business.
          sig do
            returns(
              T.nilable(
                ContextDev::BrandLookupParams::Body::ByTransaction::Mcc::Variants
              )
            )
          end
          attr_reader :mcc

          sig do
            params(
              mcc:
                ContextDev::BrandLookupParams::Body::ByTransaction::Mcc::Variants
            ).void
          end
          attr_writer :mcc

          # Merchant phone number from the transaction. Helps confirm the match.
          sig do
            returns(
              T.nilable(
                ContextDev::BrandLookupParams::Body::ByTransaction::Phone::Variants
              )
            )
          end
          attr_reader :phone

          sig do
            params(
              phone:
                ContextDev::BrandLookupParams::Body::ByTransaction::Phone::Variants
            ).void
          end
          attr_writer :phone

          # Access policy IDs to apply; each URL must pass all of them. Requires access
          # policies enabled for your organization; otherwise returns
          # `ACCESS_POLICIES_NOT_ENABLED`.
          sig { returns(T.nilable(T::Array[String])) }
          attr_reader :policies

          sig { params(policies: T::Array[String]).void }
          attr_writer :policies

          # Labels for this request. Filter usage and request logs by them in the dashboard
          # or with `GET /org/logs`.
          sig { returns(T.nilable(T::Array[String])) }
          attr_reader :tags

          sig { params(tags: T::Array[String]).void }
          attr_writer :tags

          # Request deadline and what to return when it passes.
          sig do
            returns(
              T.nilable(
                ContextDev::BrandLookupParams::Body::ByTransaction::TimeoutOpts
              )
            )
          end
          attr_reader :timeout_opts

          sig do
            params(
              timeout_opts:
                ContextDev::BrandLookupParams::Body::ByTransaction::TimeoutOpts::OrHash
            ).void
          end
          attr_writer :timeout_opts

          # `enabled` turns off request logs and traces and keeps request and response
          # content out of usage logs. Brand data and hosted assets may still be stored.
          # Returns 403 `ZDR_NOT_ENABLED` unless your organization has ZDR.
          sig do
            returns(
              T.nilable(
                ContextDev::BrandLookupParams::Body::ByTransaction::Zdr::OrSymbol
              )
            )
          end
          attr_reader :zdr

          sig do
            params(
              zdr:
                ContextDev::BrandLookupParams::Body::ByTransaction::Zdr::OrSymbol
            ).void
          end
          attr_writer :zdr

          # Identify the merchant behind a card or bank transaction descriptor.
          sig do
            params(
              transaction_info: String,
              city: String,
              country:
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::OrSymbol,
              force_language:
                T.nilable(
                  ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::OrSymbol
                ),
              high_confidence_only: T::Boolean,
              max_speed: T::Boolean,
              mcc:
                ContextDev::BrandLookupParams::Body::ByTransaction::Mcc::Variants,
              phone:
                ContextDev::BrandLookupParams::Body::ByTransaction::Phone::Variants,
              policies: T::Array[String],
              tags: T::Array[String],
              timeout_opts:
                ContextDev::BrandLookupParams::Body::ByTransaction::TimeoutOpts::OrHash,
              zdr:
                ContextDev::BrandLookupParams::Body::ByTransaction::Zdr::OrSymbol,
              type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # Transaction descriptor from a card or bank statement, such as `SQ *COFFEE SHOP`.
            transaction_info:,
            # City where the transaction took place. Brands in this city are preferred.
            city: nil,
            # Lowercase ISO 3166-1 alpha-2 country code, such as `us`.
            country: nil,
            # Translate the brand's `title`, `description`, and `slogan` into this language.
            force_language: nil,
            # Run extra verification so the returned brand matches the transaction with high
            # confidence.
            high_confidence_only: nil,
            # Skip slower enrichment steps for a faster, less detailed response.
            max_speed: nil,
            # Merchant Category Code (MCC) from the transaction. Helps identify the type of
            # business.
            mcc: nil,
            # Merchant phone number from the transaction. Helps confirm the match.
            phone: nil,
            # Access policy IDs to apply; each URL must pass all of them. Requires access
            # policies enabled for your organization; otherwise returns
            # `ACCESS_POLICIES_NOT_ENABLED`.
            policies: nil,
            # Labels for this request. Filter usage and request logs by them in the dashboard
            # or with `GET /org/logs`.
            tags: nil,
            # Request deadline and what to return when it passes.
            timeout_opts: nil,
            # `enabled` turns off request logs and traces and keeps request and response
            # content out of usage logs. Brand data and hosted assets may still be stored.
            # Returns 403 `ZDR_NOT_ENABLED` unless your organization has ZDR.
            zdr: nil,
            # Set to `by_transaction` to identify the merchant behind a transaction
            # descriptor.
            type: :by_transaction
          )
          end

          sig do
            override.returns(
              {
                transaction_info: String,
                type: Symbol,
                city: String,
                country:
                  ContextDev::BrandLookupParams::Body::ByTransaction::Country::OrSymbol,
                force_language:
                  T.nilable(
                    ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::OrSymbol
                  ),
                high_confidence_only: T::Boolean,
                max_speed: T::Boolean,
                mcc:
                  ContextDev::BrandLookupParams::Body::ByTransaction::Mcc::Variants,
                phone:
                  ContextDev::BrandLookupParams::Body::ByTransaction::Phone::Variants,
                policies: T::Array[String],
                tags: T::Array[String],
                timeout_opts:
                  ContextDev::BrandLookupParams::Body::ByTransaction::TimeoutOpts,
                zdr:
                  ContextDev::BrandLookupParams::Body::ByTransaction::Zdr::OrSymbol
              }
            )
          end
          def to_hash
          end

          # Lowercase ISO 3166-1 alpha-2 country code, such as `us`.
          module Country
            extend ContextDev::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  ContextDev::BrandLookupParams::Body::ByTransaction::Country
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            AF =
              T.let(
                :af,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            AL =
              T.let(
                :al,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            DZ =
              T.let(
                :dz,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            AS =
              T.let(
                :as,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            AD =
              T.let(
                :ad,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            AO =
              T.let(
                :ao,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            AI =
              T.let(
                :ai,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            AQ =
              T.let(
                :aq,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            AG =
              T.let(
                :ag,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            AR =
              T.let(
                :ar,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            AM =
              T.let(
                :am,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            AW =
              T.let(
                :aw,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            AU =
              T.let(
                :au,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            AT =
              T.let(
                :at,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            AZ =
              T.let(
                :az,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            BS =
              T.let(
                :bs,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            BH =
              T.let(
                :bh,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            BD =
              T.let(
                :bd,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            BB =
              T.let(
                :bb,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            BY =
              T.let(
                :by,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            BE =
              T.let(
                :be,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            BZ =
              T.let(
                :bz,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            BJ =
              T.let(
                :bj,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            BM =
              T.let(
                :bm,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            BT =
              T.let(
                :bt,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            BO =
              T.let(
                :bo,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            BA =
              T.let(
                :ba,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            BW =
              T.let(
                :bw,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            BV =
              T.let(
                :bv,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            BR =
              T.let(
                :br,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            IO =
              T.let(
                :io,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            BN =
              T.let(
                :bn,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            BG =
              T.let(
                :bg,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            BF =
              T.let(
                :bf,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            BI =
              T.let(
                :bi,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            KH =
              T.let(
                :kh,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            CM =
              T.let(
                :cm,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            CA =
              T.let(
                :ca,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            CV =
              T.let(
                :cv,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            KY =
              T.let(
                :ky,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            CF =
              T.let(
                :cf,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            TD =
              T.let(
                :td,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            CL =
              T.let(
                :cl,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            CN =
              T.let(
                :cn,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            CX =
              T.let(
                :cx,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            CC =
              T.let(
                :cc,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            CO =
              T.let(
                :co,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            KM =
              T.let(
                :km,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            CG =
              T.let(
                :cg,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            CD =
              T.let(
                :cd,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            CK =
              T.let(
                :ck,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            CR =
              T.let(
                :cr,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            CI =
              T.let(
                :ci,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            HR =
              T.let(
                :hr,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            CU =
              T.let(
                :cu,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            CY =
              T.let(
                :cy,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            CZ =
              T.let(
                :cz,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            DK =
              T.let(
                :dk,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            DJ =
              T.let(
                :dj,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            DM =
              T.let(
                :dm,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            DO =
              T.let(
                :do,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            EC =
              T.let(
                :ec,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            EG =
              T.let(
                :eg,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            SV =
              T.let(
                :sv,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            GQ =
              T.let(
                :gq,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            ER =
              T.let(
                :er,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            EE =
              T.let(
                :ee,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            ET =
              T.let(
                :et,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            FK =
              T.let(
                :fk,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            FO =
              T.let(
                :fo,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            FJ =
              T.let(
                :fj,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            FI =
              T.let(
                :fi,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            FR =
              T.let(
                :fr,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            GF =
              T.let(
                :gf,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            PF =
              T.let(
                :pf,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            TF =
              T.let(
                :tf,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            GA =
              T.let(
                :ga,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            GM =
              T.let(
                :gm,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            GE =
              T.let(
                :ge,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            DE =
              T.let(
                :de,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            GH =
              T.let(
                :gh,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            GI =
              T.let(
                :gi,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            GR =
              T.let(
                :gr,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            GL =
              T.let(
                :gl,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            GD =
              T.let(
                :gd,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            GP =
              T.let(
                :gp,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            GU =
              T.let(
                :gu,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            GT =
              T.let(
                :gt,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            GN =
              T.let(
                :gn,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            GW =
              T.let(
                :gw,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            GY =
              T.let(
                :gy,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            HT =
              T.let(
                :ht,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            HM =
              T.let(
                :hm,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            VA =
              T.let(
                :va,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            HN =
              T.let(
                :hn,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            HK =
              T.let(
                :hk,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            HU =
              T.let(
                :hu,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            IS =
              T.let(
                :is,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            IN =
              T.let(
                :in,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            ID =
              T.let(
                :id,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            IR =
              T.let(
                :ir,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            IQ =
              T.let(
                :iq,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            IE =
              T.let(
                :ie,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            IL =
              T.let(
                :il,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            IT =
              T.let(
                :it,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            JM =
              T.let(
                :jm,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            JP =
              T.let(
                :jp,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            JO =
              T.let(
                :jo,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            KZ =
              T.let(
                :kz,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            KE =
              T.let(
                :ke,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            KI =
              T.let(
                :ki,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            KP =
              T.let(
                :kp,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            KR =
              T.let(
                :kr,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            KW =
              T.let(
                :kw,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            KG =
              T.let(
                :kg,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            LA =
              T.let(
                :la,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            LV =
              T.let(
                :lv,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            LB =
              T.let(
                :lb,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            LS =
              T.let(
                :ls,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            LR =
              T.let(
                :lr,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            LY =
              T.let(
                :ly,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            LI =
              T.let(
                :li,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            LT =
              T.let(
                :lt,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            LU =
              T.let(
                :lu,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            MO =
              T.let(
                :mo,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            MK =
              T.let(
                :mk,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            MG =
              T.let(
                :mg,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            MW =
              T.let(
                :mw,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            MY =
              T.let(
                :my,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            MV =
              T.let(
                :mv,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            ML =
              T.let(
                :ml,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            MT =
              T.let(
                :mt,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            MH =
              T.let(
                :mh,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            MQ =
              T.let(
                :mq,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            MR =
              T.let(
                :mr,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            MU =
              T.let(
                :mu,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            YT =
              T.let(
                :yt,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            MX =
              T.let(
                :mx,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            FM =
              T.let(
                :fm,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            MD =
              T.let(
                :md,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            MC =
              T.let(
                :mc,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            MN =
              T.let(
                :mn,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            MS =
              T.let(
                :ms,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            MA =
              T.let(
                :ma,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            MZ =
              T.let(
                :mz,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            MM =
              T.let(
                :mm,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            NA =
              T.let(
                :na,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            NR =
              T.let(
                :nr,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            NP =
              T.let(
                :np,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            NL =
              T.let(
                :nl,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            AN =
              T.let(
                :an,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            NC =
              T.let(
                :nc,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            NZ =
              T.let(
                :nz,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            NI =
              T.let(
                :ni,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            NE =
              T.let(
                :ne,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            NG =
              T.let(
                :ng,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            NU =
              T.let(
                :nu,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            NF =
              T.let(
                :nf,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            MP =
              T.let(
                :mp,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            NO =
              T.let(
                :no,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            OM =
              T.let(
                :om,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            PK =
              T.let(
                :pk,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            PW =
              T.let(
                :pw,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            PS =
              T.let(
                :ps,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            PA =
              T.let(
                :pa,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            PG =
              T.let(
                :pg,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            PY =
              T.let(
                :py,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            PE =
              T.let(
                :pe,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            PH =
              T.let(
                :ph,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            PN =
              T.let(
                :pn,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            PL =
              T.let(
                :pl,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            PT =
              T.let(
                :pt,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            PR =
              T.let(
                :pr,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            QA =
              T.let(
                :qa,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            RE =
              T.let(
                :re,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            RO =
              T.let(
                :ro,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            RU =
              T.let(
                :ru,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            RW =
              T.let(
                :rw,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            SH =
              T.let(
                :sh,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            KN =
              T.let(
                :kn,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            LC =
              T.let(
                :lc,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            PM =
              T.let(
                :pm,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            VC =
              T.let(
                :vc,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            WS =
              T.let(
                :ws,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            SM =
              T.let(
                :sm,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            ST =
              T.let(
                :st,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            SA =
              T.let(
                :sa,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            SN =
              T.let(
                :sn,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            RS =
              T.let(
                :rs,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            SC =
              T.let(
                :sc,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            SL =
              T.let(
                :sl,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            SG =
              T.let(
                :sg,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            SK =
              T.let(
                :sk,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            SI =
              T.let(
                :si,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            SB =
              T.let(
                :sb,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            SO =
              T.let(
                :so,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            ZA =
              T.let(
                :za,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            GS =
              T.let(
                :gs,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            ES =
              T.let(
                :es,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            LK =
              T.let(
                :lk,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            SD =
              T.let(
                :sd,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            SR =
              T.let(
                :sr,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            SJ =
              T.let(
                :sj,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            SZ =
              T.let(
                :sz,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            SE =
              T.let(
                :se,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            CH =
              T.let(
                :ch,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            SY =
              T.let(
                :sy,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            TW =
              T.let(
                :tw,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            TJ =
              T.let(
                :tj,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            TZ =
              T.let(
                :tz,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            TH =
              T.let(
                :th,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            TL =
              T.let(
                :tl,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            TG =
              T.let(
                :tg,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            TK =
              T.let(
                :tk,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            TO =
              T.let(
                :to,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            TT =
              T.let(
                :tt,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            TN =
              T.let(
                :tn,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            TR =
              T.let(
                :tr,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            TM =
              T.let(
                :tm,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            TC =
              T.let(
                :tc,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            TV =
              T.let(
                :tv,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            UG =
              T.let(
                :ug,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            UA =
              T.let(
                :ua,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            AE =
              T.let(
                :ae,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            GB =
              T.let(
                :gb,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            US =
              T.let(
                :us,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            UM =
              T.let(
                :um,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            UY =
              T.let(
                :uy,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            UZ =
              T.let(
                :uz,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            VU =
              T.let(
                :vu,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            VE =
              T.let(
                :ve,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            VN =
              T.let(
                :vn,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            VG =
              T.let(
                :vg,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            VI =
              T.let(
                :vi,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            WF =
              T.let(
                :wf,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            EH =
              T.let(
                :eh,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            YE =
              T.let(
                :ye,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            ZM =
              T.let(
                :zm,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )
            ZW =
              T.let(
                :zw,
                ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  ContextDev::BrandLookupParams::Body::ByTransaction::Country::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          # Translate the brand's `title`, `description`, and `slogan` into this language.
          module ForceLanguage
            extend ContextDev::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            AFRIKAANS =
              T.let(
                :afrikaans,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            ALBANIAN =
              T.let(
                :albanian,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            AMHARIC =
              T.let(
                :amharic,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            ARABIC =
              T.let(
                :arabic,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            ARMENIAN =
              T.let(
                :armenian,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            ASSAMESE =
              T.let(
                :assamese,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            AYMARA =
              T.let(
                :aymara,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            AZERI =
              T.let(
                :azeri,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            BASQUE =
              T.let(
                :basque,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            BELARUSIAN =
              T.let(
                :belarusian,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            BENGALI =
              T.let(
                :bengali,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            BOSNIAN =
              T.let(
                :bosnian,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            BULGARIAN =
              T.let(
                :bulgarian,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            BURMESE =
              T.let(
                :burmese,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            CANTONESE =
              T.let(
                :cantonese,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            CATALAN =
              T.let(
                :catalan,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            CEBUANO =
              T.let(
                :cebuano,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            CHINESE =
              T.let(
                :chinese,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            CORSICAN =
              T.let(
                :corsican,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            CROATIAN =
              T.let(
                :croatian,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            CZECH =
              T.let(
                :czech,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            DANISH =
              T.let(
                :danish,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            DUTCH =
              T.let(
                :dutch,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            ENGLISH =
              T.let(
                :english,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            ESPERANTO =
              T.let(
                :esperanto,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            ESTONIAN =
              T.let(
                :estonian,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            FARSI =
              T.let(
                :farsi,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            FIJIAN =
              T.let(
                :fijian,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            FINNISH =
              T.let(
                :finnish,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            FRENCH =
              T.let(
                :french,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            GALICIAN =
              T.let(
                :galician,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            GEORGIAN =
              T.let(
                :georgian,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            GERMAN =
              T.let(
                :german,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            GREEK =
              T.let(
                :greek,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            GUARANI =
              T.let(
                :guarani,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            GUJARATI =
              T.let(
                :gujarati,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            HAITIAN_CREOLE =
              T.let(
                :"haitian-creole",
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            HAUSA =
              T.let(
                :hausa,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            HAWAIIAN =
              T.let(
                :hawaiian,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            HEBREW =
              T.let(
                :hebrew,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            HINDI =
              T.let(
                :hindi,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            HMONG =
              T.let(
                :hmong,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            HUNGARIAN =
              T.let(
                :hungarian,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            ICELANDIC =
              T.let(
                :icelandic,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            IGBO =
              T.let(
                :igbo,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            INDONESIAN =
              T.let(
                :indonesian,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            IRISH =
              T.let(
                :irish,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            ITALIAN =
              T.let(
                :italian,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            JAPANESE =
              T.let(
                :japanese,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            JAVANESE =
              T.let(
                :javanese,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            KANNADA =
              T.let(
                :kannada,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            KAZAKH =
              T.let(
                :kazakh,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            KHMER =
              T.let(
                :khmer,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            KINYARWANDA =
              T.let(
                :kinyarwanda,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            KOREAN =
              T.let(
                :korean,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            KURDISH =
              T.let(
                :kurdish,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            KYRGYZ =
              T.let(
                :kyrgyz,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            LAO =
              T.let(
                :lao,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            LATIN =
              T.let(
                :latin,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            LATVIAN =
              T.let(
                :latvian,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            LINGALA =
              T.let(
                :lingala,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            LITHUANIAN =
              T.let(
                :lithuanian,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            LUXEMBOURGISH =
              T.let(
                :luxembourgish,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            MACEDONIAN =
              T.let(
                :macedonian,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            MALAGASY =
              T.let(
                :malagasy,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            MALAY =
              T.let(
                :malay,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            MALAYALAM =
              T.let(
                :malayalam,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            MALTESE =
              T.let(
                :maltese,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            MAORI =
              T.let(
                :maori,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            MARATHI =
              T.let(
                :marathi,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            MONGOLIAN =
              T.let(
                :mongolian,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            NEPALI =
              T.let(
                :nepali,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            NORWEGIAN =
              T.let(
                :norwegian,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            ODIA =
              T.let(
                :odia,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            OROMO =
              T.let(
                :oromo,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            PASHTO =
              T.let(
                :pashto,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            PIDGIN =
              T.let(
                :pidgin,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            POLISH =
              T.let(
                :polish,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            PORTUGUESE =
              T.let(
                :portuguese,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            PUNJABI =
              T.let(
                :punjabi,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            QUECHUA =
              T.let(
                :quechua,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            ROMANIAN =
              T.let(
                :romanian,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            RUSSIAN =
              T.let(
                :russian,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            SAMOAN =
              T.let(
                :samoan,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            SCOTTISH_GAELIC =
              T.let(
                :"scottish-gaelic",
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            SERBIAN =
              T.let(
                :serbian,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            SESOTHO =
              T.let(
                :sesotho,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            SHONA =
              T.let(
                :shona,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            SINDHI =
              T.let(
                :sindhi,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            SINHALA =
              T.let(
                :sinhala,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            SLOVAK =
              T.let(
                :slovak,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            SLOVENE =
              T.let(
                :slovene,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            SOMALI =
              T.let(
                :somali,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            SPANISH =
              T.let(
                :spanish,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            SUNDANESE =
              T.let(
                :sundanese,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            SWAHILI =
              T.let(
                :swahili,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            SWEDISH =
              T.let(
                :swedish,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            TAGALOG =
              T.let(
                :tagalog,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            TAJIK =
              T.let(
                :tajik,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            TAMIL =
              T.let(
                :tamil,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            TATAR =
              T.let(
                :tatar,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            TELUGU =
              T.let(
                :telugu,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            THAI =
              T.let(
                :thai,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            TIBETAN =
              T.let(
                :tibetan,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            TIGRINYA =
              T.let(
                :tigrinya,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            TONGAN =
              T.let(
                :tongan,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            TSWANA =
              T.let(
                :tswana,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            TURKISH =
              T.let(
                :turkish,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            TURKMEN =
              T.let(
                :turkmen,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            UKRAINIAN =
              T.let(
                :ukrainian,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            URDU =
              T.let(
                :urdu,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            UYGHUR =
              T.let(
                :uyghur,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            UZBEK =
              T.let(
                :uzbek,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            VIETNAMESE =
              T.let(
                :vietnamese,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            WELSH =
              T.let(
                :welsh,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            WOLOF =
              T.let(
                :wolof,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            XHOSA =
              T.let(
                :xhosa,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            YIDDISH =
              T.let(
                :yiddish,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            YORUBA =
              T.let(
                :yoruba,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )
            ZULU =
              T.let(
                :zulu,
                ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  ContextDev::BrandLookupParams::Body::ByTransaction::ForceLanguage::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          # Merchant Category Code (MCC) from the transaction. Helps identify the type of
          # business.
          module Mcc
            extend ContextDev::Internal::Type::Union

            Variants = T.type_alias { T.any(String, Float) }

            sig do
              override.returns(
                T::Array[
                  ContextDev::BrandLookupParams::Body::ByTransaction::Mcc::Variants
                ]
              )
            end
            def self.variants
            end
          end

          # Merchant phone number from the transaction. Helps confirm the match.
          module Phone
            extend ContextDev::Internal::Type::Union

            Variants = T.type_alias { T.any(String, Float) }

            sig do
              override.returns(
                T::Array[
                  ContextDev::BrandLookupParams::Body::ByTransaction::Phone::Variants
                ]
              )
            end
            def self.variants
            end
          end

          class TimeoutOpts < ContextDev::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  ContextDev::BrandLookupParams::Body::ByTransaction::TimeoutOpts,
                  ContextDev::Internal::AnyHash
                )
              end

            # Deadline in milliseconds.
            sig { returns(Integer) }
            attr_accessor :milliseconds

            # `fail` returns 408 at the deadline. `return-partial` returns the results
            # collected so far and marks the response as partial.
            sig do
              returns(
                T.nilable(
                  ContextDev::BrandLookupParams::Body::ByTransaction::TimeoutOpts::Behavior::OrSymbol
                )
              )
            end
            attr_reader :behavior

            sig do
              params(
                behavior:
                  ContextDev::BrandLookupParams::Body::ByTransaction::TimeoutOpts::Behavior::OrSymbol
              ).void
            end
            attr_writer :behavior

            # Request deadline and what to return when it passes.
            sig do
              params(
                milliseconds: Integer,
                behavior:
                  ContextDev::BrandLookupParams::Body::ByTransaction::TimeoutOpts::Behavior::OrSymbol
              ).returns(T.attached_class)
            end
            def self.new(
              # Deadline in milliseconds.
              milliseconds:,
              # `fail` returns 408 at the deadline. `return-partial` returns the results
              # collected so far and marks the response as partial.
              behavior: nil
            )
            end

            sig do
              override.returns(
                {
                  milliseconds: Integer,
                  behavior:
                    ContextDev::BrandLookupParams::Body::ByTransaction::TimeoutOpts::Behavior::OrSymbol
                }
              )
            end
            def to_hash
            end

            # `fail` returns 408 at the deadline. `return-partial` returns the results
            # collected so far and marks the response as partial.
            module Behavior
              extend ContextDev::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    ContextDev::BrandLookupParams::Body::ByTransaction::TimeoutOpts::Behavior
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              FAIL =
                T.let(
                  :fail,
                  ContextDev::BrandLookupParams::Body::ByTransaction::TimeoutOpts::Behavior::TaggedSymbol
                )
              RETURN_PARTIAL =
                T.let(
                  :"return-partial",
                  ContextDev::BrandLookupParams::Body::ByTransaction::TimeoutOpts::Behavior::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    ContextDev::BrandLookupParams::Body::ByTransaction::TimeoutOpts::Behavior::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          # `enabled` turns off request logs and traces and keeps request and response
          # content out of usage logs. Brand data and hosted assets may still be stored.
          # Returns 403 `ZDR_NOT_ENABLED` unless your organization has ZDR.
          module Zdr
            extend ContextDev::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  ContextDev::BrandLookupParams::Body::ByTransaction::Zdr
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            ENABLED =
              T.let(
                :enabled,
                ContextDev::BrandLookupParams::Body::ByTransaction::Zdr::TaggedSymbol
              )
            DISABLED =
              T.let(
                :disabled,
                ContextDev::BrandLookupParams::Body::ByTransaction::Zdr::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  ContextDev::BrandLookupParams::Body::ByTransaction::Zdr::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        sig do
          override.returns(
            T::Array[ContextDev::BrandLookupParams::Body::Variants]
          )
        end
        def self.variants
        end
      end
    end
  end
end
