# frozen_string_literal: true

module ContextDev
  module Models
    # @see ContextDev::Resources::Client#search
    class SearchResponse < ContextDev::Internal::Type::BaseModel
      # @!attribute next_cursor
      #   Pass as `cursor` to fetch the next page. `null` on the last page, and always on
      #   `web`.
      #
      #   @return [String, nil]
      required :next_cursor, String, nil?: true

      # @!attribute request_id
      #   Unique ID of this request, also in `X-Request-Id`. Include it when contacting
      #   support.
      #
      #   @return [String]
      required :request_id, String

      # @!attribute results
      #   Results, best match first.
      #
      #   @return [Array<ContextDev::Models::SearchResponse::Result>]
      required :results, -> { ContextDev::Internal::Type::ArrayOf[ContextDev::Models::SearchResponse::Result] }

      # @!attribute key_metadata
      #   Credits this request used and your remaining balance.
      #
      #   @return [ContextDev::Models::SearchResponse::KeyMetadata, nil]
      optional :key_metadata, -> { ContextDev::Models::SearchResponse::KeyMetadata }

      # @!attribute swarm
      #
      #   @return [ContextDev::Models::SearchResponse::Swarm, nil]
      optional :swarm, -> { ContextDev::Models::SearchResponse::Swarm }

      # @!method initialize(next_cursor:, request_id:, results:, key_metadata: nil, swarm: nil)
      #   Some parameter documentations has been truncated, see
      #   {ContextDev::Models::SearchResponse} for more details.
      #
      #   @param next_cursor [String, nil] Pass as `cursor` to fetch the next page. `null` on the last page, and always on
      #
      #   @param request_id [String] Unique ID of this request, also in `X-Request-Id`. Include it when contacting su
      #
      #   @param results [Array<ContextDev::Models::SearchResponse::Result>] Results, best match first.
      #
      #   @param key_metadata [ContextDev::Models::SearchResponse::KeyMetadata] Credits this request used and your remaining balance.
      #
      #   @param swarm [ContextDev::Models::SearchResponse::Swarm]

      class Result < ContextDev::Internal::Type::BaseModel
        # @!attribute description
        #   Short summary of the result.
        #
        #   @return [String]
        required :description, String

        # @!attribute entities
        #   Company, person, and paper details: for the result itself (`self`) or anything
        #   it references (`mention`). `null` means unknown. Skip types you don't recognize.
        #
        #   @return [Array<ContextDev::Models::SearchResponse::Result::Entity::Company, ContextDev::Models::SearchResponse::Result::Entity::Person, ContextDev::Models::SearchResponse::Result::Entity::Paper>]
        required :entities,
                 -> { ContextDev::Internal::Type::ArrayOf[union: ContextDev::Models::SearchResponse::Result::Entity] }

        # @!attribute published_at
        #   Publish date, in ISO 8601. `null` when unknown.
        #
        #   @return [Time, nil]
        required :published_at, Time, nil?: true

        # @!attribute title
        #   Page title, headline, paper title, person's name, or company name.
        #
        #   @return [String]
        required :title, String

        # @!attribute url
        #   Link to the page, article, paper, LinkedIn profile, or company website.
        #
        #   @return [String]
        required :url, String

        # @!attribute highlights
        #   Passages of the result that best match your query. Returned when you send
        #   `highlights`.
        #
        #   @return [Array<String>, nil]
        optional :highlights, ContextDev::Internal::Type::ArrayOf[String]

        # @!method initialize(description:, entities:, published_at:, title:, url:, highlights: nil)
        #   Some parameter documentations has been truncated, see
        #   {ContextDev::Models::SearchResponse::Result} for more details.
        #
        #   @param description [String] Short summary of the result.
        #
        #   @param entities [Array<ContextDev::Models::SearchResponse::Result::Entity::Company, ContextDev::Models::SearchResponse::Result::Entity::Person, ContextDev::Models::SearchResponse::Result::Entity::Paper>] Company, person, and paper details: for the result itself (`self`) or anything i
        #
        #   @param published_at [Time, nil] Publish date, in ISO 8601. `null` when unknown.
        #
        #   @param title [String] Page title, headline, paper title, person's name, or company name.
        #
        #   @param url [String] Link to the page, article, paper, LinkedIn profile, or company website.
        #
        #   @param highlights [Array<String>] Passages of the result that best match your query. Returned when you send `highl

        # A company, with any business details available.
        module Entity
          extend ContextDev::Internal::Type::Union

          discriminator :type

          # A company, with any business details available.
          variant :company, -> { ContextDev::Models::SearchResponse::Result::Entity::Company }

          # A person, with any professional details available.
          variant :person, -> { ContextDev::Models::SearchResponse::Result::Entity::Person }

          # A research paper, with any details available.
          variant :paper, -> { ContextDev::Models::SearchResponse::Result::Entity::Paper }

          class Company < ContextDev::Internal::Type::BaseModel
            # @!attribute name
            #   Company name or, if unavailable, its domain.
            #
            #   @return [String]
            required :name, String

            # @!attribute relation
            #   `self` describes the result itself. `mention` is something the result
            #   references.
            #
            #   @return [Symbol, ContextDev::Models::SearchResponse::Result::Entity::Company::Relation]
            required :relation, enum: -> { ContextDev::Models::SearchResponse::Result::Entity::Company::Relation }

            # @!attribute type
            #   Always `company`.
            #
            #   @return [Symbol, :company]
            required :type, const: :company

            # @!attribute id
            #   Stable ID of the record. Always present for `self`; missing for mentions that
            #   couldn't be matched.
            #
            #   @return [String, nil]
            optional :id, String

            # @!attribute description
            #   What the company does.
            #
            #   @return [String, nil]
            optional :description, String, nil?: true

            # @!attribute domain
            #   Website domain of the company.
            #
            #   @return [String, nil]
            optional :domain, String

            # @!attribute employees
            #   Employee headcount, as an exact count, a range, or both.
            #
            #   @return [ContextDev::Models::SearchResponse::Result::Entity::Company::Employees, nil]
            optional :employees, -> { ContextDev::Models::SearchResponse::Result::Entity::Company::Employees }

            # @!attribute founded_year
            #   Year the company was founded.
            #
            #   @return [Integer, nil]
            optional :founded_year, Integer, nil?: true

            # @!attribute funding
            #   Funding history.
            #
            #   @return [ContextDev::Models::SearchResponse::Result::Entity::Company::Funding, nil]
            optional :funding, -> { ContextDev::Models::SearchResponse::Result::Entity::Company::Funding }

            # @!attribute headquarters
            #   Where the company is headquartered.
            #
            #   @return [ContextDev::Models::SearchResponse::Result::Entity::Company::Headquarters, nil]
            optional :headquarters, -> { ContextDev::Models::SearchResponse::Result::Entity::Company::Headquarters }

            # @!attribute industries
            #   Industries the company operates in.
            #
            #   @return [Array<String>, nil]
            optional :industries, ContextDev::Internal::Type::ArrayOf[String]

            # @!attribute operating_status
            #   Operating status, such as `active`, `acquired`, or `closed`.
            #
            #   @return [String, nil]
            optional :operating_status, String, nil?: true

            # @!attribute organization_type
            #   Company type, such as `public_company` or `privately_held`.
            #
            #   @return [String, nil]
            optional :organization_type, String, nil?: true

            # @!attribute revenue
            #   Estimated annual revenue range, in US dollars.
            #
            #   @return [ContextDev::Models::SearchResponse::Result::Entity::Company::Revenue, nil]
            optional :revenue, -> { ContextDev::Models::SearchResponse::Result::Entity::Company::Revenue }

            # @!attribute socials
            #   Social profiles of the company.
            #
            #   @return [ContextDev::Models::SearchResponse::Result::Entity::Company::Socials, nil]
            optional :socials, -> { ContextDev::Models::SearchResponse::Result::Entity::Company::Socials }

            # @!attribute stock_symbols
            #   Known stock listings and ticker symbols.
            #
            #   @return [Array<String>, nil]
            optional :stock_symbols, ContextDev::Internal::Type::ArrayOf[String]

            # @!method initialize(name:, relation:, id: nil, description: nil, domain: nil, employees: nil, founded_year: nil, funding: nil, headquarters: nil, industries: nil, operating_status: nil, organization_type: nil, revenue: nil, socials: nil, stock_symbols: nil, type: :company)
            #   Some parameter documentations has been truncated, see
            #   {ContextDev::Models::SearchResponse::Result::Entity::Company} for more details.
            #
            #   A company, with any business details available.
            #
            #   @param name [String] Company name or, if unavailable, its domain.
            #
            #   @param relation [Symbol, ContextDev::Models::SearchResponse::Result::Entity::Company::Relation] `self` describes the result itself. `mention` is something the result references
            #
            #   @param id [String] Stable ID of the record. Always present for `self`; missing for mentions that co
            #
            #   @param description [String, nil] What the company does.
            #
            #   @param domain [String] Website domain of the company.
            #
            #   @param employees [ContextDev::Models::SearchResponse::Result::Entity::Company::Employees] Employee headcount, as an exact count, a range, or both.
            #
            #   @param founded_year [Integer, nil] Year the company was founded.
            #
            #   @param funding [ContextDev::Models::SearchResponse::Result::Entity::Company::Funding] Funding history.
            #
            #   @param headquarters [ContextDev::Models::SearchResponse::Result::Entity::Company::Headquarters] Where the company is headquartered.
            #
            #   @param industries [Array<String>] Industries the company operates in.
            #
            #   @param operating_status [String, nil] Operating status, such as `active`, `acquired`, or `closed`.
            #
            #   @param organization_type [String, nil] Company type, such as `public_company` or `privately_held`.
            #
            #   @param revenue [ContextDev::Models::SearchResponse::Result::Entity::Company::Revenue] Estimated annual revenue range, in US dollars.
            #
            #   @param socials [ContextDev::Models::SearchResponse::Result::Entity::Company::Socials] Social profiles of the company.
            #
            #   @param stock_symbols [Array<String>] Known stock listings and ticker symbols.
            #
            #   @param type [Symbol, :company] Always `company`.

            # `self` describes the result itself. `mention` is something the result
            # references.
            #
            # @see ContextDev::Models::SearchResponse::Result::Entity::Company#relation
            module Relation
              extend ContextDev::Internal::Type::Enum

              SELF = :self
              MENTION = :mention

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # @see ContextDev::Models::SearchResponse::Result::Entity::Company#employees
            class Employees < ContextDev::Internal::Type::BaseModel
              # @!attribute count
              #   Exact employee count. `null` when unknown.
              #
              #   @return [Integer, nil]
              optional :count, Integer, nil?: true

              # @!attribute max
              #   Upper bound of the headcount range. `null` for open-ended ranges.
              #
              #   @return [Integer, nil]
              optional :max, Integer, nil?: true

              # @!attribute min
              #   Lower bound of the headcount range.
              #
              #   @return [Integer, nil]
              optional :min, Integer, nil?: true

              # @!method initialize(count: nil, max: nil, min: nil)
              #   Employee headcount, as an exact count, a range, or both.
              #
              #   @param count [Integer, nil] Exact employee count. `null` when unknown.
              #
              #   @param max [Integer, nil] Upper bound of the headcount range. `null` for open-ended ranges.
              #
              #   @param min [Integer, nil] Lower bound of the headcount range.
            end

            # @see ContextDev::Models::SearchResponse::Result::Entity::Company#funding
            class Funding < ContextDev::Internal::Type::BaseModel
              # @!attribute round_count
              #   Number of rounds, including those of unknown type.
              #
              #   @return [Integer]
              required :round_count, Integer

              # @!attribute rounds
              #   Rounds of known type. Only the latest round can include an amount.
              #
              #   @return [Array<ContextDev::Models::SearchResponse::Result::Entity::Company::Funding::Round>]
              required :rounds,
                       -> { ContextDev::Internal::Type::ArrayOf[ContextDev::Models::SearchResponse::Result::Entity::Company::Funding::Round] }

              # @!attribute latest_round
              #   Most recent round of known type. `null` when unknown.
              #
              #   @return [ContextDev::Models::SearchResponse::Result::Entity::Company::Funding::LatestRound, nil]
              optional :latest_round,
                       -> { ContextDev::Models::SearchResponse::Result::Entity::Company::Funding::LatestRound },
                       nil?: true

              # @!attribute stage
              #   Current funding stage, such as `series_b`. `null` when unknown.
              #
              #   @return [String, nil]
              optional :stage, String, nil?: true

              # @!attribute total_usd
              #   Total disclosed funding in US dollars, including amounts missing from `rounds`.
              #
              #   @return [Integer, nil]
              optional :total_usd, Integer, nil?: true

              # @!method initialize(round_count:, rounds:, latest_round: nil, stage: nil, total_usd: nil)
              #   Funding history.
              #
              #   @param round_count [Integer] Number of rounds, including those of unknown type.
              #
              #   @param rounds [Array<ContextDev::Models::SearchResponse::Result::Entity::Company::Funding::Round>] Rounds of known type. Only the latest round can include an amount.
              #
              #   @param latest_round [ContextDev::Models::SearchResponse::Result::Entity::Company::Funding::LatestRound, nil] Most recent round of known type. `null` when unknown.
              #
              #   @param stage [String, nil] Current funding stage, such as `series_b`. `null` when unknown.
              #
              #   @param total_usd [Integer, nil] Total disclosed funding in US dollars, including amounts missing from `rounds`.

              class Round < ContextDev::Internal::Type::BaseModel
                # @!attribute date
                #   Announcement date, as `YYYY-MM-DD`.
                #
                #   @return [String]
                required :date, String

                # @!attribute type
                #   Round type, such as `seed` or `series_b`.
                #
                #   @return [String]
                required :type, String

                # @!attribute amount_usd
                #   Round size in US dollars. `null` when not available.
                #
                #   @return [Integer, nil]
                optional :amount_usd, Integer, nil?: true

                # @!attribute phase
                #   Whether the round is the `initial` financing or an `extension`. `null` when
                #   unknown.
                #
                #   @return [Symbol, ContextDev::Models::SearchResponse::Result::Entity::Company::Funding::Round::Phase, nil]
                optional :phase,
                         enum: -> { ContextDev::Models::SearchResponse::Result::Entity::Company::Funding::Round::Phase },
                         nil?: true

                # @!method initialize(date:, type:, amount_usd: nil, phase: nil)
                #   Some parameter documentations has been truncated, see
                #   {ContextDev::Models::SearchResponse::Result::Entity::Company::Funding::Round}
                #   for more details.
                #
                #   @param date [String] Announcement date, as `YYYY-MM-DD`.
                #
                #   @param type [String] Round type, such as `seed` or `series_b`.
                #
                #   @param amount_usd [Integer, nil] Round size in US dollars. `null` when not available.
                #
                #   @param phase [Symbol, ContextDev::Models::SearchResponse::Result::Entity::Company::Funding::Round::Phase, nil] Whether the round is the `initial` financing or an `extension`. `null` when unkn

                # Whether the round is the `initial` financing or an `extension`. `null` when
                # unknown.
                #
                # @see ContextDev::Models::SearchResponse::Result::Entity::Company::Funding::Round#phase
                module Phase
                  extend ContextDev::Internal::Type::Enum

                  INITIAL = :initial
                  EXTENSION = :extension

                  # @!method self.values
                  #   @return [Array<Symbol>]
                end
              end

              # @see ContextDev::Models::SearchResponse::Result::Entity::Company::Funding#latest_round
              class LatestRound < ContextDev::Internal::Type::BaseModel
                # @!attribute date
                #   Announcement date, as `YYYY-MM-DD`.
                #
                #   @return [String]
                required :date, String

                # @!attribute type
                #   Round type, such as `seed` or `series_b`.
                #
                #   @return [String]
                required :type, String

                # @!attribute amount_usd
                #   Round size in US dollars. `null` when not available.
                #
                #   @return [Integer, nil]
                optional :amount_usd, Integer, nil?: true

                # @!method initialize(date:, type:, amount_usd: nil)
                #   Most recent round of known type. `null` when unknown.
                #
                #   @param date [String] Announcement date, as `YYYY-MM-DD`.
                #
                #   @param type [String] Round type, such as `seed` or `series_b`.
                #
                #   @param amount_usd [Integer, nil] Round size in US dollars. `null` when not available.
              end
            end

            # @see ContextDev::Models::SearchResponse::Result::Entity::Company#headquarters
            class Headquarters < ContextDev::Internal::Type::BaseModel
              # @!attribute city
              #   City.
              #
              #   @return [String, nil]
              optional :city, String, nil?: true

              # @!attribute country_code
              #   ISO 3166-1 alpha-2 country code, such as `US`.
              #
              #   @return [String, nil]
              optional :country_code, String, nil?: true

              # @!attribute postal_code
              #   Postal code.
              #
              #   @return [String, nil]
              optional :postal_code, String, nil?: true

              # @!attribute region
              #   State or region.
              #
              #   @return [String, nil]
              optional :region, String, nil?: true

              # @!attribute street_address
              #   Street address.
              #
              #   @return [String, nil]
              optional :street_address, String, nil?: true

              # @!method initialize(city: nil, country_code: nil, postal_code: nil, region: nil, street_address: nil)
              #   Where the company is headquartered.
              #
              #   @param city [String, nil] City.
              #
              #   @param country_code [String, nil] ISO 3166-1 alpha-2 country code, such as `US`.
              #
              #   @param postal_code [String, nil] Postal code.
              #
              #   @param region [String, nil] State or region.
              #
              #   @param street_address [String, nil] Street address.
            end

            # @see ContextDev::Models::SearchResponse::Result::Entity::Company#revenue
            class Revenue < ContextDev::Internal::Type::BaseModel
              # @!attribute max_usd
              #   High end of the annual revenue estimate, in US dollars.
              #
              #   @return [Integer, nil]
              optional :max_usd, Integer, nil?: true

              # @!attribute min_usd
              #   Low end of the annual revenue estimate, in US dollars.
              #
              #   @return [Integer, nil]
              optional :min_usd, Integer, nil?: true

              # @!method initialize(max_usd: nil, min_usd: nil)
              #   Estimated annual revenue range, in US dollars.
              #
              #   @param max_usd [Integer, nil] High end of the annual revenue estimate, in US dollars.
              #
              #   @param min_usd [Integer, nil] Low end of the annual revenue estimate, in US dollars.
            end

            # @see ContextDev::Models::SearchResponse::Result::Entity::Company#socials
            class Socials < ContextDev::Internal::Type::BaseModel
              # @!attribute crunchbase
              #   Crunchbase profile URL. `null` when unknown.
              #
              #   @return [String, nil]
              optional :crunchbase, String, nil?: true

              # @!attribute facebook
              #   Facebook page URL. `null` when unknown.
              #
              #   @return [String, nil]
              optional :facebook, String, nil?: true

              # @!attribute github
              #   GitHub organization URL. `null` when unknown.
              #
              #   @return [String, nil]
              optional :github, String, nil?: true

              # @!attribute instagram
              #   Instagram profile URL. `null` when unknown.
              #
              #   @return [String, nil]
              optional :instagram, String, nil?: true

              # @!attribute linkedin
              #   LinkedIn page URL. `null` when unknown.
              #
              #   @return [String, nil]
              optional :linkedin, String, nil?: true

              # @!attribute wellfound
              #   Wellfound profile URL. `null` when unknown.
              #
              #   @return [String, nil]
              optional :wellfound, String, nil?: true

              # @!attribute x
              #   X (Twitter) profile URL. `null` when unknown.
              #
              #   @return [String, nil]
              optional :x, String, nil?: true

              # @!attribute youtube
              #   YouTube channel URL. `null` when unknown.
              #
              #   @return [String, nil]
              optional :youtube, String, nil?: true

              # @!method initialize(crunchbase: nil, facebook: nil, github: nil, instagram: nil, linkedin: nil, wellfound: nil, x: nil, youtube: nil)
              #   Social profiles of the company.
              #
              #   @param crunchbase [String, nil] Crunchbase profile URL. `null` when unknown.
              #
              #   @param facebook [String, nil] Facebook page URL. `null` when unknown.
              #
              #   @param github [String, nil] GitHub organization URL. `null` when unknown.
              #
              #   @param instagram [String, nil] Instagram profile URL. `null` when unknown.
              #
              #   @param linkedin [String, nil] LinkedIn page URL. `null` when unknown.
              #
              #   @param wellfound [String, nil] Wellfound profile URL. `null` when unknown.
              #
              #   @param x [String, nil] X (Twitter) profile URL. `null` when unknown.
              #
              #   @param youtube [String, nil] YouTube channel URL. `null` when unknown.
            end
          end

          class Person < ContextDev::Internal::Type::BaseModel
            # @!attribute name
            #   Full name.
            #
            #   @return [String]
            required :name, String

            # @!attribute relation
            #   `self` describes the result itself. `mention` is something the result
            #   references.
            #
            #   @return [Symbol, ContextDev::Models::SearchResponse::Result::Entity::Person::Relation]
            required :relation, enum: -> { ContextDev::Models::SearchResponse::Result::Entity::Person::Relation }

            # @!attribute type
            #   Always `person`.
            #
            #   @return [Symbol, :person]
            required :type, const: :person

            # @!attribute id
            #   Stable ID of the record. Always present for `self`; missing for mentions that
            #   couldn't be matched.
            #
            #   @return [String, nil]
            optional :id, String

            # @!attribute description
            #   What the person does.
            #
            #   @return [String, nil]
            optional :description, String, nil?: true

            # @!attribute is_founder
            #   Whether the person is currently a founder or co-founder. `null` when unknown.
            #
            #   @return [Boolean, nil]
            optional :is_founder, ContextDev::Internal::Type::Boolean, nil?: true

            # @!attribute location
            #   Where the person lives.
            #
            #   @return [ContextDev::Models::SearchResponse::Result::Entity::Person::Location, nil]
            optional :location, -> { ContextDev::Models::SearchResponse::Result::Entity::Person::Location }

            # @!attribute match
            #   How well the person matches the query. Returned only in `ultra` mode.
            #
            #   @return [ContextDev::Models::SearchResponse::Result::Entity::Person::Match, nil]
            optional :match, -> { ContextDev::Models::SearchResponse::Result::Entity::Person::Match }

            # @!attribute profiles
            #   Public profile URLs. Send one to `POST /people/enrich` as `social_urls` for the
            #   full profile.
            #
            #   @return [Array<String>, nil]
            optional :profiles, ContextDev::Internal::Type::ArrayOf[String]

            # @!attribute role
            #   The person's current role.
            #
            #   @return [ContextDev::Models::SearchResponse::Result::Entity::Person::Role, nil]
            optional :role, -> { ContextDev::Models::SearchResponse::Result::Entity::Person::Role }

            # @!attribute schools
            #   Schools attended.
            #
            #   @return [Array<String>, nil]
            optional :schools, ContextDev::Internal::Type::ArrayOf[String]

            # @!attribute skills
            #   Professional skills.
            #
            #   @return [Array<String>, nil]
            optional :skills, ContextDev::Internal::Type::ArrayOf[String]

            # @!attribute years_of_experience
            #   Years of professional experience. `null` when unknown.
            #
            #   @return [Integer, nil]
            optional :years_of_experience, Integer, nil?: true

            # @!method initialize(name:, relation:, id: nil, description: nil, is_founder: nil, location: nil, match: nil, profiles: nil, role: nil, schools: nil, skills: nil, years_of_experience: nil, type: :person)
            #   Some parameter documentations has been truncated, see
            #   {ContextDev::Models::SearchResponse::Result::Entity::Person} for more details.
            #
            #   A person, with any professional details available.
            #
            #   @param name [String] Full name.
            #
            #   @param relation [Symbol, ContextDev::Models::SearchResponse::Result::Entity::Person::Relation] `self` describes the result itself. `mention` is something the result references
            #
            #   @param id [String] Stable ID of the record. Always present for `self`; missing for mentions that co
            #
            #   @param description [String, nil] What the person does.
            #
            #   @param is_founder [Boolean, nil] Whether the person is currently a founder or co-founder. `null` when unknown.
            #
            #   @param location [ContextDev::Models::SearchResponse::Result::Entity::Person::Location] Where the person lives.
            #
            #   @param match [ContextDev::Models::SearchResponse::Result::Entity::Person::Match] How well the person matches the query. Returned only in `ultra` mode.
            #
            #   @param profiles [Array<String>] Public profile URLs. Send one to `POST /people/enrich` as `social_urls` for the
            #
            #   @param role [ContextDev::Models::SearchResponse::Result::Entity::Person::Role] The person's current role.
            #
            #   @param schools [Array<String>] Schools attended.
            #
            #   @param skills [Array<String>] Professional skills.
            #
            #   @param years_of_experience [Integer, nil] Years of professional experience. `null` when unknown.
            #
            #   @param type [Symbol, :person] Always `person`.

            # `self` describes the result itself. `mention` is something the result
            # references.
            #
            # @see ContextDev::Models::SearchResponse::Result::Entity::Person#relation
            module Relation
              extend ContextDev::Internal::Type::Enum

              SELF = :self
              MENTION = :mention

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # @see ContextDev::Models::SearchResponse::Result::Entity::Person#location
            class Location < ContextDev::Internal::Type::BaseModel
              # @!attribute city
              #   City.
              #
              #   @return [String, nil]
              required :city, String, nil?: true

              # @!attribute country_code
              #   ISO 3166-1 alpha-2 country code, such as `US`.
              #
              #   @return [String, nil]
              required :country_code, String, nil?: true

              # @!attribute region
              #   State or region.
              #
              #   @return [String, nil]
              required :region, String, nil?: true

              # @!method initialize(city:, country_code:, region:)
              #   Where the person lives.
              #
              #   @param city [String, nil] City.
              #
              #   @param country_code [String, nil] ISO 3166-1 alpha-2 country code, such as `US`.
              #
              #   @param region [String, nil] State or region.
            end

            # @see ContextDev::Models::SearchResponse::Result::Entity::Person#match
            class Match < ContextDev::Internal::Type::BaseModel
              # @!attribute confidence
              #   How well the person matches the query, from 0 to 1.
              #
              #   @return [Float]
              required :confidence, Float

              # @!method initialize(confidence:)
              #   How well the person matches the query. Returned only in `ultra` mode.
              #
              #   @param confidence [Float] How well the person matches the query, from 0 to 1.
            end

            # @see ContextDev::Models::SearchResponse::Result::Entity::Person#role
            class Role < ContextDev::Internal::Type::BaseModel
              # @!attribute company
              #   Current employer. `null` when unknown.
              #
              #   @return [ContextDev::Models::SearchResponse::Result::Entity::Person::Role::Company, nil]
              required :company,
                       -> { ContextDev::Models::SearchResponse::Result::Entity::Person::Role::Company },
                       nil?: true

              # @!attribute functions
              #   Areas of responsibility, such as `sales`.
              #
              #   @return [Array<String>]
              required :functions, ContextDev::Internal::Type::ArrayOf[String]

              # @!attribute seniority
              #   Seniority level, such as `executive`.
              #
              #   @return [String, nil]
              required :seniority, String, nil?: true

              # @!attribute started_on
              #   When the role started, as `YYYY-MM-DD`.
              #
              #   @return [String, nil]
              required :started_on, String, nil?: true

              # @!attribute title
              #   Job title.
              #
              #   @return [String, nil]
              required :title, String, nil?: true

              # @!method initialize(company:, functions:, seniority:, started_on:, title:)
              #   The person's current role.
              #
              #   @param company [ContextDev::Models::SearchResponse::Result::Entity::Person::Role::Company, nil] Current employer. `null` when unknown.
              #
              #   @param functions [Array<String>] Areas of responsibility, such as `sales`.
              #
              #   @param seniority [String, nil] Seniority level, such as `executive`.
              #
              #   @param started_on [String, nil] When the role started, as `YYYY-MM-DD`.
              #
              #   @param title [String, nil] Job title.

              # @see ContextDev::Models::SearchResponse::Result::Entity::Person::Role#company
              class Company < ContextDev::Internal::Type::BaseModel
                # @!attribute domain
                #   Website domain of the company.
                #
                #   @return [String, nil]
                required :domain, String, nil?: true

                # @!attribute name
                #   Company name.
                #
                #   @return [String, nil]
                required :name, String, nil?: true

                # @!method initialize(domain:, name:)
                #   Current employer. `null` when unknown.
                #
                #   @param domain [String, nil] Website domain of the company.
                #
                #   @param name [String, nil] Company name.
              end
            end
          end

          class Paper < ContextDev::Internal::Type::BaseModel
            # @!attribute relation
            #   `self` describes the result itself. `mention` is something the result
            #   references.
            #
            #   @return [Symbol, ContextDev::Models::SearchResponse::Result::Entity::Paper::Relation]
            required :relation, enum: -> { ContextDev::Models::SearchResponse::Result::Entity::Paper::Relation }

            # @!attribute title
            #   Title of the paper.
            #
            #   @return [String]
            required :title, String

            # @!attribute type
            #   Always `paper`.
            #
            #   @return [Symbol, :paper]
            required :type, const: :paper

            # @!attribute id
            #   Stable ID of the record. Always present for `self`; missing for mentions that
            #   couldn't be matched.
            #
            #   @return [String, nil]
            optional :id, String

            # @!attribute full_text_format
            #   Format of the full text at `full_text_url`. `jats` is JATS XML.
            #
            #   @return [Symbol, ContextDev::Models::SearchResponse::Result::Entity::Paper::FullTextFormat, nil]
            optional :full_text_format,
                     enum: -> { ContextDev::Models::SearchResponse::Result::Entity::Paper::FullTextFormat }

            # @!attribute full_text_url
            #   Direct URL of the full text.
            #
            #   @return [String, nil]
            optional :full_text_url, String

            # @!attribute published_at
            #   When the paper was published. `null` when unknown.
            #
            #   @return [Time, nil]
            optional :published_at, Time, nil?: true

            # @!attribute snippet
            #   Passage that matches your query, or the opening passage when you send only a
            #   paper ID.
            #
            #   @return [String, nil]
            optional :snippet, String

            # @!attribute url
            #   URL of the paper's landing page.
            #
            #   @return [String, nil]
            optional :url, String

            # @!method initialize(relation:, title:, id: nil, full_text_format: nil, full_text_url: nil, published_at: nil, snippet: nil, url: nil, type: :paper)
            #   Some parameter documentations has been truncated, see
            #   {ContextDev::Models::SearchResponse::Result::Entity::Paper} for more details.
            #
            #   A research paper, with any details available.
            #
            #   @param relation [Symbol, ContextDev::Models::SearchResponse::Result::Entity::Paper::Relation] `self` describes the result itself. `mention` is something the result references
            #
            #   @param title [String] Title of the paper.
            #
            #   @param id [String] Stable ID of the record. Always present for `self`; missing for mentions that co
            #
            #   @param full_text_format [Symbol, ContextDev::Models::SearchResponse::Result::Entity::Paper::FullTextFormat] Format of the full text at `full_text_url`. `jats` is JATS XML.
            #
            #   @param full_text_url [String] Direct URL of the full text.
            #
            #   @param published_at [Time, nil] When the paper was published. `null` when unknown.
            #
            #   @param snippet [String] Passage that matches your query, or the opening passage when you send only a pap
            #
            #   @param url [String] URL of the paper's landing page.
            #
            #   @param type [Symbol, :paper] Always `paper`.

            # `self` describes the result itself. `mention` is something the result
            # references.
            #
            # @see ContextDev::Models::SearchResponse::Result::Entity::Paper#relation
            module Relation
              extend ContextDev::Internal::Type::Enum

              SELF = :self
              MENTION = :mention

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # Format of the full text at `full_text_url`. `jats` is JATS XML.
            #
            # @see ContextDev::Models::SearchResponse::Result::Entity::Paper#full_text_format
            module FullTextFormat
              extend ContextDev::Internal::Type::Enum

              PDF = :pdf
              HTML = :html
              JATS = :jats

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # @!method self.variants
          #   @return [Array(ContextDev::Models::SearchResponse::Result::Entity::Company, ContextDev::Models::SearchResponse::Result::Entity::Person, ContextDev::Models::SearchResponse::Result::Entity::Paper)]
        end
      end

      # @see ContextDev::Models::SearchResponse#key_metadata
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
        #   {ContextDev::Models::SearchResponse::KeyMetadata} for more details.
        #
        #   Credits this request used and your remaining balance.
        #
        #   @param credits_consumed [Integer] Credits charged for this request.
        #
        #   @param credits_remaining [Integer] Credits your organization has left after this request.
        #
        #   @param burst [Boolean] True when this request ran above the normal concurrency limit at 2× the usual cr
      end

      # @see ContextDev::Models::SearchResponse#swarm
      class Swarm < ContextDev::Internal::Type::BaseModel
        # @!attribute id
        #   Share this ID across agents in the same organization. Use a new ID for each
        #   research run.
        #
        #   @return [String]
        required :id, String

        # @!attribute duplicates_skipped
        #
        #   @return [Integer]
        required :duplicates_skipped, Integer

        # @!attribute exhausted
        #   No remaining candidates in this retrieval window and no next page.
        #
        #   @return [Boolean]
        required :exhausted, ContextDev::Internal::Type::Boolean

        # @!method initialize(id:, duplicates_skipped:, exhausted:)
        #   Some parameter documentations has been truncated, see
        #   {ContextDev::Models::SearchResponse::Swarm} for more details.
        #
        #   @param id [String] Share this ID across agents in the same organization. Use a new ID for each rese
        #
        #   @param duplicates_skipped [Integer]
        #
        #   @param exhausted [Boolean] No remaining candidates in this retrieval window and no next page.
      end
    end
  end
end
