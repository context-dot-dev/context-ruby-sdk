# frozen_string_literal: true

module ContextDev
  module Models
    class LogoAsset < ContextDev::Internal::Type::BaseModel
      # @!attribute colors
      #   Colors in the image.
      #
      #   @return [Array<ContextDev::Models::LogoAsset::Color>]
      required :colors, -> { ContextDev::Internal::Type::ArrayOf[ContextDev::LogoAsset::Color] }

      # @!attribute height
      #   Height, in pixels.
      #
      #   @return [Integer]
      required :height, Integer

      # @!attribute mode
      #   Background the image suits. `has_opaque_background` suits both, because the
      #   image has its own.
      #
      #   @return [Symbol, ContextDev::Models::LogoAsset::Mode]
      required :mode, enum: -> { ContextDev::LogoAsset::Mode }

      # @!attribute type
      #   `logo` is the wide version, `icon` the square one.
      #
      #   @return [Symbol, ContextDev::Models::LogoAsset::Type]
      required :type, enum: -> { ContextDev::LogoAsset::Type }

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

      # @!method initialize(colors:, height:, mode:, type:, url:, width:)
      #   Some parameter documentations has been truncated, see
      #   {ContextDev::Models::LogoAsset} for more details.
      #
      #   @param colors [Array<ContextDev::Models::LogoAsset::Color>] Colors in the image.
      #
      #   @param height [Integer] Height, in pixels.
      #
      #   @param mode [Symbol, ContextDev::Models::LogoAsset::Mode] Background the image suits. `has_opaque_background` suits both, because the imag
      #
      #   @param type [Symbol, ContextDev::Models::LogoAsset::Type] `logo` is the wide version, `icon` the square one.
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

      # Background the image suits. `has_opaque_background` suits both, because the
      # image has its own.
      #
      # @see ContextDev::Models::LogoAsset#mode
      module Mode
        extend ContextDev::Internal::Type::Enum

        LIGHT = :light
        DARK = :dark
        HAS_OPAQUE_BACKGROUND = :has_opaque_background

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # `logo` is the wide version, `icon` the square one.
      #
      # @see ContextDev::Models::LogoAsset#type
      module Type
        extend ContextDev::Internal::Type::Enum

        LOGO = :logo
        ICON = :icon

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
