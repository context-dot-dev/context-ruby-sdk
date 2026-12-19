# frozen_string_literal: true

module ContextDev
  module Models
    # @see ContextDev::Resources::Brand#lookup
    class BrandLookupResponse < ContextDev::Internal::Type::BaseModel
      # @!attribute brand
      #   The brand's identity, visuals, website styles, and company details. Unknown
      #   values are `null`; empty lists are `[]`.
      #
      #   @return [ContextDev::Models::BrandLookupResponse::Brand]
      required :brand, -> { ContextDev::Models::BrandLookupResponse::Brand }

      # @!attribute cache_metadata
      #   Cache status of this response.
      #
      #   @return [ContextDev::Models::BrandLookupResponse::CacheMetadata]
      required :cache_metadata, -> { ContextDev::Models::BrandLookupResponse::CacheMetadata }

      # @!attribute partial
      #   `true` when time ran out. Unfinished fields are `null` or empty.
      #
      #   @return [Boolean]
      required :partial, ContextDev::Internal::Type::Boolean

      # @!attribute request_id
      #   Unique ID of this request, also in `X-Request-Id`. Include it when contacting
      #   support.
      #
      #   @return [String]
      required :request_id, String

      # @!attribute key_metadata
      #   Credits this request used and your remaining balance.
      #
      #   @return [ContextDev::Models::BrandLookupResponse::KeyMetadata, nil]
      optional :key_metadata, -> { ContextDev::Models::BrandLookupResponse::KeyMetadata }

      # @!method initialize(brand:, cache_metadata:, partial:, request_id:, key_metadata: nil)
      #   Some parameter documentations has been truncated, see
      #   {ContextDev::Models::BrandLookupResponse} for more details.
      #
      #   @param brand [ContextDev::Models::BrandLookupResponse::Brand] The brand's identity, visuals, website styles, and company details. Unknown valu
      #
      #   @param cache_metadata [ContextDev::Models::BrandLookupResponse::CacheMetadata] Cache status of this response.
      #
      #   @param partial [Boolean] `true` when time ran out. Unfinished fields are `null` or empty.
      #
      #   @param request_id [String] Unique ID of this request, also in `X-Request-Id`. Include it when contacting su
      #
      #   @param key_metadata [ContextDev::Models::BrandLookupResponse::KeyMetadata] Credits this request used and your remaining balance.

      # @see ContextDev::Models::BrandLookupResponse#brand
      class Brand < ContextDev::Internal::Type::BaseModel
        # @!attribute address
        #   Physical address of the brand.
        #
        #   @return [ContextDev::Models::BrandLookupResponse::Brand::Address, nil]
        required :address, -> { ContextDev::Models::BrandLookupResponse::Brand::Address }, nil?: true

        # @!attribute backdrops
        #   Backdrop images, such as social profile banners.
        #
        #   @return [Array<ContextDev::Models::BrandLookupResponse::Brand::Backdrop>]
        required :backdrops,
                 -> { ContextDev::Internal::Type::ArrayOf[ContextDev::Models::BrandLookupResponse::Brand::Backdrop] }

        # @!attribute colors
        #   Brand colors.
        #
        #   @return [ContextDev::Models::BrandLookupResponse::Brand::Colors]
        required :colors, -> { ContextDev::Models::BrandLookupResponse::Brand::Colors }

        # @!attribute description
        #   Short description of the brand.
        #
        #   @return [String, nil]
        required :description, String, nil?: true

        # @!attribute domain
        #   Domain of the brand.
        #
        #   @return [String]
        required :domain, String

        # @!attribute email
        #   Contact email address.
        #
        #   @return [String, nil]
        required :email, String, nil?: true

        # @!attribute employees
        #   Employee headcount.
        #
        #   @return [ContextDev::Models::BrandLookupResponse::Brand::Employees]
        required :employees, -> { ContextDev::Models::BrandLookupResponse::Brand::Employees }

        # @!attribute favicon
        #   Icon browsers show in the tab of the brand's website. `null` when the website
        #   has none of its own.
        #
        #   @return [ContextDev::Models::BrandLookupResponse::Brand::Favicon, nil]
        required :favicon, -> { ContextDev::Models::BrandLookupResponse::Brand::Favicon }, nil?: true

        # @!attribute fonts
        #   Fonts the website uses.
        #
        #   @return [Array<ContextDev::Models::BrandLookupResponse::Brand::Font>]
        required :fonts,
                 -> { ContextDev::Internal::Type::ArrayOf[ContextDev::Models::BrandLookupResponse::Brand::Font] }

        # @!attribute icon
        #   Best square icon for each background.
        #
        #   @return [ContextDev::Models::BrandLookupResponse::Brand::Icon]
        required :icon, -> { ContextDev::Models::BrandLookupResponse::Brand::Icon }

        # @!attribute industries
        #   Industries the brand operates in.
        #
        #   @return [Array<ContextDev::Models::BrandLookupResponse::Brand::Industry>]
        required :industries,
                 -> { ContextDev::Internal::Type::ArrayOf[ContextDev::Models::BrandLookupResponse::Brand::Industry] }

        # @!attribute is_nsfw
        #   Whether the content is not safe for work (NSFW).
        #
        #   @return [Boolean, nil]
        required :is_nsfw, ContextDev::Internal::Type::Boolean, nil?: true

        # @!attribute language
        #   Language code of the brand's website, such as `en`.
        #
        #   @return [String, nil]
        required :language, String, nil?: true

        # @!attribute links
        #   Key pages on the brand's website.
        #
        #   @return [ContextDev::Models::BrandLookupResponse::Brand::Links]
        required :links, -> { ContextDev::Models::BrandLookupResponse::Brand::Links }

        # @!attribute logo
        #   Best wide logo for each background.
        #
        #   @return [ContextDev::Models::BrandLookupResponse::Brand::Logo]
        required :logo, -> { ContextDev::Models::BrandLookupResponse::Brand::Logo }

        # @!attribute logos
        #   Every logo and icon found, best first.
        #
        #   @return [Array<ContextDev::Models::LogoAsset>]
        required :logos, -> { ContextDev::Internal::Type::ArrayOf[ContextDev::LogoAsset] }

        # @!attribute name
        #   Brand name.
        #
        #   @return [String, nil]
        required :name, String, nil?: true

        # @!attribute phone
        #   Contact phone number.
        #
        #   @return [String, nil]
        required :phone, String, nil?: true

        # @!attribute slogan
        #   Brand slogan or tagline.
        #
        #   @return [String, nil]
        required :slogan, String, nil?: true

        # @!attribute socials
        #   Social profile URLs by platform. Only platforms the brand is on are present.
        #
        #   @return [ContextDev::Models::BrandLookupResponse::Brand::Socials]
        required :socials, -> { ContextDev::Models::BrandLookupResponse::Brand::Socials }

        # @!attribute stock
        #   Stock listing. `null` when the company is not publicly traded.
        #
        #   @return [ContextDev::Models::BrandLookupResponse::Brand::Stock, nil]
        required :stock, -> { ContextDev::Models::BrandLookupResponse::Brand::Stock }, nil?: true

        # @!attribute styleguide
        #   Styles measured on the live website. `null` when the website couldn't be read,
        #   or for any style it doesn't use.
        #
        #   @return [ContextDev::Models::BrandLookupResponse::Brand::Styleguide, nil]
        required :styleguide, -> { ContextDev::Models::BrandLookupResponse::Brand::Styleguide }, nil?: true

        # @!method initialize(address:, backdrops:, colors:, description:, domain:, email:, employees:, favicon:, fonts:, icon:, industries:, is_nsfw:, language:, links:, logo:, logos:, name:, phone:, slogan:, socials:, stock:, styleguide:)
        #   Some parameter documentations has been truncated, see
        #   {ContextDev::Models::BrandLookupResponse::Brand} for more details.
        #
        #   The brand's identity, visuals, website styles, and company details. Unknown
        #   values are `null`; empty lists are `[]`.
        #
        #   @param address [ContextDev::Models::BrandLookupResponse::Brand::Address, nil] Physical address of the brand.
        #
        #   @param backdrops [Array<ContextDev::Models::BrandLookupResponse::Brand::Backdrop>] Backdrop images, such as social profile banners.
        #
        #   @param colors [ContextDev::Models::BrandLookupResponse::Brand::Colors] Brand colors.
        #
        #   @param description [String, nil] Short description of the brand.
        #
        #   @param domain [String] Domain of the brand.
        #
        #   @param email [String, nil] Contact email address.
        #
        #   @param employees [ContextDev::Models::BrandLookupResponse::Brand::Employees] Employee headcount.
        #
        #   @param favicon [ContextDev::Models::BrandLookupResponse::Brand::Favicon, nil] Icon browsers show in the tab of the brand's website. `null` when the website ha
        #
        #   @param fonts [Array<ContextDev::Models::BrandLookupResponse::Brand::Font>] Fonts the website uses.
        #
        #   @param icon [ContextDev::Models::BrandLookupResponse::Brand::Icon] Best square icon for each background.
        #
        #   @param industries [Array<ContextDev::Models::BrandLookupResponse::Brand::Industry>] Industries the brand operates in.
        #
        #   @param is_nsfw [Boolean, nil] Whether the content is not safe for work (NSFW).
        #
        #   @param language [String, nil] Language code of the brand's website, such as `en`.
        #
        #   @param links [ContextDev::Models::BrandLookupResponse::Brand::Links] Key pages on the brand's website.
        #
        #   @param logo [ContextDev::Models::BrandLookupResponse::Brand::Logo] Best wide logo for each background.
        #
        #   @param logos [Array<ContextDev::Models::LogoAsset>] Every logo and icon found, best first.
        #
        #   @param name [String, nil] Brand name.
        #
        #   @param phone [String, nil] Contact phone number.
        #
        #   @param slogan [String, nil] Brand slogan or tagline.
        #
        #   @param socials [ContextDev::Models::BrandLookupResponse::Brand::Socials] Social profile URLs by platform. Only platforms the brand is on are present.
        #
        #   @param stock [ContextDev::Models::BrandLookupResponse::Brand::Stock, nil] Stock listing. `null` when the company is not publicly traded.
        #
        #   @param styleguide [ContextDev::Models::BrandLookupResponse::Brand::Styleguide, nil] Styles measured on the live website. `null` when the website couldn't be read, o

        # @see ContextDev::Models::BrandLookupResponse::Brand#address
        class Address < ContextDev::Internal::Type::BaseModel
          # @!attribute city
          #   City.
          #
          #   @return [String, nil]
          required :city, String, nil?: true

          # @!attribute country
          #   Country name.
          #
          #   @return [String, nil]
          required :country, String, nil?: true

          # @!attribute country_code
          #   ISO 3166-1 alpha-2 country code, such as `US`.
          #
          #   @return [String, nil]
          required :country_code, String, nil?: true

          # @!attribute postal_code
          #   Postal code.
          #
          #   @return [String, nil]
          required :postal_code, String, nil?: true

          # @!attribute region
          #   State or region.
          #
          #   @return [String, nil]
          required :region, String, nil?: true

          # @!attribute region_code
          #   State or region code, such as `CA`.
          #
          #   @return [String, nil]
          required :region_code, String, nil?: true

          # @!attribute street_address
          #   Street address.
          #
          #   @return [String, nil]
          required :street_address, String, nil?: true

          # @!method initialize(city:, country:, country_code:, postal_code:, region:, region_code:, street_address:)
          #   Physical address of the brand.
          #
          #   @param city [String, nil] City.
          #
          #   @param country [String, nil] Country name.
          #
          #   @param country_code [String, nil] ISO 3166-1 alpha-2 country code, such as `US`.
          #
          #   @param postal_code [String, nil] Postal code.
          #
          #   @param region [String, nil] State or region.
          #
          #   @param region_code [String, nil] State or region code, such as `CA`.
          #
          #   @param street_address [String, nil] Street address.
        end

        class Backdrop < ContextDev::Internal::Type::BaseModel
          # @!attribute colors
          #   Colors in the image.
          #
          #   @return [Array<ContextDev::Models::BrandLookupResponse::Brand::Backdrop::Color>]
          required :colors,
                   -> { ContextDev::Internal::Type::ArrayOf[ContextDev::Models::BrandLookupResponse::Brand::Backdrop::Color] }

          # @!attribute height
          #   Height, in pixels.
          #
          #   @return [Integer]
          required :height, Integer

          # @!attribute url
          #   URL of the hosted image.
          #
          #   @return [String]
          required :url, String

          # @!attribute width
          #   Width, in pixels.
          #
          #   @return [Integer]
          required :width, Integer

          # @!method initialize(colors:, height:, url:, width:)
          #   @param colors [Array<ContextDev::Models::BrandLookupResponse::Brand::Backdrop::Color>] Colors in the image.
          #
          #   @param height [Integer] Height, in pixels.
          #
          #   @param url [String] URL of the hosted image.
          #
          #   @param width [Integer] Width, in pixels.

          class Color < ContextDev::Internal::Type::BaseModel
            # @!attribute hex
            #   Hex color code, such as `#533afd`.
            #
            #   @return [String]
            required :hex, String

            # @!attribute name
            #   Human-readable color name.
            #
            #   @return [String, nil]
            required :name, String, nil?: true

            # @!method initialize(hex:, name:)
            #   @param hex [String] Hex color code, such as `#533afd`.
            #
            #   @param name [String, nil] Human-readable color name.
          end
        end

        # @see ContextDev::Models::BrandLookupResponse::Brand#colors
        class Colors < ContextDev::Internal::Type::BaseModel
          # @!attribute background
          #   Background color of the brand's website, in hex.
          #
          #   @return [String, nil]
          required :background, String, nil?: true

          # @!attribute palette
          #   Every brand color found.
          #
          #   @return [Array<ContextDev::Models::BrandLookupResponse::Brand::Colors::Palette>]
          required :palette,
                   -> { ContextDev::Internal::Type::ArrayOf[ContextDev::Models::BrandLookupResponse::Brand::Colors::Palette] }

          # @!attribute primary
          #   Main brand color, in hex.
          #
          #   @return [String, nil]
          required :primary, String, nil?: true

          # @!attribute text
          #   Text color of the brand's website, in hex.
          #
          #   @return [String, nil]
          required :text, String, nil?: true

          # @!method initialize(background:, palette:, primary:, text:)
          #   Brand colors.
          #
          #   @param background [String, nil] Background color of the brand's website, in hex.
          #
          #   @param palette [Array<ContextDev::Models::BrandLookupResponse::Brand::Colors::Palette>] Every brand color found.
          #
          #   @param primary [String, nil] Main brand color, in hex.
          #
          #   @param text [String, nil] Text color of the brand's website, in hex.

          class Palette < ContextDev::Internal::Type::BaseModel
            # @!attribute hex
            #   Hex color code, such as `#533afd`.
            #
            #   @return [String]
            required :hex, String

            # @!attribute name
            #   Human-readable color name.
            #
            #   @return [String, nil]
            required :name, String, nil?: true

            # @!attribute source
            #   Whether the color comes from the website or from a logo.
            #
            #   @return [Symbol, ContextDev::Models::BrandLookupResponse::Brand::Colors::Palette::Source, nil]
            required :source,
                     enum: -> { ContextDev::Models::BrandLookupResponse::Brand::Colors::Palette::Source },
                     nil?: true

            # @!method initialize(hex:, name:, source:)
            #   @param hex [String] Hex color code, such as `#533afd`.
            #
            #   @param name [String, nil] Human-readable color name.
            #
            #   @param source [Symbol, ContextDev::Models::BrandLookupResponse::Brand::Colors::Palette::Source, nil] Whether the color comes from the website or from a logo.

            # Whether the color comes from the website or from a logo.
            #
            # @see ContextDev::Models::BrandLookupResponse::Brand::Colors::Palette#source
            module Source
              extend ContextDev::Internal::Type::Enum

              SITE = :site
              LOGO = :logo

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end
        end

        # @see ContextDev::Models::BrandLookupResponse::Brand#employees
        class Employees < ContextDev::Internal::Type::BaseModel
          # @!attribute count
          #   Exact employee count.
          #
          #   @return [Integer, nil]
          required :count, Integer, nil?: true

          # @!attribute max
          #   Upper bound of the headcount range. `null` for open-ended ranges.
          #
          #   @return [Integer, nil]
          required :max, Integer, nil?: true

          # @!attribute min
          #   Lower bound of the headcount range.
          #
          #   @return [Integer, nil]
          required :min, Integer, nil?: true

          # @!method initialize(count:, max:, min:)
          #   Employee headcount.
          #
          #   @param count [Integer, nil] Exact employee count.
          #
          #   @param max [Integer, nil] Upper bound of the headcount range. `null` for open-ended ranges.
          #
          #   @param min [Integer, nil] Lower bound of the headcount range.
        end

        # @see ContextDev::Models::BrandLookupResponse::Brand#favicon
        class Favicon < ContextDev::Internal::Type::BaseModel
          # @!attribute height
          #   Height, in pixels.
          #
          #   @return [Integer]
          required :height, Integer

          # @!attribute url
          #   URL of the hosted image.
          #
          #   @return [String]
          required :url, String

          # @!attribute width
          #   Width, in pixels.
          #
          #   @return [Integer]
          required :width, Integer

          # @!method initialize(height:, url:, width:)
          #   Icon browsers show in the tab of the brand's website. `null` when the website
          #   has none of its own.
          #
          #   @param height [Integer] Height, in pixels.
          #
          #   @param url [String] URL of the hosted image.
          #
          #   @param width [Integer] Width, in pixels.
        end

        class Font < ContextDev::Internal::Type::BaseModel
          # @!attribute faces
          #   Font files, ready for `@font-face`.
          #
          #   @return [Array<ContextDev::Models::BrandLookupResponse::Brand::Font::Face>]
          required :faces,
                   -> { ContextDev::Internal::Type::ArrayOf[ContextDev::Models::BrandLookupResponse::Brand::Font::Face] }

          # @!attribute family
          #   Font family name, as it appears in `font_family`.
          #
          #   @return [String]
          required :family, String

          # @!attribute source
          #   `google` for Google Fonts, `custom` for other font files. `null` when there is
          #   no file, such as for a system font.
          #
          #   @return [Symbol, ContextDev::Models::BrandLookupResponse::Brand::Font::Source, nil]
          required :source, enum: -> { ContextDev::Models::BrandLookupResponse::Brand::Font::Source }, nil?: true

          # @!attribute used_for
          #   Where the website uses the font.
          #
          #   @return [Array<Symbol, ContextDev::Models::BrandLookupResponse::Brand::Font::UsedFor>]
          required :used_for,
                   -> { ContextDev::Internal::Type::ArrayOf[enum: ContextDev::Models::BrandLookupResponse::Brand::Font::UsedFor] }

          # @!method initialize(faces:, family:, source:, used_for:)
          #   Some parameter documentations has been truncated, see
          #   {ContextDev::Models::BrandLookupResponse::Brand::Font} for more details.
          #
          #   @param faces [Array<ContextDev::Models::BrandLookupResponse::Brand::Font::Face>] Font files, ready for `@font-face`.
          #
          #   @param family [String] Font family name, as it appears in `font_family`.
          #
          #   @param source [Symbol, ContextDev::Models::BrandLookupResponse::Brand::Font::Source, nil] `google` for Google Fonts, `custom` for other font files. `null` when there is n
          #
          #   @param used_for [Array<Symbol, ContextDev::Models::BrandLookupResponse::Brand::Font::UsedFor>] Where the website uses the font.

          class Face < ContextDev::Internal::Type::BaseModel
            # @!attribute style
            #   CSS `font-style`, such as `normal` or `italic`.
            #
            #   @return [String]
            required :style, String

            # @!attribute unicode_range
            #   CSS `unicode-range`, when the file covers only some characters.
            #
            #   @return [String, nil]
            required :unicode_range, String, nil?: true

            # @!attribute url
            #   URL of the font file, or an inline data URL.
            #
            #   @return [String]
            required :url, String

            # @!attribute weight
            #   CSS `font-weight`. A variable font has a range, such as `300 500`.
            #
            #   @return [String]
            required :weight, String

            # @!attribute width
            #   CSS `font-stretch`, when the font sets one.
            #
            #   @return [String, nil]
            required :width, String, nil?: true

            # @!method initialize(style:, unicode_range:, url:, weight:, width:)
            #   @param style [String] CSS `font-style`, such as `normal` or `italic`.
            #
            #   @param unicode_range [String, nil] CSS `unicode-range`, when the file covers only some characters.
            #
            #   @param url [String] URL of the font file, or an inline data URL.
            #
            #   @param weight [String] CSS `font-weight`. A variable font has a range, such as `300 500`.
            #
            #   @param width [String, nil] CSS `font-stretch`, when the font sets one.
          end

          # `google` for Google Fonts, `custom` for other font files. `null` when there is
          # no file, such as for a system font.
          #
          # @see ContextDev::Models::BrandLookupResponse::Brand::Font#source
          module Source
            extend ContextDev::Internal::Type::Enum

            GOOGLE = :google
            CUSTOM = :custom

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          module UsedFor
            extend ContextDev::Internal::Type::Enum

            H1 = :h1
            H2 = :h2
            H3 = :h3
            H4 = :h4
            P = :p
            BUTTON = :button

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # @see ContextDev::Models::BrandLookupResponse::Brand#icon
        class Icon < ContextDev::Internal::Type::BaseModel
          # @!attribute dark
          #   Image to place on a dark background.
          #
          #   @return [ContextDev::Models::BrandLookupResponse::Brand::Icon::Dark, nil]
          required :dark, -> { ContextDev::Models::BrandLookupResponse::Brand::Icon::Dark }, nil?: true

          # @!attribute light
          #   Image to place on a light background.
          #
          #   @return [ContextDev::Models::BrandLookupResponse::Brand::Icon::Light, nil]
          required :light, -> { ContextDev::Models::BrandLookupResponse::Brand::Icon::Light }, nil?: true

          # @!method initialize(dark:, light:)
          #   Best square icon for each background.
          #
          #   @param dark [ContextDev::Models::BrandLookupResponse::Brand::Icon::Dark, nil] Image to place on a dark background.
          #
          #   @param light [ContextDev::Models::BrandLookupResponse::Brand::Icon::Light, nil] Image to place on a light background.

          # @see ContextDev::Models::BrandLookupResponse::Brand::Icon#dark
          class Dark < ContextDev::Internal::Type::BaseModel
            # @!attribute height
            #   Height, in pixels.
            #
            #   @return [Integer]
            required :height, Integer

            # @!attribute url
            #   URL of the hosted image.
            #
            #   @return [String]
            required :url, String

            # @!attribute width
            #   Width, in pixels.
            #
            #   @return [Integer]
            required :width, Integer

            # @!method initialize(height:, url:, width:)
            #   Image to place on a dark background.
            #
            #   @param height [Integer] Height, in pixels.
            #
            #   @param url [String] URL of the hosted image.
            #
            #   @param width [Integer] Width, in pixels.
          end

          # @see ContextDev::Models::BrandLookupResponse::Brand::Icon#light
          class Light < ContextDev::Internal::Type::BaseModel
            # @!attribute height
            #   Height, in pixels.
            #
            #   @return [Integer]
            required :height, Integer

            # @!attribute url
            #   URL of the hosted image.
            #
            #   @return [String]
            required :url, String

            # @!attribute width
            #   Width, in pixels.
            #
            #   @return [Integer]
            required :width, Integer

            # @!method initialize(height:, url:, width:)
            #   Image to place on a light background.
            #
            #   @param height [Integer] Height, in pixels.
            #
            #   @param url [String] URL of the hosted image.
            #
            #   @param width [Integer] Width, in pixels.
          end
        end

        class Industry < ContextDev::Internal::Type::BaseModel
          # @!attribute industry
          #   Top-level industry in the Easy Industry Classification (EIC).
          #
          #   @return [Symbol, ContextDev::Models::BrandLookupResponse::Brand::Industry::Industry]
          required :industry, enum: -> { ContextDev::Models::BrandLookupResponse::Brand::Industry::Industry }

          # @!attribute subindustry
          #   Subindustry in the Easy Industry Classification (EIC).
          #
          #   @return [Symbol, ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry]
          required :subindustry, enum: -> { ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry }

          # @!method initialize(industry:, subindustry:)
          #   @param industry [Symbol, ContextDev::Models::BrandLookupResponse::Brand::Industry::Industry] Top-level industry in the Easy Industry Classification (EIC).
          #
          #   @param subindustry [Symbol, ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry] Subindustry in the Easy Industry Classification (EIC).

          # Top-level industry in the Easy Industry Classification (EIC).
          #
          # @see ContextDev::Models::BrandLookupResponse::Brand::Industry#industry
          module Industry
            extend ContextDev::Internal::Type::Enum

            AEROSPACE_DEFENSE = :"Aerospace & Defense"
            TECHNOLOGY = :Technology
            FINANCE = :Finance
            HEALTHCARE = :Healthcare
            RETAIL_E_COMMERCE = :"Retail & E-commerce"
            ENTERTAINMENT = :Entertainment
            EDUCATION = :Education
            GOVERNMENT_NONPROFIT = :"Government & Nonprofit"
            INDUSTRIAL_ENERGY = :"Industrial & Energy"
            AUTOMOTIVE_TRANSPORTATION = :"Automotive & Transportation"
            LIFESTYLE_LEISURE = :"Lifestyle & Leisure"
            LUXURY_FASHION = :"Luxury & Fashion"
            NEWS_MEDIA = :"News & Media"
            SPORTS = :Sports
            REAL_ESTATE_PROP_TECH = :"Real Estate & PropTech"
            LEGAL_COMPLIANCE = :"Legal & Compliance"
            TELECOMMUNICATIONS = :Telecommunications
            AGRICULTURE_FOOD = :"Agriculture & Food"
            PROFESSIONAL_SERVICES_AGENCIES = :"Professional Services & Agencies"
            CHEMICALS_MATERIALS = :"Chemicals & Materials"
            LOGISTICS_SUPPLY_CHAIN = :"Logistics & Supply Chain"
            HOSPITALITY_TOURISM = :"Hospitality & Tourism"
            CONSTRUCTION_BUILT_ENVIRONMENT = :"Construction & Built Environment"
            CONSUMER_PACKAGED_GOODS_CPG = :"Consumer Packaged Goods (CPG)"

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # Subindustry in the Easy Industry Classification (EIC).
          #
          # @see ContextDev::Models::BrandLookupResponse::Brand::Industry#subindustry
          module Subindustry
            extend ContextDev::Internal::Type::Enum

            DEFENSE_SYSTEMS_MILITARY_HARDWARE = :"Defense Systems & Military Hardware"
            AEROSPACE_MANUFACTURING = :"Aerospace Manufacturing"
            AVIONICS_NAVIGATION_TECHNOLOGY = :"Avionics & Navigation Technology"
            SUBSEA_NAVAL_DEFENSE_SYSTEMS = :"Subsea & Naval Defense Systems"
            SPACE_SATELLITE_TECHNOLOGY = :"Space & Satellite Technology"
            DEFENSE_IT_SYSTEMS_INTEGRATION = :"Defense IT & Systems Integration"
            SOFTWARE_B2_B = :"Software (B2B)"
            SOFTWARE_B2_C = :"Software (B2C)"
            CLOUD_INFRASTRUCTURE_DEV_OPS = :"Cloud Infrastructure & DevOps"
            CYBERSECURITY = :Cybersecurity
            ARTIFICIAL_INTELLIGENCE_MACHINE_LEARNING = :"Artificial Intelligence & Machine Learning"
            DATA_INFRASTRUCTURE_ANALYTICS = :"Data Infrastructure & Analytics"
            HARDWARE_SEMICONDUCTORS = :"Hardware & Semiconductors"
            FINTECH_INFRASTRUCTURE = :"Fintech Infrastructure"
            E_COMMERCE_MARKETPLACE_PLATFORMS = :"eCommerce & Marketplace Platforms"
            DEVELOPER_TOOLS_APIS = :"Developer Tools & APIs"
            WEB3_BLOCKCHAIN = :"Web3 & Blockchain"
            XR_SPATIAL_COMPUTING = :"XR & Spatial Computing"
            BANKING_LENDING = :"Banking & Lending"
            INVESTMENT_MANAGEMENT_WEALTH_TECH = :"Investment Management & WealthTech"
            INSURANCE_INSUR_TECH = :"Insurance & InsurTech"
            PAYMENTS_MONEY_MOVEMENT = :"Payments & Money Movement"
            ACCOUNTING_TAX_FINANCIAL_PLANNING_TOOLS = :"Accounting, Tax & Financial Planning Tools"
            CAPITAL_MARKETS_TRADING_PLATFORMS = :"Capital Markets & Trading Platforms"
            FINANCIAL_INFRASTRUCTURE_APIS = :"Financial Infrastructure & APIs"
            CREDIT_SCORING_RISK_MANAGEMENT = :"Credit Scoring & Risk Management"
            CRYPTOCURRENCY_DIGITAL_ASSETS = :"Cryptocurrency & Digital Assets"
            BNPL_ALTERNATIVE_FINANCING = :"BNPL & Alternative Financing"
            HEALTHCARE_PROVIDERS_SERVICES = :"Healthcare Providers & Services"
            PHARMACEUTICALS_DRUG_DEVELOPMENT = :"Pharmaceuticals & Drug Development"
            MEDICAL_DEVICES_DIAGNOSTICS = :"Medical Devices & Diagnostics"
            BIOTECHNOLOGY_GENOMICS = :"Biotechnology & Genomics"
            DIGITAL_HEALTH_TELEMEDICINE = :"Digital Health & Telemedicine"
            HEALTH_INSURANCE_BENEFITS_TECH = :"Health Insurance & Benefits Tech"
            CLINICAL_TRIALS_RESEARCH_PLATFORMS = :"Clinical Trials & Research Platforms"
            MENTAL_HEALTH_WELLNESS = :"Mental Health & Wellness"
            HEALTHCARE_IT_EHR_SYSTEMS = :"Healthcare IT & EHR Systems"
            CONSUMER_HEALTH_WELLNESS_PRODUCTS = :"Consumer Health & Wellness Products"
            ONLINE_MARKETPLACES = :"Online Marketplaces"
            DIRECT_TO_CONSUMER_DTC_BRANDS = :"Direct-to-Consumer (DTC) Brands"
            RETAIL_TECH_POINT_OF_SALE_SYSTEMS = :"Retail Tech & Point-of-Sale Systems"
            OMNICHANNEL_IN_STORE_RETAIL = :"Omnichannel & In-Store Retail"
            E_COMMERCE_ENABLEMENT_INFRASTRUCTURE = :"E-commerce Enablement & Infrastructure"
            SUBSCRIPTION_MEMBERSHIP_COMMERCE = :"Subscription & Membership Commerce"
            SOCIAL_COMMERCE_INFLUENCER_PLATFORMS = :"Social Commerce & Influencer Platforms"
            FASHION_APPAREL_RETAIL = :"Fashion & Apparel Retail"
            FOOD_BEVERAGE_GROCERY_E_COMMERCE = :"Food, Beverage & Grocery E-commerce"
            STREAMING_PLATFORMS_VIDEO_MUSIC_AUDIO = :"Streaming Platforms (Video, Music, Audio)"
            GAMING_INTERACTIVE_ENTERTAINMENT = :"Gaming & Interactive Entertainment"
            CREATOR_ECONOMY_INFLUENCER_PLATFORMS = :"Creator Economy & Influencer Platforms"
            FILM_TV_PRODUCTION_STUDIOS = :"Film, TV & Production Studios"
            EVENTS_VENUES_LIVE_ENTERTAINMENT = :"Events, Venues & Live Entertainment"
            VIRTUAL_WORLDS_METAVERSE_EXPERIENCES = :"Virtual Worlds & Metaverse Experiences"
            K_12_EDUCATION_PLATFORMS_TOOLS = :"K-12 Education Platforms & Tools"
            HIGHER_EDUCATION_UNIVERSITY_TECH = :"Higher Education & University Tech"
            ONLINE_LEARNING_MOO_CS = :"Online Learning & MOOCs"
            TEST_PREP_CERTIFICATION = :"Test Prep & Certification"
            CORPORATE_TRAINING_UPSKILLING = :"Corporate Training & Upskilling"
            TUTORING_SUPPLEMENTAL_LEARNING = :"Tutoring & Supplemental Learning"
            EDUCATION_MANAGEMENT_SYSTEMS_LMS_SIS = :"Education Management Systems (LMS/SIS)"
            LANGUAGE_LEARNING = :"Language Learning"
            CREATOR_LED_COHORT_BASED_COURSES = :"Creator-Led & Cohort-Based Courses"
            SPECIAL_EDUCATION_ACCESSIBILITY_TOOLS = :"Special Education & Accessibility Tools"
            GOVERNMENT_TECHNOLOGY_DIGITAL_SERVICES = :"Government Technology & Digital Services"
            CIVIC_ENGAGEMENT_POLICY_PLATFORMS = :"Civic Engagement & Policy Platforms"
            INTERNATIONAL_DEVELOPMENT_HUMANITARIAN_AID = :"International Development & Humanitarian Aid"
            PHILANTHROPY_GRANTMAKING = :"Philanthropy & Grantmaking"
            NONPROFIT_OPERATIONS_FUNDRAISING_TOOLS = :"Nonprofit Operations & Fundraising Tools"
            PUBLIC_HEALTH_SOCIAL_SERVICES = :"Public Health & Social Services"
            EDUCATION_YOUTH_DEVELOPMENT_PROGRAMS = :"Education & Youth Development Programs"
            ENVIRONMENTAL_CLIMATE_ACTION_ORGANIZATIONS = :"Environmental & Climate Action Organizations"
            LEGAL_AID_SOCIAL_JUSTICE_ADVOCACY = :"Legal Aid & Social Justice Advocacy"
            MUNICIPAL_INFRASTRUCTURE_SERVICES = :"Municipal & Infrastructure Services"
            MANUFACTURING_INDUSTRIAL_AUTOMATION = :"Manufacturing & Industrial Automation"
            ENERGY_PRODUCTION_OIL_GAS_NUCLEAR = :"Energy Production (Oil, Gas, Nuclear)"
            RENEWABLE_ENERGY_CLEANTECH = :"Renewable Energy & Cleantech"
            UTILITIES_GRID_INFRASTRUCTURE = :"Utilities & Grid Infrastructure"
            INDUSTRIAL_IO_T_MONITORING_SYSTEMS = :"Industrial IoT & Monitoring Systems"
            CONSTRUCTION_HEAVY_EQUIPMENT = :"Construction & Heavy Equipment"
            MINING_NATURAL_RESOURCES = :"Mining & Natural Resources"
            ENVIRONMENTAL_ENGINEERING_SUSTAINABILITY = :"Environmental Engineering & Sustainability"
            ENERGY_STORAGE_BATTERY_TECHNOLOGY = :"Energy Storage & Battery Technology"
            AUTOMOTIVE_OE_MS_VEHICLE_MANUFACTURING = :"Automotive OEMs & Vehicle Manufacturing"
            ELECTRIC_VEHICLES_E_VS_CHARGING_INFRASTRUCTURE = :"Electric Vehicles (EVs) & Charging Infrastructure"
            MOBILITY_AS_A_SERVICE_MAA_S = :"Mobility-as-a-Service (MaaS)"
            FLEET_MANAGEMENT = :"Fleet Management"
            PUBLIC_TRANSIT_URBAN_MOBILITY = :"Public Transit & Urban Mobility"
            AUTONOMOUS_VEHICLES_ADAS = :"Autonomous Vehicles & ADAS"
            AFTERMARKET_PARTS_SERVICES = :"Aftermarket Parts & Services"
            TELEMATICS_VEHICLE_CONNECTIVITY = :"Telematics & Vehicle Connectivity"
            AVIATION_AEROSPACE_TRANSPORT = :"Aviation & Aerospace Transport"
            MARITIME_SHIPPING = :"Maritime Shipping"
            FITNESS_WELLNESS = :"Fitness & Wellness"
            BEAUTY_PERSONAL_CARE = :"Beauty & Personal Care"
            HOME_LIVING = :"Home & Living"
            DATING_RELATIONSHIPS = :"Dating & Relationships"
            HOBBIES_CRAFTS_DIY = :"Hobbies, Crafts & DIY"
            OUTDOOR_RECREATIONAL_GEAR = :"Outdoor & Recreational Gear"
            EVENTS_EXPERIENCES_TICKETING_PLATFORMS = :"Events, Experiences & Ticketing Platforms"
            DESIGNER_LUXURY_APPAREL = :"Designer & Luxury Apparel"
            ACCESSORIES_JEWELRY_WATCHES = :"Accessories, Jewelry & Watches"
            FOOTWEAR_LEATHER_GOODS = :"Footwear & Leather Goods"
            BEAUTY_FRAGRANCE_SKINCARE = :"Beauty, Fragrance & Skincare"
            FASHION_MARKETPLACES_RETAIL_PLATFORMS = :"Fashion Marketplaces & Retail Platforms"
            SUSTAINABLE_ETHICAL_FASHION = :"Sustainable & Ethical Fashion"
            RESALE_VINTAGE_CIRCULAR_FASHION = :"Resale, Vintage & Circular Fashion"
            FASHION_TECH_VIRTUAL_TRY_ONS = :"Fashion Tech & Virtual Try-Ons"
            STREETWEAR_EMERGING_LUXURY = :"Streetwear & Emerging Luxury"
            COUTURE_MADE_TO_MEASURE = :"Couture & Made-to-Measure"
            NEWS_PUBLISHING_JOURNALISM = :"News Publishing & Journalism"
            ADVERTISING_ADTECH_MEDIA_BUYING = :"Advertising, Adtech & Media Buying"
            DIGITAL_MEDIA_CONTENT_PLATFORMS = :"Digital Media & Content Platforms"
            BROADCASTING_TV_RADIO = :"Broadcasting (TV & Radio)"
            PODCASTING_AUDIO_MEDIA = :"Podcasting & Audio Media"
            NEWS_AGGREGATORS_CURATION_TOOLS = :"News Aggregators & Curation Tools"
            INDEPENDENT_CREATOR_LED_MEDIA = :"Independent & Creator-Led Media"
            NEWSLETTERS_SUBSTACK_STYLE_PLATFORMS = :"Newsletters & Substack-Style Platforms"
            POLITICAL_INVESTIGATIVE_MEDIA = :"Political & Investigative Media"
            TRADE_NICHE_PUBLICATIONS = :"Trade & Niche Publications"
            MEDIA_MONITORING_ANALYTICS = :"Media Monitoring & Analytics"
            PROFESSIONAL_TEAMS_LEAGUES = :"Professional Teams & Leagues"
            SPORTS_MEDIA_BROADCASTING = :"Sports Media & Broadcasting"
            SPORTS_BETTING_FANTASY_SPORTS = :"Sports Betting & Fantasy Sports"
            FITNESS_ATHLETIC_TRAINING_PLATFORMS = :"Fitness & Athletic Training Platforms"
            SPORTSWEAR_EQUIPMENT = :"Sportswear & Equipment"
            ESPORTS_COMPETITIVE_GAMING = :"Esports & Competitive Gaming"
            SPORTS_VENUES_EVENT_MANAGEMENT = :"Sports Venues & Event Management"
            ATHLETE_MANAGEMENT_TALENT_AGENCIES = :"Athlete Management & Talent Agencies"
            SPORTS_TECH_PERFORMANCE_ANALYTICS = :"Sports Tech & Performance Analytics"
            YOUTH_AMATEUR_COLLEGIATE_SPORTS = :"Youth, Amateur & Collegiate Sports"
            REAL_ESTATE_MARKETPLACES = :"Real Estate Marketplaces"
            PROPERTY_MANAGEMENT_SOFTWARE = :"Property Management Software"
            RENTAL_PLATFORMS = :"Rental Platforms"
            MORTGAGE_LENDING_TECH = :"Mortgage & Lending Tech"
            REAL_ESTATE_INVESTMENT_PLATFORMS = :"Real Estate Investment Platforms"
            LAW_FIRMS_LEGAL_SERVICES = :"Law Firms & Legal Services"
            LEGAL_TECH_AUTOMATION = :"Legal Tech & Automation"
            REGULATORY_COMPLIANCE = :"Regulatory Compliance"
            E_DISCOVERY_LITIGATION_TOOLS = :"E-Discovery & Litigation Tools"
            CONTRACT_MANAGEMENT = :"Contract Management"
            GOVERNANCE_RISK_COMPLIANCE_GRC = :"Governance, Risk & Compliance (GRC)"
            IP_TRADEMARK_MANAGEMENT = :"IP & Trademark Management"
            LEGAL_RESEARCH_INTELLIGENCE = :"Legal Research & Intelligence"
            COMPLIANCE_TRAINING_CERTIFICATION = :"Compliance Training & Certification"
            WHISTLEBLOWER_ETHICS_REPORTING = :"Whistleblower & Ethics Reporting"
            MOBILE_WIRELESS_NETWORKS_3_G_4_G_5_G = :"Mobile & Wireless Networks (3G/4G/5G)"
            BROADBAND_FIBER_INTERNET = :"Broadband & Fiber Internet"
            SATELLITE_SPACE_BASED_COMMUNICATIONS = :"Satellite & Space-Based Communications"
            NETWORK_EQUIPMENT_INFRASTRUCTURE = :"Network Equipment & Infrastructure"
            TELECOM_BILLING_OSS_BSS_SYSTEMS = :"Telecom Billing & OSS/BSS Systems"
            VO_IP_UNIFIED_COMMUNICATIONS = :"VoIP & Unified Communications"
            INTERNET_SERVICE_PROVIDERS_IS_PS = :"Internet Service Providers (ISPs)"
            EDGE_COMPUTING_NETWORK_VIRTUALIZATION = :"Edge Computing & Network Virtualization"
            IO_T_CONNECTIVITY_PLATFORMS = :"IoT Connectivity Platforms"
            PRECISION_AGRICULTURE_AG_TECH = :"Precision Agriculture & AgTech"
            CROP_LIVESTOCK_PRODUCTION = :"Crop & Livestock Production"
            FOOD_BEVERAGE_MANUFACTURING_PROCESSING = :"Food & Beverage Manufacturing & Processing"
            FOOD_DISTRIBUTION = :"Food Distribution"
            RESTAURANTS_FOOD_SERVICE = :"Restaurants & Food Service"
            AGRICULTURAL_INPUTS_EQUIPMENT = :"Agricultural Inputs & Equipment"
            SUSTAINABLE_REGENERATIVE_AGRICULTURE = :"Sustainable & Regenerative Agriculture"
            SEAFOOD_AQUACULTURE = :"Seafood & Aquaculture"
            MANAGEMENT_CONSULTING = :"Management Consulting"
            MARKETING_ADVERTISING_AGENCIES = :"Marketing & Advertising Agencies"
            DESIGN_BRANDING_CREATIVE_STUDIOS = :"Design, Branding & Creative Studios"
            IT_SERVICES_MANAGED_SERVICES = :"IT Services & Managed Services"
            STAFFING_RECRUITING_TALENT = :"Staffing, Recruiting & Talent"
            ACCOUNTING_TAX_FIRMS = :"Accounting & Tax Firms"
            PUBLIC_RELATIONS_COMMUNICATIONS = :"Public Relations & Communications"
            BUSINESS_PROCESS_OUTSOURCING_BPO = :"Business Process Outsourcing (BPO)"
            PROFESSIONAL_TRAINING_COACHING = :"Professional Training & Coaching"
            SPECIALTY_CHEMICALS = :"Specialty Chemicals"
            COMMODITY_PETROCHEMICALS = :"Commodity & Petrochemicals"
            POLYMERS_PLASTICS_RUBBER = :"Polymers, Plastics & Rubber"
            COATINGS_ADHESIVES_SEALANTS = :"Coatings, Adhesives & Sealants"
            INDUSTRIAL_GASES = :"Industrial Gases"
            ADVANCED_MATERIALS_COMPOSITES = :"Advanced Materials & Composites"
            BATTERY_MATERIALS_ENERGY_STORAGE = :"Battery Materials & Energy Storage"
            ELECTRONIC_MATERIALS_SEMICONDUCTOR_CHEMICALS = :"Electronic Materials & Semiconductor Chemicals"
            AGROCHEMICALS_FERTILIZERS = :"Agrochemicals & Fertilizers"
            FREIGHT_TRANSPORTATION_TECH = :"Freight & Transportation Tech"
            LAST_MILE_DELIVERY = :"Last-Mile Delivery"
            WAREHOUSE_AUTOMATION = :"Warehouse Automation"
            SUPPLY_CHAIN_VISIBILITY_PLATFORMS = :"Supply Chain Visibility Platforms"
            LOGISTICS_MARKETPLACES = :"Logistics Marketplaces"
            SHIPPING_FREIGHT_FORWARDING = :"Shipping & Freight Forwarding"
            COLD_CHAIN_LOGISTICS = :"Cold Chain Logistics"
            REVERSE_LOGISTICS_RETURNS = :"Reverse Logistics & Returns"
            CROSS_BORDER_TRADE_TECH = :"Cross-Border Trade Tech"
            TRANSPORTATION_MANAGEMENT_SYSTEMS_TMS = :"Transportation Management Systems (TMS)"
            HOTELS_ACCOMMODATION = :"Hotels & Accommodation"
            VACATION_RENTALS_SHORT_TERM_STAYS = :"Vacation Rentals & Short-Term Stays"
            RESTAURANT_TECH_MANAGEMENT = :"Restaurant Tech & Management"
            TRAVEL_BOOKING_PLATFORMS = :"Travel Booking Platforms"
            TOURISM_EXPERIENCES_ACTIVITIES = :"Tourism Experiences & Activities"
            CRUISE_LINES_MARINE_TOURISM = :"Cruise Lines & Marine Tourism"
            HOSPITALITY_MANAGEMENT_SYSTEMS = :"Hospitality Management Systems"
            EVENT_VENUE_MANAGEMENT = :"Event & Venue Management"
            CORPORATE_TRAVEL_MANAGEMENT = :"Corporate Travel Management"
            TRAVEL_INSURANCE_PROTECTION = :"Travel Insurance & Protection"
            CONSTRUCTION_MANAGEMENT_SOFTWARE = :"Construction Management Software"
            BIM_CAD_DESIGN_TOOLS = :"BIM/CAD & Design Tools"
            CONSTRUCTION_MARKETPLACES = :"Construction Marketplaces"
            EQUIPMENT_RENTAL_MANAGEMENT = :"Equipment Rental & Management"
            BUILDING_MATERIALS_PROCUREMENT = :"Building Materials & Procurement"
            CONSTRUCTION_WORKFORCE_MANAGEMENT = :"Construction Workforce Management"
            PROJECT_ESTIMATION_BIDDING = :"Project Estimation & Bidding"
            MODULAR_PREFAB_CONSTRUCTION = :"Modular & Prefab Construction"
            CONSTRUCTION_SAFETY_COMPLIANCE = :"Construction Safety & Compliance"
            SMART_BUILDING_TECHNOLOGY = :"Smart Building Technology"
            FOOD_BEVERAGE_CPG = :"Food & Beverage CPG"
            HOME_PERSONAL_CARE_CPG = :"Home & Personal Care CPG"
            CPG_ANALYTICS_INSIGHTS = :"CPG Analytics & Insights"
            DIRECT_TO_CONSUMER_CPG_BRANDS = :"Direct-to-Consumer CPG Brands"
            CPG_SUPPLY_CHAIN_DISTRIBUTION = :"CPG Supply Chain & Distribution"
            PRIVATE_LABEL_MANUFACTURING = :"Private Label Manufacturing"
            CPG_RETAIL_INTELLIGENCE = :"CPG Retail Intelligence"
            SUSTAINABLE_CPG_PACKAGING = :"Sustainable CPG & Packaging"
            BEAUTY_COSMETICS_CPG = :"Beauty & Cosmetics CPG"
            HEALTH_WELLNESS_CPG = :"Health & Wellness CPG"

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # @see ContextDev::Models::BrandLookupResponse::Brand#links
        class Links < ContextDev::Internal::Type::BaseModel
          # @!attribute blog
          #   URL of the blog or newsroom.
          #
          #   @return [String, nil]
          required :blog, String, nil?: true

          # @!attribute careers
          #   URL of the careers page.
          #
          #   @return [String, nil]
          required :careers, String, nil?: true

          # @!attribute contact
          #   URL of the contact page.
          #
          #   @return [String, nil]
          required :contact, String, nil?: true

          # @!attribute pricing
          #   URL of the pricing page.
          #
          #   @return [String, nil]
          required :pricing, String, nil?: true

          # @!attribute privacy
          #   URL of the privacy policy.
          #
          #   @return [String, nil]
          required :privacy, String, nil?: true

          # @!attribute terms
          #   URL of the terms of service.
          #
          #   @return [String, nil]
          required :terms, String, nil?: true

          # @!method initialize(blog:, careers:, contact:, pricing:, privacy:, terms:)
          #   Key pages on the brand's website.
          #
          #   @param blog [String, nil] URL of the blog or newsroom.
          #
          #   @param careers [String, nil] URL of the careers page.
          #
          #   @param contact [String, nil] URL of the contact page.
          #
          #   @param pricing [String, nil] URL of the pricing page.
          #
          #   @param privacy [String, nil] URL of the privacy policy.
          #
          #   @param terms [String, nil] URL of the terms of service.
        end

        # @see ContextDev::Models::BrandLookupResponse::Brand#logo
        class Logo < ContextDev::Internal::Type::BaseModel
          # @!attribute dark
          #   Image to place on a dark background.
          #
          #   @return [ContextDev::Models::BrandLookupResponse::Brand::Logo::Dark, nil]
          required :dark, -> { ContextDev::Models::BrandLookupResponse::Brand::Logo::Dark }, nil?: true

          # @!attribute light
          #   Image to place on a light background.
          #
          #   @return [ContextDev::Models::BrandLookupResponse::Brand::Logo::Light, nil]
          required :light, -> { ContextDev::Models::BrandLookupResponse::Brand::Logo::Light }, nil?: true

          # @!method initialize(dark:, light:)
          #   Best wide logo for each background.
          #
          #   @param dark [ContextDev::Models::BrandLookupResponse::Brand::Logo::Dark, nil] Image to place on a dark background.
          #
          #   @param light [ContextDev::Models::BrandLookupResponse::Brand::Logo::Light, nil] Image to place on a light background.

          # @see ContextDev::Models::BrandLookupResponse::Brand::Logo#dark
          class Dark < ContextDev::Internal::Type::BaseModel
            # @!attribute height
            #   Height, in pixels.
            #
            #   @return [Integer]
            required :height, Integer

            # @!attribute url
            #   URL of the hosted image.
            #
            #   @return [String]
            required :url, String

            # @!attribute width
            #   Width, in pixels.
            #
            #   @return [Integer]
            required :width, Integer

            # @!method initialize(height:, url:, width:)
            #   Image to place on a dark background.
            #
            #   @param height [Integer] Height, in pixels.
            #
            #   @param url [String] URL of the hosted image.
            #
            #   @param width [Integer] Width, in pixels.
          end

          # @see ContextDev::Models::BrandLookupResponse::Brand::Logo#light
          class Light < ContextDev::Internal::Type::BaseModel
            # @!attribute height
            #   Height, in pixels.
            #
            #   @return [Integer]
            required :height, Integer

            # @!attribute url
            #   URL of the hosted image.
            #
            #   @return [String]
            required :url, String

            # @!attribute width
            #   Width, in pixels.
            #
            #   @return [Integer]
            required :width, Integer

            # @!method initialize(height:, url:, width:)
            #   Image to place on a light background.
            #
            #   @param height [Integer] Height, in pixels.
            #
            #   @param url [String] URL of the hosted image.
            #
            #   @param width [Integer] Width, in pixels.
          end
        end

        # @see ContextDev::Models::BrandLookupResponse::Brand#socials
        class Socials < ContextDev::Internal::Type::BaseModel
          # @!attribute appstore
          #
          #   @return [String, nil]
          optional :appstore, String

          # @!attribute behance
          #
          #   @return [String, nil]
          optional :behance, String

          # @!attribute crunchbase
          #
          #   @return [String, nil]
          optional :crunchbase, String

          # @!attribute discord
          #
          #   @return [String, nil]
          optional :discord, String

          # @!attribute dribbble
          #
          #   @return [String, nil]
          optional :dribbble, String

          # @!attribute facebook
          #
          #   @return [String, nil]
          optional :facebook, String

          # @!attribute flickr
          #
          #   @return [String, nil]
          optional :flickr, String

          # @!attribute giphy
          #
          #   @return [String, nil]
          optional :giphy, String

          # @!attribute github
          #
          #   @return [String, nil]
          optional :github, String

          # @!attribute imdb
          #
          #   @return [String, nil]
          optional :imdb, String

          # @!attribute instagram
          #
          #   @return [String, nil]
          optional :instagram, String

          # @!attribute line
          #
          #   @return [String, nil]
          optional :line, String

          # @!attribute linkedin
          #
          #   @return [String, nil]
          optional :linkedin, String

          # @!attribute medium
          #
          #   @return [String, nil]
          optional :medium, String

          # @!attribute pinterest
          #
          #   @return [String, nil]
          optional :pinterest, String

          # @!attribute playstore
          #
          #   @return [String, nil]
          optional :playstore, String

          # @!attribute producthunt
          #
          #   @return [String, nil]
          optional :producthunt, String

          # @!attribute reddit
          #
          #   @return [String, nil]
          optional :reddit, String

          # @!attribute snapchat
          #
          #   @return [String, nil]
          optional :snapchat, String

          # @!attribute soundcloud
          #
          #   @return [String, nil]
          optional :soundcloud, String

          # @!attribute spotify
          #
          #   @return [String, nil]
          optional :spotify, String

          # @!attribute telegram
          #
          #   @return [String, nil]
          optional :telegram, String

          # @!attribute tiktok
          #
          #   @return [String, nil]
          optional :tiktok, String

          # @!attribute tripadvisor
          #
          #   @return [String, nil]
          optional :tripadvisor, String

          # @!attribute tumblr
          #
          #   @return [String, nil]
          optional :tumblr, String

          # @!attribute twitch
          #
          #   @return [String, nil]
          optional :twitch, String

          # @!attribute vimeo
          #
          #   @return [String, nil]
          optional :vimeo, String

          # @!attribute whatsapp
          #
          #   @return [String, nil]
          optional :whatsapp, String

          # @!attribute x
          #
          #   @return [String, nil]
          optional :x, String

          # @!attribute yelp
          #
          #   @return [String, nil]
          optional :yelp, String

          # @!attribute youtube
          #
          #   @return [String, nil]
          optional :youtube, String

          # @!method initialize(appstore: nil, behance: nil, crunchbase: nil, discord: nil, dribbble: nil, facebook: nil, flickr: nil, giphy: nil, github: nil, imdb: nil, instagram: nil, line: nil, linkedin: nil, medium: nil, pinterest: nil, playstore: nil, producthunt: nil, reddit: nil, snapchat: nil, soundcloud: nil, spotify: nil, telegram: nil, tiktok: nil, tripadvisor: nil, tumblr: nil, twitch: nil, vimeo: nil, whatsapp: nil, x: nil, yelp: nil, youtube: nil)
          #   Social profile URLs by platform. Only platforms the brand is on are present.
          #
          #   @param appstore [String]
          #   @param behance [String]
          #   @param crunchbase [String]
          #   @param discord [String]
          #   @param dribbble [String]
          #   @param facebook [String]
          #   @param flickr [String]
          #   @param giphy [String]
          #   @param github [String]
          #   @param imdb [String]
          #   @param instagram [String]
          #   @param line [String]
          #   @param linkedin [String]
          #   @param medium [String]
          #   @param pinterest [String]
          #   @param playstore [String]
          #   @param producthunt [String]
          #   @param reddit [String]
          #   @param snapchat [String]
          #   @param soundcloud [String]
          #   @param spotify [String]
          #   @param telegram [String]
          #   @param tiktok [String]
          #   @param tripadvisor [String]
          #   @param tumblr [String]
          #   @param twitch [String]
          #   @param vimeo [String]
          #   @param whatsapp [String]
          #   @param x [String]
          #   @param yelp [String]
          #   @param youtube [String]
        end

        # @see ContextDev::Models::BrandLookupResponse::Brand#stock
        class Stock < ContextDev::Internal::Type::BaseModel
          # @!attribute exchange
          #   Exchange the stock trades on.
          #
          #   @return [String]
          required :exchange, String

          # @!attribute ticker
          #   Stock ticker symbol.
          #
          #   @return [String]
          required :ticker, String

          # @!method initialize(exchange:, ticker:)
          #   Stock listing. `null` when the company is not publicly traded.
          #
          #   @param exchange [String] Exchange the stock trades on.
          #
          #   @param ticker [String] Stock ticker symbol.
        end

        # @see ContextDev::Models::BrandLookupResponse::Brand#styleguide
        class Styleguide < ContextDev::Internal::Type::BaseModel
          # @!attribute components
          #   Component styles.
          #
          #   @return [ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Components]
          required :components, -> { ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Components }

          # @!attribute mode
          #   Whether the website is mainly light or dark.
          #
          #   @return [Symbol, ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Mode]
          required :mode, enum: -> { ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Mode }

          # @!attribute shadows
          #   Box shadow scale, plus the inset shadow.
          #
          #   @return [ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Shadows]
          required :shadows, -> { ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Shadows }

          # @!attribute spacing
          #   Spacing scale.
          #
          #   @return [ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Spacing, nil]
          required :spacing, -> { ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Spacing }, nil?: true

          # @!attribute typography
          #   Heading and paragraph styles.
          #
          #   @return [ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Typography]
          required :typography, -> { ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Typography }

          # @!method initialize(components:, mode:, shadows:, spacing:, typography:)
          #   Styles measured on the live website. `null` when the website couldn't be read,
          #   or for any style it doesn't use.
          #
          #   @param components [ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Components] Component styles.
          #
          #   @param mode [Symbol, ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Mode] Whether the website is mainly light or dark.
          #
          #   @param shadows [ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Shadows] Box shadow scale, plus the inset shadow.
          #
          #   @param spacing [ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Spacing, nil] Spacing scale.
          #
          #   @param typography [ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Typography] Heading and paragraph styles.

          # @see ContextDev::Models::BrandLookupResponse::Brand::Styleguide#components
          class Components < ContextDev::Internal::Type::BaseModel
            # @!attribute button
            #   Button and text link styles.
            #
            #   @return [ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Components::Button]
            required :button, -> { ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Components::Button }

            # @!attribute card
            #   Card style.
            #
            #   @return [ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Components::Card, nil]
            required :card,
                     -> { ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Components::Card },
                     nil?: true

            # @!method initialize(button:, card:)
            #   Component styles.
            #
            #   @param button [ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Components::Button] Button and text link styles.
            #
            #   @param card [ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Components::Card, nil] Card style.

            # @see ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Components#button
            class Button < ContextDev::Internal::Type::BaseModel
              # @!attribute link
              #
              #   @return [ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Components::Button::Link, nil]
              required :link,
                       -> { ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Components::Button::Link },
                       nil?: true

              # @!attribute primary
              #
              #   @return [ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Components::Button::Primary, nil]
              required :primary,
                       -> { ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Components::Button::Primary },
                       nil?: true

              # @!attribute secondary
              #
              #   @return [ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Components::Button::Secondary, nil]
              required :secondary,
                       -> { ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Components::Button::Secondary },
                       nil?: true

              # @!method initialize(link:, primary:, secondary:)
              #   Button and text link styles.
              #
              #   @param link [ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Components::Button::Link, nil]
              #   @param primary [ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Components::Button::Primary, nil]
              #   @param secondary [ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Components::Button::Secondary, nil]

              # @see ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Components::Button#link
              class Link < ContextDev::Internal::Type::BaseModel
                # @!attribute background_color
                #
                #   @return [String]
                required :background_color, String

                # @!attribute border_color
                #
                #   @return [String]
                required :border_color, String

                # @!attribute border_radius
                #
                #   @return [String]
                required :border_radius, String

                # @!attribute border_style
                #
                #   @return [String]
                required :border_style, String

                # @!attribute border_width
                #
                #   @return [String]
                required :border_width, String

                # @!attribute box_shadow
                #
                #   @return [String]
                required :box_shadow, String

                # @!attribute color
                #   Text color.
                #
                #   @return [String]
                required :color, String

                # @!attribute css
                #   Ready-to-use CSS declarations for this style.
                #
                #   @return [String]
                required :css, String

                # @!attribute font_fallbacks
                #   Full font stack, in order.
                #
                #   @return [Array<String>]
                required :font_fallbacks, ContextDev::Internal::Type::ArrayOf[String]

                # @!attribute font_family
                #   First font in the stack.
                #
                #   @return [String]
                required :font_family, String

                # @!attribute font_size
                #
                #   @return [String]
                required :font_size, String

                # @!attribute font_weight
                #
                #   @return [Float]
                required :font_weight, Float

                # @!attribute min_height
                #
                #   @return [String]
                required :min_height, String

                # @!attribute min_width
                #
                #   @return [String]
                required :min_width, String

                # @!attribute padding
                #
                #   @return [String]
                required :padding, String

                # @!attribute text_decoration
                #
                #   @return [String]
                required :text_decoration, String

                # @!attribute text_decoration_color
                #   Underline color, when it differs from the text color.
                #
                #   @return [String, nil]
                required :text_decoration_color, String, nil?: true

                # @!method initialize(background_color:, border_color:, border_radius:, border_style:, border_width:, box_shadow:, color:, css:, font_fallbacks:, font_family:, font_size:, font_weight:, min_height:, min_width:, padding:, text_decoration:, text_decoration_color:)
                #   @param background_color [String]
                #
                #   @param border_color [String]
                #
                #   @param border_radius [String]
                #
                #   @param border_style [String]
                #
                #   @param border_width [String]
                #
                #   @param box_shadow [String]
                #
                #   @param color [String] Text color.
                #
                #   @param css [String] Ready-to-use CSS declarations for this style.
                #
                #   @param font_fallbacks [Array<String>] Full font stack, in order.
                #
                #   @param font_family [String] First font in the stack.
                #
                #   @param font_size [String]
                #
                #   @param font_weight [Float]
                #
                #   @param min_height [String]
                #
                #   @param min_width [String]
                #
                #   @param padding [String]
                #
                #   @param text_decoration [String]
                #
                #   @param text_decoration_color [String, nil] Underline color, when it differs from the text color.
              end

              # @see ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Components::Button#primary
              class Primary < ContextDev::Internal::Type::BaseModel
                # @!attribute background_color
                #
                #   @return [String]
                required :background_color, String

                # @!attribute border_color
                #
                #   @return [String]
                required :border_color, String

                # @!attribute border_radius
                #
                #   @return [String]
                required :border_radius, String

                # @!attribute border_style
                #
                #   @return [String]
                required :border_style, String

                # @!attribute border_width
                #
                #   @return [String]
                required :border_width, String

                # @!attribute box_shadow
                #
                #   @return [String]
                required :box_shadow, String

                # @!attribute color
                #   Text color.
                #
                #   @return [String]
                required :color, String

                # @!attribute css
                #   Ready-to-use CSS declarations for this style.
                #
                #   @return [String]
                required :css, String

                # @!attribute font_fallbacks
                #   Full font stack, in order.
                #
                #   @return [Array<String>]
                required :font_fallbacks, ContextDev::Internal::Type::ArrayOf[String]

                # @!attribute font_family
                #   First font in the stack.
                #
                #   @return [String]
                required :font_family, String

                # @!attribute font_size
                #
                #   @return [String]
                required :font_size, String

                # @!attribute font_weight
                #
                #   @return [Float]
                required :font_weight, Float

                # @!attribute min_height
                #
                #   @return [String]
                required :min_height, String

                # @!attribute min_width
                #
                #   @return [String]
                required :min_width, String

                # @!attribute padding
                #
                #   @return [String]
                required :padding, String

                # @!attribute text_decoration
                #
                #   @return [String]
                required :text_decoration, String

                # @!attribute text_decoration_color
                #   Underline color, when it differs from the text color.
                #
                #   @return [String, nil]
                required :text_decoration_color, String, nil?: true

                # @!method initialize(background_color:, border_color:, border_radius:, border_style:, border_width:, box_shadow:, color:, css:, font_fallbacks:, font_family:, font_size:, font_weight:, min_height:, min_width:, padding:, text_decoration:, text_decoration_color:)
                #   @param background_color [String]
                #
                #   @param border_color [String]
                #
                #   @param border_radius [String]
                #
                #   @param border_style [String]
                #
                #   @param border_width [String]
                #
                #   @param box_shadow [String]
                #
                #   @param color [String] Text color.
                #
                #   @param css [String] Ready-to-use CSS declarations for this style.
                #
                #   @param font_fallbacks [Array<String>] Full font stack, in order.
                #
                #   @param font_family [String] First font in the stack.
                #
                #   @param font_size [String]
                #
                #   @param font_weight [Float]
                #
                #   @param min_height [String]
                #
                #   @param min_width [String]
                #
                #   @param padding [String]
                #
                #   @param text_decoration [String]
                #
                #   @param text_decoration_color [String, nil] Underline color, when it differs from the text color.
              end

              # @see ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Components::Button#secondary
              class Secondary < ContextDev::Internal::Type::BaseModel
                # @!attribute background_color
                #
                #   @return [String]
                required :background_color, String

                # @!attribute border_color
                #
                #   @return [String]
                required :border_color, String

                # @!attribute border_radius
                #
                #   @return [String]
                required :border_radius, String

                # @!attribute border_style
                #
                #   @return [String]
                required :border_style, String

                # @!attribute border_width
                #
                #   @return [String]
                required :border_width, String

                # @!attribute box_shadow
                #
                #   @return [String]
                required :box_shadow, String

                # @!attribute color
                #   Text color.
                #
                #   @return [String]
                required :color, String

                # @!attribute css
                #   Ready-to-use CSS declarations for this style.
                #
                #   @return [String]
                required :css, String

                # @!attribute font_fallbacks
                #   Full font stack, in order.
                #
                #   @return [Array<String>]
                required :font_fallbacks, ContextDev::Internal::Type::ArrayOf[String]

                # @!attribute font_family
                #   First font in the stack.
                #
                #   @return [String]
                required :font_family, String

                # @!attribute font_size
                #
                #   @return [String]
                required :font_size, String

                # @!attribute font_weight
                #
                #   @return [Float]
                required :font_weight, Float

                # @!attribute min_height
                #
                #   @return [String]
                required :min_height, String

                # @!attribute min_width
                #
                #   @return [String]
                required :min_width, String

                # @!attribute padding
                #
                #   @return [String]
                required :padding, String

                # @!attribute text_decoration
                #
                #   @return [String]
                required :text_decoration, String

                # @!attribute text_decoration_color
                #   Underline color, when it differs from the text color.
                #
                #   @return [String, nil]
                required :text_decoration_color, String, nil?: true

                # @!method initialize(background_color:, border_color:, border_radius:, border_style:, border_width:, box_shadow:, color:, css:, font_fallbacks:, font_family:, font_size:, font_weight:, min_height:, min_width:, padding:, text_decoration:, text_decoration_color:)
                #   @param background_color [String]
                #
                #   @param border_color [String]
                #
                #   @param border_radius [String]
                #
                #   @param border_style [String]
                #
                #   @param border_width [String]
                #
                #   @param box_shadow [String]
                #
                #   @param color [String] Text color.
                #
                #   @param css [String] Ready-to-use CSS declarations for this style.
                #
                #   @param font_fallbacks [Array<String>] Full font stack, in order.
                #
                #   @param font_family [String] First font in the stack.
                #
                #   @param font_size [String]
                #
                #   @param font_weight [Float]
                #
                #   @param min_height [String]
                #
                #   @param min_width [String]
                #
                #   @param padding [String]
                #
                #   @param text_decoration [String]
                #
                #   @param text_decoration_color [String, nil] Underline color, when it differs from the text color.
              end
            end

            # @see ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Components#card
            class Card < ContextDev::Internal::Type::BaseModel
              # @!attribute background_color
              #
              #   @return [String]
              required :background_color, String

              # @!attribute border_color
              #
              #   @return [String]
              required :border_color, String

              # @!attribute border_radius
              #
              #   @return [String]
              required :border_radius, String

              # @!attribute border_style
              #
              #   @return [String]
              required :border_style, String

              # @!attribute border_width
              #
              #   @return [String]
              required :border_width, String

              # @!attribute box_shadow
              #
              #   @return [String]
              required :box_shadow, String

              # @!attribute color
              #   Text color.
              #
              #   @return [String]
              required :color, String

              # @!attribute css
              #   Ready-to-use CSS declarations for this style.
              #
              #   @return [String]
              required :css, String

              # @!attribute padding
              #
              #   @return [String]
              required :padding, String

              # @!method initialize(background_color:, border_color:, border_radius:, border_style:, border_width:, box_shadow:, color:, css:, padding:)
              #   Card style.
              #
              #   @param background_color [String]
              #
              #   @param border_color [String]
              #
              #   @param border_radius [String]
              #
              #   @param border_style [String]
              #
              #   @param border_width [String]
              #
              #   @param box_shadow [String]
              #
              #   @param color [String] Text color.
              #
              #   @param css [String] Ready-to-use CSS declarations for this style.
              #
              #   @param padding [String]
            end
          end

          # Whether the website is mainly light or dark.
          #
          # @see ContextDev::Models::BrandLookupResponse::Brand::Styleguide#mode
          module Mode
            extend ContextDev::Internal::Type::Enum

            LIGHT = :light
            DARK = :dark

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see ContextDev::Models::BrandLookupResponse::Brand::Styleguide#shadows
          class Shadows < ContextDev::Internal::Type::BaseModel
            # @!attribute inner
            #
            #   @return [String, nil]
            required :inner, String, nil?: true

            # @!attribute lg
            #
            #   @return [String, nil]
            required :lg, String, nil?: true

            # @!attribute md
            #
            #   @return [String, nil]
            required :md, String, nil?: true

            # @!attribute sm
            #
            #   @return [String, nil]
            required :sm, String, nil?: true

            # @!attribute xl
            #
            #   @return [String, nil]
            required :xl, String, nil?: true

            # @!method initialize(inner:, lg:, md:, sm:, xl:)
            #   Box shadow scale, plus the inset shadow.
            #
            #   @param inner [String, nil]
            #   @param lg [String, nil]
            #   @param md [String, nil]
            #   @param sm [String, nil]
            #   @param xl [String, nil]
          end

          # @see ContextDev::Models::BrandLookupResponse::Brand::Styleguide#spacing
          class Spacing < ContextDev::Internal::Type::BaseModel
            # @!attribute lg
            #
            #   @return [String]
            required :lg, String

            # @!attribute md
            #
            #   @return [String]
            required :md, String

            # @!attribute sm
            #
            #   @return [String]
            required :sm, String

            # @!attribute xl
            #
            #   @return [String]
            required :xl, String

            # @!attribute xs
            #
            #   @return [String]
            required :xs, String

            # @!method initialize(lg:, md:, sm:, xl:, xs:)
            #   Spacing scale.
            #
            #   @param lg [String]
            #   @param md [String]
            #   @param sm [String]
            #   @param xl [String]
            #   @param xs [String]
          end

          # @see ContextDev::Models::BrandLookupResponse::Brand::Styleguide#typography
          class Typography < ContextDev::Internal::Type::BaseModel
            # @!attribute h1
            #
            #   @return [ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Typography::H1, nil]
            required :h1,
                     -> { ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Typography::H1 },
                     nil?: true

            # @!attribute h2
            #
            #   @return [ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Typography::H2, nil]
            required :h2,
                     -> { ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Typography::H2 },
                     nil?: true

            # @!attribute h3
            #
            #   @return [ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Typography::H3, nil]
            required :h3,
                     -> { ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Typography::H3 },
                     nil?: true

            # @!attribute h4
            #
            #   @return [ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Typography::H4, nil]
            required :h4,
                     -> { ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Typography::H4 },
                     nil?: true

            # @!attribute p_
            #
            #   @return [ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Typography::P, nil]
            required :p_,
                     -> { ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Typography::P },
                     api_name: :p,
                     nil?: true

            # @!method initialize(h1:, h2:, h3:, h4:, p_:)
            #   Heading and paragraph styles.
            #
            #   @param h1 [ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Typography::H1, nil]
            #   @param h2 [ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Typography::H2, nil]
            #   @param h3 [ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Typography::H3, nil]
            #   @param h4 [ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Typography::H4, nil]
            #   @param p_ [ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Typography::P, nil]

            # @see ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Typography#h1
            class H1 < ContextDev::Internal::Type::BaseModel
              # @!attribute font_fallbacks
              #   Full font stack, in order.
              #
              #   @return [Array<String>]
              required :font_fallbacks, ContextDev::Internal::Type::ArrayOf[String]

              # @!attribute font_family
              #   First font in the stack.
              #
              #   @return [String]
              required :font_family, String

              # @!attribute font_size
              #
              #   @return [String]
              required :font_size, String

              # @!attribute font_weight
              #
              #   @return [Float]
              required :font_weight, Float

              # @!attribute letter_spacing
              #
              #   @return [String]
              required :letter_spacing, String

              # @!attribute line_height
              #
              #   @return [String]
              required :line_height, String

              # @!method initialize(font_fallbacks:, font_family:, font_size:, font_weight:, letter_spacing:, line_height:)
              #   @param font_fallbacks [Array<String>] Full font stack, in order.
              #
              #   @param font_family [String] First font in the stack.
              #
              #   @param font_size [String]
              #
              #   @param font_weight [Float]
              #
              #   @param letter_spacing [String]
              #
              #   @param line_height [String]
            end

            # @see ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Typography#h2
            class H2 < ContextDev::Internal::Type::BaseModel
              # @!attribute font_fallbacks
              #   Full font stack, in order.
              #
              #   @return [Array<String>]
              required :font_fallbacks, ContextDev::Internal::Type::ArrayOf[String]

              # @!attribute font_family
              #   First font in the stack.
              #
              #   @return [String]
              required :font_family, String

              # @!attribute font_size
              #
              #   @return [String]
              required :font_size, String

              # @!attribute font_weight
              #
              #   @return [Float]
              required :font_weight, Float

              # @!attribute letter_spacing
              #
              #   @return [String]
              required :letter_spacing, String

              # @!attribute line_height
              #
              #   @return [String]
              required :line_height, String

              # @!method initialize(font_fallbacks:, font_family:, font_size:, font_weight:, letter_spacing:, line_height:)
              #   @param font_fallbacks [Array<String>] Full font stack, in order.
              #
              #   @param font_family [String] First font in the stack.
              #
              #   @param font_size [String]
              #
              #   @param font_weight [Float]
              #
              #   @param letter_spacing [String]
              #
              #   @param line_height [String]
            end

            # @see ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Typography#h3
            class H3 < ContextDev::Internal::Type::BaseModel
              # @!attribute font_fallbacks
              #   Full font stack, in order.
              #
              #   @return [Array<String>]
              required :font_fallbacks, ContextDev::Internal::Type::ArrayOf[String]

              # @!attribute font_family
              #   First font in the stack.
              #
              #   @return [String]
              required :font_family, String

              # @!attribute font_size
              #
              #   @return [String]
              required :font_size, String

              # @!attribute font_weight
              #
              #   @return [Float]
              required :font_weight, Float

              # @!attribute letter_spacing
              #
              #   @return [String]
              required :letter_spacing, String

              # @!attribute line_height
              #
              #   @return [String]
              required :line_height, String

              # @!method initialize(font_fallbacks:, font_family:, font_size:, font_weight:, letter_spacing:, line_height:)
              #   @param font_fallbacks [Array<String>] Full font stack, in order.
              #
              #   @param font_family [String] First font in the stack.
              #
              #   @param font_size [String]
              #
              #   @param font_weight [Float]
              #
              #   @param letter_spacing [String]
              #
              #   @param line_height [String]
            end

            # @see ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Typography#h4
            class H4 < ContextDev::Internal::Type::BaseModel
              # @!attribute font_fallbacks
              #   Full font stack, in order.
              #
              #   @return [Array<String>]
              required :font_fallbacks, ContextDev::Internal::Type::ArrayOf[String]

              # @!attribute font_family
              #   First font in the stack.
              #
              #   @return [String]
              required :font_family, String

              # @!attribute font_size
              #
              #   @return [String]
              required :font_size, String

              # @!attribute font_weight
              #
              #   @return [Float]
              required :font_weight, Float

              # @!attribute letter_spacing
              #
              #   @return [String]
              required :letter_spacing, String

              # @!attribute line_height
              #
              #   @return [String]
              required :line_height, String

              # @!method initialize(font_fallbacks:, font_family:, font_size:, font_weight:, letter_spacing:, line_height:)
              #   @param font_fallbacks [Array<String>] Full font stack, in order.
              #
              #   @param font_family [String] First font in the stack.
              #
              #   @param font_size [String]
              #
              #   @param font_weight [Float]
              #
              #   @param letter_spacing [String]
              #
              #   @param line_height [String]
            end

            # @see ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Typography#p_
            class P < ContextDev::Internal::Type::BaseModel
              # @!attribute font_fallbacks
              #   Full font stack, in order.
              #
              #   @return [Array<String>]
              required :font_fallbacks, ContextDev::Internal::Type::ArrayOf[String]

              # @!attribute font_family
              #   First font in the stack.
              #
              #   @return [String]
              required :font_family, String

              # @!attribute font_size
              #
              #   @return [String]
              required :font_size, String

              # @!attribute font_weight
              #
              #   @return [Float]
              required :font_weight, Float

              # @!attribute letter_spacing
              #
              #   @return [String]
              required :letter_spacing, String

              # @!attribute line_height
              #
              #   @return [String]
              required :line_height, String

              # @!method initialize(font_fallbacks:, font_family:, font_size:, font_weight:, letter_spacing:, line_height:)
              #   @param font_fallbacks [Array<String>] Full font stack, in order.
              #
              #   @param font_family [String] First font in the stack.
              #
              #   @param font_size [String]
              #
              #   @param font_weight [Float]
              #
              #   @param letter_spacing [String]
              #
              #   @param line_height [String]
            end
          end
        end
      end

      # @see ContextDev::Models::BrandLookupResponse#cache_metadata
      class CacheMetadata < ContextDev::Internal::Type::BaseModel
        # @!attribute age_ms
        #   Age of the cached data, in milliseconds. `0` for `miss` and `zdr`.
        #
        #   @return [Integer]
        required :age_ms, Integer

        # @!attribute status
        #   `hit` when served from cache, `miss` when fetched fresh, `zdr` when zero data
        #   retention bypassed the cache.
        #
        #   @return [Symbol, ContextDev::Models::BrandLookupResponse::CacheMetadata::Status]
        required :status, enum: -> { ContextDev::Models::BrandLookupResponse::CacheMetadata::Status }

        # @!method initialize(age_ms:, status:)
        #   Some parameter documentations has been truncated, see
        #   {ContextDev::Models::BrandLookupResponse::CacheMetadata} for more details.
        #
        #   Cache status of this response.
        #
        #   @param age_ms [Integer] Age of the cached data, in milliseconds. `0` for `miss` and `zdr`.
        #
        #   @param status [Symbol, ContextDev::Models::BrandLookupResponse::CacheMetadata::Status] `hit` when served from cache, `miss` when fetched fresh, `zdr` when zero data re

        # `hit` when served from cache, `miss` when fetched fresh, `zdr` when zero data
        # retention bypassed the cache.
        #
        # @see ContextDev::Models::BrandLookupResponse::CacheMetadata#status
        module Status
          extend ContextDev::Internal::Type::Enum

          HIT = :hit
          MISS = :miss
          ZDR = :zdr

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end

      # @see ContextDev::Models::BrandLookupResponse#key_metadata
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
        #   {ContextDev::Models::BrandLookupResponse::KeyMetadata} for more details.
        #
        #   Credits this request used and your remaining balance.
        #
        #   @param credits_consumed [Integer] Credits charged for this request.
        #
        #   @param credits_remaining [Integer] Credits your organization has left after this request.
        #
        #   @param burst [Boolean] True when this request ran above the normal concurrency limit at 2× the usual cr
      end
    end
  end
end
