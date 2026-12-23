# typed: strong

module ContextDev
  module Models
    class SearchResponse < ContextDev::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            ContextDev::Models::SearchResponse,
            ContextDev::Internal::AnyHash
          )
        end

      # Pass as `cursor` to fetch the next page. `null` on the last page, and always on
      # `web`.
      sig { returns(T.nilable(String)) }
      attr_accessor :next_cursor

      # Unique ID of this request, also in `X-Request-Id`. Include it when contacting
      # support.
      sig { returns(String) }
      attr_accessor :request_id

      # Results, best match first.
      sig { returns(T::Array[ContextDev::Models::SearchResponse::Result]) }
      attr_accessor :results

      # Credits this request used and your remaining balance.
      sig do
        returns(T.nilable(ContextDev::Models::SearchResponse::KeyMetadata))
      end
      attr_reader :key_metadata

      sig do
        params(
          key_metadata: ContextDev::Models::SearchResponse::KeyMetadata::OrHash
        ).void
      end
      attr_writer :key_metadata

      sig { returns(T.nilable(ContextDev::Models::SearchResponse::Swarm)) }
      attr_reader :swarm

      sig do
        params(swarm: ContextDev::Models::SearchResponse::Swarm::OrHash).void
      end
      attr_writer :swarm

      sig do
        params(
          next_cursor: T.nilable(String),
          request_id: String,
          results: T::Array[ContextDev::Models::SearchResponse::Result::OrHash],
          key_metadata: ContextDev::Models::SearchResponse::KeyMetadata::OrHash,
          swarm: ContextDev::Models::SearchResponse::Swarm::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        # Pass as `cursor` to fetch the next page. `null` on the last page, and always on
        # `web`.
        next_cursor:,
        # Unique ID of this request, also in `X-Request-Id`. Include it when contacting
        # support.
        request_id:,
        # Results, best match first.
        results:,
        # Credits this request used and your remaining balance.
        key_metadata: nil,
        swarm: nil
      )
      end

      sig do
        override.returns(
          {
            next_cursor: T.nilable(String),
            request_id: String,
            results: T::Array[ContextDev::Models::SearchResponse::Result],
            key_metadata: ContextDev::Models::SearchResponse::KeyMetadata,
            swarm: ContextDev::Models::SearchResponse::Swarm
          }
        )
      end
      def to_hash
      end

      class Result < ContextDev::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              ContextDev::Models::SearchResponse::Result,
              ContextDev::Internal::AnyHash
            )
          end

        # Short summary of the result.
        sig { returns(String) }
        attr_accessor :description

        # Company, person, and paper details: for the result itself (`self`) or anything
        # it references (`mention`). `null` means unknown. Skip types you don't recognize.
        sig do
          returns(
            T::Array[
              ContextDev::Models::SearchResponse::Result::Entity::Variants
            ]
          )
        end
        attr_accessor :entities

        # Publish date, in ISO 8601. `null` when unknown.
        sig { returns(T.nilable(Time)) }
        attr_accessor :published_at

        # Page title, headline, paper title, person's name, or company name.
        sig { returns(String) }
        attr_accessor :title

        # Link to the page, article, paper, LinkedIn profile, or company website.
        sig { returns(String) }
        attr_accessor :url

        # Passages of the result that best match your query. Returned when you send
        # `highlights`.
        sig { returns(T.nilable(T::Array[String])) }
        attr_reader :highlights

        sig { params(highlights: T::Array[String]).void }
        attr_writer :highlights

        sig do
          params(
            description: String,
            entities:
              T::Array[
                T.any(
                  ContextDev::Models::SearchResponse::Result::Entity::Company::OrHash,
                  ContextDev::Models::SearchResponse::Result::Entity::Person::OrHash,
                  ContextDev::Models::SearchResponse::Result::Entity::Paper::OrHash
                )
              ],
            published_at: T.nilable(Time),
            title: String,
            url: String,
            highlights: T::Array[String]
          ).returns(T.attached_class)
        end
        def self.new(
          # Short summary of the result.
          description:,
          # Company, person, and paper details: for the result itself (`self`) or anything
          # it references (`mention`). `null` means unknown. Skip types you don't recognize.
          entities:,
          # Publish date, in ISO 8601. `null` when unknown.
          published_at:,
          # Page title, headline, paper title, person's name, or company name.
          title:,
          # Link to the page, article, paper, LinkedIn profile, or company website.
          url:,
          # Passages of the result that best match your query. Returned when you send
          # `highlights`.
          highlights: nil
        )
        end

        sig do
          override.returns(
            {
              description: String,
              entities:
                T::Array[
                  ContextDev::Models::SearchResponse::Result::Entity::Variants
                ],
              published_at: T.nilable(Time),
              title: String,
              url: String,
              highlights: T::Array[String]
            }
          )
        end
        def to_hash
        end

        # A company, with any business details available.
        module Entity
          extend ContextDev::Internal::Type::Union

          Variants =
            T.type_alias do
              T.any(
                ContextDev::Models::SearchResponse::Result::Entity::Company,
                ContextDev::Models::SearchResponse::Result::Entity::Person,
                ContextDev::Models::SearchResponse::Result::Entity::Paper
              )
            end

          class Company < ContextDev::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  ContextDev::Models::SearchResponse::Result::Entity::Company,
                  ContextDev::Internal::AnyHash
                )
              end

            # Company name or, if unavailable, its domain.
            sig { returns(String) }
            attr_accessor :name

            # `self` describes the result itself. `mention` is something the result
            # references.
            sig do
              returns(
                ContextDev::Models::SearchResponse::Result::Entity::Company::Relation::TaggedSymbol
              )
            end
            attr_accessor :relation

            # Always `company`.
            sig { returns(Symbol) }
            attr_accessor :type

            # Stable ID of the record. Always present for `self`; missing for mentions that
            # couldn't be matched.
            sig { returns(T.nilable(String)) }
            attr_reader :id

            sig { params(id: String).void }
            attr_writer :id

            # What the company does.
            sig { returns(T.nilable(String)) }
            attr_accessor :description

            # Website domain of the company.
            sig { returns(T.nilable(String)) }
            attr_reader :domain

            sig { params(domain: String).void }
            attr_writer :domain

            # Employee headcount, as an exact count, a range, or both.
            sig do
              returns(
                T.nilable(
                  ContextDev::Models::SearchResponse::Result::Entity::Company::Employees
                )
              )
            end
            attr_reader :employees

            sig do
              params(
                employees:
                  ContextDev::Models::SearchResponse::Result::Entity::Company::Employees::OrHash
              ).void
            end
            attr_writer :employees

            # Year the company was founded.
            sig { returns(T.nilable(Integer)) }
            attr_accessor :founded_year

            # Funding history.
            sig do
              returns(
                T.nilable(
                  ContextDev::Models::SearchResponse::Result::Entity::Company::Funding
                )
              )
            end
            attr_reader :funding

            sig do
              params(
                funding:
                  ContextDev::Models::SearchResponse::Result::Entity::Company::Funding::OrHash
              ).void
            end
            attr_writer :funding

            # Where the company is headquartered.
            sig do
              returns(
                T.nilable(
                  ContextDev::Models::SearchResponse::Result::Entity::Company::Headquarters
                )
              )
            end
            attr_reader :headquarters

            sig do
              params(
                headquarters:
                  ContextDev::Models::SearchResponse::Result::Entity::Company::Headquarters::OrHash
              ).void
            end
            attr_writer :headquarters

            # Industries the company operates in.
            sig { returns(T.nilable(T::Array[String])) }
            attr_reader :industries

            sig { params(industries: T::Array[String]).void }
            attr_writer :industries

            # Operating status, such as `active`, `acquired`, or `closed`.
            sig { returns(T.nilable(String)) }
            attr_accessor :operating_status

            # Company type, such as `public_company` or `privately_held`.
            sig { returns(T.nilable(String)) }
            attr_accessor :organization_type

            # Estimated annual revenue range, in US dollars.
            sig do
              returns(
                T.nilable(
                  ContextDev::Models::SearchResponse::Result::Entity::Company::Revenue
                )
              )
            end
            attr_reader :revenue

            sig do
              params(
                revenue:
                  ContextDev::Models::SearchResponse::Result::Entity::Company::Revenue::OrHash
              ).void
            end
            attr_writer :revenue

            # Social profiles of the company.
            sig do
              returns(
                T.nilable(
                  ContextDev::Models::SearchResponse::Result::Entity::Company::Socials
                )
              )
            end
            attr_reader :socials

            sig do
              params(
                socials:
                  ContextDev::Models::SearchResponse::Result::Entity::Company::Socials::OrHash
              ).void
            end
            attr_writer :socials

            # Known stock listings and ticker symbols.
            sig { returns(T.nilable(T::Array[String])) }
            attr_reader :stock_symbols

            sig { params(stock_symbols: T::Array[String]).void }
            attr_writer :stock_symbols

            # A company, with any business details available.
            sig do
              params(
                name: String,
                relation:
                  ContextDev::Models::SearchResponse::Result::Entity::Company::Relation::OrSymbol,
                id: String,
                description: T.nilable(String),
                domain: String,
                employees:
                  ContextDev::Models::SearchResponse::Result::Entity::Company::Employees::OrHash,
                founded_year: T.nilable(Integer),
                funding:
                  ContextDev::Models::SearchResponse::Result::Entity::Company::Funding::OrHash,
                headquarters:
                  ContextDev::Models::SearchResponse::Result::Entity::Company::Headquarters::OrHash,
                industries: T::Array[String],
                operating_status: T.nilable(String),
                organization_type: T.nilable(String),
                revenue:
                  ContextDev::Models::SearchResponse::Result::Entity::Company::Revenue::OrHash,
                socials:
                  ContextDev::Models::SearchResponse::Result::Entity::Company::Socials::OrHash,
                stock_symbols: T::Array[String],
                type: Symbol
              ).returns(T.attached_class)
            end
            def self.new(
              # Company name or, if unavailable, its domain.
              name:,
              # `self` describes the result itself. `mention` is something the result
              # references.
              relation:,
              # Stable ID of the record. Always present for `self`; missing for mentions that
              # couldn't be matched.
              id: nil,
              # What the company does.
              description: nil,
              # Website domain of the company.
              domain: nil,
              # Employee headcount, as an exact count, a range, or both.
              employees: nil,
              # Year the company was founded.
              founded_year: nil,
              # Funding history.
              funding: nil,
              # Where the company is headquartered.
              headquarters: nil,
              # Industries the company operates in.
              industries: nil,
              # Operating status, such as `active`, `acquired`, or `closed`.
              operating_status: nil,
              # Company type, such as `public_company` or `privately_held`.
              organization_type: nil,
              # Estimated annual revenue range, in US dollars.
              revenue: nil,
              # Social profiles of the company.
              socials: nil,
              # Known stock listings and ticker symbols.
              stock_symbols: nil,
              # Always `company`.
              type: :company
            )
            end

            sig do
              override.returns(
                {
                  name: String,
                  relation:
                    ContextDev::Models::SearchResponse::Result::Entity::Company::Relation::TaggedSymbol,
                  type: Symbol,
                  id: String,
                  description: T.nilable(String),
                  domain: String,
                  employees:
                    ContextDev::Models::SearchResponse::Result::Entity::Company::Employees,
                  founded_year: T.nilable(Integer),
                  funding:
                    ContextDev::Models::SearchResponse::Result::Entity::Company::Funding,
                  headquarters:
                    ContextDev::Models::SearchResponse::Result::Entity::Company::Headquarters,
                  industries: T::Array[String],
                  operating_status: T.nilable(String),
                  organization_type: T.nilable(String),
                  revenue:
                    ContextDev::Models::SearchResponse::Result::Entity::Company::Revenue,
                  socials:
                    ContextDev::Models::SearchResponse::Result::Entity::Company::Socials,
                  stock_symbols: T::Array[String]
                }
              )
            end
            def to_hash
            end

            # `self` describes the result itself. `mention` is something the result
            # references.
            module Relation
              extend ContextDev::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    ContextDev::Models::SearchResponse::Result::Entity::Company::Relation
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              SELF =
                T.let(
                  :self,
                  ContextDev::Models::SearchResponse::Result::Entity::Company::Relation::TaggedSymbol
                )
              MENTION =
                T.let(
                  :mention,
                  ContextDev::Models::SearchResponse::Result::Entity::Company::Relation::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    ContextDev::Models::SearchResponse::Result::Entity::Company::Relation::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end

            class Employees < ContextDev::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    ContextDev::Models::SearchResponse::Result::Entity::Company::Employees,
                    ContextDev::Internal::AnyHash
                  )
                end

              # Exact employee count. `null` when unknown.
              sig { returns(T.nilable(Integer)) }
              attr_accessor :count

              # Upper bound of the headcount range. `null` for open-ended ranges.
              sig { returns(T.nilable(Integer)) }
              attr_accessor :max

              # Lower bound of the headcount range.
              sig { returns(T.nilable(Integer)) }
              attr_accessor :min

              # Employee headcount, as an exact count, a range, or both.
              sig do
                params(
                  count: T.nilable(Integer),
                  max: T.nilable(Integer),
                  min: T.nilable(Integer)
                ).returns(T.attached_class)
              end
              def self.new(
                # Exact employee count. `null` when unknown.
                count: nil,
                # Upper bound of the headcount range. `null` for open-ended ranges.
                max: nil,
                # Lower bound of the headcount range.
                min: nil
              )
              end

              sig do
                override.returns(
                  {
                    count: T.nilable(Integer),
                    max: T.nilable(Integer),
                    min: T.nilable(Integer)
                  }
                )
              end
              def to_hash
              end
            end

            class Funding < ContextDev::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    ContextDev::Models::SearchResponse::Result::Entity::Company::Funding,
                    ContextDev::Internal::AnyHash
                  )
                end

              # Number of rounds, including those of unknown type.
              sig { returns(Integer) }
              attr_accessor :round_count

              # Rounds of known type. Only the latest round can include an amount.
              sig do
                returns(
                  T::Array[
                    ContextDev::Models::SearchResponse::Result::Entity::Company::Funding::Round
                  ]
                )
              end
              attr_accessor :rounds

              # Most recent round of known type. `null` when unknown.
              sig do
                returns(
                  T.nilable(
                    ContextDev::Models::SearchResponse::Result::Entity::Company::Funding::LatestRound
                  )
                )
              end
              attr_reader :latest_round

              sig do
                params(
                  latest_round:
                    T.nilable(
                      ContextDev::Models::SearchResponse::Result::Entity::Company::Funding::LatestRound::OrHash
                    )
                ).void
              end
              attr_writer :latest_round

              # Current funding stage, such as `series_b`. `null` when unknown.
              sig { returns(T.nilable(String)) }
              attr_accessor :stage

              # Total disclosed funding in US dollars, including amounts missing from `rounds`.
              sig { returns(T.nilable(Integer)) }
              attr_accessor :total_usd

              # Funding history.
              sig do
                params(
                  round_count: Integer,
                  rounds:
                    T::Array[
                      ContextDev::Models::SearchResponse::Result::Entity::Company::Funding::Round::OrHash
                    ],
                  latest_round:
                    T.nilable(
                      ContextDev::Models::SearchResponse::Result::Entity::Company::Funding::LatestRound::OrHash
                    ),
                  stage: T.nilable(String),
                  total_usd: T.nilable(Integer)
                ).returns(T.attached_class)
              end
              def self.new(
                # Number of rounds, including those of unknown type.
                round_count:,
                # Rounds of known type. Only the latest round can include an amount.
                rounds:,
                # Most recent round of known type. `null` when unknown.
                latest_round: nil,
                # Current funding stage, such as `series_b`. `null` when unknown.
                stage: nil,
                # Total disclosed funding in US dollars, including amounts missing from `rounds`.
                total_usd: nil
              )
              end

              sig do
                override.returns(
                  {
                    round_count: Integer,
                    rounds:
                      T::Array[
                        ContextDev::Models::SearchResponse::Result::Entity::Company::Funding::Round
                      ],
                    latest_round:
                      T.nilable(
                        ContextDev::Models::SearchResponse::Result::Entity::Company::Funding::LatestRound
                      ),
                    stage: T.nilable(String),
                    total_usd: T.nilable(Integer)
                  }
                )
              end
              def to_hash
              end

              class Round < ContextDev::Internal::Type::BaseModel
                OrHash =
                  T.type_alias do
                    T.any(
                      ContextDev::Models::SearchResponse::Result::Entity::Company::Funding::Round,
                      ContextDev::Internal::AnyHash
                    )
                  end

                # Announcement date, as `YYYY-MM-DD`.
                sig { returns(String) }
                attr_accessor :date

                # Round type, such as `seed` or `series_b`.
                sig { returns(String) }
                attr_accessor :type

                # Round size in US dollars. `null` when not available.
                sig { returns(T.nilable(Integer)) }
                attr_accessor :amount_usd

                # Whether the round is the `initial` financing or an `extension`. `null` when
                # unknown.
                sig do
                  returns(
                    T.nilable(
                      ContextDev::Models::SearchResponse::Result::Entity::Company::Funding::Round::Phase::TaggedSymbol
                    )
                  )
                end
                attr_accessor :phase

                sig do
                  params(
                    date: String,
                    type: String,
                    amount_usd: T.nilable(Integer),
                    phase:
                      T.nilable(
                        ContextDev::Models::SearchResponse::Result::Entity::Company::Funding::Round::Phase::OrSymbol
                      )
                  ).returns(T.attached_class)
                end
                def self.new(
                  # Announcement date, as `YYYY-MM-DD`.
                  date:,
                  # Round type, such as `seed` or `series_b`.
                  type:,
                  # Round size in US dollars. `null` when not available.
                  amount_usd: nil,
                  # Whether the round is the `initial` financing or an `extension`. `null` when
                  # unknown.
                  phase: nil
                )
                end

                sig do
                  override.returns(
                    {
                      date: String,
                      type: String,
                      amount_usd: T.nilable(Integer),
                      phase:
                        T.nilable(
                          ContextDev::Models::SearchResponse::Result::Entity::Company::Funding::Round::Phase::TaggedSymbol
                        )
                    }
                  )
                end
                def to_hash
                end

                # Whether the round is the `initial` financing or an `extension`. `null` when
                # unknown.
                module Phase
                  extend ContextDev::Internal::Type::Enum

                  TaggedSymbol =
                    T.type_alias do
                      T.all(
                        Symbol,
                        ContextDev::Models::SearchResponse::Result::Entity::Company::Funding::Round::Phase
                      )
                    end
                  OrSymbol = T.type_alias { T.any(Symbol, String) }

                  INITIAL =
                    T.let(
                      :initial,
                      ContextDev::Models::SearchResponse::Result::Entity::Company::Funding::Round::Phase::TaggedSymbol
                    )
                  EXTENSION =
                    T.let(
                      :extension,
                      ContextDev::Models::SearchResponse::Result::Entity::Company::Funding::Round::Phase::TaggedSymbol
                    )

                  sig do
                    override.returns(
                      T::Array[
                        ContextDev::Models::SearchResponse::Result::Entity::Company::Funding::Round::Phase::TaggedSymbol
                      ]
                    )
                  end
                  def self.values
                  end
                end
              end

              class LatestRound < ContextDev::Internal::Type::BaseModel
                OrHash =
                  T.type_alias do
                    T.any(
                      ContextDev::Models::SearchResponse::Result::Entity::Company::Funding::LatestRound,
                      ContextDev::Internal::AnyHash
                    )
                  end

                # Announcement date, as `YYYY-MM-DD`.
                sig { returns(String) }
                attr_accessor :date

                # Round type, such as `seed` or `series_b`.
                sig { returns(String) }
                attr_accessor :type

                # Round size in US dollars. `null` when not available.
                sig { returns(T.nilable(Integer)) }
                attr_accessor :amount_usd

                # Most recent round of known type. `null` when unknown.
                sig do
                  params(
                    date: String,
                    type: String,
                    amount_usd: T.nilable(Integer)
                  ).returns(T.attached_class)
                end
                def self.new(
                  # Announcement date, as `YYYY-MM-DD`.
                  date:,
                  # Round type, such as `seed` or `series_b`.
                  type:,
                  # Round size in US dollars. `null` when not available.
                  amount_usd: nil
                )
                end

                sig do
                  override.returns(
                    {
                      date: String,
                      type: String,
                      amount_usd: T.nilable(Integer)
                    }
                  )
                end
                def to_hash
                end
              end
            end

            class Headquarters < ContextDev::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    ContextDev::Models::SearchResponse::Result::Entity::Company::Headquarters,
                    ContextDev::Internal::AnyHash
                  )
                end

              # City.
              sig { returns(T.nilable(String)) }
              attr_accessor :city

              # ISO 3166-1 alpha-2 country code, such as `US`.
              sig { returns(T.nilable(String)) }
              attr_accessor :country_code

              # Postal code.
              sig { returns(T.nilable(String)) }
              attr_accessor :postal_code

              # State or region.
              sig { returns(T.nilable(String)) }
              attr_accessor :region

              # Street address.
              sig { returns(T.nilable(String)) }
              attr_accessor :street_address

              # Where the company is headquartered.
              sig do
                params(
                  city: T.nilable(String),
                  country_code: T.nilable(String),
                  postal_code: T.nilable(String),
                  region: T.nilable(String),
                  street_address: T.nilable(String)
                ).returns(T.attached_class)
              end
              def self.new(
                # City.
                city: nil,
                # ISO 3166-1 alpha-2 country code, such as `US`.
                country_code: nil,
                # Postal code.
                postal_code: nil,
                # State or region.
                region: nil,
                # Street address.
                street_address: nil
              )
              end

              sig do
                override.returns(
                  {
                    city: T.nilable(String),
                    country_code: T.nilable(String),
                    postal_code: T.nilable(String),
                    region: T.nilable(String),
                    street_address: T.nilable(String)
                  }
                )
              end
              def to_hash
              end
            end

            class Revenue < ContextDev::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    ContextDev::Models::SearchResponse::Result::Entity::Company::Revenue,
                    ContextDev::Internal::AnyHash
                  )
                end

              # High end of the annual revenue estimate, in US dollars.
              sig { returns(T.nilable(Integer)) }
              attr_accessor :max_usd

              # Low end of the annual revenue estimate, in US dollars.
              sig { returns(T.nilable(Integer)) }
              attr_accessor :min_usd

              # Estimated annual revenue range, in US dollars.
              sig do
                params(
                  max_usd: T.nilable(Integer),
                  min_usd: T.nilable(Integer)
                ).returns(T.attached_class)
              end
              def self.new(
                # High end of the annual revenue estimate, in US dollars.
                max_usd: nil,
                # Low end of the annual revenue estimate, in US dollars.
                min_usd: nil
              )
              end

              sig do
                override.returns(
                  { max_usd: T.nilable(Integer), min_usd: T.nilable(Integer) }
                )
              end
              def to_hash
              end
            end

            class Socials < ContextDev::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    ContextDev::Models::SearchResponse::Result::Entity::Company::Socials,
                    ContextDev::Internal::AnyHash
                  )
                end

              # Crunchbase profile URL. `null` when unknown.
              sig { returns(T.nilable(String)) }
              attr_accessor :crunchbase

              # Facebook page URL. `null` when unknown.
              sig { returns(T.nilable(String)) }
              attr_accessor :facebook

              # GitHub organization URL. `null` when unknown.
              sig { returns(T.nilable(String)) }
              attr_accessor :github

              # Instagram profile URL. `null` when unknown.
              sig { returns(T.nilable(String)) }
              attr_accessor :instagram

              # LinkedIn page URL. `null` when unknown.
              sig { returns(T.nilable(String)) }
              attr_accessor :linkedin

              # Wellfound profile URL. `null` when unknown.
              sig { returns(T.nilable(String)) }
              attr_accessor :wellfound

              # X (Twitter) profile URL. `null` when unknown.
              sig { returns(T.nilable(String)) }
              attr_accessor :x

              # YouTube channel URL. `null` when unknown.
              sig { returns(T.nilable(String)) }
              attr_accessor :youtube

              # Social profiles of the company.
              sig do
                params(
                  crunchbase: T.nilable(String),
                  facebook: T.nilable(String),
                  github: T.nilable(String),
                  instagram: T.nilable(String),
                  linkedin: T.nilable(String),
                  wellfound: T.nilable(String),
                  x: T.nilable(String),
                  youtube: T.nilable(String)
                ).returns(T.attached_class)
              end
              def self.new(
                # Crunchbase profile URL. `null` when unknown.
                crunchbase: nil,
                # Facebook page URL. `null` when unknown.
                facebook: nil,
                # GitHub organization URL. `null` when unknown.
                github: nil,
                # Instagram profile URL. `null` when unknown.
                instagram: nil,
                # LinkedIn page URL. `null` when unknown.
                linkedin: nil,
                # Wellfound profile URL. `null` when unknown.
                wellfound: nil,
                # X (Twitter) profile URL. `null` when unknown.
                x: nil,
                # YouTube channel URL. `null` when unknown.
                youtube: nil
              )
              end

              sig do
                override.returns(
                  {
                    crunchbase: T.nilable(String),
                    facebook: T.nilable(String),
                    github: T.nilable(String),
                    instagram: T.nilable(String),
                    linkedin: T.nilable(String),
                    wellfound: T.nilable(String),
                    x: T.nilable(String),
                    youtube: T.nilable(String)
                  }
                )
              end
              def to_hash
              end
            end
          end

          class Person < ContextDev::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  ContextDev::Models::SearchResponse::Result::Entity::Person,
                  ContextDev::Internal::AnyHash
                )
              end

            # Full name.
            sig { returns(String) }
            attr_accessor :name

            # `self` describes the result itself. `mention` is something the result
            # references.
            sig do
              returns(
                ContextDev::Models::SearchResponse::Result::Entity::Person::Relation::TaggedSymbol
              )
            end
            attr_accessor :relation

            # Always `person`.
            sig { returns(Symbol) }
            attr_accessor :type

            # Stable ID of the record. Always present for `self`; missing for mentions that
            # couldn't be matched.
            sig { returns(T.nilable(String)) }
            attr_reader :id

            sig { params(id: String).void }
            attr_writer :id

            # What the person does.
            sig { returns(T.nilable(String)) }
            attr_accessor :description

            # Whether the person is currently a founder or co-founder. `null` when unknown.
            sig { returns(T.nilable(T::Boolean)) }
            attr_accessor :is_founder

            # Where the person lives.
            sig do
              returns(
                T.nilable(
                  ContextDev::Models::SearchResponse::Result::Entity::Person::Location
                )
              )
            end
            attr_reader :location

            sig do
              params(
                location:
                  ContextDev::Models::SearchResponse::Result::Entity::Person::Location::OrHash
              ).void
            end
            attr_writer :location

            # How well the person matches the query. Returned only in `ultra` mode.
            sig do
              returns(
                T.nilable(
                  ContextDev::Models::SearchResponse::Result::Entity::Person::Match
                )
              )
            end
            attr_reader :match

            sig do
              params(
                match:
                  ContextDev::Models::SearchResponse::Result::Entity::Person::Match::OrHash
              ).void
            end
            attr_writer :match

            # Public profile URLs. Send one to `POST /people/enrich` as `social_urls` for the
            # full profile.
            sig { returns(T.nilable(T::Array[String])) }
            attr_reader :profiles

            sig { params(profiles: T::Array[String]).void }
            attr_writer :profiles

            # The person's current role.
            sig do
              returns(
                T.nilable(
                  ContextDev::Models::SearchResponse::Result::Entity::Person::Role
                )
              )
            end
            attr_reader :role

            sig do
              params(
                role:
                  ContextDev::Models::SearchResponse::Result::Entity::Person::Role::OrHash
              ).void
            end
            attr_writer :role

            # Schools attended.
            sig { returns(T.nilable(T::Array[String])) }
            attr_reader :schools

            sig { params(schools: T::Array[String]).void }
            attr_writer :schools

            # Professional skills.
            sig { returns(T.nilable(T::Array[String])) }
            attr_reader :skills

            sig { params(skills: T::Array[String]).void }
            attr_writer :skills

            # Years of professional experience. `null` when unknown.
            sig { returns(T.nilable(Integer)) }
            attr_accessor :years_of_experience

            # A person, with any professional details available.
            sig do
              params(
                name: String,
                relation:
                  ContextDev::Models::SearchResponse::Result::Entity::Person::Relation::OrSymbol,
                id: String,
                description: T.nilable(String),
                is_founder: T.nilable(T::Boolean),
                location:
                  ContextDev::Models::SearchResponse::Result::Entity::Person::Location::OrHash,
                match:
                  ContextDev::Models::SearchResponse::Result::Entity::Person::Match::OrHash,
                profiles: T::Array[String],
                role:
                  ContextDev::Models::SearchResponse::Result::Entity::Person::Role::OrHash,
                schools: T::Array[String],
                skills: T::Array[String],
                years_of_experience: T.nilable(Integer),
                type: Symbol
              ).returns(T.attached_class)
            end
            def self.new(
              # Full name.
              name:,
              # `self` describes the result itself. `mention` is something the result
              # references.
              relation:,
              # Stable ID of the record. Always present for `self`; missing for mentions that
              # couldn't be matched.
              id: nil,
              # What the person does.
              description: nil,
              # Whether the person is currently a founder or co-founder. `null` when unknown.
              is_founder: nil,
              # Where the person lives.
              location: nil,
              # How well the person matches the query. Returned only in `ultra` mode.
              match: nil,
              # Public profile URLs. Send one to `POST /people/enrich` as `social_urls` for the
              # full profile.
              profiles: nil,
              # The person's current role.
              role: nil,
              # Schools attended.
              schools: nil,
              # Professional skills.
              skills: nil,
              # Years of professional experience. `null` when unknown.
              years_of_experience: nil,
              # Always `person`.
              type: :person
            )
            end

            sig do
              override.returns(
                {
                  name: String,
                  relation:
                    ContextDev::Models::SearchResponse::Result::Entity::Person::Relation::TaggedSymbol,
                  type: Symbol,
                  id: String,
                  description: T.nilable(String),
                  is_founder: T.nilable(T::Boolean),
                  location:
                    ContextDev::Models::SearchResponse::Result::Entity::Person::Location,
                  match:
                    ContextDev::Models::SearchResponse::Result::Entity::Person::Match,
                  profiles: T::Array[String],
                  role:
                    ContextDev::Models::SearchResponse::Result::Entity::Person::Role,
                  schools: T::Array[String],
                  skills: T::Array[String],
                  years_of_experience: T.nilable(Integer)
                }
              )
            end
            def to_hash
            end

            # `self` describes the result itself. `mention` is something the result
            # references.
            module Relation
              extend ContextDev::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    ContextDev::Models::SearchResponse::Result::Entity::Person::Relation
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              SELF =
                T.let(
                  :self,
                  ContextDev::Models::SearchResponse::Result::Entity::Person::Relation::TaggedSymbol
                )
              MENTION =
                T.let(
                  :mention,
                  ContextDev::Models::SearchResponse::Result::Entity::Person::Relation::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    ContextDev::Models::SearchResponse::Result::Entity::Person::Relation::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end

            class Location < ContextDev::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    ContextDev::Models::SearchResponse::Result::Entity::Person::Location,
                    ContextDev::Internal::AnyHash
                  )
                end

              # City.
              sig { returns(T.nilable(String)) }
              attr_accessor :city

              # ISO 3166-1 alpha-2 country code, such as `US`.
              sig { returns(T.nilable(String)) }
              attr_accessor :country_code

              # State or region.
              sig { returns(T.nilable(String)) }
              attr_accessor :region

              # Where the person lives.
              sig do
                params(
                  city: T.nilable(String),
                  country_code: T.nilable(String),
                  region: T.nilable(String)
                ).returns(T.attached_class)
              end
              def self.new(
                # City.
                city:,
                # ISO 3166-1 alpha-2 country code, such as `US`.
                country_code:,
                # State or region.
                region:
              )
              end

              sig do
                override.returns(
                  {
                    city: T.nilable(String),
                    country_code: T.nilable(String),
                    region: T.nilable(String)
                  }
                )
              end
              def to_hash
              end
            end

            class Match < ContextDev::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    ContextDev::Models::SearchResponse::Result::Entity::Person::Match,
                    ContextDev::Internal::AnyHash
                  )
                end

              # How well the person matches the query, from 0 to 1.
              sig { returns(Float) }
              attr_accessor :confidence

              # How well the person matches the query. Returned only in `ultra` mode.
              sig { params(confidence: Float).returns(T.attached_class) }
              def self.new(
                # How well the person matches the query, from 0 to 1.
                confidence:
              )
              end

              sig { override.returns({ confidence: Float }) }
              def to_hash
              end
            end

            class Role < ContextDev::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    ContextDev::Models::SearchResponse::Result::Entity::Person::Role,
                    ContextDev::Internal::AnyHash
                  )
                end

              # Current employer. `null` when unknown.
              sig do
                returns(
                  T.nilable(
                    ContextDev::Models::SearchResponse::Result::Entity::Person::Role::Company
                  )
                )
              end
              attr_reader :company

              sig do
                params(
                  company:
                    T.nilable(
                      ContextDev::Models::SearchResponse::Result::Entity::Person::Role::Company::OrHash
                    )
                ).void
              end
              attr_writer :company

              # Areas of responsibility, such as `sales`.
              sig { returns(T::Array[String]) }
              attr_accessor :functions

              # Seniority level, such as `executive`.
              sig { returns(T.nilable(String)) }
              attr_accessor :seniority

              # When the role started, as `YYYY-MM-DD`.
              sig { returns(T.nilable(String)) }
              attr_accessor :started_on

              # Job title.
              sig { returns(T.nilable(String)) }
              attr_accessor :title

              # The person's current role.
              sig do
                params(
                  company:
                    T.nilable(
                      ContextDev::Models::SearchResponse::Result::Entity::Person::Role::Company::OrHash
                    ),
                  functions: T::Array[String],
                  seniority: T.nilable(String),
                  started_on: T.nilable(String),
                  title: T.nilable(String)
                ).returns(T.attached_class)
              end
              def self.new(
                # Current employer. `null` when unknown.
                company:,
                # Areas of responsibility, such as `sales`.
                functions:,
                # Seniority level, such as `executive`.
                seniority:,
                # When the role started, as `YYYY-MM-DD`.
                started_on:,
                # Job title.
                title:
              )
              end

              sig do
                override.returns(
                  {
                    company:
                      T.nilable(
                        ContextDev::Models::SearchResponse::Result::Entity::Person::Role::Company
                      ),
                    functions: T::Array[String],
                    seniority: T.nilable(String),
                    started_on: T.nilable(String),
                    title: T.nilable(String)
                  }
                )
              end
              def to_hash
              end

              class Company < ContextDev::Internal::Type::BaseModel
                OrHash =
                  T.type_alias do
                    T.any(
                      ContextDev::Models::SearchResponse::Result::Entity::Person::Role::Company,
                      ContextDev::Internal::AnyHash
                    )
                  end

                # Website domain of the company.
                sig { returns(T.nilable(String)) }
                attr_accessor :domain

                # Company name.
                sig { returns(T.nilable(String)) }
                attr_accessor :name

                # Current employer. `null` when unknown.
                sig do
                  params(
                    domain: T.nilable(String),
                    name: T.nilable(String)
                  ).returns(T.attached_class)
                end
                def self.new(
                  # Website domain of the company.
                  domain:,
                  # Company name.
                  name:
                )
                end

                sig do
                  override.returns(
                    { domain: T.nilable(String), name: T.nilable(String) }
                  )
                end
                def to_hash
                end
              end
            end
          end

          class Paper < ContextDev::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  ContextDev::Models::SearchResponse::Result::Entity::Paper,
                  ContextDev::Internal::AnyHash
                )
              end

            # `self` describes the result itself. `mention` is something the result
            # references.
            sig do
              returns(
                ContextDev::Models::SearchResponse::Result::Entity::Paper::Relation::TaggedSymbol
              )
            end
            attr_accessor :relation

            # Title of the paper.
            sig { returns(String) }
            attr_accessor :title

            # Always `paper`.
            sig { returns(Symbol) }
            attr_accessor :type

            # Stable ID of the record. Always present for `self`; missing for mentions that
            # couldn't be matched.
            sig { returns(T.nilable(String)) }
            attr_reader :id

            sig { params(id: String).void }
            attr_writer :id

            # Format of the full text at `full_text_url`. `jats` is JATS XML.
            sig do
              returns(
                T.nilable(
                  ContextDev::Models::SearchResponse::Result::Entity::Paper::FullTextFormat::TaggedSymbol
                )
              )
            end
            attr_reader :full_text_format

            sig do
              params(
                full_text_format:
                  ContextDev::Models::SearchResponse::Result::Entity::Paper::FullTextFormat::OrSymbol
              ).void
            end
            attr_writer :full_text_format

            # Direct URL of the full text.
            sig { returns(T.nilable(String)) }
            attr_reader :full_text_url

            sig { params(full_text_url: String).void }
            attr_writer :full_text_url

            # When the paper was published. `null` when unknown.
            sig { returns(T.nilable(Time)) }
            attr_accessor :published_at

            # Passage that matches your query, or the opening passage when you send only a
            # paper ID.
            sig { returns(T.nilable(String)) }
            attr_reader :snippet

            sig { params(snippet: String).void }
            attr_writer :snippet

            # URL of the paper's landing page.
            sig { returns(T.nilable(String)) }
            attr_reader :url

            sig { params(url: String).void }
            attr_writer :url

            # A research paper, with any details available.
            sig do
              params(
                relation:
                  ContextDev::Models::SearchResponse::Result::Entity::Paper::Relation::OrSymbol,
                title: String,
                id: String,
                full_text_format:
                  ContextDev::Models::SearchResponse::Result::Entity::Paper::FullTextFormat::OrSymbol,
                full_text_url: String,
                published_at: T.nilable(Time),
                snippet: String,
                url: String,
                type: Symbol
              ).returns(T.attached_class)
            end
            def self.new(
              # `self` describes the result itself. `mention` is something the result
              # references.
              relation:,
              # Title of the paper.
              title:,
              # Stable ID of the record. Always present for `self`; missing for mentions that
              # couldn't be matched.
              id: nil,
              # Format of the full text at `full_text_url`. `jats` is JATS XML.
              full_text_format: nil,
              # Direct URL of the full text.
              full_text_url: nil,
              # When the paper was published. `null` when unknown.
              published_at: nil,
              # Passage that matches your query, or the opening passage when you send only a
              # paper ID.
              snippet: nil,
              # URL of the paper's landing page.
              url: nil,
              # Always `paper`.
              type: :paper
            )
            end

            sig do
              override.returns(
                {
                  relation:
                    ContextDev::Models::SearchResponse::Result::Entity::Paper::Relation::TaggedSymbol,
                  title: String,
                  type: Symbol,
                  id: String,
                  full_text_format:
                    ContextDev::Models::SearchResponse::Result::Entity::Paper::FullTextFormat::TaggedSymbol,
                  full_text_url: String,
                  published_at: T.nilable(Time),
                  snippet: String,
                  url: String
                }
              )
            end
            def to_hash
            end

            # `self` describes the result itself. `mention` is something the result
            # references.
            module Relation
              extend ContextDev::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    ContextDev::Models::SearchResponse::Result::Entity::Paper::Relation
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              SELF =
                T.let(
                  :self,
                  ContextDev::Models::SearchResponse::Result::Entity::Paper::Relation::TaggedSymbol
                )
              MENTION =
                T.let(
                  :mention,
                  ContextDev::Models::SearchResponse::Result::Entity::Paper::Relation::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    ContextDev::Models::SearchResponse::Result::Entity::Paper::Relation::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end

            # Format of the full text at `full_text_url`. `jats` is JATS XML.
            module FullTextFormat
              extend ContextDev::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    ContextDev::Models::SearchResponse::Result::Entity::Paper::FullTextFormat
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              PDF =
                T.let(
                  :pdf,
                  ContextDev::Models::SearchResponse::Result::Entity::Paper::FullTextFormat::TaggedSymbol
                )
              HTML =
                T.let(
                  :html,
                  ContextDev::Models::SearchResponse::Result::Entity::Paper::FullTextFormat::TaggedSymbol
                )
              JATS =
                T.let(
                  :jats,
                  ContextDev::Models::SearchResponse::Result::Entity::Paper::FullTextFormat::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    ContextDev::Models::SearchResponse::Result::Entity::Paper::FullTextFormat::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          sig do
            override.returns(
              T::Array[
                ContextDev::Models::SearchResponse::Result::Entity::Variants
              ]
            )
          end
          def self.variants
          end
        end
      end

      class KeyMetadata < ContextDev::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              ContextDev::Models::SearchResponse::KeyMetadata,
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

      class Swarm < ContextDev::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              ContextDev::Models::SearchResponse::Swarm,
              ContextDev::Internal::AnyHash
            )
          end

        # Share this ID across agents in the same organization. Use a new ID for each
        # research run.
        sig { returns(String) }
        attr_accessor :id

        sig { returns(Integer) }
        attr_accessor :duplicates_skipped

        # No remaining candidates in this retrieval window and no next page.
        sig { returns(T::Boolean) }
        attr_accessor :exhausted

        sig do
          params(
            id: String,
            duplicates_skipped: Integer,
            exhausted: T::Boolean
          ).returns(T.attached_class)
        end
        def self.new(
          # Share this ID across agents in the same organization. Use a new ID for each
          # research run.
          id:,
          duplicates_skipped:,
          # No remaining candidates in this retrieval window and no next page.
          exhausted:
        )
        end

        sig do
          override.returns(
            { id: String, duplicates_skipped: Integer, exhausted: T::Boolean }
          )
        end
        def to_hash
        end
      end
    end
  end
end
