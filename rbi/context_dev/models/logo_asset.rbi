# typed: strong

module ContextDev
  module Models
    class LogoAsset < ContextDev::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(ContextDev::LogoAsset, ContextDev::Internal::AnyHash)
        end

      # Colors in the image.
      sig { returns(T::Array[ContextDev::LogoAsset::Color]) }
      attr_accessor :colors

      # Height, in pixels.
      sig { returns(Integer) }
      attr_accessor :height

      # Background the image suits. `has_opaque_background` suits both, because the
      # image has its own.
      sig { returns(ContextDev::LogoAsset::Mode::TaggedSymbol) }
      attr_accessor :mode

      # `logo` is the wide version, `icon` the square one.
      sig { returns(ContextDev::LogoAsset::Type::TaggedSymbol) }
      attr_accessor :type

      # URL of the hosted image.
      sig { returns(String) }
      attr_accessor :url

      # Width, in pixels.
      sig { returns(Integer) }
      attr_accessor :width

      sig do
        params(
          colors: T::Array[ContextDev::LogoAsset::Color::OrHash],
          height: Integer,
          mode: ContextDev::LogoAsset::Mode::OrSymbol,
          type: ContextDev::LogoAsset::Type::OrSymbol,
          url: String,
          width: Integer
        ).returns(T.attached_class)
      end
      def self.new(
        # Colors in the image.
        colors:,
        # Height, in pixels.
        height:,
        # Background the image suits. `has_opaque_background` suits both, because the
        # image has its own.
        mode:,
        # `logo` is the wide version, `icon` the square one.
        type:,
        # URL of the hosted image.
        url:,
        # Width, in pixels.
        width:
      )
      end

      sig do
        override.returns(
          {
            colors: T::Array[ContextDev::LogoAsset::Color],
            height: Integer,
            mode: ContextDev::LogoAsset::Mode::TaggedSymbol,
            type: ContextDev::LogoAsset::Type::TaggedSymbol,
            url: String,
            width: Integer
          }
        )
      end
      def to_hash
      end

      class Color < ContextDev::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(ContextDev::LogoAsset::Color, ContextDev::Internal::AnyHash)
          end

        # Hex color code, such as `#533afd`.
        sig { returns(String) }
        attr_accessor :hex

        # Human-readable color name.
        sig { returns(T.nilable(String)) }
        attr_accessor :name

        sig do
          params(hex: String, name: T.nilable(String)).returns(T.attached_class)
        end
        def self.new(
          # Hex color code, such as `#533afd`.
          hex:,
          # Human-readable color name.
          name:
        )
        end

        sig { override.returns({ hex: String, name: T.nilable(String) }) }
        def to_hash
        end
      end

      # Background the image suits. `has_opaque_background` suits both, because the
      # image has its own.
      module Mode
        extend ContextDev::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias { T.all(Symbol, ContextDev::LogoAsset::Mode) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        LIGHT = T.let(:light, ContextDev::LogoAsset::Mode::TaggedSymbol)
        DARK = T.let(:dark, ContextDev::LogoAsset::Mode::TaggedSymbol)
        HAS_OPAQUE_BACKGROUND =
          T.let(
            :has_opaque_background,
            ContextDev::LogoAsset::Mode::TaggedSymbol
          )

        sig do
          override.returns(T::Array[ContextDev::LogoAsset::Mode::TaggedSymbol])
        end
        def self.values
        end
      end

      # `logo` is the wide version, `icon` the square one.
      module Type
        extend ContextDev::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias { T.all(Symbol, ContextDev::LogoAsset::Type) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        LOGO = T.let(:logo, ContextDev::LogoAsset::Type::TaggedSymbol)
        ICON = T.let(:icon, ContextDev::LogoAsset::Type::TaggedSymbol)

        sig do
          override.returns(T::Array[ContextDev::LogoAsset::Type::TaggedSymbol])
        end
        def self.values
        end
      end
    end
  end
end
