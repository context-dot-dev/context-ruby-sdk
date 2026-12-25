# frozen_string_literal: true

module ContextDev
  module Models
    # @see ContextDev::Resources::Client#search
    class ClientSearchParams < ContextDev::Internal::Type::BaseModel
      extend ContextDev::Internal::Type::RequestParameters::Converter
      include ContextDev::Internal::Type::RequestParameters

      # @!attribute query
      #   What to search for, in plain language. Up to 500 characters, or 5000 in `ultra`
      #   mode.
      #
      #   @return [String]
      required :query, String

      # @!attribute cursor
      #   `next_cursor` from the previous page. Keep the same `query`, `index`, and
      #   `limit`. Not available on `web`, which returns every result in one page.
      #
      #   @return [String, nil]
      optional :cursor, String

      # @!attribute index
      #   What to search: `web`, `news`, `scholar`, `people`, or `companies`, each with
      #   its own filters. Defaults to `web`.
      #
      #   @return [ContextDev::Models::ClientSearchParams::Index::Web, ContextDev::Models::ClientSearchParams::Index::News, ContextDev::Models::ClientSearchParams::Index::Scholar, ContextDev::Models::ClientSearchParams::Index::People, ContextDev::Models::ClientSearchParams::Index::Companies, nil]
      optional :index, union: -> { ContextDev::ClientSearchParams::Index }

      # @!attribute limit
      #   Results per page.
      #
      #   @return [Integer, nil]
      optional :limit, Integer

      # @!attribute policies
      #   IDs of access policies to apply. A URL must pass all of them. Access policies
      #   must be enabled for your organization.
      #
      #   @return [Array<String>, nil]
      optional :policies, ContextDev::Internal::Type::ArrayOf[String]

      # @!attribute swarm
      #   Return only results not yet claimed by this swarm in the last 24 hours. Requires
      #   authentication and is unavailable with zero data retention.
      #
      #   @return [ContextDev::Models::ClientSearchParams::Swarm, nil]
      optional :swarm, -> { ContextDev::ClientSearchParams::Swarm }

      # @!attribute tags
      #   Labels for this request. Filter usage and logs by them in the dashboard or with
      #   `GET /org/logs`.
      #
      #   @return [Array<String>, nil]
      optional :tags, ContextDev::Internal::Type::ArrayOf[String]

      # @!attribute timeout_opts
      #   Time limit for the request. It fails with 408 when time runs out.
      #
      #   @return [ContextDev::Models::ClientSearchParams::TimeoutOpts, nil]
      optional :timeout_opts, -> { ContextDev::ClientSearchParams::TimeoutOpts }, api_name: :timeoutOpts

      # @!attribute zdr
      #   `enabled` turns on zero data retention. Returns 403 `ZDR_NOT_ENABLED` unless
      #   your organization has ZDR.
      #
      #   @return [Symbol, ContextDev::Models::ClientSearchParams::Zdr, nil]
      optional :zdr, enum: -> { ContextDev::ClientSearchParams::Zdr }

      # @!method initialize(query:, cursor: nil, index: nil, limit: nil, policies: nil, swarm: nil, tags: nil, timeout_opts: nil, zdr: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {ContextDev::Models::ClientSearchParams} for more details.
      #
      #   @param query [String] What to search for, in plain language. Up to 500 characters, or 5000 in `ultra`
      #
      #   @param cursor [String] `next_cursor` from the previous page. Keep the same `query`, `index`, and `limit
      #
      #   @param index [ContextDev::Models::ClientSearchParams::Index::Web, ContextDev::Models::ClientSearchParams::Index::News, ContextDev::Models::ClientSearchParams::Index::Scholar, ContextDev::Models::ClientSearchParams::Index::People, ContextDev::Models::ClientSearchParams::Index::Companies] What to search: `web`, `news`, `scholar`, `people`, or `companies`, each with it
      #
      #   @param limit [Integer] Results per page.
      #
      #   @param policies [Array<String>] IDs of access policies to apply. A URL must pass all of them. Access policies mu
      #
      #   @param swarm [ContextDev::Models::ClientSearchParams::Swarm] Return only results not yet claimed by this swarm in the last 24 hours. Requires
      #
      #   @param tags [Array<String>] Labels for this request. Filter usage and logs by them in the dashboard or with
      #
      #   @param timeout_opts [ContextDev::Models::ClientSearchParams::TimeoutOpts] Time limit for the request. It fails with 408 when time runs out.
      #
      #   @param zdr [Symbol, ContextDev::Models::ClientSearchParams::Zdr] `enabled` turns on zero data retention. Returns 403 `ZDR_NOT_ENABLED` unless you
      #
      #   @param request_options [ContextDev::RequestOptions, Hash{Symbol=>Object}]

      # What to search: `web`, `news`, `scholar`, `people`, or `companies`, each with
      # its own filters. Defaults to `web`.
      module Index
        extend ContextDev::Internal::Type::Union

        discriminator :id

        variant :web, -> { ContextDev::ClientSearchParams::Index::Web }

        # Filter by one of `includeDomains`, `countries`, `languages`, or `types`, plus an optional `date`.
        variant :news, -> { ContextDev::ClientSearchParams::Index::News }

        variant :scholar, -> { ContextDev::ClientSearchParams::Index::Scholar }

        variant :people, -> { ContextDev::ClientSearchParams::Index::People }

        variant :companies, -> { ContextDev::ClientSearchParams::Index::Companies }

        class Web < ContextDev::Internal::Type::BaseModel
          # @!attribute id
          #   The entire internet: pages, articles, papers, and docs. 1 credit per 10 results.
          #
          #   @return [Symbol, :web]
          required :id, const: :web

          # @!attribute date
          #   Publish date range. Pages with no known publish date are left out.
          #
          #   @return [ContextDev::Models::ClientSearchParams::Index::Web::Date, nil]
          optional :date, -> { ContextDev::ClientSearchParams::Index::Web::Date }

          # @!attribute exclude_domains
          #   Leave out results from these domains, such as `pinterest.com`.
          #
          #   @return [Array<String>, nil]
          optional :exclude_domains, ContextDev::Internal::Type::ArrayOf[String], api_name: :excludeDomains

          # @!attribute highlights
          #   Also return the passages that best match your query. Send `{}` for the defaults.
          #   Adds 1 credit per 10 results.
          #
          #   @return [ContextDev::Models::ClientSearchParams::Index::Web::Highlights, nil]
          optional :highlights, -> { ContextDev::ClientSearchParams::Index::Web::Highlights }

          # @!attribute include_domains
          #   Only return results from these domains, such as `arxiv.org`.
          #
          #   @return [Array<String>, nil]
          optional :include_domains, ContextDev::Internal::Type::ArrayOf[String], api_name: :includeDomains

          # @!attribute languages
          #   Only return results in these languages, as codes such as `en` or `de`.
          #
          #   @return [Array<Symbol, ContextDev::Models::ClientSearchParams::Index::Web::Language>, nil]
          optional :languages,
                   -> { ContextDev::Internal::Type::ArrayOf[enum: ContextDev::ClientSearchParams::Index::Web::Language] }

          # @!method initialize(date: nil, exclude_domains: nil, highlights: nil, include_domains: nil, languages: nil, id: :web)
          #   Some parameter documentations has been truncated, see
          #   {ContextDev::Models::ClientSearchParams::Index::Web} for more details.
          #
          #   @param date [ContextDev::Models::ClientSearchParams::Index::Web::Date] Publish date range. Pages with no known publish date are left out.
          #
          #   @param exclude_domains [Array<String>] Leave out results from these domains, such as `pinterest.com`.
          #
          #   @param highlights [ContextDev::Models::ClientSearchParams::Index::Web::Highlights] Also return the passages that best match your query. Send `{}` for the defaults.
          #
          #   @param include_domains [Array<String>] Only return results from these domains, such as `arxiv.org`.
          #
          #   @param languages [Array<Symbol, ContextDev::Models::ClientSearchParams::Index::Web::Language>] Only return results in these languages, as codes such as `en` or `de`.
          #
          #   @param id [Symbol, :web] The entire internet: pages, articles, papers, and docs. 1 credit per 10 results.

          # @see ContextDev::Models::ClientSearchParams::Index::Web#date
          class Date < ContextDev::Internal::Type::BaseModel
            # @!attribute from
            #   Earliest publish date, such as `2026-11-01`. Accepts an ISO 8601 date or
            #   date-time.
            #
            #   @return [Date, Time, nil]
            optional :from, union: -> { ContextDev::ClientSearchParams::Index::Web::Date::From }

            # @!attribute to
            #   Latest publish date, such as `2026-11-30`. A date alone includes that whole day
            #   (UTC).
            #
            #   @return [Date, Time, nil]
            optional :to, union: -> { ContextDev::ClientSearchParams::Index::Web::Date::To }

            # @!method initialize(from: nil, to: nil)
            #   Some parameter documentations has been truncated, see
            #   {ContextDev::Models::ClientSearchParams::Index::Web::Date} for more details.
            #
            #   Publish date range. Pages with no known publish date are left out.
            #
            #   @param from [Date, Time] Earliest publish date, such as `2026-11-01`. Accepts an ISO 8601 date or date-ti
            #
            #   @param to [Date, Time] Latest publish date, such as `2026-11-30`. A date alone includes that whole day

            # Earliest publish date, such as `2026-11-01`. Accepts an ISO 8601 date or
            # date-time.
            #
            # @see ContextDev::Models::ClientSearchParams::Index::Web::Date#from
            module From
              extend ContextDev::Internal::Type::Union

              variant Date

              variant Time

              # @!method self.variants
              #   @return [Array(Date, Time)]
            end

            # Latest publish date, such as `2026-11-30`. A date alone includes that whole day
            # (UTC).
            #
            # @see ContextDev::Models::ClientSearchParams::Index::Web::Date#to
            module To
              extend ContextDev::Internal::Type::Union

              variant Date

              variant Time

              # @!method self.variants
              #   @return [Array(Date, Time)]
            end
          end

          # @see ContextDev::Models::ClientSearchParams::Index::Web#highlights
          class Highlights < ContextDev::Internal::Type::BaseModel
            # @!attribute max_characters
            #   Maximum combined length of the passages per result, in characters.
            #
            #   @return [Integer, nil]
            optional :max_characters, Integer, api_name: :maxCharacters

            # @!method initialize(max_characters: nil)
            #   Also return the passages that best match your query. Send `{}` for the defaults.
            #   Adds 1 credit per 10 results.
            #
            #   @param max_characters [Integer] Maximum combined length of the passages per result, in characters.
          end

          module Language
            extend ContextDev::Internal::Type::Enum

            AM = :am
            AR = :ar
            AZ = :az
            BE = :be
            BG = :bg
            BN = :bn
            CA = :ca
            CEB = :ceb
            CS = :cs
            CY = :cy
            DA = :da
            DE = :de
            EL = :el
            EN = :en
            ES = :es
            ET = :et
            EU = :eu
            FA = :fa
            FI = :fi
            FR = :fr
            GU = :gu
            HA = :ha
            HAW = :haw
            HE = :he
            HI = :hi
            HR = :hr
            HU = :hu
            HY = :hy
            ID = :id
            IS = :is
            IT = :it
            JA = :ja
            KA = :ka
            KK = :kk
            KN = :kn
            KO = :ko
            KU = :ku
            KY = :ky
            LO = :lo
            LT = :lt
            LV = :lv
            MK = :mk
            ML = :ml
            MN = :mn
            MR = :mr
            MS = :ms
            NE = :ne
            NL = :nl
            NO = :no
            OR = :or
            PA = :pa
            PL = :pl
            PS = :ps
            PT = :pt
            RO = :ro
            RU = :ru
            SK = :sk
            SL = :sl
            SO = :so
            SQ = :sq
            SR = :sr
            SV = :sv
            SW = :sw
            TA = :ta
            TE = :te
            TH = :th
            TL = :tl
            TR = :tr
            UK = :uk
            UR = :ur
            UZ = :uz
            VI = :vi
            YO = :yo
            ZH = :zh

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        class News < ContextDev::Internal::Type::BaseModel
          # @!attribute id
          #   News articles from publishers worldwide. 1 credit per 10 results.
          #
          #   @return [Symbol, :news]
          required :id, const: :news

          # @!attribute countries
          #   Only return articles from publishers in these countries (up to 3), as ISO 3166-1
          #   alpha-2 codes such as `us`.
          #
          #   @return [Array<Symbol, ContextDev::Models::ClientSearchParams::Index::News::Country>, nil]
          optional :countries,
                   -> { ContextDev::Internal::Type::ArrayOf[enum: ContextDev::ClientSearchParams::Index::News::Country] }

          # @!attribute date
          #   Publish date range.
          #
          #   @return [ContextDev::Models::ClientSearchParams::Index::News::Date, nil]
          optional :date, -> { ContextDev::ClientSearchParams::Index::News::Date }

          # @!attribute highlights
          #   Also return the passages that best match your query. Send `{}` for the defaults.
          #   Adds 1 credit per 10 results.
          #
          #   @return [ContextDev::Models::ClientSearchParams::Index::News::Highlights, nil]
          optional :highlights, -> { ContextDev::ClientSearchParams::Index::News::Highlights }

          # @!attribute include_domains
          #   Only return articles from these publisher domains (up to 3), such as
          #   `reuters.com`.
          #
          #   @return [Array<String>, nil]
          optional :include_domains, ContextDev::Internal::Type::ArrayOf[String], api_name: :includeDomains

          # @!attribute languages
          #   Only return articles in these languages (up to 3), as codes such as `en`.
          #
          #   @return [Array<Symbol, ContextDev::Models::ClientSearchParams::Index::News::Language>, nil]
          optional :languages,
                   -> { ContextDev::Internal::Type::ArrayOf[enum: ContextDev::ClientSearchParams::Index::News::Language] }

          # @!attribute types
          #   Only return these types of coverage (up to 3), such as `press_release`.
          #
          #   @return [Array<Symbol, ContextDev::Models::ClientSearchParams::Index::News::Type>, nil]
          optional :types,
                   -> { ContextDev::Internal::Type::ArrayOf[enum: ContextDev::ClientSearchParams::Index::News::Type] }

          # @!method initialize(countries: nil, date: nil, highlights: nil, include_domains: nil, languages: nil, types: nil, id: :news)
          #   Some parameter documentations has been truncated, see
          #   {ContextDev::Models::ClientSearchParams::Index::News} for more details.
          #
          #   Filter by one of `includeDomains`, `countries`, `languages`, or `types`, plus an
          #   optional `date`.
          #
          #   @param countries [Array<Symbol, ContextDev::Models::ClientSearchParams::Index::News::Country>] Only return articles from publishers in these countries (up to 3), as ISO 3166-1
          #
          #   @param date [ContextDev::Models::ClientSearchParams::Index::News::Date] Publish date range.
          #
          #   @param highlights [ContextDev::Models::ClientSearchParams::Index::News::Highlights] Also return the passages that best match your query. Send `{}` for the defaults.
          #
          #   @param include_domains [Array<String>] Only return articles from these publisher domains (up to 3), such as `reuters.co
          #
          #   @param languages [Array<Symbol, ContextDev::Models::ClientSearchParams::Index::News::Language>] Only return articles in these languages (up to 3), as codes such as `en`.
          #
          #   @param types [Array<Symbol, ContextDev::Models::ClientSearchParams::Index::News::Type>] Only return these types of coverage (up to 3), such as `press_release`.
          #
          #   @param id [Symbol, :news] News articles from publishers worldwide. 1 credit per 10 results.

          module Country
            extend ContextDev::Internal::Type::Enum

            AE = :ae
            AR = :ar
            AU = :au
            BG = :bg
            BR = :br
            CA = :ca
            CG = :cg
            CH = :ch
            CL = :cl
            CN = :cn
            CZ = :cz
            DE = :de
            FI = :fi
            FR = :fr
            GB = :gb
            HK = :hk
            IE = :ie
            IL = :il
            IN = :in
            IT = :it
            JP = :jp
            KR = :kr
            MX = :mx
            NG = :ng
            NL = :nl
            PK = :pk
            QA = :qa
            SA = :sa
            SE = :se
            SG = :sg
            TR = :tr
            UA = :ua
            US = :us
            ZA = :za

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see ContextDev::Models::ClientSearchParams::Index::News#date
          class Date < ContextDev::Internal::Type::BaseModel
            # @!attribute from
            #   Earliest publish date, such as `2026-11-01`. Accepts an ISO 8601 date or
            #   date-time.
            #
            #   @return [Date, Time, nil]
            optional :from, union: -> { ContextDev::ClientSearchParams::Index::News::Date::From }

            # @!attribute to
            #   Latest publish date, such as `2026-11-30`. A date alone includes that whole day
            #   (UTC).
            #
            #   @return [Date, Time, nil]
            optional :to, union: -> { ContextDev::ClientSearchParams::Index::News::Date::To }

            # @!method initialize(from: nil, to: nil)
            #   Some parameter documentations has been truncated, see
            #   {ContextDev::Models::ClientSearchParams::Index::News::Date} for more details.
            #
            #   Publish date range.
            #
            #   @param from [Date, Time] Earliest publish date, such as `2026-11-01`. Accepts an ISO 8601 date or date-ti
            #
            #   @param to [Date, Time] Latest publish date, such as `2026-11-30`. A date alone includes that whole day

            # Earliest publish date, such as `2026-11-01`. Accepts an ISO 8601 date or
            # date-time.
            #
            # @see ContextDev::Models::ClientSearchParams::Index::News::Date#from
            module From
              extend ContextDev::Internal::Type::Union

              variant Date

              variant Time

              # @!method self.variants
              #   @return [Array(Date, Time)]
            end

            # Latest publish date, such as `2026-11-30`. A date alone includes that whole day
            # (UTC).
            #
            # @see ContextDev::Models::ClientSearchParams::Index::News::Date#to
            module To
              extend ContextDev::Internal::Type::Union

              variant Date

              variant Time

              # @!method self.variants
              #   @return [Array(Date, Time)]
            end
          end

          # @see ContextDev::Models::ClientSearchParams::Index::News#highlights
          class Highlights < ContextDev::Internal::Type::BaseModel
            # @!attribute max_characters
            #   Maximum combined length of the passages per result, in characters.
            #
            #   @return [Integer, nil]
            optional :max_characters, Integer, api_name: :maxCharacters

            # @!method initialize(max_characters: nil)
            #   Also return the passages that best match your query. Send `{}` for the defaults.
            #   Adds 1 credit per 10 results.
            #
            #   @param max_characters [Integer] Maximum combined length of the passages per result, in characters.
          end

          module Language
            extend ContextDev::Internal::Type::Enum

            AM = :am
            AR = :ar
            AZ = :az
            BE = :be
            BG = :bg
            BN = :bn
            CA = :ca
            CEB = :ceb
            CS = :cs
            CY = :cy
            DA = :da
            DE = :de
            EL = :el
            EN = :en
            ES = :es
            ET = :et
            EU = :eu
            FA = :fa
            FI = :fi
            FR = :fr
            GU = :gu
            HA = :ha
            HAW = :haw
            HE = :he
            HI = :hi
            HR = :hr
            HU = :hu
            HY = :hy
            ID = :id
            IS = :is
            IT = :it
            JA = :ja
            KA = :ka
            KK = :kk
            KN = :kn
            KO = :ko
            KU = :ku
            KY = :ky
            LO = :lo
            LT = :lt
            LV = :lv
            MK = :mk
            ML = :ml
            MN = :mn
            MR = :mr
            MS = :ms
            NE = :ne
            NL = :nl
            NO = :no
            OR = :or
            PA = :pa
            PL = :pl
            PS = :ps
            PT = :pt
            RO = :ro
            RU = :ru
            SK = :sk
            SL = :sl
            SO = :so
            SQ = :sq
            SR = :sr
            SV = :sv
            SW = :sw
            TA = :ta
            TE = :te
            TH = :th
            TL = :tl
            TR = :tr
            UK = :uk
            UR = :ur
            UZ = :uz
            VI = :vi
            YO = :yo
            ZH = :zh

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          module Type
            extend ContextDev::Internal::Type::Enum

            EDITORIAL = :editorial
            PRESS_RELEASE = :press_release
            REGULATORY_FILING = :regulatory_filing
            ADVISORY = :advisory

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        class Scholar < ContextDev::Internal::Type::BaseModel
          # @!attribute id
          #   Research papers from arXiv, Europe PMC, bioRxiv, medRxiv, ChemRxiv and PubMed. 1
          #   credit per 10 results.
          #
          #   @return [Symbol, :scholar]
          required :id, const: :scholar

          # @!attribute date
          #   Publication date range. Undated papers are left out.
          #
          #   @return [ContextDev::Models::ClientSearchParams::Index::Scholar::Date, nil]
          optional :date, -> { ContextDev::ClientSearchParams::Index::Scholar::Date }

          # @!attribute sort
          #   `relevance` puts the closest matches first. `date_desc` puts the newest first
          #   and undated papers last. Both cover the top 250 matches.
          #
          #   @return [Symbol, ContextDev::Models::ClientSearchParams::Index::Scholar::Sort, nil]
          optional :sort, enum: -> { ContextDev::ClientSearchParams::Index::Scholar::Sort }

          # @!method initialize(date: nil, sort: nil, id: :scholar)
          #   Some parameter documentations has been truncated, see
          #   {ContextDev::Models::ClientSearchParams::Index::Scholar} for more details.
          #
          #   @param date [ContextDev::Models::ClientSearchParams::Index::Scholar::Date] Publication date range. Undated papers are left out.
          #
          #   @param sort [Symbol, ContextDev::Models::ClientSearchParams::Index::Scholar::Sort] `relevance` puts the closest matches first. `date_desc` puts the newest first an
          #
          #   @param id [Symbol, :scholar] Research papers from arXiv, Europe PMC, bioRxiv, medRxiv, ChemRxiv and PubMed. 1

          # @see ContextDev::Models::ClientSearchParams::Index::Scholar#date
          class Date < ContextDev::Internal::Type::BaseModel
            # @!attribute from
            #   Earliest publish date, such as `2026-11-01`. Accepts an ISO 8601 date or
            #   date-time.
            #
            #   @return [Date, Time, nil]
            optional :from, union: -> { ContextDev::ClientSearchParams::Index::Scholar::Date::From }

            # @!attribute to
            #   Latest publish date, such as `2026-11-30`. A date alone includes that whole day
            #   (UTC).
            #
            #   @return [Date, Time, nil]
            optional :to, union: -> { ContextDev::ClientSearchParams::Index::Scholar::Date::To }

            # @!method initialize(from: nil, to: nil)
            #   Some parameter documentations has been truncated, see
            #   {ContextDev::Models::ClientSearchParams::Index::Scholar::Date} for more details.
            #
            #   Publication date range. Undated papers are left out.
            #
            #   @param from [Date, Time] Earliest publish date, such as `2026-11-01`. Accepts an ISO 8601 date or date-ti
            #
            #   @param to [Date, Time] Latest publish date, such as `2026-11-30`. A date alone includes that whole day

            # Earliest publish date, such as `2026-11-01`. Accepts an ISO 8601 date or
            # date-time.
            #
            # @see ContextDev::Models::ClientSearchParams::Index::Scholar::Date#from
            module From
              extend ContextDev::Internal::Type::Union

              variant Date

              variant Time

              # @!method self.variants
              #   @return [Array(Date, Time)]
            end

            # Latest publish date, such as `2026-11-30`. A date alone includes that whole day
            # (UTC).
            #
            # @see ContextDev::Models::ClientSearchParams::Index::Scholar::Date#to
            module To
              extend ContextDev::Internal::Type::Union

              variant Date

              variant Time

              # @!method self.variants
              #   @return [Array(Date, Time)]
            end
          end

          # `relevance` puts the closest matches first. `date_desc` puts the newest first
          # and undated papers last. Both cover the top 250 matches.
          #
          # @see ContextDev::Models::ClientSearchParams::Index::Scholar#sort
          module Sort
            extend ContextDev::Internal::Type::Enum

            RELEVANCE = :relevance
            DATE_DESC = :date_desc

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        class People < ContextDev::Internal::Type::BaseModel
          # @!attribute id
          #   1 billion professional profiles. 10 credits per 10 results, or 50 in `ultra`
          #   mode.
          #
          #   @return [Symbol, :people]
          required :id, const: :people

          # @!attribute mode
          #   `fast` matches role, location, and background in seconds. `ultra` checks every
          #   person against each part of your query and adds a `match` score; it can take up
          #   to 30 seconds.
          #
          #   @return [Symbol, ContextDev::Models::ClientSearchParams::Index::People::Mode, nil]
          optional :mode, enum: -> { ContextDev::ClientSearchParams::Index::People::Mode }

          # @!method initialize(mode: nil, id: :people)
          #   Some parameter documentations has been truncated, see
          #   {ContextDev::Models::ClientSearchParams::Index::People} for more details.
          #
          #   @param mode [Symbol, ContextDev::Models::ClientSearchParams::Index::People::Mode] `fast` matches role, location, and background in seconds. `ultra` checks every p
          #
          #   @param id [Symbol, :people] 1 billion professional profiles. 10 credits per 10 results, or 50 in `ultra` mod

          # `fast` matches role, location, and background in seconds. `ultra` checks every
          # person against each part of your query and adds a `match` score; it can take up
          # to 30 seconds.
          #
          # @see ContextDev::Models::ClientSearchParams::Index::People#mode
          module Mode
            extend ContextDev::Internal::Type::Enum

            FAST = :fast
            ULTRA = :ultra

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        class Companies < ContextDev::Internal::Type::BaseModel
          # @!attribute id
          #   100 million company profiles. 2 credits per 10 results, or 10 in `ultra` mode.
          #
          #   @return [Symbol, :companies]
          required :id, const: :companies

          # @!attribute mode
          #   `fast` returns in about 2 seconds. `ultra` checks every company against each
          #   part of your query; it can take up to 20 seconds.
          #
          #   @return [Symbol, ContextDev::Models::ClientSearchParams::Index::Companies::Mode, nil]
          optional :mode, enum: -> { ContextDev::ClientSearchParams::Index::Companies::Mode }

          # @!method initialize(mode: nil, id: :companies)
          #   Some parameter documentations has been truncated, see
          #   {ContextDev::Models::ClientSearchParams::Index::Companies} for more details.
          #
          #   @param mode [Symbol, ContextDev::Models::ClientSearchParams::Index::Companies::Mode] `fast` returns in about 2 seconds. `ultra` checks every company against each par
          #
          #   @param id [Symbol, :companies] 100 million company profiles. 2 credits per 10 results, or 10 in `ultra` mode.

          # `fast` returns in about 2 seconds. `ultra` checks every company against each
          # part of your query; it can take up to 20 seconds.
          #
          # @see ContextDev::Models::ClientSearchParams::Index::Companies#mode
          module Mode
            extend ContextDev::Internal::Type::Enum

            FAST = :fast
            ULTRA = :ultra

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # @!method self.variants
        #   @return [Array(ContextDev::Models::ClientSearchParams::Index::Web, ContextDev::Models::ClientSearchParams::Index::News, ContextDev::Models::ClientSearchParams::Index::Scholar, ContextDev::Models::ClientSearchParams::Index::People, ContextDev::Models::ClientSearchParams::Index::Companies)]
      end

      class Swarm < ContextDev::Internal::Type::BaseModel
        # @!attribute id
        #   Share this ID across agents in the same organization. Use a new ID for each
        #   research run.
        #
        #   @return [String]
        required :id, String

        # @!method initialize(id:)
        #   Some parameter documentations has been truncated, see
        #   {ContextDev::Models::ClientSearchParams::Swarm} for more details.
        #
        #   Return only results not yet claimed by this swarm in the last 24 hours. Requires
        #   authentication and is unavailable with zero data retention.
        #
        #   @param id [String] Share this ID across agents in the same organization. Use a new ID for each rese
      end

      class TimeoutOpts < ContextDev::Internal::Type::BaseModel
        # @!attribute milliseconds
        #   Time limit in milliseconds.
        #
        #   @return [Integer]
        required :milliseconds, Integer

        # @!attribute behavior
        #   Only `fail` is supported: the request returns 408 at the deadline.
        #
        #   @return [Symbol, ContextDev::Models::ClientSearchParams::TimeoutOpts::Behavior, nil]
        optional :behavior, enum: -> { ContextDev::ClientSearchParams::TimeoutOpts::Behavior }

        # @!method initialize(milliseconds:, behavior: nil)
        #   Time limit for the request. It fails with 408 when time runs out.
        #
        #   @param milliseconds [Integer] Time limit in milliseconds.
        #
        #   @param behavior [Symbol, ContextDev::Models::ClientSearchParams::TimeoutOpts::Behavior] Only `fail` is supported: the request returns 408 at the deadline.

        # Only `fail` is supported: the request returns 408 at the deadline.
        #
        # @see ContextDev::Models::ClientSearchParams::TimeoutOpts#behavior
        module Behavior
          extend ContextDev::Internal::Type::Enum

          FAIL = :fail

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end

      # `enabled` turns on zero data retention. Returns 403 `ZDR_NOT_ENABLED` unless
      # your organization has ZDR.
      module Zdr
        extend ContextDev::Internal::Type::Enum

        ENABLED = :enabled
        DISABLED = :disabled

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
