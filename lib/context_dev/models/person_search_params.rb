# frozen_string_literal: true

module ContextDev
  module Models
    # @see ContextDev::Resources::People#search
    class PersonSearchParams < ContextDev::Internal::Type::BaseModel
      extend ContextDev::Internal::Type::RequestParameters::Converter
      include ContextDev::Internal::Type::RequestParameters

      # @!attribute body
      #   Find people from a plain-language description.
      #
      #   @return [ContextDev::Models::PersonSearchParams::Body::Semantic, ContextDev::Models::PersonSearchParams::Body::Explicit]
      required :body, union: -> { ContextDev::PersonSearchParams::Body }

      # @!method initialize(body:, request_options: {})
      #   @param body [ContextDev::Models::PersonSearchParams::Body::Semantic, ContextDev::Models::PersonSearchParams::Body::Explicit] Find people from a plain-language description.
      #
      #   @param request_options [ContextDev::RequestOptions, Hash{Symbol=>Object}]

      # Find people from a plain-language description.
      module Body
        extend ContextDev::Internal::Type::Union

        # Find people from a plain-language description.
        variant -> { ContextDev::PersonSearchParams::Body::Semantic }

        # Find people matching exact filters.
        variant -> { ContextDev::PersonSearchParams::Body::Explicit }

        class Semantic < ContextDev::Internal::Type::BaseModel
          # @!attribute query
          #   Plain-language description of the people to find. Up to 500 characters in `fast`
          #   mode and 5000 in `ultra` mode.
          #
          #   @return [String]
          required :query, String

          # @!attribute cursor
          #   Cursor from the previous page's `next_cursor`. Omit for the first page. Send the
          #   same `query`, `mode`, and `filters` with it.
          #
          #   @return [String, nil]
          optional :cursor, String

          # @!attribute filters
          #   Constraints every result must match, in addition to `query`.
          #
          #   @return [ContextDev::Models::PersonSearchParams::Body::Semantic::Filters, nil]
          optional :filters, -> { ContextDev::PersonSearchParams::Body::Semantic::Filters }

          # @!attribute mode
          #   `fast` matches people on basic criteria such as role, location, or background;
          #   `ultra` runs a deeper search, checks every candidate against each criterion in
          #   your query, and adds a `match` score. Complex `ultra` searches can take up to 30
          #   seconds, so set your client timeout to match.
          #
          #   @return [Symbol, ContextDev::Models::PersonSearchParams::Body::Semantic::Mode, nil]
          optional :mode, enum: -> { ContextDev::PersonSearchParams::Body::Semantic::Mode }

          # @!attribute tags
          #   Labels for this request. Filter usage and request logs by them in the dashboard
          #   or with `GET /org/logs`.
          #
          #   @return [Array<String>, nil]
          optional :tags, ContextDev::Internal::Type::ArrayOf[String]

          # @!attribute type
          #   Search from a plain-language description.
          #
          #   @return [Symbol, ContextDev::Models::PersonSearchParams::Body::Semantic::Type, nil]
          optional :type, enum: -> { ContextDev::PersonSearchParams::Body::Semantic::Type }

          # @!attribute zdr
          #   `enabled` turns on zero data retention. Returns 403 `ZDR_NOT_ENABLED` unless
          #   your organization has ZDR.
          #
          #   @return [Symbol, ContextDev::Models::PersonSearchParams::Body::Semantic::Zdr, nil]
          optional :zdr, enum: -> { ContextDev::PersonSearchParams::Body::Semantic::Zdr }

          # @!method initialize(query:, cursor: nil, filters: nil, mode: nil, tags: nil, type: nil, zdr: nil)
          #   Some parameter documentations has been truncated, see
          #   {ContextDev::Models::PersonSearchParams::Body::Semantic} for more details.
          #
          #   Find people from a plain-language description.
          #
          #   @param query [String] Plain-language description of the people to find. Up to 500 characters in `fast`
          #
          #   @param cursor [String] Cursor from the previous page's `next_cursor`. Omit for the first page. Send the
          #
          #   @param filters [ContextDev::Models::PersonSearchParams::Body::Semantic::Filters] Constraints every result must match, in addition to `query`.
          #
          #   @param mode [Symbol, ContextDev::Models::PersonSearchParams::Body::Semantic::Mode] `fast` matches people on basic criteria such as role, location, or background; `
          #
          #   @param tags [Array<String>] Labels for this request. Filter usage and request logs by them in the dashboard
          #
          #   @param type [Symbol, ContextDev::Models::PersonSearchParams::Body::Semantic::Type] Search from a plain-language description.
          #
          #   @param zdr [Symbol, ContextDev::Models::PersonSearchParams::Body::Semantic::Zdr] `enabled` turns on zero data retention. Returns 403 `ZDR_NOT_ENABLED` unless you

          # @see ContextDev::Models::PersonSearchParams::Body::Semantic#filters
          class Filters < ContextDev::Internal::Type::BaseModel
            # @!attribute countries
            #   Only return people who live in these countries, as ISO 3166-1 alpha-2 codes such
            #   as `US`.
            #
            #   @return [Array<String>, nil]
            optional :countries, ContextDev::Internal::Type::ArrayOf[String]

            # @!attribute years_of_experience_max
            #   Maximum years of professional experience.
            #
            #   @return [Integer, nil]
            optional :years_of_experience_max, Integer

            # @!attribute years_of_experience_min
            #   Minimum years of professional experience.
            #
            #   @return [Integer, nil]
            optional :years_of_experience_min, Integer

            # @!method initialize(countries: nil, years_of_experience_max: nil, years_of_experience_min: nil)
            #   Some parameter documentations has been truncated, see
            #   {ContextDev::Models::PersonSearchParams::Body::Semantic::Filters} for more
            #   details.
            #
            #   Constraints every result must match, in addition to `query`.
            #
            #   @param countries [Array<String>] Only return people who live in these countries, as ISO 3166-1 alpha-2 codes such
            #
            #   @param years_of_experience_max [Integer] Maximum years of professional experience.
            #
            #   @param years_of_experience_min [Integer] Minimum years of professional experience.
          end

          # `fast` matches people on basic criteria such as role, location, or background;
          # `ultra` runs a deeper search, checks every candidate against each criterion in
          # your query, and adds a `match` score. Complex `ultra` searches can take up to 30
          # seconds, so set your client timeout to match.
          #
          # @see ContextDev::Models::PersonSearchParams::Body::Semantic#mode
          module Mode
            extend ContextDev::Internal::Type::Enum

            FAST = :fast
            ULTRA = :ultra

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # Search from a plain-language description.
          #
          # @see ContextDev::Models::PersonSearchParams::Body::Semantic#type
          module Type
            extend ContextDev::Internal::Type::Enum

            SEMANTIC = :semantic

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # `enabled` turns on zero data retention. Returns 403 `ZDR_NOT_ENABLED` unless
          # your organization has ZDR.
          #
          # @see ContextDev::Models::PersonSearchParams::Body::Semantic#zdr
          module Zdr
            extend ContextDev::Internal::Type::Enum

            ENABLED = :enabled
            DISABLED = :disabled

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        class Explicit < ContextDev::Internal::Type::BaseModel
          # @!attribute type
          #   Search with exact filters. Every result matches all of them.
          #
          #   @return [Symbol, ContextDev::Models::PersonSearchParams::Body::Explicit::Type]
          required :type, enum: -> { ContextDev::PersonSearchParams::Body::Explicit::Type }

          # @!attribute cities
          #   Cities people live in.
          #
          #   @return [Array<String>, nil]
          optional :cities, ContextDev::Internal::Type::ArrayOf[String]

          # @!attribute company_domains
          #   Website domains of current employers to include, such as `stripe.com`.
          #
          #   @return [Array<String>, nil]
          optional :company_domains, ContextDev::Internal::Type::ArrayOf[String]

          # @!attribute countries
          #   Countries people live in, as ISO 3166-1 alpha-2 codes such as `US`.
          #
          #   @return [Array<String>, nil]
          optional :countries, ContextDev::Internal::Type::ArrayOf[String]

          # @!attribute cursor
          #   Cursor from the previous page's `next_cursor`. Omit for the first page. Send the
          #   same filters with it.
          #
          #   @return [String, nil]
          optional :cursor, String

          # @!attribute excluded_company_domains
          #   Website domains of current employers to exclude.
          #
          #   @return [Array<String>, nil]
          optional :excluded_company_domains, ContextDev::Internal::Type::ArrayOf[String]

          # @!attribute functions
          #   Job functions of the current role.
          #
          #   @return [Array<Symbol, ContextDev::Models::PersonSearchParams::Body::Explicit::Function>, nil]
          optional :functions,
                   -> { ContextDev::Internal::Type::ArrayOf[enum: ContextDev::PersonSearchParams::Body::Explicit::Function] }

          # @!attribute regions
          #   States or provinces people live in, by full name, such as `California`.
          #
          #   @return [Array<String>, nil]
          optional :regions, ContextDev::Internal::Type::ArrayOf[String]

          # @!attribute seniorities
          #   Seniority levels of the current role.
          #
          #   @return [Array<Symbol, ContextDev::Models::PersonSearchParams::Body::Explicit::Seniority>, nil]
          optional :seniorities,
                   -> { ContextDev::Internal::Type::ArrayOf[enum: ContextDev::PersonSearchParams::Body::Explicit::Seniority] }

          # @!attribute skills
          #   Skills listed on the profile; any one matches.
          #
          #   @return [Array<String>, nil]
          optional :skills, ContextDev::Internal::Type::ArrayOf[String]

          # @!attribute tags
          #   Labels for this request. Filter usage and request logs by them in the dashboard
          #   or with `GET /org/logs`.
          #
          #   @return [Array<String>, nil]
          optional :tags, ContextDev::Internal::Type::ArrayOf[String]

          # @!attribute titles
          #   Current job titles; a title matches when it contains every word of any one entry
          #   (`vp sales` matches `VP of Sales, EMEA`).
          #
          #   @return [Array<String>, nil]
          optional :titles, ContextDev::Internal::Type::ArrayOf[String]

          # @!attribute years_of_experience_max
          #   Maximum years of professional experience.
          #
          #   @return [Integer, nil]
          optional :years_of_experience_max, Integer

          # @!attribute years_of_experience_min
          #   Minimum years of professional experience.
          #
          #   @return [Integer, nil]
          optional :years_of_experience_min, Integer

          # @!attribute zdr
          #   `enabled` turns on zero data retention. Returns 403 `ZDR_NOT_ENABLED` unless
          #   your organization has ZDR.
          #
          #   @return [Symbol, ContextDev::Models::PersonSearchParams::Body::Explicit::Zdr, nil]
          optional :zdr, enum: -> { ContextDev::PersonSearchParams::Body::Explicit::Zdr }

          # @!method initialize(type:, cities: nil, company_domains: nil, countries: nil, cursor: nil, excluded_company_domains: nil, functions: nil, regions: nil, seniorities: nil, skills: nil, tags: nil, titles: nil, years_of_experience_max: nil, years_of_experience_min: nil, zdr: nil)
          #   Some parameter documentations has been truncated, see
          #   {ContextDev::Models::PersonSearchParams::Body::Explicit} for more details.
          #
          #   Find people matching exact filters.
          #
          #   @param type [Symbol, ContextDev::Models::PersonSearchParams::Body::Explicit::Type] Search with exact filters. Every result matches all of them.
          #
          #   @param cities [Array<String>] Cities people live in.
          #
          #   @param company_domains [Array<String>] Website domains of current employers to include, such as `stripe.com`.
          #
          #   @param countries [Array<String>] Countries people live in, as ISO 3166-1 alpha-2 codes such as `US`.
          #
          #   @param cursor [String] Cursor from the previous page's `next_cursor`. Omit for the first page. Send the
          #
          #   @param excluded_company_domains [Array<String>] Website domains of current employers to exclude.
          #
          #   @param functions [Array<Symbol, ContextDev::Models::PersonSearchParams::Body::Explicit::Function>] Job functions of the current role.
          #
          #   @param regions [Array<String>] States or provinces people live in, by full name, such as `California`.
          #
          #   @param seniorities [Array<Symbol, ContextDev::Models::PersonSearchParams::Body::Explicit::Seniority>] Seniority levels of the current role.
          #
          #   @param skills [Array<String>] Skills listed on the profile; any one matches.
          #
          #   @param tags [Array<String>] Labels for this request. Filter usage and request logs by them in the dashboard
          #
          #   @param titles [Array<String>] Current job titles; a title matches when it contains every word of any one entry
          #
          #   @param years_of_experience_max [Integer] Maximum years of professional experience.
          #
          #   @param years_of_experience_min [Integer] Minimum years of professional experience.
          #
          #   @param zdr [Symbol, ContextDev::Models::PersonSearchParams::Body::Explicit::Zdr] `enabled` turns on zero data retention. Returns 403 `ZDR_NOT_ENABLED` unless you

          # Search with exact filters. Every result matches all of them.
          #
          # @see ContextDev::Models::PersonSearchParams::Body::Explicit#type
          module Type
            extend ContextDev::Internal::Type::Enum

            EXPLICIT = :explicit

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          module Function
            extend ContextDev::Internal::Type::Enum

            ACCOUNTING = :accounting
            ADMINISTRATIVE = :administrative
            ADVERTISING = :advertising
            ANALYST = :analyst
            ART_CREATIVE = :art_creative
            BUSINESS_DEVELOPMENT = :business_development
            CONSULTING = :consulting
            CUSTOMER_SERVICE = :customer_service
            DESIGN = :design
            DISTRIBUTION = :distribution
            EDUCATION = :education
            ENGINEERING = :engineering
            FINANCE = :finance
            GENERAL_BUSINESS = :general_business
            HEALTH_CARE_PROVIDER = :health_care_provider
            HUMAN_RESOURCES = :human_resources
            INFORMATION_TECHNOLOGY = :information_technology
            LEGAL = :legal
            MANAGEMENT = :management
            MANUFACTURING = :manufacturing
            MARKETING = :marketing
            OTHER = :other
            PRODUCT_MANAGEMENT = :product_management
            PRODUCTION = :production
            PROJECT_MANAGEMENT = :project_management
            PUBLIC_RELATIONS = :public_relations
            PURCHASING = :purchasing
            QUALITY_ASSURANCE = :quality_assurance
            RESEARCH = :research
            SALES = :sales
            SCIENCE = :science
            STRATEGY_PLANNING = :strategy_planning
            SUPPLY_CHAIN = :supply_chain
            TRAINING = :training
            WRITING_EDITING = :writing_editing

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          module Seniority
            extend ContextDev::Internal::Type::Enum

            INTERNSHIP = :internship
            ENTRY_LEVEL = :entry_level
            ASSOCIATE = :associate
            MID_SENIOR_LEVEL = :mid_senior_level
            DIRECTOR = :director
            EXECUTIVE = :executive

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # `enabled` turns on zero data retention. Returns 403 `ZDR_NOT_ENABLED` unless
          # your organization has ZDR.
          #
          # @see ContextDev::Models::PersonSearchParams::Body::Explicit#zdr
          module Zdr
            extend ContextDev::Internal::Type::Enum

            ENABLED = :enabled
            DISABLED = :disabled

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # @!method self.variants
        #   @return [Array(ContextDev::Models::PersonSearchParams::Body::Semantic, ContextDev::Models::PersonSearchParams::Body::Explicit)]
      end
    end
  end
end
