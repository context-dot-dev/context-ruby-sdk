# typed: strong

module ContextDev
  module Models
    class PersonSearchParams < ContextDev::Internal::Type::BaseModel
      extend ContextDev::Internal::Type::RequestParameters::Converter
      include ContextDev::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(ContextDev::PersonSearchParams, ContextDev::Internal::AnyHash)
        end

      # Find people from a plain-language description.
      sig do
        returns(
          T.any(
            ContextDev::PersonSearchParams::Body::Semantic,
            ContextDev::PersonSearchParams::Body::Explicit
          )
        )
      end
      attr_accessor :body

      sig do
        params(
          body:
            T.any(
              ContextDev::PersonSearchParams::Body::Semantic::OrHash,
              ContextDev::PersonSearchParams::Body::Explicit::OrHash
            ),
          request_options: ContextDev::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        # Find people from a plain-language description.
        body:,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            body:
              T.any(
                ContextDev::PersonSearchParams::Body::Semantic,
                ContextDev::PersonSearchParams::Body::Explicit
              ),
            request_options: ContextDev::RequestOptions
          }
        )
      end
      def to_hash
      end

      # Find people from a plain-language description.
      module Body
        extend ContextDev::Internal::Type::Union

        Variants =
          T.type_alias do
            T.any(
              ContextDev::PersonSearchParams::Body::Semantic,
              ContextDev::PersonSearchParams::Body::Explicit
            )
          end

        class Semantic < ContextDev::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                ContextDev::PersonSearchParams::Body::Semantic,
                ContextDev::Internal::AnyHash
              )
            end

          # Plain-language description of the people to find. Up to 500 characters in `fast`
          # mode and 5000 in `ultra` mode.
          sig { returns(String) }
          attr_accessor :query

          # Cursor from the previous page's `next_cursor`. Omit for the first page. Send the
          # same `query`, `mode`, and `filters` with it.
          sig { returns(T.nilable(String)) }
          attr_reader :cursor

          sig { params(cursor: String).void }
          attr_writer :cursor

          # Constraints every result must match, in addition to `query`.
          sig do
            returns(
              T.nilable(ContextDev::PersonSearchParams::Body::Semantic::Filters)
            )
          end
          attr_reader :filters

          sig do
            params(
              filters:
                ContextDev::PersonSearchParams::Body::Semantic::Filters::OrHash
            ).void
          end
          attr_writer :filters

          # `fast` matches people on basic criteria such as role, location, or background;
          # `ultra` runs a deeper search, checks every candidate against each criterion in
          # your query, and adds a `match` score. Complex `ultra` searches can take up to 30
          # seconds, so set your client timeout to match.
          sig do
            returns(
              T.nilable(
                ContextDev::PersonSearchParams::Body::Semantic::Mode::OrSymbol
              )
            )
          end
          attr_reader :mode

          sig do
            params(
              mode:
                ContextDev::PersonSearchParams::Body::Semantic::Mode::OrSymbol
            ).void
          end
          attr_writer :mode

          # Labels for this request. Filter usage and request logs by them in the dashboard
          # or with `GET /org/logs`.
          sig { returns(T.nilable(T::Array[String])) }
          attr_reader :tags

          sig { params(tags: T::Array[String]).void }
          attr_writer :tags

          # Search from a plain-language description.
          sig do
            returns(
              T.nilable(
                ContextDev::PersonSearchParams::Body::Semantic::Type::OrSymbol
              )
            )
          end
          attr_reader :type

          sig do
            params(
              type:
                ContextDev::PersonSearchParams::Body::Semantic::Type::OrSymbol
            ).void
          end
          attr_writer :type

          # `enabled` turns on zero data retention. Returns 403 `ZDR_NOT_ENABLED` unless
          # your organization has ZDR.
          sig do
            returns(
              T.nilable(
                ContextDev::PersonSearchParams::Body::Semantic::Zdr::OrSymbol
              )
            )
          end
          attr_reader :zdr

          sig do
            params(
              zdr: ContextDev::PersonSearchParams::Body::Semantic::Zdr::OrSymbol
            ).void
          end
          attr_writer :zdr

          # Find people from a plain-language description.
          sig do
            params(
              query: String,
              cursor: String,
              filters:
                ContextDev::PersonSearchParams::Body::Semantic::Filters::OrHash,
              mode:
                ContextDev::PersonSearchParams::Body::Semantic::Mode::OrSymbol,
              tags: T::Array[String],
              type:
                ContextDev::PersonSearchParams::Body::Semantic::Type::OrSymbol,
              zdr: ContextDev::PersonSearchParams::Body::Semantic::Zdr::OrSymbol
            ).returns(T.attached_class)
          end
          def self.new(
            # Plain-language description of the people to find. Up to 500 characters in `fast`
            # mode and 5000 in `ultra` mode.
            query:,
            # Cursor from the previous page's `next_cursor`. Omit for the first page. Send the
            # same `query`, `mode`, and `filters` with it.
            cursor: nil,
            # Constraints every result must match, in addition to `query`.
            filters: nil,
            # `fast` matches people on basic criteria such as role, location, or background;
            # `ultra` runs a deeper search, checks every candidate against each criterion in
            # your query, and adds a `match` score. Complex `ultra` searches can take up to 30
            # seconds, so set your client timeout to match.
            mode: nil,
            # Labels for this request. Filter usage and request logs by them in the dashboard
            # or with `GET /org/logs`.
            tags: nil,
            # Search from a plain-language description.
            type: nil,
            # `enabled` turns on zero data retention. Returns 403 `ZDR_NOT_ENABLED` unless
            # your organization has ZDR.
            zdr: nil
          )
          end

          sig do
            override.returns(
              {
                query: String,
                cursor: String,
                filters:
                  ContextDev::PersonSearchParams::Body::Semantic::Filters,
                mode:
                  ContextDev::PersonSearchParams::Body::Semantic::Mode::OrSymbol,
                tags: T::Array[String],
                type:
                  ContextDev::PersonSearchParams::Body::Semantic::Type::OrSymbol,
                zdr:
                  ContextDev::PersonSearchParams::Body::Semantic::Zdr::OrSymbol
              }
            )
          end
          def to_hash
          end

          class Filters < ContextDev::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  ContextDev::PersonSearchParams::Body::Semantic::Filters,
                  ContextDev::Internal::AnyHash
                )
              end

            # Only return people who live in these countries, as ISO 3166-1 alpha-2 codes such
            # as `US`.
            sig { returns(T.nilable(T::Array[String])) }
            attr_reader :countries

            sig { params(countries: T::Array[String]).void }
            attr_writer :countries

            # Maximum years of professional experience.
            sig { returns(T.nilable(Integer)) }
            attr_reader :years_of_experience_max

            sig { params(years_of_experience_max: Integer).void }
            attr_writer :years_of_experience_max

            # Minimum years of professional experience.
            sig { returns(T.nilable(Integer)) }
            attr_reader :years_of_experience_min

            sig { params(years_of_experience_min: Integer).void }
            attr_writer :years_of_experience_min

            # Constraints every result must match, in addition to `query`.
            sig do
              params(
                countries: T::Array[String],
                years_of_experience_max: Integer,
                years_of_experience_min: Integer
              ).returns(T.attached_class)
            end
            def self.new(
              # Only return people who live in these countries, as ISO 3166-1 alpha-2 codes such
              # as `US`.
              countries: nil,
              # Maximum years of professional experience.
              years_of_experience_max: nil,
              # Minimum years of professional experience.
              years_of_experience_min: nil
            )
            end

            sig do
              override.returns(
                {
                  countries: T::Array[String],
                  years_of_experience_max: Integer,
                  years_of_experience_min: Integer
                }
              )
            end
            def to_hash
            end
          end

          # `fast` matches people on basic criteria such as role, location, or background;
          # `ultra` runs a deeper search, checks every candidate against each criterion in
          # your query, and adds a `match` score. Complex `ultra` searches can take up to 30
          # seconds, so set your client timeout to match.
          module Mode
            extend ContextDev::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  ContextDev::PersonSearchParams::Body::Semantic::Mode
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            FAST =
              T.let(
                :fast,
                ContextDev::PersonSearchParams::Body::Semantic::Mode::TaggedSymbol
              )
            ULTRA =
              T.let(
                :ultra,
                ContextDev::PersonSearchParams::Body::Semantic::Mode::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  ContextDev::PersonSearchParams::Body::Semantic::Mode::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          # Search from a plain-language description.
          module Type
            extend ContextDev::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  ContextDev::PersonSearchParams::Body::Semantic::Type
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            SEMANTIC =
              T.let(
                :semantic,
                ContextDev::PersonSearchParams::Body::Semantic::Type::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  ContextDev::PersonSearchParams::Body::Semantic::Type::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          # `enabled` turns on zero data retention. Returns 403 `ZDR_NOT_ENABLED` unless
          # your organization has ZDR.
          module Zdr
            extend ContextDev::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  ContextDev::PersonSearchParams::Body::Semantic::Zdr
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            ENABLED =
              T.let(
                :enabled,
                ContextDev::PersonSearchParams::Body::Semantic::Zdr::TaggedSymbol
              )
            DISABLED =
              T.let(
                :disabled,
                ContextDev::PersonSearchParams::Body::Semantic::Zdr::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  ContextDev::PersonSearchParams::Body::Semantic::Zdr::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class Explicit < ContextDev::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                ContextDev::PersonSearchParams::Body::Explicit,
                ContextDev::Internal::AnyHash
              )
            end

          # Search with exact filters. Every result matches all of them.
          sig do
            returns(
              ContextDev::PersonSearchParams::Body::Explicit::Type::OrSymbol
            )
          end
          attr_accessor :type

          # Cities people live in.
          sig { returns(T.nilable(T::Array[String])) }
          attr_reader :cities

          sig { params(cities: T::Array[String]).void }
          attr_writer :cities

          # Website domains of current employers to include, such as `stripe.com`.
          sig { returns(T.nilable(T::Array[String])) }
          attr_reader :company_domains

          sig { params(company_domains: T::Array[String]).void }
          attr_writer :company_domains

          # Countries people live in, as ISO 3166-1 alpha-2 codes such as `US`.
          sig { returns(T.nilable(T::Array[String])) }
          attr_reader :countries

          sig { params(countries: T::Array[String]).void }
          attr_writer :countries

          # Cursor from the previous page's `next_cursor`. Omit for the first page. Send the
          # same filters with it.
          sig { returns(T.nilable(String)) }
          attr_reader :cursor

          sig { params(cursor: String).void }
          attr_writer :cursor

          # Website domains of current employers to exclude.
          sig { returns(T.nilable(T::Array[String])) }
          attr_reader :excluded_company_domains

          sig { params(excluded_company_domains: T::Array[String]).void }
          attr_writer :excluded_company_domains

          # Job functions of the current role.
          sig do
            returns(
              T.nilable(
                T::Array[
                  ContextDev::PersonSearchParams::Body::Explicit::Function::OrSymbol
                ]
              )
            )
          end
          attr_reader :functions

          sig do
            params(
              functions:
                T::Array[
                  ContextDev::PersonSearchParams::Body::Explicit::Function::OrSymbol
                ]
            ).void
          end
          attr_writer :functions

          # States or provinces people live in, by full name, such as `California`.
          sig { returns(T.nilable(T::Array[String])) }
          attr_reader :regions

          sig { params(regions: T::Array[String]).void }
          attr_writer :regions

          # Seniority levels of the current role.
          sig do
            returns(
              T.nilable(
                T::Array[
                  ContextDev::PersonSearchParams::Body::Explicit::Seniority::OrSymbol
                ]
              )
            )
          end
          attr_reader :seniorities

          sig do
            params(
              seniorities:
                T::Array[
                  ContextDev::PersonSearchParams::Body::Explicit::Seniority::OrSymbol
                ]
            ).void
          end
          attr_writer :seniorities

          # Skills listed on the profile; any one matches.
          sig { returns(T.nilable(T::Array[String])) }
          attr_reader :skills

          sig { params(skills: T::Array[String]).void }
          attr_writer :skills

          # Labels for this request. Filter usage and request logs by them in the dashboard
          # or with `GET /org/logs`.
          sig { returns(T.nilable(T::Array[String])) }
          attr_reader :tags

          sig { params(tags: T::Array[String]).void }
          attr_writer :tags

          # Current job titles; a title matches when it contains every word of any one entry
          # (`vp sales` matches `VP of Sales, EMEA`).
          sig { returns(T.nilable(T::Array[String])) }
          attr_reader :titles

          sig { params(titles: T::Array[String]).void }
          attr_writer :titles

          # Maximum years of professional experience.
          sig { returns(T.nilable(Integer)) }
          attr_reader :years_of_experience_max

          sig { params(years_of_experience_max: Integer).void }
          attr_writer :years_of_experience_max

          # Minimum years of professional experience.
          sig { returns(T.nilable(Integer)) }
          attr_reader :years_of_experience_min

          sig { params(years_of_experience_min: Integer).void }
          attr_writer :years_of_experience_min

          # `enabled` turns on zero data retention. Returns 403 `ZDR_NOT_ENABLED` unless
          # your organization has ZDR.
          sig do
            returns(
              T.nilable(
                ContextDev::PersonSearchParams::Body::Explicit::Zdr::OrSymbol
              )
            )
          end
          attr_reader :zdr

          sig do
            params(
              zdr: ContextDev::PersonSearchParams::Body::Explicit::Zdr::OrSymbol
            ).void
          end
          attr_writer :zdr

          # Find people matching exact filters.
          sig do
            params(
              type:
                ContextDev::PersonSearchParams::Body::Explicit::Type::OrSymbol,
              cities: T::Array[String],
              company_domains: T::Array[String],
              countries: T::Array[String],
              cursor: String,
              excluded_company_domains: T::Array[String],
              functions:
                T::Array[
                  ContextDev::PersonSearchParams::Body::Explicit::Function::OrSymbol
                ],
              regions: T::Array[String],
              seniorities:
                T::Array[
                  ContextDev::PersonSearchParams::Body::Explicit::Seniority::OrSymbol
                ],
              skills: T::Array[String],
              tags: T::Array[String],
              titles: T::Array[String],
              years_of_experience_max: Integer,
              years_of_experience_min: Integer,
              zdr: ContextDev::PersonSearchParams::Body::Explicit::Zdr::OrSymbol
            ).returns(T.attached_class)
          end
          def self.new(
            # Search with exact filters. Every result matches all of them.
            type:,
            # Cities people live in.
            cities: nil,
            # Website domains of current employers to include, such as `stripe.com`.
            company_domains: nil,
            # Countries people live in, as ISO 3166-1 alpha-2 codes such as `US`.
            countries: nil,
            # Cursor from the previous page's `next_cursor`. Omit for the first page. Send the
            # same filters with it.
            cursor: nil,
            # Website domains of current employers to exclude.
            excluded_company_domains: nil,
            # Job functions of the current role.
            functions: nil,
            # States or provinces people live in, by full name, such as `California`.
            regions: nil,
            # Seniority levels of the current role.
            seniorities: nil,
            # Skills listed on the profile; any one matches.
            skills: nil,
            # Labels for this request. Filter usage and request logs by them in the dashboard
            # or with `GET /org/logs`.
            tags: nil,
            # Current job titles; a title matches when it contains every word of any one entry
            # (`vp sales` matches `VP of Sales, EMEA`).
            titles: nil,
            # Maximum years of professional experience.
            years_of_experience_max: nil,
            # Minimum years of professional experience.
            years_of_experience_min: nil,
            # `enabled` turns on zero data retention. Returns 403 `ZDR_NOT_ENABLED` unless
            # your organization has ZDR.
            zdr: nil
          )
          end

          sig do
            override.returns(
              {
                type:
                  ContextDev::PersonSearchParams::Body::Explicit::Type::OrSymbol,
                cities: T::Array[String],
                company_domains: T::Array[String],
                countries: T::Array[String],
                cursor: String,
                excluded_company_domains: T::Array[String],
                functions:
                  T::Array[
                    ContextDev::PersonSearchParams::Body::Explicit::Function::OrSymbol
                  ],
                regions: T::Array[String],
                seniorities:
                  T::Array[
                    ContextDev::PersonSearchParams::Body::Explicit::Seniority::OrSymbol
                  ],
                skills: T::Array[String],
                tags: T::Array[String],
                titles: T::Array[String],
                years_of_experience_max: Integer,
                years_of_experience_min: Integer,
                zdr:
                  ContextDev::PersonSearchParams::Body::Explicit::Zdr::OrSymbol
              }
            )
          end
          def to_hash
          end

          # Search with exact filters. Every result matches all of them.
          module Type
            extend ContextDev::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  ContextDev::PersonSearchParams::Body::Explicit::Type
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            EXPLICIT =
              T.let(
                :explicit,
                ContextDev::PersonSearchParams::Body::Explicit::Type::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  ContextDev::PersonSearchParams::Body::Explicit::Type::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          module Function
            extend ContextDev::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  ContextDev::PersonSearchParams::Body::Explicit::Function
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            ACCOUNTING =
              T.let(
                :accounting,
                ContextDev::PersonSearchParams::Body::Explicit::Function::TaggedSymbol
              )
            ADMINISTRATIVE =
              T.let(
                :administrative,
                ContextDev::PersonSearchParams::Body::Explicit::Function::TaggedSymbol
              )
            ADVERTISING =
              T.let(
                :advertising,
                ContextDev::PersonSearchParams::Body::Explicit::Function::TaggedSymbol
              )
            ANALYST =
              T.let(
                :analyst,
                ContextDev::PersonSearchParams::Body::Explicit::Function::TaggedSymbol
              )
            ART_CREATIVE =
              T.let(
                :art_creative,
                ContextDev::PersonSearchParams::Body::Explicit::Function::TaggedSymbol
              )
            BUSINESS_DEVELOPMENT =
              T.let(
                :business_development,
                ContextDev::PersonSearchParams::Body::Explicit::Function::TaggedSymbol
              )
            CONSULTING =
              T.let(
                :consulting,
                ContextDev::PersonSearchParams::Body::Explicit::Function::TaggedSymbol
              )
            CUSTOMER_SERVICE =
              T.let(
                :customer_service,
                ContextDev::PersonSearchParams::Body::Explicit::Function::TaggedSymbol
              )
            DESIGN =
              T.let(
                :design,
                ContextDev::PersonSearchParams::Body::Explicit::Function::TaggedSymbol
              )
            DISTRIBUTION =
              T.let(
                :distribution,
                ContextDev::PersonSearchParams::Body::Explicit::Function::TaggedSymbol
              )
            EDUCATION =
              T.let(
                :education,
                ContextDev::PersonSearchParams::Body::Explicit::Function::TaggedSymbol
              )
            ENGINEERING =
              T.let(
                :engineering,
                ContextDev::PersonSearchParams::Body::Explicit::Function::TaggedSymbol
              )
            FINANCE =
              T.let(
                :finance,
                ContextDev::PersonSearchParams::Body::Explicit::Function::TaggedSymbol
              )
            GENERAL_BUSINESS =
              T.let(
                :general_business,
                ContextDev::PersonSearchParams::Body::Explicit::Function::TaggedSymbol
              )
            HEALTH_CARE_PROVIDER =
              T.let(
                :health_care_provider,
                ContextDev::PersonSearchParams::Body::Explicit::Function::TaggedSymbol
              )
            HUMAN_RESOURCES =
              T.let(
                :human_resources,
                ContextDev::PersonSearchParams::Body::Explicit::Function::TaggedSymbol
              )
            INFORMATION_TECHNOLOGY =
              T.let(
                :information_technology,
                ContextDev::PersonSearchParams::Body::Explicit::Function::TaggedSymbol
              )
            LEGAL =
              T.let(
                :legal,
                ContextDev::PersonSearchParams::Body::Explicit::Function::TaggedSymbol
              )
            MANAGEMENT =
              T.let(
                :management,
                ContextDev::PersonSearchParams::Body::Explicit::Function::TaggedSymbol
              )
            MANUFACTURING =
              T.let(
                :manufacturing,
                ContextDev::PersonSearchParams::Body::Explicit::Function::TaggedSymbol
              )
            MARKETING =
              T.let(
                :marketing,
                ContextDev::PersonSearchParams::Body::Explicit::Function::TaggedSymbol
              )
            OTHER =
              T.let(
                :other,
                ContextDev::PersonSearchParams::Body::Explicit::Function::TaggedSymbol
              )
            PRODUCT_MANAGEMENT =
              T.let(
                :product_management,
                ContextDev::PersonSearchParams::Body::Explicit::Function::TaggedSymbol
              )
            PRODUCTION =
              T.let(
                :production,
                ContextDev::PersonSearchParams::Body::Explicit::Function::TaggedSymbol
              )
            PROJECT_MANAGEMENT =
              T.let(
                :project_management,
                ContextDev::PersonSearchParams::Body::Explicit::Function::TaggedSymbol
              )
            PUBLIC_RELATIONS =
              T.let(
                :public_relations,
                ContextDev::PersonSearchParams::Body::Explicit::Function::TaggedSymbol
              )
            PURCHASING =
              T.let(
                :purchasing,
                ContextDev::PersonSearchParams::Body::Explicit::Function::TaggedSymbol
              )
            QUALITY_ASSURANCE =
              T.let(
                :quality_assurance,
                ContextDev::PersonSearchParams::Body::Explicit::Function::TaggedSymbol
              )
            RESEARCH =
              T.let(
                :research,
                ContextDev::PersonSearchParams::Body::Explicit::Function::TaggedSymbol
              )
            SALES =
              T.let(
                :sales,
                ContextDev::PersonSearchParams::Body::Explicit::Function::TaggedSymbol
              )
            SCIENCE =
              T.let(
                :science,
                ContextDev::PersonSearchParams::Body::Explicit::Function::TaggedSymbol
              )
            STRATEGY_PLANNING =
              T.let(
                :strategy_planning,
                ContextDev::PersonSearchParams::Body::Explicit::Function::TaggedSymbol
              )
            SUPPLY_CHAIN =
              T.let(
                :supply_chain,
                ContextDev::PersonSearchParams::Body::Explicit::Function::TaggedSymbol
              )
            TRAINING =
              T.let(
                :training,
                ContextDev::PersonSearchParams::Body::Explicit::Function::TaggedSymbol
              )
            WRITING_EDITING =
              T.let(
                :writing_editing,
                ContextDev::PersonSearchParams::Body::Explicit::Function::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  ContextDev::PersonSearchParams::Body::Explicit::Function::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          module Seniority
            extend ContextDev::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  ContextDev::PersonSearchParams::Body::Explicit::Seniority
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            INTERNSHIP =
              T.let(
                :internship,
                ContextDev::PersonSearchParams::Body::Explicit::Seniority::TaggedSymbol
              )
            ENTRY_LEVEL =
              T.let(
                :entry_level,
                ContextDev::PersonSearchParams::Body::Explicit::Seniority::TaggedSymbol
              )
            ASSOCIATE =
              T.let(
                :associate,
                ContextDev::PersonSearchParams::Body::Explicit::Seniority::TaggedSymbol
              )
            MID_SENIOR_LEVEL =
              T.let(
                :mid_senior_level,
                ContextDev::PersonSearchParams::Body::Explicit::Seniority::TaggedSymbol
              )
            DIRECTOR =
              T.let(
                :director,
                ContextDev::PersonSearchParams::Body::Explicit::Seniority::TaggedSymbol
              )
            EXECUTIVE =
              T.let(
                :executive,
                ContextDev::PersonSearchParams::Body::Explicit::Seniority::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  ContextDev::PersonSearchParams::Body::Explicit::Seniority::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          # `enabled` turns on zero data retention. Returns 403 `ZDR_NOT_ENABLED` unless
          # your organization has ZDR.
          module Zdr
            extend ContextDev::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  ContextDev::PersonSearchParams::Body::Explicit::Zdr
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            ENABLED =
              T.let(
                :enabled,
                ContextDev::PersonSearchParams::Body::Explicit::Zdr::TaggedSymbol
              )
            DISABLED =
              T.let(
                :disabled,
                ContextDev::PersonSearchParams::Body::Explicit::Zdr::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  ContextDev::PersonSearchParams::Body::Explicit::Zdr::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        sig do
          override.returns(
            T::Array[ContextDev::PersonSearchParams::Body::Variants]
          )
        end
        def self.variants
        end
      end
    end
  end
end
