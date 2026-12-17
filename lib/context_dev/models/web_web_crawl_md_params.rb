# frozen_string_literal: true

module ContextDev
  module Models
    # @see ContextDev::Resources::Web#web_crawl_md
    class WebWebCrawlMdParams < ContextDev::Internal::Type::BaseModel
      extend ContextDev::Internal::Type::RequestParameters::Converter
      include ContextDev::Internal::Type::RequestParameters

      # @!attribute url
      #   Start URL, including `http://` or `https://`.
      #
      #   @return [String]
      required :url, String

      # @!attribute country
      #   Country to fetch from, as an ISO 3166-1 alpha-2 code.
      #
      #   @return [Symbol, ContextDev::Models::WebWebCrawlMdParams::Country, nil]
      optional :country, enum: -> { ContextDev::WebWebCrawlMdParams::Country }

      # @!attribute custom_proxy
      #   Your own HTTP proxy. Every page is fetched only through it, uncached. Can't be
      #   combined with `country`.
      #
      #   @return [ContextDev::Models::WebWebCrawlMdParams::CustomProxy, nil]
      optional :custom_proxy, -> { ContextDev::WebWebCrawlMdParams::CustomProxy }, api_name: :customProxy

      # @!attribute exclude_selectors
      #   Remove elements matching these CSS selectors. Overrides `includeSelectors`.
      #
      #   @return [Array<String>, nil]
      optional :exclude_selectors,
               ContextDev::Internal::Type::ArrayOf[String],
               api_name: :excludeSelectors,
               nil?: true

      # @!attribute exclude_url_regex
      #   Skip URLs matching this regex, even when they match `urlRegex`. The start URL is
      #   always scraped.
      #
      #   @return [String, nil]
      optional :exclude_url_regex, String, api_name: :excludeUrlRegex

      # @!attribute follow_subdomains
      #   Follow links to subdomains, such as `docs.example.com` from `example.com`.
      #
      #   @return [Boolean, nil]
      optional :follow_subdomains, ContextDev::Internal::Type::Boolean, api_name: :followSubdomains

      # @!attribute include_frames
      #   Which iframes to include in each page's Markdown. `auto` includes the ones that
      #   hold page content and skips ads and widgets. `true` includes every iframe;
      #   `false` includes none.
      #
      #   @return [Boolean, Symbol, ContextDev::Models::WebWebCrawlMdParams::IncludeFrames, nil]
      optional :include_frames,
               union: -> { ContextDev::WebWebCrawlMdParams::IncludeFrames },
               api_name: :includeFrames

      # @!attribute include_images
      #   Include image references in the Markdown (`html-conversion` only).
      #
      #   @return [Boolean, nil]
      optional :include_images, ContextDev::Internal::Type::Boolean, api_name: :includeImages

      # @!attribute include_links
      #   Keep link URLs in the Markdown (`html-conversion` only).
      #
      #   @return [Boolean, nil]
      optional :include_links, ContextDev::Internal::Type::Boolean, api_name: :includeLinks

      # @!attribute include_selectors
      #   Keep only elements matching these CSS selectors.
      #
      #   @return [Array<String>, nil]
      optional :include_selectors,
               ContextDev::Internal::Type::ArrayOf[String],
               api_name: :includeSelectors,
               nil?: true

      # @!attribute max_age_ms
      #   Maximum age of a cached result, in milliseconds. `0` always fetches fresh.
      #   Defaults to 1 day.
      #
      #   @return [Integer, nil]
      optional :max_age_ms, Integer, api_name: :maxAgeMs, nil?: true

      # @!attribute max_depth
      #   Maximum link depth from the start URL. `0` crawls only the start URL. Omit for
      #   no depth limit.
      #
      #   @return [Integer, nil]
      optional :max_depth, Integer, api_name: :maxDepth

      # @!attribute max_pages
      #   Maximum number of pages to crawl.
      #
      #   @return [Integer, nil]
      optional :max_pages, Integer, api_name: :maxPages

      # @!attribute pdf
      #   Whether to parse PDFs and which pages to read.
      #
      #   @return [ContextDev::Models::WebWebCrawlMdParams::Pdf, nil]
      optional :pdf, -> { ContextDev::WebWebCrawlMdParams::Pdf }

      # @!attribute policies
      #   IDs of access policies to apply. A URL must pass all of them. Access policies
      #   must be enabled for your organization.
      #
      #   @return [Array<String>, nil]
      optional :policies, ContextDev::Internal::Type::ArrayOf[String]

      # @!attribute settle_animations
      #   Let CSS animations and transitions settle before reading each page.
      #
      #   @return [Boolean, nil]
      optional :settle_animations, ContextDev::Internal::Type::Boolean, api_name: :settleAnimations

      # @!attribute shorten_base64_images
      #   Shorten inline base64 image data (`html-conversion` only).
      #
      #   @return [Boolean, nil]
      optional :shorten_base64_images, ContextDev::Internal::Type::Boolean, api_name: :shortenBase64Images

      # @!attribute source_preference
      #   Where to get the Markdown, in order of preference. `html-conversion` converts
      #   the page; `markdown-direct` uses Markdown the site publishes.
      #
      #   @return [Array<Symbol, ContextDev::Models::WebWebCrawlMdParams::SourcePreference>, nil]
      optional :source_preference,
               -> {
                 ContextDev::Internal::Type::ArrayOf[enum: ContextDev::WebWebCrawlMdParams::SourcePreference]
               },
               api_name: :sourcePreference

      # @!attribute stop_after_ms
      #   Time budget for the crawl, in milliseconds. When it runs out, you get the pages
      #   collected so far.
      #
      #   @return [Integer, nil]
      optional :stop_after_ms, Integer, api_name: :stopAfterMs

      # @!attribute tags
      #   Labels for this request. Filter usage and logs by them in the dashboard or with
      #   `GET /org/logs`.
      #
      #   @return [Array<String>, nil]
      optional :tags, ContextDev::Internal::Type::ArrayOf[String]

      # @!attribute timeout_opts
      #   How long to wait, and what to return when time runs out.
      #
      #   @return [ContextDev::Models::WebWebCrawlMdParams::TimeoutOpts, nil]
      optional :timeout_opts, -> { ContextDev::WebWebCrawlMdParams::TimeoutOpts }, api_name: :timeoutOpts

      # @!attribute url_regex
      #   Only crawl URLs matching this regex.
      #
      #   @return [String, nil]
      optional :url_regex, String, api_name: :urlRegex

      # @!attribute use_main_content_only
      #   Keep only the main content, without navigation, headers, footers, or sidebars.
      #
      #   @return [Boolean, nil]
      optional :use_main_content_only, ContextDev::Internal::Type::Boolean, api_name: :useMainContentOnly

      # @!attribute wait_for_ms
      #   Time to wait after each page loads, in milliseconds. `timeoutOpts.milliseconds`
      #   must be at least 10000 ms longer, or the request fails with
      #   `TIMEOUT_TOO_SHORT_FOR_WAIT`.
      #
      #   @return [Integer, nil]
      optional :wait_for_ms, Integer, api_name: :waitForMs, nil?: true

      # @!attribute zdr
      #   `enabled` turns on zero data retention. Returns 403 `ZDR_NOT_ENABLED` unless
      #   your organization has ZDR.
      #
      #   @return [Symbol, ContextDev::Models::WebWebCrawlMdParams::Zdr, nil]
      optional :zdr, enum: -> { ContextDev::WebWebCrawlMdParams::Zdr }

      # @!method initialize(url:, country: nil, custom_proxy: nil, exclude_selectors: nil, exclude_url_regex: nil, follow_subdomains: nil, include_frames: nil, include_images: nil, include_links: nil, include_selectors: nil, max_age_ms: nil, max_depth: nil, max_pages: nil, pdf: nil, policies: nil, settle_animations: nil, shorten_base64_images: nil, source_preference: nil, stop_after_ms: nil, tags: nil, timeout_opts: nil, url_regex: nil, use_main_content_only: nil, wait_for_ms: nil, zdr: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {ContextDev::Models::WebWebCrawlMdParams} for more details.
      #
      #   @param url [String] Start URL, including `http://` or `https://`.
      #
      #   @param country [Symbol, ContextDev::Models::WebWebCrawlMdParams::Country] Country to fetch from, as an ISO 3166-1 alpha-2 code.
      #
      #   @param custom_proxy [ContextDev::Models::WebWebCrawlMdParams::CustomProxy] Your own HTTP proxy. Every page is fetched only through it, uncached. Can't be c
      #
      #   @param exclude_selectors [Array<String>, nil] Remove elements matching these CSS selectors. Overrides `includeSelectors`.
      #
      #   @param exclude_url_regex [String] Skip URLs matching this regex, even when they match `urlRegex`. The start URL is
      #
      #   @param follow_subdomains [Boolean] Follow links to subdomains, such as `docs.example.com` from `example.com`.
      #
      #   @param include_frames [Boolean, Symbol, ContextDev::Models::WebWebCrawlMdParams::IncludeFrames] Which iframes to include in each page's Markdown. `auto` includes the ones that
      #
      #   @param include_images [Boolean] Include image references in the Markdown (`html-conversion` only).
      #
      #   @param include_links [Boolean] Keep link URLs in the Markdown (`html-conversion` only).
      #
      #   @param include_selectors [Array<String>, nil] Keep only elements matching these CSS selectors.
      #
      #   @param max_age_ms [Integer, nil] Maximum age of a cached result, in milliseconds. `0` always fetches fresh. Defau
      #
      #   @param max_depth [Integer] Maximum link depth from the start URL. `0` crawls only the start URL. Omit for n
      #
      #   @param max_pages [Integer] Maximum number of pages to crawl.
      #
      #   @param pdf [ContextDev::Models::WebWebCrawlMdParams::Pdf] Whether to parse PDFs and which pages to read.
      #
      #   @param policies [Array<String>] IDs of access policies to apply. A URL must pass all of them. Access policies mu
      #
      #   @param settle_animations [Boolean] Let CSS animations and transitions settle before reading each page.
      #
      #   @param shorten_base64_images [Boolean] Shorten inline base64 image data (`html-conversion` only).
      #
      #   @param source_preference [Array<Symbol, ContextDev::Models::WebWebCrawlMdParams::SourcePreference>] Where to get the Markdown, in order of preference. `html-conversion` converts th
      #
      #   @param stop_after_ms [Integer] Time budget for the crawl, in milliseconds. When it runs out, you get the pages
      #
      #   @param tags [Array<String>] Labels for this request. Filter usage and logs by them in the dashboard or with
      #
      #   @param timeout_opts [ContextDev::Models::WebWebCrawlMdParams::TimeoutOpts] How long to wait, and what to return when time runs out.
      #
      #   @param url_regex [String] Only crawl URLs matching this regex.
      #
      #   @param use_main_content_only [Boolean] Keep only the main content, without navigation, headers, footers, or sidebars.
      #
      #   @param wait_for_ms [Integer, nil] Time to wait after each page loads, in milliseconds. `timeoutOpts.milliseconds`
      #
      #   @param zdr [Symbol, ContextDev::Models::WebWebCrawlMdParams::Zdr] `enabled` turns on zero data retention. Returns 403 `ZDR_NOT_ENABLED` unless you
      #
      #   @param request_options [ContextDev::RequestOptions, Hash{Symbol=>Object}]

      # Country to fetch from, as an ISO 3166-1 alpha-2 code.
      module Country
        extend ContextDev::Internal::Type::Enum

        AD = :ad
        AE = :ae
        AF = :af
        AG = :ag
        AI = :ai
        AL = :al
        AM = :am
        AO = :ao
        AR = :ar
        AT = :at
        AU = :au
        AW = :aw
        AZ = :az
        BA = :ba
        BB = :bb
        BD = :bd
        BE = :be
        BF = :bf
        BG = :bg
        BH = :bh
        BI = :bi
        BJ = :bj
        BM = :bm
        BN = :bn
        BO = :bo
        BQ = :bq
        BR = :br
        BS = :bs
        BW = :bw
        BY = :by
        BZ = :bz
        CA = :ca
        CD = :cd
        CF = :cf
        CG = :cg
        CH = :ch
        CI = :ci
        CL = :cl
        CM = :cm
        CN = :cn
        CO = :co
        CR = :cr
        CV = :cv
        CW = :cw
        CY = :cy
        CZ = :cz
        DE = :de
        DJ = :dj
        DK = :dk
        DM = :dm
        DO = :do
        DZ = :dz
        EC = :ec
        EE = :ee
        EG = :eg
        ES = :es
        ET = :et
        FI = :fi
        FJ = :fj
        FR = :fr
        GA = :ga
        GB = :gb
        GD = :gd
        GE = :ge
        GF = :gf
        GG = :gg
        GH = :gh
        GM = :gm
        GN = :gn
        GP = :gp
        GQ = :gq
        GR = :gr
        GT = :gt
        GU = :gu
        GW = :gw
        GY = :gy
        HK = :hk
        HN = :hn
        HR = :hr
        HT = :ht
        HU = :hu
        ID = :id
        IE = :ie
        IL = :il
        IM = :im
        IN = :in
        IQ = :iq
        IR = :ir
        IS = :is
        IT = :it
        JE = :je
        JM = :jm
        JO = :jo
        JP = :jp
        KE = :ke
        KG = :kg
        KH = :kh
        KN = :kn
        KR = :kr
        KW = :kw
        KY = :ky
        KZ = :kz
        LA = :la
        LB = :lb
        LC = :lc
        LK = :lk
        LR = :lr
        LS = :ls
        LT = :lt
        LU = :lu
        LV = :lv
        LY = :ly
        MA = :ma
        MC = :mc
        MD = :md
        ME = :me
        MF = :mf
        MG = :mg
        MK = :mk
        ML = :ml
        MM = :mm
        MN = :mn
        MO = :mo
        MQ = :mq
        MR = :mr
        MT = :mt
        MU = :mu
        MV = :mv
        MW = :mw
        MX = :mx
        MY = :my
        MZ = :mz
        NA = :na
        NC = :nc
        NE = :ne
        NG = :ng
        NI = :ni
        NL = :nl
        NO = :no
        NP = :np
        NZ = :nz
        OM = :om
        PA = :pa
        PE = :pe
        PF = :pf
        PG = :pg
        PH = :ph
        PK = :pk
        PL = :pl
        PR = :pr
        PS = :ps
        PT = :pt
        PY = :py
        QA = :qa
        RE = :re
        RO = :ro
        RS = :rs
        RU = :ru
        RW = :rw
        SA = :sa
        SC = :sc
        SD = :sd
        SE = :se
        SG = :sg
        SI = :si
        SK = :sk
        SL = :sl
        SM = :sm
        SN = :sn
        SO = :so
        SR = :sr
        SS = :ss
        ST = :st
        SV = :sv
        SX = :sx
        SY = :sy
        SZ = :sz
        TC = :tc
        TD = :td
        TG = :tg
        TH = :th
        TJ = :tj
        TL = :tl
        TM = :tm
        TN = :tn
        TR = :tr
        TT = :tt
        TW = :tw
        TZ = :tz
        UA = :ua
        UG = :ug
        US = :us
        UY = :uy
        UZ = :uz
        VC = :vc
        VE = :ve
        VG = :vg
        VI = :vi
        VN = :vn
        YE = :ye
        YT = :yt
        ZA = :za
        ZM = :zm
        ZW = :zw

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      class CustomProxy < ContextDev::Internal::Type::BaseModel
        # @!attribute host
        #   Public hostname or IPv4 address of the proxy, without protocol or port.
        #
        #   @return [String]
        required :host, String

        # @!attribute port
        #   Port the proxy listens on, from 1 to 65535.
        #
        #   @return [Integer]
        required :port, Integer

        # @!attribute password
        #   Password for proxy authentication, if it needs one.
        #
        #   @return [String, nil]
        optional :password, String

        # @!attribute username
        #   Username for proxy authentication, if it needs one.
        #
        #   @return [String, nil]
        optional :username, String

        # @!method initialize(host:, port:, password: nil, username: nil)
        #   Your own HTTP proxy. Every page is fetched only through it, uncached. Can't be
        #   combined with `country`.
        #
        #   @param host [String] Public hostname or IPv4 address of the proxy, without protocol or port.
        #
        #   @param port [Integer] Port the proxy listens on, from 1 to 65535.
        #
        #   @param password [String] Password for proxy authentication, if it needs one.
        #
        #   @param username [String] Username for proxy authentication, if it needs one.
      end

      # Which iframes to include in each page's Markdown. `auto` includes the ones that
      # hold page content and skips ads and widgets. `true` includes every iframe;
      # `false` includes none.
      module IncludeFrames
        extend ContextDev::Internal::Type::Union

        variant ContextDev::Internal::Type::Boolean

        variant const: -> { ContextDev::Models::WebWebCrawlMdParams::IncludeFrames::AUTO }

        # @!method self.variants
        #   @return [Array(Boolean, Symbol)]

        define_sorbet_constant!(:Variants) do
          T.type_alias { T.any(T::Boolean, ContextDev::WebWebCrawlMdParams::IncludeFrames::TaggedSymbol) }
        end

        # @!group

        AUTO = :auto

        # @!endgroup
      end

      class Pdf < ContextDev::Internal::Type::BaseModel
        # @!attribute end_
        #   Last page to parse. Defaults to the end of the document.
        #
        #   @return [Integer, nil]
        optional :end_, Integer, api_name: :end

        # @!attribute ocr
        #   Read scanned PDF pages with OCR. Pages that already have text are kept as is.
        #
        #   @return [Boolean, nil]
        optional :ocr, ContextDev::Internal::Type::Boolean

        # @!attribute should_parse
        #   Parse PDFs. When `false`, PDFs are left out of the results and don't count as
        #   failures.
        #
        #   @return [Boolean, nil]
        optional :should_parse, ContextDev::Internal::Type::Boolean, api_name: :shouldParse

        # @!attribute start
        #   First page to parse, starting at 1.
        #
        #   @return [Integer, nil]
        optional :start, Integer

        # @!method initialize(end_: nil, ocr: nil, should_parse: nil, start: nil)
        #   Some parameter documentations has been truncated, see
        #   {ContextDev::Models::WebWebCrawlMdParams::Pdf} for more details.
        #
        #   Whether to parse PDFs and which pages to read.
        #
        #   @param end_ [Integer] Last page to parse. Defaults to the end of the document.
        #
        #   @param ocr [Boolean] Read scanned PDF pages with OCR. Pages that already have text are kept as is.
        #
        #   @param should_parse [Boolean] Parse PDFs. When `false`, PDFs are left out of the results and don't count as fa
        #
        #   @param start [Integer] First page to parse, starting at 1.
      end

      module SourcePreference
        extend ContextDev::Internal::Type::Enum

        HTML_CONVERSION = :"html-conversion"
        MARKDOWN_DIRECT = :"markdown-direct"

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      class TimeoutOpts < ContextDev::Internal::Type::BaseModel
        # @!attribute milliseconds
        #   Time limit in milliseconds.
        #
        #   @return [Integer]
        required :milliseconds, Integer

        # @!attribute behavior
        #   `fail` returns 408 at the deadline. `return-partial` returns whatever finished
        #   in time.
        #
        #   @return [Symbol, ContextDev::Models::WebWebCrawlMdParams::TimeoutOpts::Behavior, nil]
        optional :behavior, enum: -> { ContextDev::WebWebCrawlMdParams::TimeoutOpts::Behavior }

        # @!method initialize(milliseconds:, behavior: nil)
        #   Some parameter documentations has been truncated, see
        #   {ContextDev::Models::WebWebCrawlMdParams::TimeoutOpts} for more details.
        #
        #   How long to wait, and what to return when time runs out.
        #
        #   @param milliseconds [Integer] Time limit in milliseconds.
        #
        #   @param behavior [Symbol, ContextDev::Models::WebWebCrawlMdParams::TimeoutOpts::Behavior] `fail` returns 408 at the deadline. `return-partial` returns whatever finished i

        # `fail` returns 408 at the deadline. `return-partial` returns whatever finished
        # in time.
        #
        # @see ContextDev::Models::WebWebCrawlMdParams::TimeoutOpts#behavior
        module Behavior
          extend ContextDev::Internal::Type::Enum

          FAIL = :fail
          RETURN_PARTIAL = :"return-partial"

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
