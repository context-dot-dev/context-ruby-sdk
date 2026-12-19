# frozen_string_literal: true

module ContextDev
  module Models
    # @see ContextDev::Resources::Web#extract_styleguide
    class WebExtractStyleguideResponse < ContextDev::Internal::Type::BaseModel
      # @!attribute cache_metadata
      #   Cache status of this response.
      #
      #   @return [ContextDev::Models::WebExtractStyleguideResponse::CacheMetadata]
      required :cache_metadata, -> { ContextDev::Models::WebExtractStyleguideResponse::CacheMetadata }

      # @!attribute request_id
      #   Unique ID of this request, also in `X-Request-Id`. Include it when contacting
      #   support.
      #
      #   @return [String]
      required :request_id, String

      # @!attribute code
      #   HTTP status code, repeated in the body.
      #
      #   @return [Integer, nil]
      optional :code, Integer

      # @!attribute domain
      #   Normalized domain that was analyzed.
      #
      #   @return [String, nil]
      optional :domain, String

      # @!attribute final_dom_state
      #   `loaded`, or `still-loading` when capture ended before the page finished
      #   loading.
      #
      #   @return [Symbol, ContextDev::Models::WebExtractStyleguideResponse::FinalDomState, nil]
      optional :final_dom_state,
               enum: -> { ContextDev::Models::WebExtractStyleguideResponse::FinalDomState },
               api_name: :finalDOMState

      # @!attribute key_metadata
      #   Credits this request used and your remaining balance.
      #
      #   @return [ContextDev::Models::WebExtractStyleguideResponse::KeyMetadata, nil]
      optional :key_metadata, -> { ContextDev::Models::WebExtractStyleguideResponse::KeyMetadata }

      # @!attribute status
      #   Always `ok` on success.
      #
      #   @return [String, nil]
      optional :status, String

      # @!attribute styleguide
      #   Design tokens and component styles extracted from the website.
      #
      #   @return [ContextDev::Models::WebExtractStyleguideResponse::Styleguide, nil]
      optional :styleguide, -> { ContextDev::Models::WebExtractStyleguideResponse::Styleguide }

      # @!method initialize(cache_metadata:, request_id:, code: nil, domain: nil, final_dom_state: nil, key_metadata: nil, status: nil, styleguide: nil)
      #   Some parameter documentations has been truncated, see
      #   {ContextDev::Models::WebExtractStyleguideResponse} for more details.
      #
      #   @param cache_metadata [ContextDev::Models::WebExtractStyleguideResponse::CacheMetadata] Cache status of this response.
      #
      #   @param request_id [String] Unique ID of this request, also in `X-Request-Id`. Include it when contacting su
      #
      #   @param code [Integer] HTTP status code, repeated in the body.
      #
      #   @param domain [String] Normalized domain that was analyzed.
      #
      #   @param final_dom_state [Symbol, ContextDev::Models::WebExtractStyleguideResponse::FinalDomState] `loaded`, or `still-loading` when capture ended before the page finished loading
      #
      #   @param key_metadata [ContextDev::Models::WebExtractStyleguideResponse::KeyMetadata] Credits this request used and your remaining balance.
      #
      #   @param status [String] Always `ok` on success.
      #
      #   @param styleguide [ContextDev::Models::WebExtractStyleguideResponse::Styleguide] Design tokens and component styles extracted from the website.

      # @see ContextDev::Models::WebExtractStyleguideResponse#cache_metadata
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
        #   @return [Symbol, ContextDev::Models::WebExtractStyleguideResponse::CacheMetadata::Status]
        required :status, enum: -> { ContextDev::Models::WebExtractStyleguideResponse::CacheMetadata::Status }

        # @!method initialize(age_ms:, status:)
        #   Some parameter documentations has been truncated, see
        #   {ContextDev::Models::WebExtractStyleguideResponse::CacheMetadata} for more
        #   details.
        #
        #   Cache status of this response.
        #
        #   @param age_ms [Integer] Age of the cached data, in milliseconds. `0` for `miss` and `zdr`.
        #
        #   @param status [Symbol, ContextDev::Models::WebExtractStyleguideResponse::CacheMetadata::Status] `hit` when served from cache, `miss` when fetched fresh, `zdr` when zero data re

        # `hit` when served from cache, `miss` when fetched fresh, `zdr` when zero data
        # retention bypassed the cache.
        #
        # @see ContextDev::Models::WebExtractStyleguideResponse::CacheMetadata#status
        module Status
          extend ContextDev::Internal::Type::Enum

          HIT = :hit
          MISS = :miss
          ZDR = :zdr

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end

      # `loaded`, or `still-loading` when capture ended before the page finished
      # loading.
      #
      # @see ContextDev::Models::WebExtractStyleguideResponse#final_dom_state
      module FinalDomState
        extend ContextDev::Internal::Type::Enum

        LOADED = :loaded
        STILL_LOADING = :"still-loading"

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # @see ContextDev::Models::WebExtractStyleguideResponse#key_metadata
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
        #   {ContextDev::Models::WebExtractStyleguideResponse::KeyMetadata} for more
        #   details.
        #
        #   Credits this request used and your remaining balance.
        #
        #   @param credits_consumed [Integer] Credits charged for this request.
        #
        #   @param credits_remaining [Integer] Credits your organization has left after this request.
        #
        #   @param burst [Boolean] True when this request ran above the normal concurrency limit at 2× the usual cr
      end

      # @see ContextDev::Models::WebExtractStyleguideResponse#styleguide
      class Styleguide < ContextDev::Internal::Type::BaseModel
        # @!attribute colors
        #   Core colors used on the website.
        #
        #   @return [ContextDev::Models::WebExtractStyleguideResponse::Styleguide::Colors]
        required :colors, -> { ContextDev::Models::WebExtractStyleguideResponse::Styleguide::Colors }

        # @!attribute components
        #   Styles for buttons and cards.
        #
        #   @return [ContextDev::Models::WebExtractStyleguideResponse::Styleguide::Components]
        required :components, -> { ContextDev::Models::WebExtractStyleguideResponse::Styleguide::Components }

        # @!attribute element_spacing
        #   Spacing scale used on the website, from `xs` to `xl`.
        #
        #   @return [ContextDev::Models::WebExtractStyleguideResponse::Styleguide::ElementSpacing]
        required :element_spacing,
                 -> { ContextDev::Models::WebExtractStyleguideResponse::Styleguide::ElementSpacing },
                 api_name: :elementSpacing

        # @!attribute font_links
        #   Font files keyed by family name, as it appears in `fontFamily` and
        #   `fontFallbacks`. Generic families are left out. Match style and weight against
        #   `faces` to pick a file.
        #
        #   @return [Hash{Symbol=>ContextDev::Models::WebExtractStyleguideResponse::Styleguide::FontLink}]
        required :font_links,
                 -> { ContextDev::Internal::Type::HashOf[ContextDev::Models::WebExtractStyleguideResponse::Styleguide::FontLink] },
                 api_name: :fontLinks

        # @!attribute mode
        #   Whether the site's design is mainly light or dark.
        #
        #   @return [Symbol, ContextDev::Models::WebExtractStyleguideResponse::Styleguide::Mode]
        required :mode, enum: -> { ContextDev::Models::WebExtractStyleguideResponse::Styleguide::Mode }

        # @!attribute shadows
        #   Box shadow scale used on the website, from `sm` to `xl`, plus `inner`.
        #
        #   @return [ContextDev::Models::WebExtractStyleguideResponse::Styleguide::Shadows]
        required :shadows, -> { ContextDev::Models::WebExtractStyleguideResponse::Styleguide::Shadows }

        # @!attribute typography
        #   Text styles for headings and body text.
        #
        #   @return [ContextDev::Models::WebExtractStyleguideResponse::Styleguide::Typography]
        required :typography, -> { ContextDev::Models::WebExtractStyleguideResponse::Styleguide::Typography }

        # @!method initialize(colors:, components:, element_spacing:, font_links:, mode:, shadows:, typography:)
        #   Some parameter documentations has been truncated, see
        #   {ContextDev::Models::WebExtractStyleguideResponse::Styleguide} for more details.
        #
        #   Design tokens and component styles extracted from the website.
        #
        #   @param colors [ContextDev::Models::WebExtractStyleguideResponse::Styleguide::Colors] Core colors used on the website.
        #
        #   @param components [ContextDev::Models::WebExtractStyleguideResponse::Styleguide::Components] Styles for buttons and cards.
        #
        #   @param element_spacing [ContextDev::Models::WebExtractStyleguideResponse::Styleguide::ElementSpacing] Spacing scale used on the website, from `xs` to `xl`.
        #
        #   @param font_links [Hash{Symbol=>ContextDev::Models::WebExtractStyleguideResponse::Styleguide::FontLink}] Font files keyed by family name, as it appears in `fontFamily` and `fontFallback
        #
        #   @param mode [Symbol, ContextDev::Models::WebExtractStyleguideResponse::Styleguide::Mode] Whether the site's design is mainly light or dark.
        #
        #   @param shadows [ContextDev::Models::WebExtractStyleguideResponse::Styleguide::Shadows] Box shadow scale used on the website, from `sm` to `xl`, plus `inner`.
        #
        #   @param typography [ContextDev::Models::WebExtractStyleguideResponse::Styleguide::Typography] Text styles for headings and body text.

        # @see ContextDev::Models::WebExtractStyleguideResponse::Styleguide#colors
        class Colors < ContextDev::Internal::Type::BaseModel
          # @!attribute accent
          #   Accent color, in hex.
          #
          #   @return [String]
          required :accent, String

          # @!attribute background
          #   Background color, in hex.
          #
          #   @return [String]
          required :background, String

          # @!attribute text
          #   Text color, in hex.
          #
          #   @return [String]
          required :text, String

          # @!method initialize(accent:, background:, text:)
          #   Core colors used on the website.
          #
          #   @param accent [String] Accent color, in hex.
          #
          #   @param background [String] Background color, in hex.
          #
          #   @param text [String] Text color, in hex.
        end

        # @see ContextDev::Models::WebExtractStyleguideResponse::Styleguide#components
        class Components < ContextDev::Internal::Type::BaseModel
          # @!attribute button
          #   Primary, secondary, and link button styles.
          #
          #   @return [ContextDev::Models::WebExtractStyleguideResponse::Styleguide::Components::Button]
          required :button, -> { ContextDev::Models::WebExtractStyleguideResponse::Styleguide::Components::Button }

          # @!attribute card
          #   Card style.
          #
          #   @return [ContextDev::Models::WebExtractStyleguideResponse::Styleguide::Components::Card, nil]
          optional :card, -> { ContextDev::Models::WebExtractStyleguideResponse::Styleguide::Components::Card }

          # @!method initialize(button:, card: nil)
          #   Styles for buttons and cards.
          #
          #   @param button [ContextDev::Models::WebExtractStyleguideResponse::Styleguide::Components::Button] Primary, secondary, and link button styles.
          #
          #   @param card [ContextDev::Models::WebExtractStyleguideResponse::Styleguide::Components::Card] Card style.

          # @see ContextDev::Models::WebExtractStyleguideResponse::Styleguide::Components#button
          class Button < ContextDev::Internal::Type::BaseModel
            # @!attribute link
            #
            #   @return [ContextDev::Models::WebExtractStyleguideResponse::Styleguide::Components::Button::Link, nil]
            optional :link,
                     -> { ContextDev::Models::WebExtractStyleguideResponse::Styleguide::Components::Button::Link }

            # @!attribute primary
            #
            #   @return [ContextDev::Models::WebExtractStyleguideResponse::Styleguide::Components::Button::Primary, nil]
            optional :primary,
                     -> { ContextDev::Models::WebExtractStyleguideResponse::Styleguide::Components::Button::Primary }

            # @!attribute secondary
            #
            #   @return [ContextDev::Models::WebExtractStyleguideResponse::Styleguide::Components::Button::Secondary, nil]
            optional :secondary,
                     -> { ContextDev::Models::WebExtractStyleguideResponse::Styleguide::Components::Button::Secondary }

            # @!method initialize(link: nil, primary: nil, secondary: nil)
            #   Primary, secondary, and link button styles.
            #
            #   @param link [ContextDev::Models::WebExtractStyleguideResponse::Styleguide::Components::Button::Link]
            #   @param primary [ContextDev::Models::WebExtractStyleguideResponse::Styleguide::Components::Button::Primary]
            #   @param secondary [ContextDev::Models::WebExtractStyleguideResponse::Styleguide::Components::Button::Secondary]

            # @see ContextDev::Models::WebExtractStyleguideResponse::Styleguide::Components::Button#link
            class Link < ContextDev::Internal::Type::BaseModel
              # @!attribute background_color
              #
              #   @return [String]
              required :background_color, String, api_name: :backgroundColor

              # @!attribute border_color
              #   Border color in hex: `#RRGGBB`, or `#RRGGBBAA` when the border is translucent.
              #
              #   @return [String]
              required :border_color, String, api_name: :borderColor

              # @!attribute border_radius
              #
              #   @return [String]
              required :border_radius, String, api_name: :borderRadius

              # @!attribute border_style
              #
              #   @return [String]
              required :border_style, String, api_name: :borderStyle

              # @!attribute border_width
              #
              #   @return [String]
              required :border_width, String, api_name: :borderWidth

              # @!attribute box_shadow
              #   Computed `box-shadow`, with layers separated by commas.
              #
              #   @return [String]
              required :box_shadow, String, api_name: :boxShadow

              # @!attribute color
              #
              #   @return [String]
              required :color, String

              # @!attribute css
              #   Ready-to-use CSS declarations for this style.
              #
              #   @return [String]
              required :css, String

              # @!attribute font_size
              #
              #   @return [String]
              required :font_size, String, api_name: :fontSize

              # @!attribute font_weight
              #
              #   @return [Float]
              required :font_weight, Float, api_name: :fontWeight

              # @!attribute min_height
              #   Minimum height as a CSS length, usually in pixels.
              #
              #   @return [String]
              required :min_height, String, api_name: :minHeight

              # @!attribute min_width
              #   Minimum width as a CSS length, usually in pixels.
              #
              #   @return [String]
              required :min_width, String, api_name: :minWidth

              # @!attribute padding
              #
              #   @return [String]
              required :padding, String

              # @!attribute text_decoration
              #
              #   @return [String]
              required :text_decoration, String, api_name: :textDecoration

              # @!attribute font_fallbacks
              #   Full font stack from the computed `font-family`, in order.
              #
              #   @return [Array<String>, nil]
              optional :font_fallbacks, ContextDev::Internal::Type::ArrayOf[String], api_name: :fontFallbacks

              # @!attribute font_family
              #   Button typeface, the first entry in `fontFallbacks`.
              #
              #   @return [String, nil]
              optional :font_family, String, api_name: :fontFamily

              # @!attribute text_decoration_color
              #   Underline color in hex, when it differs from the text color.
              #
              #   @return [String, nil]
              optional :text_decoration_color, String, api_name: :textDecorationColor

              # @!method initialize(background_color:, border_color:, border_radius:, border_style:, border_width:, box_shadow:, color:, css:, font_size:, font_weight:, min_height:, min_width:, padding:, text_decoration:, font_fallbacks: nil, font_family: nil, text_decoration_color: nil)
              #   @param background_color [String]
              #
              #   @param border_color [String] Border color in hex: `#RRGGBB`, or `#RRGGBBAA` when the border is translucent.
              #
              #   @param border_radius [String]
              #
              #   @param border_style [String]
              #
              #   @param border_width [String]
              #
              #   @param box_shadow [String] Computed `box-shadow`, with layers separated by commas.
              #
              #   @param color [String]
              #
              #   @param css [String] Ready-to-use CSS declarations for this style.
              #
              #   @param font_size [String]
              #
              #   @param font_weight [Float]
              #
              #   @param min_height [String] Minimum height as a CSS length, usually in pixels.
              #
              #   @param min_width [String] Minimum width as a CSS length, usually in pixels.
              #
              #   @param padding [String]
              #
              #   @param text_decoration [String]
              #
              #   @param font_fallbacks [Array<String>] Full font stack from the computed `font-family`, in order.
              #
              #   @param font_family [String] Button typeface, the first entry in `fontFallbacks`.
              #
              #   @param text_decoration_color [String] Underline color in hex, when it differs from the text color.
            end

            # @see ContextDev::Models::WebExtractStyleguideResponse::Styleguide::Components::Button#primary
            class Primary < ContextDev::Internal::Type::BaseModel
              # @!attribute background_color
              #
              #   @return [String]
              required :background_color, String, api_name: :backgroundColor

              # @!attribute border_color
              #   Border color in hex: `#RRGGBB`, or `#RRGGBBAA` when the border is translucent.
              #
              #   @return [String]
              required :border_color, String, api_name: :borderColor

              # @!attribute border_radius
              #
              #   @return [String]
              required :border_radius, String, api_name: :borderRadius

              # @!attribute border_style
              #
              #   @return [String]
              required :border_style, String, api_name: :borderStyle

              # @!attribute border_width
              #
              #   @return [String]
              required :border_width, String, api_name: :borderWidth

              # @!attribute box_shadow
              #   Computed `box-shadow`, with layers separated by commas.
              #
              #   @return [String]
              required :box_shadow, String, api_name: :boxShadow

              # @!attribute color
              #
              #   @return [String]
              required :color, String

              # @!attribute css
              #   Ready-to-use CSS declarations for this style.
              #
              #   @return [String]
              required :css, String

              # @!attribute font_size
              #
              #   @return [String]
              required :font_size, String, api_name: :fontSize

              # @!attribute font_weight
              #
              #   @return [Float]
              required :font_weight, Float, api_name: :fontWeight

              # @!attribute min_height
              #   Minimum height as a CSS length, usually in pixels.
              #
              #   @return [String]
              required :min_height, String, api_name: :minHeight

              # @!attribute min_width
              #   Minimum width as a CSS length, usually in pixels.
              #
              #   @return [String]
              required :min_width, String, api_name: :minWidth

              # @!attribute padding
              #
              #   @return [String]
              required :padding, String

              # @!attribute text_decoration
              #
              #   @return [String]
              required :text_decoration, String, api_name: :textDecoration

              # @!attribute font_fallbacks
              #   Full font stack from the computed `font-family`, in order.
              #
              #   @return [Array<String>, nil]
              optional :font_fallbacks, ContextDev::Internal::Type::ArrayOf[String], api_name: :fontFallbacks

              # @!attribute font_family
              #   Button typeface, the first entry in `fontFallbacks`.
              #
              #   @return [String, nil]
              optional :font_family, String, api_name: :fontFamily

              # @!attribute text_decoration_color
              #   Underline color in hex, when it differs from the text color.
              #
              #   @return [String, nil]
              optional :text_decoration_color, String, api_name: :textDecorationColor

              # @!method initialize(background_color:, border_color:, border_radius:, border_style:, border_width:, box_shadow:, color:, css:, font_size:, font_weight:, min_height:, min_width:, padding:, text_decoration:, font_fallbacks: nil, font_family: nil, text_decoration_color: nil)
              #   @param background_color [String]
              #
              #   @param border_color [String] Border color in hex: `#RRGGBB`, or `#RRGGBBAA` when the border is translucent.
              #
              #   @param border_radius [String]
              #
              #   @param border_style [String]
              #
              #   @param border_width [String]
              #
              #   @param box_shadow [String] Computed `box-shadow`, with layers separated by commas.
              #
              #   @param color [String]
              #
              #   @param css [String] Ready-to-use CSS declarations for this style.
              #
              #   @param font_size [String]
              #
              #   @param font_weight [Float]
              #
              #   @param min_height [String] Minimum height as a CSS length, usually in pixels.
              #
              #   @param min_width [String] Minimum width as a CSS length, usually in pixels.
              #
              #   @param padding [String]
              #
              #   @param text_decoration [String]
              #
              #   @param font_fallbacks [Array<String>] Full font stack from the computed `font-family`, in order.
              #
              #   @param font_family [String] Button typeface, the first entry in `fontFallbacks`.
              #
              #   @param text_decoration_color [String] Underline color in hex, when it differs from the text color.
            end

            # @see ContextDev::Models::WebExtractStyleguideResponse::Styleguide::Components::Button#secondary
            class Secondary < ContextDev::Internal::Type::BaseModel
              # @!attribute background_color
              #
              #   @return [String]
              required :background_color, String, api_name: :backgroundColor

              # @!attribute border_color
              #   Border color in hex: `#RRGGBB`, or `#RRGGBBAA` when the border is translucent.
              #
              #   @return [String]
              required :border_color, String, api_name: :borderColor

              # @!attribute border_radius
              #
              #   @return [String]
              required :border_radius, String, api_name: :borderRadius

              # @!attribute border_style
              #
              #   @return [String]
              required :border_style, String, api_name: :borderStyle

              # @!attribute border_width
              #
              #   @return [String]
              required :border_width, String, api_name: :borderWidth

              # @!attribute box_shadow
              #   Computed `box-shadow`, with layers separated by commas.
              #
              #   @return [String]
              required :box_shadow, String, api_name: :boxShadow

              # @!attribute color
              #
              #   @return [String]
              required :color, String

              # @!attribute css
              #   Ready-to-use CSS declarations for this style.
              #
              #   @return [String]
              required :css, String

              # @!attribute font_size
              #
              #   @return [String]
              required :font_size, String, api_name: :fontSize

              # @!attribute font_weight
              #
              #   @return [Float]
              required :font_weight, Float, api_name: :fontWeight

              # @!attribute min_height
              #   Minimum height as a CSS length, usually in pixels.
              #
              #   @return [String]
              required :min_height, String, api_name: :minHeight

              # @!attribute min_width
              #   Minimum width as a CSS length, usually in pixels.
              #
              #   @return [String]
              required :min_width, String, api_name: :minWidth

              # @!attribute padding
              #
              #   @return [String]
              required :padding, String

              # @!attribute text_decoration
              #
              #   @return [String]
              required :text_decoration, String, api_name: :textDecoration

              # @!attribute font_fallbacks
              #   Full font stack from the computed `font-family`, in order.
              #
              #   @return [Array<String>, nil]
              optional :font_fallbacks, ContextDev::Internal::Type::ArrayOf[String], api_name: :fontFallbacks

              # @!attribute font_family
              #   Button typeface, the first entry in `fontFallbacks`.
              #
              #   @return [String, nil]
              optional :font_family, String, api_name: :fontFamily

              # @!attribute text_decoration_color
              #   Underline color in hex, when it differs from the text color.
              #
              #   @return [String, nil]
              optional :text_decoration_color, String, api_name: :textDecorationColor

              # @!method initialize(background_color:, border_color:, border_radius:, border_style:, border_width:, box_shadow:, color:, css:, font_size:, font_weight:, min_height:, min_width:, padding:, text_decoration:, font_fallbacks: nil, font_family: nil, text_decoration_color: nil)
              #   @param background_color [String]
              #
              #   @param border_color [String] Border color in hex: `#RRGGBB`, or `#RRGGBBAA` when the border is translucent.
              #
              #   @param border_radius [String]
              #
              #   @param border_style [String]
              #
              #   @param border_width [String]
              #
              #   @param box_shadow [String] Computed `box-shadow`, with layers separated by commas.
              #
              #   @param color [String]
              #
              #   @param css [String] Ready-to-use CSS declarations for this style.
              #
              #   @param font_size [String]
              #
              #   @param font_weight [Float]
              #
              #   @param min_height [String] Minimum height as a CSS length, usually in pixels.
              #
              #   @param min_width [String] Minimum width as a CSS length, usually in pixels.
              #
              #   @param padding [String]
              #
              #   @param text_decoration [String]
              #
              #   @param font_fallbacks [Array<String>] Full font stack from the computed `font-family`, in order.
              #
              #   @param font_family [String] Button typeface, the first entry in `fontFallbacks`.
              #
              #   @param text_decoration_color [String] Underline color in hex, when it differs from the text color.
            end
          end

          # @see ContextDev::Models::WebExtractStyleguideResponse::Styleguide::Components#card
          class Card < ContextDev::Internal::Type::BaseModel
            # @!attribute background_color
            #
            #   @return [String]
            required :background_color, String, api_name: :backgroundColor

            # @!attribute border_color
            #   Border color in hex: `#RRGGBB`, or `#RRGGBBAA` when the border is translucent.
            #
            #   @return [String]
            required :border_color, String, api_name: :borderColor

            # @!attribute border_radius
            #
            #   @return [String]
            required :border_radius, String, api_name: :borderRadius

            # @!attribute border_style
            #
            #   @return [String]
            required :border_style, String, api_name: :borderStyle

            # @!attribute border_width
            #
            #   @return [String]
            required :border_width, String, api_name: :borderWidth

            # @!attribute box_shadow
            #
            #   @return [String]
            required :box_shadow, String, api_name: :boxShadow

            # @!attribute css
            #   Ready-to-use CSS declarations for this style.
            #
            #   @return [String]
            required :css, String

            # @!attribute padding
            #
            #   @return [String]
            required :padding, String

            # @!attribute text_color
            #
            #   @return [String]
            required :text_color, String, api_name: :textColor

            # @!method initialize(background_color:, border_color:, border_radius:, border_style:, border_width:, box_shadow:, css:, padding:, text_color:)
            #   Card style.
            #
            #   @param background_color [String]
            #
            #   @param border_color [String] Border color in hex: `#RRGGBB`, or `#RRGGBBAA` when the border is translucent.
            #
            #   @param border_radius [String]
            #
            #   @param border_style [String]
            #
            #   @param border_width [String]
            #
            #   @param box_shadow [String]
            #
            #   @param css [String] Ready-to-use CSS declarations for this style.
            #
            #   @param padding [String]
            #
            #   @param text_color [String]
          end
        end

        # @see ContextDev::Models::WebExtractStyleguideResponse::Styleguide#element_spacing
        class ElementSpacing < ContextDev::Internal::Type::BaseModel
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
          #   Spacing scale used on the website, from `xs` to `xl`.
          #
          #   @param lg [String]
          #   @param md [String]
          #   @param sm [String]
          #   @param xl [String]
          #   @param xs [String]
        end

        class FontLink < ContextDev::Internal::Type::BaseModel
          # @!attribute type
          #   `google` for Google Fonts, `custom` for any other font source.
          #
          #   @return [Symbol, ContextDev::Models::WebExtractStyleguideResponse::Styleguide::FontLink::Type]
          required :type, enum: -> { ContextDev::Models::WebExtractStyleguideResponse::Styleguide::FontLink::Type }

          # @!attribute category
          #   Google Fonts category, such as `sans-serif`, `serif`, `monospace`, `display`, or
          #   `handwriting`. Omitted for custom fonts when unknown.
          #
          #   @return [String, nil]
          optional :category, String

          # @!attribute display_name
          #   Human-readable family name: the `fontLinks` key for custom fonts, or the
          #   official Google Fonts name for Google fonts.
          #
          #   @return [String, nil]
          optional :display_name, String, api_name: :displayName

          # @!attribute faces
          #   Font faces found for this family, one per style, weight, and Unicode subset.
          #
          #   @return [Array<ContextDev::Models::WebExtractStyleguideResponse::Styleguide::FontLink::Face>, nil]
          optional :faces,
                   -> { ContextDev::Internal::Type::ArrayOf[ContextDev::Models::WebExtractStyleguideResponse::Styleguide::FontLink::Face] }

          # @!attribute files
          #   @deprecated
          #
          #   Deprecated upright font lookup keyed by weight string. A variable font can map
          #   several standard weight keys to the same URL; faces retains its actual weight
          #   range.
          #
          #   @return [Hash{Symbol=>String}, nil]
          optional :files, ContextDev::Internal::Type::HashOf[String]

          # @!method initialize(type:, category: nil, display_name: nil, faces: nil, files: nil)
          #   Some parameter documentations has been truncated, see
          #   {ContextDev::Models::WebExtractStyleguideResponse::Styleguide::FontLink} for
          #   more details.
          #
          #   @param type [Symbol, ContextDev::Models::WebExtractStyleguideResponse::Styleguide::FontLink::Type] `google` for Google Fonts, `custom` for any other font source.
          #
          #   @param category [String] Google Fonts category, such as `sans-serif`, `serif`, `monospace`, `display`, or
          #
          #   @param display_name [String] Human-readable family name: the `fontLinks` key for custom fonts, or the officia
          #
          #   @param faces [Array<ContextDev::Models::WebExtractStyleguideResponse::Styleguide::FontLink::Face>] Font faces found for this family, one per style, weight, and Unicode subset.
          #
          #   @param files [Hash{Symbol=>String}] Deprecated upright font lookup keyed by weight string. A variable font can map s

          # `google` for Google Fonts, `custom` for any other font source.
          #
          # @see ContextDev::Models::WebExtractStyleguideResponse::Styleguide::FontLink#type
          module Type
            extend ContextDev::Internal::Type::Enum

            GOOGLE = :google
            CUSTOM = :custom

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          class Face < ContextDev::Internal::Type::BaseModel
            # @!attribute style
            #   CSS `font-style` descriptor: `normal`, `italic`, or `oblique`, with an optional
            #   angle or angle range such as `oblique 10deg 20deg`.
            #
            #   @return [String]
            required :style, String

            # @!attribute url
            #   URL of the font file, or an inline data URL.
            #
            #   @return [String]
            required :url, String

            # @!attribute weight
            #   CSS `font-weight` descriptor. A variable font can have a range such as
            #   `300 500`, which covers every weight in between with one file.
            #
            #   @return [String]
            required :weight, String

            # @!attribute unicode_range
            #   CSS `unicode-range` descriptor.
            #
            #   @return [String, nil]
            optional :unicode_range, String, api_name: :unicodeRange

            # @!attribute width
            #   CSS `font-width` or `font-stretch` descriptor.
            #
            #   @return [String, nil]
            optional :width, String

            # @!method initialize(style:, url:, weight:, unicode_range: nil, width: nil)
            #   Some parameter documentations has been truncated, see
            #   {ContextDev::Models::WebExtractStyleguideResponse::Styleguide::FontLink::Face}
            #   for more details.
            #
            #   @param style [String] CSS `font-style` descriptor: `normal`, `italic`, or `oblique`, with an optional
            #
            #   @param url [String] URL of the font file, or an inline data URL.
            #
            #   @param weight [String] CSS `font-weight` descriptor. A variable font can have a range such as `300 500`
            #
            #   @param unicode_range [String] CSS `unicode-range` descriptor.
            #
            #   @param width [String] CSS `font-width` or `font-stretch` descriptor.
          end
        end

        # Whether the site's design is mainly light or dark.
        #
        # @see ContextDev::Models::WebExtractStyleguideResponse::Styleguide#mode
        module Mode
          extend ContextDev::Internal::Type::Enum

          LIGHT = :light
          DARK = :dark

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see ContextDev::Models::WebExtractStyleguideResponse::Styleguide#shadows
        class Shadows < ContextDev::Internal::Type::BaseModel
          # @!attribute inner
          #
          #   @return [String]
          required :inner, String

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

          # @!method initialize(inner:, lg:, md:, sm:, xl:)
          #   Box shadow scale used on the website, from `sm` to `xl`, plus `inner`.
          #
          #   @param inner [String]
          #   @param lg [String]
          #   @param md [String]
          #   @param sm [String]
          #   @param xl [String]
        end

        # @see ContextDev::Models::WebExtractStyleguideResponse::Styleguide#typography
        class Typography < ContextDev::Internal::Type::BaseModel
          # @!attribute headings
          #   Styles for `h1` through `h4` headings.
          #
          #   @return [ContextDev::Models::WebExtractStyleguideResponse::Styleguide::Typography::Headings]
          required :headings,
                   -> { ContextDev::Models::WebExtractStyleguideResponse::Styleguide::Typography::Headings }

          # @!attribute p_
          #
          #   @return [ContextDev::Models::WebExtractStyleguideResponse::Styleguide::Typography::P, nil]
          optional :p_,
                   -> { ContextDev::Models::WebExtractStyleguideResponse::Styleguide::Typography::P },
                   api_name: :p

          # @!method initialize(headings:, p_: nil)
          #   Text styles for headings and body text.
          #
          #   @param headings [ContextDev::Models::WebExtractStyleguideResponse::Styleguide::Typography::Headings] Styles for `h1` through `h4` headings.
          #
          #   @param p_ [ContextDev::Models::WebExtractStyleguideResponse::Styleguide::Typography::P]

          # @see ContextDev::Models::WebExtractStyleguideResponse::Styleguide::Typography#headings
          class Headings < ContextDev::Internal::Type::BaseModel
            # @!attribute h1
            #
            #   @return [ContextDev::Models::WebExtractStyleguideResponse::Styleguide::Typography::Headings::H1, nil]
            optional :h1,
                     -> { ContextDev::Models::WebExtractStyleguideResponse::Styleguide::Typography::Headings::H1 }

            # @!attribute h2
            #
            #   @return [ContextDev::Models::WebExtractStyleguideResponse::Styleguide::Typography::Headings::H2, nil]
            optional :h2,
                     -> { ContextDev::Models::WebExtractStyleguideResponse::Styleguide::Typography::Headings::H2 }

            # @!attribute h3
            #
            #   @return [ContextDev::Models::WebExtractStyleguideResponse::Styleguide::Typography::Headings::H3, nil]
            optional :h3,
                     -> { ContextDev::Models::WebExtractStyleguideResponse::Styleguide::Typography::Headings::H3 }

            # @!attribute h4
            #
            #   @return [ContextDev::Models::WebExtractStyleguideResponse::Styleguide::Typography::Headings::H4, nil]
            optional :h4,
                     -> { ContextDev::Models::WebExtractStyleguideResponse::Styleguide::Typography::Headings::H4 }

            # @!method initialize(h1: nil, h2: nil, h3: nil, h4: nil)
            #   Styles for `h1` through `h4` headings.
            #
            #   @param h1 [ContextDev::Models::WebExtractStyleguideResponse::Styleguide::Typography::Headings::H1]
            #   @param h2 [ContextDev::Models::WebExtractStyleguideResponse::Styleguide::Typography::Headings::H2]
            #   @param h3 [ContextDev::Models::WebExtractStyleguideResponse::Styleguide::Typography::Headings::H3]
            #   @param h4 [ContextDev::Models::WebExtractStyleguideResponse::Styleguide::Typography::Headings::H4]

            # @see ContextDev::Models::WebExtractStyleguideResponse::Styleguide::Typography::Headings#h1
            class H1 < ContextDev::Internal::Type::BaseModel
              # @!attribute font_fallbacks
              #   Full font stack from the computed `font-family`, in order.
              #
              #   @return [Array<String>]
              required :font_fallbacks, ContextDev::Internal::Type::ArrayOf[String], api_name: :fontFallbacks

              # @!attribute font_family
              #   First font in the stack.
              #
              #   @return [String]
              required :font_family, String, api_name: :fontFamily

              # @!attribute font_size
              #
              #   @return [String]
              required :font_size, String, api_name: :fontSize

              # @!attribute font_weight
              #
              #   @return [Float]
              required :font_weight, Float, api_name: :fontWeight

              # @!attribute letter_spacing
              #
              #   @return [String]
              required :letter_spacing, String, api_name: :letterSpacing

              # @!attribute line_height
              #
              #   @return [String]
              required :line_height, String, api_name: :lineHeight

              # @!method initialize(font_fallbacks:, font_family:, font_size:, font_weight:, letter_spacing:, line_height:)
              #   @param font_fallbacks [Array<String>] Full font stack from the computed `font-family`, in order.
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

            # @see ContextDev::Models::WebExtractStyleguideResponse::Styleguide::Typography::Headings#h2
            class H2 < ContextDev::Internal::Type::BaseModel
              # @!attribute font_fallbacks
              #   Full font stack from the computed `font-family`, in order.
              #
              #   @return [Array<String>]
              required :font_fallbacks, ContextDev::Internal::Type::ArrayOf[String], api_name: :fontFallbacks

              # @!attribute font_family
              #   First font in the stack.
              #
              #   @return [String]
              required :font_family, String, api_name: :fontFamily

              # @!attribute font_size
              #
              #   @return [String]
              required :font_size, String, api_name: :fontSize

              # @!attribute font_weight
              #
              #   @return [Float]
              required :font_weight, Float, api_name: :fontWeight

              # @!attribute letter_spacing
              #
              #   @return [String]
              required :letter_spacing, String, api_name: :letterSpacing

              # @!attribute line_height
              #
              #   @return [String]
              required :line_height, String, api_name: :lineHeight

              # @!method initialize(font_fallbacks:, font_family:, font_size:, font_weight:, letter_spacing:, line_height:)
              #   @param font_fallbacks [Array<String>] Full font stack from the computed `font-family`, in order.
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

            # @see ContextDev::Models::WebExtractStyleguideResponse::Styleguide::Typography::Headings#h3
            class H3 < ContextDev::Internal::Type::BaseModel
              # @!attribute font_fallbacks
              #   Full font stack from the computed `font-family`, in order.
              #
              #   @return [Array<String>]
              required :font_fallbacks, ContextDev::Internal::Type::ArrayOf[String], api_name: :fontFallbacks

              # @!attribute font_family
              #   First font in the stack.
              #
              #   @return [String]
              required :font_family, String, api_name: :fontFamily

              # @!attribute font_size
              #
              #   @return [String]
              required :font_size, String, api_name: :fontSize

              # @!attribute font_weight
              #
              #   @return [Float]
              required :font_weight, Float, api_name: :fontWeight

              # @!attribute letter_spacing
              #
              #   @return [String]
              required :letter_spacing, String, api_name: :letterSpacing

              # @!attribute line_height
              #
              #   @return [String]
              required :line_height, String, api_name: :lineHeight

              # @!method initialize(font_fallbacks:, font_family:, font_size:, font_weight:, letter_spacing:, line_height:)
              #   @param font_fallbacks [Array<String>] Full font stack from the computed `font-family`, in order.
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

            # @see ContextDev::Models::WebExtractStyleguideResponse::Styleguide::Typography::Headings#h4
            class H4 < ContextDev::Internal::Type::BaseModel
              # @!attribute font_fallbacks
              #   Full font stack from the computed `font-family`, in order.
              #
              #   @return [Array<String>]
              required :font_fallbacks, ContextDev::Internal::Type::ArrayOf[String], api_name: :fontFallbacks

              # @!attribute font_family
              #   First font in the stack.
              #
              #   @return [String]
              required :font_family, String, api_name: :fontFamily

              # @!attribute font_size
              #
              #   @return [String]
              required :font_size, String, api_name: :fontSize

              # @!attribute font_weight
              #
              #   @return [Float]
              required :font_weight, Float, api_name: :fontWeight

              # @!attribute letter_spacing
              #
              #   @return [String]
              required :letter_spacing, String, api_name: :letterSpacing

              # @!attribute line_height
              #
              #   @return [String]
              required :line_height, String, api_name: :lineHeight

              # @!method initialize(font_fallbacks:, font_family:, font_size:, font_weight:, letter_spacing:, line_height:)
              #   @param font_fallbacks [Array<String>] Full font stack from the computed `font-family`, in order.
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

          # @see ContextDev::Models::WebExtractStyleguideResponse::Styleguide::Typography#p_
          class P < ContextDev::Internal::Type::BaseModel
            # @!attribute font_fallbacks
            #   Full font stack from the computed `font-family`, in order.
            #
            #   @return [Array<String>]
            required :font_fallbacks, ContextDev::Internal::Type::ArrayOf[String], api_name: :fontFallbacks

            # @!attribute font_family
            #   First font in the stack.
            #
            #   @return [String]
            required :font_family, String, api_name: :fontFamily

            # @!attribute font_size
            #
            #   @return [String]
            required :font_size, String, api_name: :fontSize

            # @!attribute font_weight
            #
            #   @return [Float]
            required :font_weight, Float, api_name: :fontWeight

            # @!attribute letter_spacing
            #
            #   @return [String]
            required :letter_spacing, String, api_name: :letterSpacing

            # @!attribute line_height
            #
            #   @return [String]
            required :line_height, String, api_name: :lineHeight

            # @!method initialize(font_fallbacks:, font_family:, font_size:, font_weight:, letter_spacing:, line_height:)
            #   @param font_fallbacks [Array<String>] Full font stack from the computed `font-family`, in order.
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
  end
end
