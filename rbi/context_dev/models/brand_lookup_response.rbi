# typed: strong

module ContextDev
  module Models
    class BrandLookupResponse < ContextDev::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            ContextDev::Models::BrandLookupResponse,
            ContextDev::Internal::AnyHash
          )
        end

      # The brand's identity, visuals, website styles, and company details. Unknown
      # values are `null`; empty lists are `[]`.
      sig { returns(ContextDev::Models::BrandLookupResponse::Brand) }
      attr_reader :brand

      sig do
        params(
          brand: ContextDev::Models::BrandLookupResponse::Brand::OrHash
        ).void
      end
      attr_writer :brand

      # Cache status of this response.
      sig { returns(ContextDev::Models::BrandLookupResponse::CacheMetadata) }
      attr_reader :cache_metadata

      sig do
        params(
          cache_metadata:
            ContextDev::Models::BrandLookupResponse::CacheMetadata::OrHash
        ).void
      end
      attr_writer :cache_metadata

      # `true` when time ran out. Unfinished fields are `null` or empty.
      sig { returns(T::Boolean) }
      attr_accessor :partial

      # Unique ID of this request, also in `X-Request-Id`. Include it when contacting
      # support.
      sig { returns(String) }
      attr_accessor :request_id

      # Credits this request used and your remaining balance.
      sig do
        returns(T.nilable(ContextDev::Models::BrandLookupResponse::KeyMetadata))
      end
      attr_reader :key_metadata

      sig do
        params(
          key_metadata:
            ContextDev::Models::BrandLookupResponse::KeyMetadata::OrHash
        ).void
      end
      attr_writer :key_metadata

      sig do
        params(
          brand: ContextDev::Models::BrandLookupResponse::Brand::OrHash,
          cache_metadata:
            ContextDev::Models::BrandLookupResponse::CacheMetadata::OrHash,
          partial: T::Boolean,
          request_id: String,
          key_metadata:
            ContextDev::Models::BrandLookupResponse::KeyMetadata::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        # The brand's identity, visuals, website styles, and company details. Unknown
        # values are `null`; empty lists are `[]`.
        brand:,
        # Cache status of this response.
        cache_metadata:,
        # `true` when time ran out. Unfinished fields are `null` or empty.
        partial:,
        # Unique ID of this request, also in `X-Request-Id`. Include it when contacting
        # support.
        request_id:,
        # Credits this request used and your remaining balance.
        key_metadata: nil
      )
      end

      sig do
        override.returns(
          {
            brand: ContextDev::Models::BrandLookupResponse::Brand,
            cache_metadata:
              ContextDev::Models::BrandLookupResponse::CacheMetadata,
            partial: T::Boolean,
            request_id: String,
            key_metadata: ContextDev::Models::BrandLookupResponse::KeyMetadata
          }
        )
      end
      def to_hash
      end

      class Brand < ContextDev::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              ContextDev::Models::BrandLookupResponse::Brand,
              ContextDev::Internal::AnyHash
            )
          end

        # Physical address of the brand.
        sig do
          returns(
            T.nilable(ContextDev::Models::BrandLookupResponse::Brand::Address)
          )
        end
        attr_reader :address

        sig do
          params(
            address:
              T.nilable(
                ContextDev::Models::BrandLookupResponse::Brand::Address::OrHash
              )
          ).void
        end
        attr_writer :address

        # Backdrop images, such as social profile banners.
        sig do
          returns(
            T::Array[ContextDev::Models::BrandLookupResponse::Brand::Backdrop]
          )
        end
        attr_accessor :backdrops

        # Brand colors.
        sig { returns(ContextDev::Models::BrandLookupResponse::Brand::Colors) }
        attr_reader :colors

        sig do
          params(
            colors:
              ContextDev::Models::BrandLookupResponse::Brand::Colors::OrHash
          ).void
        end
        attr_writer :colors

        # Short description of the brand.
        sig { returns(T.nilable(String)) }
        attr_accessor :description

        # Domain of the brand.
        sig { returns(String) }
        attr_accessor :domain

        # Contact email address.
        sig { returns(T.nilable(String)) }
        attr_accessor :email

        # Employee headcount.
        sig do
          returns(ContextDev::Models::BrandLookupResponse::Brand::Employees)
        end
        attr_reader :employees

        sig do
          params(
            employees:
              ContextDev::Models::BrandLookupResponse::Brand::Employees::OrHash
          ).void
        end
        attr_writer :employees

        # Icon browsers show in the tab of the brand's website. `null` when the website
        # has none of its own.
        sig do
          returns(
            T.nilable(ContextDev::Models::BrandLookupResponse::Brand::Favicon)
          )
        end
        attr_reader :favicon

        sig do
          params(
            favicon:
              T.nilable(
                ContextDev::Models::BrandLookupResponse::Brand::Favicon::OrHash
              )
          ).void
        end
        attr_writer :favicon

        # Fonts the website uses.
        sig do
          returns(
            T::Array[ContextDev::Models::BrandLookupResponse::Brand::Font]
          )
        end
        attr_accessor :fonts

        # Best square icon for each background.
        sig { returns(ContextDev::Models::BrandLookupResponse::Brand::Icon) }
        attr_reader :icon

        sig do
          params(
            icon: ContextDev::Models::BrandLookupResponse::Brand::Icon::OrHash
          ).void
        end
        attr_writer :icon

        # Industries the brand operates in.
        sig do
          returns(
            T::Array[ContextDev::Models::BrandLookupResponse::Brand::Industry]
          )
        end
        attr_accessor :industries

        # Whether the content is not safe for work (NSFW).
        sig { returns(T.nilable(T::Boolean)) }
        attr_accessor :is_nsfw

        # Language code of the brand's website, such as `en`.
        sig { returns(T.nilable(String)) }
        attr_accessor :language

        # Key pages on the brand's website.
        sig { returns(ContextDev::Models::BrandLookupResponse::Brand::Links) }
        attr_reader :links

        sig do
          params(
            links: ContextDev::Models::BrandLookupResponse::Brand::Links::OrHash
          ).void
        end
        attr_writer :links

        # Best wide logo for each background.
        sig { returns(ContextDev::Models::BrandLookupResponse::Brand::Logo) }
        attr_reader :logo

        sig do
          params(
            logo: ContextDev::Models::BrandLookupResponse::Brand::Logo::OrHash
          ).void
        end
        attr_writer :logo

        # Every logo and icon found, best first.
        sig { returns(T::Array[ContextDev::LogoAsset]) }
        attr_accessor :logos

        # Brand name.
        sig { returns(T.nilable(String)) }
        attr_accessor :name

        # Contact phone number.
        sig { returns(T.nilable(String)) }
        attr_accessor :phone

        # Brand slogan or tagline.
        sig { returns(T.nilable(String)) }
        attr_accessor :slogan

        # Social profile URLs by platform. Only platforms the brand is on are present.
        sig { returns(ContextDev::Models::BrandLookupResponse::Brand::Socials) }
        attr_reader :socials

        sig do
          params(
            socials:
              ContextDev::Models::BrandLookupResponse::Brand::Socials::OrHash
          ).void
        end
        attr_writer :socials

        # Stock listing. `null` when the company is not publicly traded.
        sig do
          returns(
            T.nilable(ContextDev::Models::BrandLookupResponse::Brand::Stock)
          )
        end
        attr_reader :stock

        sig do
          params(
            stock:
              T.nilable(
                ContextDev::Models::BrandLookupResponse::Brand::Stock::OrHash
              )
          ).void
        end
        attr_writer :stock

        # Styles measured on the live website. `null` when the website couldn't be read,
        # or for any style it doesn't use.
        sig do
          returns(
            T.nilable(
              ContextDev::Models::BrandLookupResponse::Brand::Styleguide
            )
          )
        end
        attr_reader :styleguide

        sig do
          params(
            styleguide:
              T.nilable(
                ContextDev::Models::BrandLookupResponse::Brand::Styleguide::OrHash
              )
          ).void
        end
        attr_writer :styleguide

        # The brand's identity, visuals, website styles, and company details. Unknown
        # values are `null`; empty lists are `[]`.
        sig do
          params(
            address:
              T.nilable(
                ContextDev::Models::BrandLookupResponse::Brand::Address::OrHash
              ),
            backdrops:
              T::Array[
                ContextDev::Models::BrandLookupResponse::Brand::Backdrop::OrHash
              ],
            colors:
              ContextDev::Models::BrandLookupResponse::Brand::Colors::OrHash,
            description: T.nilable(String),
            domain: String,
            email: T.nilable(String),
            employees:
              ContextDev::Models::BrandLookupResponse::Brand::Employees::OrHash,
            favicon:
              T.nilable(
                ContextDev::Models::BrandLookupResponse::Brand::Favicon::OrHash
              ),
            fonts:
              T::Array[
                ContextDev::Models::BrandLookupResponse::Brand::Font::OrHash
              ],
            icon: ContextDev::Models::BrandLookupResponse::Brand::Icon::OrHash,
            industries:
              T::Array[
                ContextDev::Models::BrandLookupResponse::Brand::Industry::OrHash
              ],
            is_nsfw: T.nilable(T::Boolean),
            language: T.nilable(String),
            links:
              ContextDev::Models::BrandLookupResponse::Brand::Links::OrHash,
            logo: ContextDev::Models::BrandLookupResponse::Brand::Logo::OrHash,
            logos: T::Array[ContextDev::LogoAsset::OrHash],
            name: T.nilable(String),
            phone: T.nilable(String),
            slogan: T.nilable(String),
            socials:
              ContextDev::Models::BrandLookupResponse::Brand::Socials::OrHash,
            stock:
              T.nilable(
                ContextDev::Models::BrandLookupResponse::Brand::Stock::OrHash
              ),
            styleguide:
              T.nilable(
                ContextDev::Models::BrandLookupResponse::Brand::Styleguide::OrHash
              )
          ).returns(T.attached_class)
        end
        def self.new(
          # Physical address of the brand.
          address:,
          # Backdrop images, such as social profile banners.
          backdrops:,
          # Brand colors.
          colors:,
          # Short description of the brand.
          description:,
          # Domain of the brand.
          domain:,
          # Contact email address.
          email:,
          # Employee headcount.
          employees:,
          # Icon browsers show in the tab of the brand's website. `null` when the website
          # has none of its own.
          favicon:,
          # Fonts the website uses.
          fonts:,
          # Best square icon for each background.
          icon:,
          # Industries the brand operates in.
          industries:,
          # Whether the content is not safe for work (NSFW).
          is_nsfw:,
          # Language code of the brand's website, such as `en`.
          language:,
          # Key pages on the brand's website.
          links:,
          # Best wide logo for each background.
          logo:,
          # Every logo and icon found, best first.
          logos:,
          # Brand name.
          name:,
          # Contact phone number.
          phone:,
          # Brand slogan or tagline.
          slogan:,
          # Social profile URLs by platform. Only platforms the brand is on are present.
          socials:,
          # Stock listing. `null` when the company is not publicly traded.
          stock:,
          # Styles measured on the live website. `null` when the website couldn't be read,
          # or for any style it doesn't use.
          styleguide:
        )
        end

        sig do
          override.returns(
            {
              address:
                T.nilable(
                  ContextDev::Models::BrandLookupResponse::Brand::Address
                ),
              backdrops:
                T::Array[
                  ContextDev::Models::BrandLookupResponse::Brand::Backdrop
                ],
              colors: ContextDev::Models::BrandLookupResponse::Brand::Colors,
              description: T.nilable(String),
              domain: String,
              email: T.nilable(String),
              employees:
                ContextDev::Models::BrandLookupResponse::Brand::Employees,
              favicon:
                T.nilable(
                  ContextDev::Models::BrandLookupResponse::Brand::Favicon
                ),
              fonts:
                T::Array[ContextDev::Models::BrandLookupResponse::Brand::Font],
              icon: ContextDev::Models::BrandLookupResponse::Brand::Icon,
              industries:
                T::Array[
                  ContextDev::Models::BrandLookupResponse::Brand::Industry
                ],
              is_nsfw: T.nilable(T::Boolean),
              language: T.nilable(String),
              links: ContextDev::Models::BrandLookupResponse::Brand::Links,
              logo: ContextDev::Models::BrandLookupResponse::Brand::Logo,
              logos: T::Array[ContextDev::LogoAsset],
              name: T.nilable(String),
              phone: T.nilable(String),
              slogan: T.nilable(String),
              socials: ContextDev::Models::BrandLookupResponse::Brand::Socials,
              stock:
                T.nilable(
                  ContextDev::Models::BrandLookupResponse::Brand::Stock
                ),
              styleguide:
                T.nilable(
                  ContextDev::Models::BrandLookupResponse::Brand::Styleguide
                )
            }
          )
        end
        def to_hash
        end

        class Address < ContextDev::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                ContextDev::Models::BrandLookupResponse::Brand::Address,
                ContextDev::Internal::AnyHash
              )
            end

          # City.
          sig { returns(T.nilable(String)) }
          attr_accessor :city

          # Country name.
          sig { returns(T.nilable(String)) }
          attr_accessor :country

          # ISO 3166-1 alpha-2 country code, such as `US`.
          sig { returns(T.nilable(String)) }
          attr_accessor :country_code

          # Postal code.
          sig { returns(T.nilable(String)) }
          attr_accessor :postal_code

          # State or region.
          sig { returns(T.nilable(String)) }
          attr_accessor :region

          # State or region code, such as `CA`.
          sig { returns(T.nilable(String)) }
          attr_accessor :region_code

          # Street address.
          sig { returns(T.nilable(String)) }
          attr_accessor :street_address

          # Physical address of the brand.
          sig do
            params(
              city: T.nilable(String),
              country: T.nilable(String),
              country_code: T.nilable(String),
              postal_code: T.nilable(String),
              region: T.nilable(String),
              region_code: T.nilable(String),
              street_address: T.nilable(String)
            ).returns(T.attached_class)
          end
          def self.new(
            # City.
            city:,
            # Country name.
            country:,
            # ISO 3166-1 alpha-2 country code, such as `US`.
            country_code:,
            # Postal code.
            postal_code:,
            # State or region.
            region:,
            # State or region code, such as `CA`.
            region_code:,
            # Street address.
            street_address:
          )
          end

          sig do
            override.returns(
              {
                city: T.nilable(String),
                country: T.nilable(String),
                country_code: T.nilable(String),
                postal_code: T.nilable(String),
                region: T.nilable(String),
                region_code: T.nilable(String),
                street_address: T.nilable(String)
              }
            )
          end
          def to_hash
          end
        end

        class Backdrop < ContextDev::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                ContextDev::Models::BrandLookupResponse::Brand::Backdrop,
                ContextDev::Internal::AnyHash
              )
            end

          # Colors in the image.
          sig do
            returns(
              T::Array[
                ContextDev::Models::BrandLookupResponse::Brand::Backdrop::Color
              ]
            )
          end
          attr_accessor :colors

          # Height, in pixels.
          sig { returns(Integer) }
          attr_accessor :height

          # URL of the hosted image.
          sig { returns(String) }
          attr_accessor :url

          # Width, in pixels.
          sig { returns(Integer) }
          attr_accessor :width

          sig do
            params(
              colors:
                T::Array[
                  ContextDev::Models::BrandLookupResponse::Brand::Backdrop::Color::OrHash
                ],
              height: Integer,
              url: String,
              width: Integer
            ).returns(T.attached_class)
          end
          def self.new(
            # Colors in the image.
            colors:,
            # Height, in pixels.
            height:,
            # URL of the hosted image.
            url:,
            # Width, in pixels.
            width:
          )
          end

          sig do
            override.returns(
              {
                colors:
                  T::Array[
                    ContextDev::Models::BrandLookupResponse::Brand::Backdrop::Color
                  ],
                height: Integer,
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
                T.any(
                  ContextDev::Models::BrandLookupResponse::Brand::Backdrop::Color,
                  ContextDev::Internal::AnyHash
                )
              end

            # Hex color code, such as `#533afd`.
            sig { returns(String) }
            attr_accessor :hex

            # Human-readable color name.
            sig { returns(T.nilable(String)) }
            attr_accessor :name

            sig do
              params(hex: String, name: T.nilable(String)).returns(
                T.attached_class
              )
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
        end

        class Colors < ContextDev::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                ContextDev::Models::BrandLookupResponse::Brand::Colors,
                ContextDev::Internal::AnyHash
              )
            end

          # Background color of the brand's website, in hex.
          sig { returns(T.nilable(String)) }
          attr_accessor :background

          # Every brand color found.
          sig do
            returns(
              T::Array[
                ContextDev::Models::BrandLookupResponse::Brand::Colors::Palette
              ]
            )
          end
          attr_accessor :palette

          # Main brand color, in hex.
          sig { returns(T.nilable(String)) }
          attr_accessor :primary

          # Text color of the brand's website, in hex.
          sig { returns(T.nilable(String)) }
          attr_accessor :text

          # Brand colors.
          sig do
            params(
              background: T.nilable(String),
              palette:
                T::Array[
                  ContextDev::Models::BrandLookupResponse::Brand::Colors::Palette::OrHash
                ],
              primary: T.nilable(String),
              text: T.nilable(String)
            ).returns(T.attached_class)
          end
          def self.new(
            # Background color of the brand's website, in hex.
            background:,
            # Every brand color found.
            palette:,
            # Main brand color, in hex.
            primary:,
            # Text color of the brand's website, in hex.
            text:
          )
          end

          sig do
            override.returns(
              {
                background: T.nilable(String),
                palette:
                  T::Array[
                    ContextDev::Models::BrandLookupResponse::Brand::Colors::Palette
                  ],
                primary: T.nilable(String),
                text: T.nilable(String)
              }
            )
          end
          def to_hash
          end

          class Palette < ContextDev::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  ContextDev::Models::BrandLookupResponse::Brand::Colors::Palette,
                  ContextDev::Internal::AnyHash
                )
              end

            # Hex color code, such as `#533afd`.
            sig { returns(String) }
            attr_accessor :hex

            # Human-readable color name.
            sig { returns(T.nilable(String)) }
            attr_accessor :name

            # Whether the color comes from the website or from a logo.
            sig do
              returns(
                T.nilable(
                  ContextDev::Models::BrandLookupResponse::Brand::Colors::Palette::Source::TaggedSymbol
                )
              )
            end
            attr_accessor :source

            sig do
              params(
                hex: String,
                name: T.nilable(String),
                source:
                  T.nilable(
                    ContextDev::Models::BrandLookupResponse::Brand::Colors::Palette::Source::OrSymbol
                  )
              ).returns(T.attached_class)
            end
            def self.new(
              # Hex color code, such as `#533afd`.
              hex:,
              # Human-readable color name.
              name:,
              # Whether the color comes from the website or from a logo.
              source:
            )
            end

            sig do
              override.returns(
                {
                  hex: String,
                  name: T.nilable(String),
                  source:
                    T.nilable(
                      ContextDev::Models::BrandLookupResponse::Brand::Colors::Palette::Source::TaggedSymbol
                    )
                }
              )
            end
            def to_hash
            end

            # Whether the color comes from the website or from a logo.
            module Source
              extend ContextDev::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    ContextDev::Models::BrandLookupResponse::Brand::Colors::Palette::Source
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              SITE =
                T.let(
                  :site,
                  ContextDev::Models::BrandLookupResponse::Brand::Colors::Palette::Source::TaggedSymbol
                )
              LOGO =
                T.let(
                  :logo,
                  ContextDev::Models::BrandLookupResponse::Brand::Colors::Palette::Source::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    ContextDev::Models::BrandLookupResponse::Brand::Colors::Palette::Source::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end
        end

        class Employees < ContextDev::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                ContextDev::Models::BrandLookupResponse::Brand::Employees,
                ContextDev::Internal::AnyHash
              )
            end

          # Exact employee count.
          sig { returns(T.nilable(Integer)) }
          attr_accessor :count

          # Upper bound of the headcount range. `null` for open-ended ranges.
          sig { returns(T.nilable(Integer)) }
          attr_accessor :max

          # Lower bound of the headcount range.
          sig { returns(T.nilable(Integer)) }
          attr_accessor :min

          # Employee headcount.
          sig do
            params(
              count: T.nilable(Integer),
              max: T.nilable(Integer),
              min: T.nilable(Integer)
            ).returns(T.attached_class)
          end
          def self.new(
            # Exact employee count.
            count:,
            # Upper bound of the headcount range. `null` for open-ended ranges.
            max:,
            # Lower bound of the headcount range.
            min:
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

        class Favicon < ContextDev::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                ContextDev::Models::BrandLookupResponse::Brand::Favicon,
                ContextDev::Internal::AnyHash
              )
            end

          # Height, in pixels.
          sig { returns(Integer) }
          attr_accessor :height

          # URL of the hosted image.
          sig { returns(String) }
          attr_accessor :url

          # Width, in pixels.
          sig { returns(Integer) }
          attr_accessor :width

          # Icon browsers show in the tab of the brand's website. `null` when the website
          # has none of its own.
          sig do
            params(height: Integer, url: String, width: Integer).returns(
              T.attached_class
            )
          end
          def self.new(
            # Height, in pixels.
            height:,
            # URL of the hosted image.
            url:,
            # Width, in pixels.
            width:
          )
          end

          sig do
            override.returns({ height: Integer, url: String, width: Integer })
          end
          def to_hash
          end
        end

        class Font < ContextDev::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                ContextDev::Models::BrandLookupResponse::Brand::Font,
                ContextDev::Internal::AnyHash
              )
            end

          # Font files, ready for `@font-face`.
          sig do
            returns(
              T::Array[
                ContextDev::Models::BrandLookupResponse::Brand::Font::Face
              ]
            )
          end
          attr_accessor :faces

          # Font family name, as it appears in `font_family`.
          sig { returns(String) }
          attr_accessor :family

          # `google` for Google Fonts, `custom` for other font files. `null` when there is
          # no file, such as for a system font.
          sig do
            returns(
              T.nilable(
                ContextDev::Models::BrandLookupResponse::Brand::Font::Source::TaggedSymbol
              )
            )
          end
          attr_accessor :source

          # Where the website uses the font.
          sig do
            returns(
              T::Array[
                ContextDev::Models::BrandLookupResponse::Brand::Font::UsedFor::TaggedSymbol
              ]
            )
          end
          attr_accessor :used_for

          sig do
            params(
              faces:
                T::Array[
                  ContextDev::Models::BrandLookupResponse::Brand::Font::Face::OrHash
                ],
              family: String,
              source:
                T.nilable(
                  ContextDev::Models::BrandLookupResponse::Brand::Font::Source::OrSymbol
                ),
              used_for:
                T::Array[
                  ContextDev::Models::BrandLookupResponse::Brand::Font::UsedFor::OrSymbol
                ]
            ).returns(T.attached_class)
          end
          def self.new(
            # Font files, ready for `@font-face`.
            faces:,
            # Font family name, as it appears in `font_family`.
            family:,
            # `google` for Google Fonts, `custom` for other font files. `null` when there is
            # no file, such as for a system font.
            source:,
            # Where the website uses the font.
            used_for:
          )
          end

          sig do
            override.returns(
              {
                faces:
                  T::Array[
                    ContextDev::Models::BrandLookupResponse::Brand::Font::Face
                  ],
                family: String,
                source:
                  T.nilable(
                    ContextDev::Models::BrandLookupResponse::Brand::Font::Source::TaggedSymbol
                  ),
                used_for:
                  T::Array[
                    ContextDev::Models::BrandLookupResponse::Brand::Font::UsedFor::TaggedSymbol
                  ]
              }
            )
          end
          def to_hash
          end

          class Face < ContextDev::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  ContextDev::Models::BrandLookupResponse::Brand::Font::Face,
                  ContextDev::Internal::AnyHash
                )
              end

            # CSS `font-style`, such as `normal` or `italic`.
            sig { returns(String) }
            attr_accessor :style

            # CSS `unicode-range`, when the file covers only some characters.
            sig { returns(T.nilable(String)) }
            attr_accessor :unicode_range

            # URL of the font file, or an inline data URL.
            sig { returns(String) }
            attr_accessor :url

            # CSS `font-weight`. A variable font has a range, such as `300 500`.
            sig { returns(String) }
            attr_accessor :weight

            # CSS `font-stretch`, when the font sets one.
            sig { returns(T.nilable(String)) }
            attr_accessor :width

            sig do
              params(
                style: String,
                unicode_range: T.nilable(String),
                url: String,
                weight: String,
                width: T.nilable(String)
              ).returns(T.attached_class)
            end
            def self.new(
              # CSS `font-style`, such as `normal` or `italic`.
              style:,
              # CSS `unicode-range`, when the file covers only some characters.
              unicode_range:,
              # URL of the font file, or an inline data URL.
              url:,
              # CSS `font-weight`. A variable font has a range, such as `300 500`.
              weight:,
              # CSS `font-stretch`, when the font sets one.
              width:
            )
            end

            sig do
              override.returns(
                {
                  style: String,
                  unicode_range: T.nilable(String),
                  url: String,
                  weight: String,
                  width: T.nilable(String)
                }
              )
            end
            def to_hash
            end
          end

          # `google` for Google Fonts, `custom` for other font files. `null` when there is
          # no file, such as for a system font.
          module Source
            extend ContextDev::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  ContextDev::Models::BrandLookupResponse::Brand::Font::Source
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            GOOGLE =
              T.let(
                :google,
                ContextDev::Models::BrandLookupResponse::Brand::Font::Source::TaggedSymbol
              )
            CUSTOM =
              T.let(
                :custom,
                ContextDev::Models::BrandLookupResponse::Brand::Font::Source::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  ContextDev::Models::BrandLookupResponse::Brand::Font::Source::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          module UsedFor
            extend ContextDev::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  ContextDev::Models::BrandLookupResponse::Brand::Font::UsedFor
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            H1 =
              T.let(
                :h1,
                ContextDev::Models::BrandLookupResponse::Brand::Font::UsedFor::TaggedSymbol
              )
            H2 =
              T.let(
                :h2,
                ContextDev::Models::BrandLookupResponse::Brand::Font::UsedFor::TaggedSymbol
              )
            H3 =
              T.let(
                :h3,
                ContextDev::Models::BrandLookupResponse::Brand::Font::UsedFor::TaggedSymbol
              )
            H4 =
              T.let(
                :h4,
                ContextDev::Models::BrandLookupResponse::Brand::Font::UsedFor::TaggedSymbol
              )
            P =
              T.let(
                :p,
                ContextDev::Models::BrandLookupResponse::Brand::Font::UsedFor::TaggedSymbol
              )
            BUTTON =
              T.let(
                :button,
                ContextDev::Models::BrandLookupResponse::Brand::Font::UsedFor::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  ContextDev::Models::BrandLookupResponse::Brand::Font::UsedFor::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class Icon < ContextDev::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                ContextDev::Models::BrandLookupResponse::Brand::Icon,
                ContextDev::Internal::AnyHash
              )
            end

          # Image to place on a dark background.
          sig do
            returns(
              T.nilable(
                ContextDev::Models::BrandLookupResponse::Brand::Icon::Dark
              )
            )
          end
          attr_reader :dark

          sig do
            params(
              dark:
                T.nilable(
                  ContextDev::Models::BrandLookupResponse::Brand::Icon::Dark::OrHash
                )
            ).void
          end
          attr_writer :dark

          # Image to place on a light background.
          sig do
            returns(
              T.nilable(
                ContextDev::Models::BrandLookupResponse::Brand::Icon::Light
              )
            )
          end
          attr_reader :light

          sig do
            params(
              light:
                T.nilable(
                  ContextDev::Models::BrandLookupResponse::Brand::Icon::Light::OrHash
                )
            ).void
          end
          attr_writer :light

          # Best square icon for each background.
          sig do
            params(
              dark:
                T.nilable(
                  ContextDev::Models::BrandLookupResponse::Brand::Icon::Dark::OrHash
                ),
              light:
                T.nilable(
                  ContextDev::Models::BrandLookupResponse::Brand::Icon::Light::OrHash
                )
            ).returns(T.attached_class)
          end
          def self.new(
            # Image to place on a dark background.
            dark:,
            # Image to place on a light background.
            light:
          )
          end

          sig do
            override.returns(
              {
                dark:
                  T.nilable(
                    ContextDev::Models::BrandLookupResponse::Brand::Icon::Dark
                  ),
                light:
                  T.nilable(
                    ContextDev::Models::BrandLookupResponse::Brand::Icon::Light
                  )
              }
            )
          end
          def to_hash
          end

          class Dark < ContextDev::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  ContextDev::Models::BrandLookupResponse::Brand::Icon::Dark,
                  ContextDev::Internal::AnyHash
                )
              end

            # Height, in pixels.
            sig { returns(Integer) }
            attr_accessor :height

            # URL of the hosted image.
            sig { returns(String) }
            attr_accessor :url

            # Width, in pixels.
            sig { returns(Integer) }
            attr_accessor :width

            # Image to place on a dark background.
            sig do
              params(height: Integer, url: String, width: Integer).returns(
                T.attached_class
              )
            end
            def self.new(
              # Height, in pixels.
              height:,
              # URL of the hosted image.
              url:,
              # Width, in pixels.
              width:
            )
            end

            sig do
              override.returns({ height: Integer, url: String, width: Integer })
            end
            def to_hash
            end
          end

          class Light < ContextDev::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  ContextDev::Models::BrandLookupResponse::Brand::Icon::Light,
                  ContextDev::Internal::AnyHash
                )
              end

            # Height, in pixels.
            sig { returns(Integer) }
            attr_accessor :height

            # URL of the hosted image.
            sig { returns(String) }
            attr_accessor :url

            # Width, in pixels.
            sig { returns(Integer) }
            attr_accessor :width

            # Image to place on a light background.
            sig do
              params(height: Integer, url: String, width: Integer).returns(
                T.attached_class
              )
            end
            def self.new(
              # Height, in pixels.
              height:,
              # URL of the hosted image.
              url:,
              # Width, in pixels.
              width:
            )
            end

            sig do
              override.returns({ height: Integer, url: String, width: Integer })
            end
            def to_hash
            end
          end
        end

        class Industry < ContextDev::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                ContextDev::Models::BrandLookupResponse::Brand::Industry,
                ContextDev::Internal::AnyHash
              )
            end

          # Top-level industry in the Easy Industry Classification (EIC).
          sig do
            returns(
              ContextDev::Models::BrandLookupResponse::Brand::Industry::Industry::TaggedSymbol
            )
          end
          attr_accessor :industry

          # Subindustry in the Easy Industry Classification (EIC).
          sig do
            returns(
              ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
            )
          end
          attr_accessor :subindustry

          sig do
            params(
              industry:
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Industry::OrSymbol,
              subindustry:
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::OrSymbol
            ).returns(T.attached_class)
          end
          def self.new(
            # Top-level industry in the Easy Industry Classification (EIC).
            industry:,
            # Subindustry in the Easy Industry Classification (EIC).
            subindustry:
          )
          end

          sig do
            override.returns(
              {
                industry:
                  ContextDev::Models::BrandLookupResponse::Brand::Industry::Industry::TaggedSymbol,
                subindustry:
                  ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              }
            )
          end
          def to_hash
          end

          # Top-level industry in the Easy Industry Classification (EIC).
          module Industry
            extend ContextDev::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  ContextDev::Models::BrandLookupResponse::Brand::Industry::Industry
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            AEROSPACE_DEFENSE =
              T.let(
                :"Aerospace & Defense",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Industry::TaggedSymbol
              )
            TECHNOLOGY =
              T.let(
                :Technology,
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Industry::TaggedSymbol
              )
            FINANCE =
              T.let(
                :Finance,
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Industry::TaggedSymbol
              )
            HEALTHCARE =
              T.let(
                :Healthcare,
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Industry::TaggedSymbol
              )
            RETAIL_E_COMMERCE =
              T.let(
                :"Retail & E-commerce",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Industry::TaggedSymbol
              )
            ENTERTAINMENT =
              T.let(
                :Entertainment,
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Industry::TaggedSymbol
              )
            EDUCATION =
              T.let(
                :Education,
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Industry::TaggedSymbol
              )
            GOVERNMENT_NONPROFIT =
              T.let(
                :"Government & Nonprofit",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Industry::TaggedSymbol
              )
            INDUSTRIAL_ENERGY =
              T.let(
                :"Industrial & Energy",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Industry::TaggedSymbol
              )
            AUTOMOTIVE_TRANSPORTATION =
              T.let(
                :"Automotive & Transportation",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Industry::TaggedSymbol
              )
            LIFESTYLE_LEISURE =
              T.let(
                :"Lifestyle & Leisure",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Industry::TaggedSymbol
              )
            LUXURY_FASHION =
              T.let(
                :"Luxury & Fashion",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Industry::TaggedSymbol
              )
            NEWS_MEDIA =
              T.let(
                :"News & Media",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Industry::TaggedSymbol
              )
            SPORTS =
              T.let(
                :Sports,
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Industry::TaggedSymbol
              )
            REAL_ESTATE_PROP_TECH =
              T.let(
                :"Real Estate & PropTech",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Industry::TaggedSymbol
              )
            LEGAL_COMPLIANCE =
              T.let(
                :"Legal & Compliance",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Industry::TaggedSymbol
              )
            TELECOMMUNICATIONS =
              T.let(
                :Telecommunications,
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Industry::TaggedSymbol
              )
            AGRICULTURE_FOOD =
              T.let(
                :"Agriculture & Food",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Industry::TaggedSymbol
              )
            PROFESSIONAL_SERVICES_AGENCIES =
              T.let(
                :"Professional Services & Agencies",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Industry::TaggedSymbol
              )
            CHEMICALS_MATERIALS =
              T.let(
                :"Chemicals & Materials",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Industry::TaggedSymbol
              )
            LOGISTICS_SUPPLY_CHAIN =
              T.let(
                :"Logistics & Supply Chain",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Industry::TaggedSymbol
              )
            HOSPITALITY_TOURISM =
              T.let(
                :"Hospitality & Tourism",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Industry::TaggedSymbol
              )
            CONSTRUCTION_BUILT_ENVIRONMENT =
              T.let(
                :"Construction & Built Environment",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Industry::TaggedSymbol
              )
            CONSUMER_PACKAGED_GOODS_CPG =
              T.let(
                :"Consumer Packaged Goods (CPG)",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Industry::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  ContextDev::Models::BrandLookupResponse::Brand::Industry::Industry::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          # Subindustry in the Easy Industry Classification (EIC).
          module Subindustry
            extend ContextDev::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            DEFENSE_SYSTEMS_MILITARY_HARDWARE =
              T.let(
                :"Defense Systems & Military Hardware",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            AEROSPACE_MANUFACTURING =
              T.let(
                :"Aerospace Manufacturing",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            AVIONICS_NAVIGATION_TECHNOLOGY =
              T.let(
                :"Avionics & Navigation Technology",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            SUBSEA_NAVAL_DEFENSE_SYSTEMS =
              T.let(
                :"Subsea & Naval Defense Systems",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            SPACE_SATELLITE_TECHNOLOGY =
              T.let(
                :"Space & Satellite Technology",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            DEFENSE_IT_SYSTEMS_INTEGRATION =
              T.let(
                :"Defense IT & Systems Integration",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            SOFTWARE_B2_B =
              T.let(
                :"Software (B2B)",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            SOFTWARE_B2_C =
              T.let(
                :"Software (B2C)",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            CLOUD_INFRASTRUCTURE_DEV_OPS =
              T.let(
                :"Cloud Infrastructure & DevOps",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            CYBERSECURITY =
              T.let(
                :Cybersecurity,
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            ARTIFICIAL_INTELLIGENCE_MACHINE_LEARNING =
              T.let(
                :"Artificial Intelligence & Machine Learning",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            DATA_INFRASTRUCTURE_ANALYTICS =
              T.let(
                :"Data Infrastructure & Analytics",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            HARDWARE_SEMICONDUCTORS =
              T.let(
                :"Hardware & Semiconductors",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            FINTECH_INFRASTRUCTURE =
              T.let(
                :"Fintech Infrastructure",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            E_COMMERCE_MARKETPLACE_PLATFORMS =
              T.let(
                :"eCommerce & Marketplace Platforms",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            DEVELOPER_TOOLS_APIS =
              T.let(
                :"Developer Tools & APIs",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            WEB3_BLOCKCHAIN =
              T.let(
                :"Web3 & Blockchain",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            XR_SPATIAL_COMPUTING =
              T.let(
                :"XR & Spatial Computing",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            BANKING_LENDING =
              T.let(
                :"Banking & Lending",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            INVESTMENT_MANAGEMENT_WEALTH_TECH =
              T.let(
                :"Investment Management & WealthTech",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            INSURANCE_INSUR_TECH =
              T.let(
                :"Insurance & InsurTech",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            PAYMENTS_MONEY_MOVEMENT =
              T.let(
                :"Payments & Money Movement",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            ACCOUNTING_TAX_FINANCIAL_PLANNING_TOOLS =
              T.let(
                :"Accounting, Tax & Financial Planning Tools",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            CAPITAL_MARKETS_TRADING_PLATFORMS =
              T.let(
                :"Capital Markets & Trading Platforms",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            FINANCIAL_INFRASTRUCTURE_APIS =
              T.let(
                :"Financial Infrastructure & APIs",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            CREDIT_SCORING_RISK_MANAGEMENT =
              T.let(
                :"Credit Scoring & Risk Management",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            CRYPTOCURRENCY_DIGITAL_ASSETS =
              T.let(
                :"Cryptocurrency & Digital Assets",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            BNPL_ALTERNATIVE_FINANCING =
              T.let(
                :"BNPL & Alternative Financing",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            HEALTHCARE_PROVIDERS_SERVICES =
              T.let(
                :"Healthcare Providers & Services",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            PHARMACEUTICALS_DRUG_DEVELOPMENT =
              T.let(
                :"Pharmaceuticals & Drug Development",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            MEDICAL_DEVICES_DIAGNOSTICS =
              T.let(
                :"Medical Devices & Diagnostics",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            BIOTECHNOLOGY_GENOMICS =
              T.let(
                :"Biotechnology & Genomics",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            DIGITAL_HEALTH_TELEMEDICINE =
              T.let(
                :"Digital Health & Telemedicine",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            HEALTH_INSURANCE_BENEFITS_TECH =
              T.let(
                :"Health Insurance & Benefits Tech",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            CLINICAL_TRIALS_RESEARCH_PLATFORMS =
              T.let(
                :"Clinical Trials & Research Platforms",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            MENTAL_HEALTH_WELLNESS =
              T.let(
                :"Mental Health & Wellness",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            HEALTHCARE_IT_EHR_SYSTEMS =
              T.let(
                :"Healthcare IT & EHR Systems",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            CONSUMER_HEALTH_WELLNESS_PRODUCTS =
              T.let(
                :"Consumer Health & Wellness Products",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            ONLINE_MARKETPLACES =
              T.let(
                :"Online Marketplaces",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            DIRECT_TO_CONSUMER_DTC_BRANDS =
              T.let(
                :"Direct-to-Consumer (DTC) Brands",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            RETAIL_TECH_POINT_OF_SALE_SYSTEMS =
              T.let(
                :"Retail Tech & Point-of-Sale Systems",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            OMNICHANNEL_IN_STORE_RETAIL =
              T.let(
                :"Omnichannel & In-Store Retail",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            E_COMMERCE_ENABLEMENT_INFRASTRUCTURE =
              T.let(
                :"E-commerce Enablement & Infrastructure",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            SUBSCRIPTION_MEMBERSHIP_COMMERCE =
              T.let(
                :"Subscription & Membership Commerce",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            SOCIAL_COMMERCE_INFLUENCER_PLATFORMS =
              T.let(
                :"Social Commerce & Influencer Platforms",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            FASHION_APPAREL_RETAIL =
              T.let(
                :"Fashion & Apparel Retail",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            FOOD_BEVERAGE_GROCERY_E_COMMERCE =
              T.let(
                :"Food, Beverage & Grocery E-commerce",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            STREAMING_PLATFORMS_VIDEO_MUSIC_AUDIO =
              T.let(
                :"Streaming Platforms (Video, Music, Audio)",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            GAMING_INTERACTIVE_ENTERTAINMENT =
              T.let(
                :"Gaming & Interactive Entertainment",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            CREATOR_ECONOMY_INFLUENCER_PLATFORMS =
              T.let(
                :"Creator Economy & Influencer Platforms",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            FILM_TV_PRODUCTION_STUDIOS =
              T.let(
                :"Film, TV & Production Studios",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            EVENTS_VENUES_LIVE_ENTERTAINMENT =
              T.let(
                :"Events, Venues & Live Entertainment",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            VIRTUAL_WORLDS_METAVERSE_EXPERIENCES =
              T.let(
                :"Virtual Worlds & Metaverse Experiences",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            K_12_EDUCATION_PLATFORMS_TOOLS =
              T.let(
                :"K-12 Education Platforms & Tools",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            HIGHER_EDUCATION_UNIVERSITY_TECH =
              T.let(
                :"Higher Education & University Tech",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            ONLINE_LEARNING_MOO_CS =
              T.let(
                :"Online Learning & MOOCs",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            TEST_PREP_CERTIFICATION =
              T.let(
                :"Test Prep & Certification",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            CORPORATE_TRAINING_UPSKILLING =
              T.let(
                :"Corporate Training & Upskilling",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            TUTORING_SUPPLEMENTAL_LEARNING =
              T.let(
                :"Tutoring & Supplemental Learning",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            EDUCATION_MANAGEMENT_SYSTEMS_LMS_SIS =
              T.let(
                :"Education Management Systems (LMS/SIS)",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            LANGUAGE_LEARNING =
              T.let(
                :"Language Learning",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            CREATOR_LED_COHORT_BASED_COURSES =
              T.let(
                :"Creator-Led & Cohort-Based Courses",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            SPECIAL_EDUCATION_ACCESSIBILITY_TOOLS =
              T.let(
                :"Special Education & Accessibility Tools",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            GOVERNMENT_TECHNOLOGY_DIGITAL_SERVICES =
              T.let(
                :"Government Technology & Digital Services",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            CIVIC_ENGAGEMENT_POLICY_PLATFORMS =
              T.let(
                :"Civic Engagement & Policy Platforms",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            INTERNATIONAL_DEVELOPMENT_HUMANITARIAN_AID =
              T.let(
                :"International Development & Humanitarian Aid",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            PHILANTHROPY_GRANTMAKING =
              T.let(
                :"Philanthropy & Grantmaking",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            NONPROFIT_OPERATIONS_FUNDRAISING_TOOLS =
              T.let(
                :"Nonprofit Operations & Fundraising Tools",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            PUBLIC_HEALTH_SOCIAL_SERVICES =
              T.let(
                :"Public Health & Social Services",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            EDUCATION_YOUTH_DEVELOPMENT_PROGRAMS =
              T.let(
                :"Education & Youth Development Programs",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            ENVIRONMENTAL_CLIMATE_ACTION_ORGANIZATIONS =
              T.let(
                :"Environmental & Climate Action Organizations",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            LEGAL_AID_SOCIAL_JUSTICE_ADVOCACY =
              T.let(
                :"Legal Aid & Social Justice Advocacy",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            MUNICIPAL_INFRASTRUCTURE_SERVICES =
              T.let(
                :"Municipal & Infrastructure Services",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            MANUFACTURING_INDUSTRIAL_AUTOMATION =
              T.let(
                :"Manufacturing & Industrial Automation",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            ENERGY_PRODUCTION_OIL_GAS_NUCLEAR =
              T.let(
                :"Energy Production (Oil, Gas, Nuclear)",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            RENEWABLE_ENERGY_CLEANTECH =
              T.let(
                :"Renewable Energy & Cleantech",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            UTILITIES_GRID_INFRASTRUCTURE =
              T.let(
                :"Utilities & Grid Infrastructure",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            INDUSTRIAL_IO_T_MONITORING_SYSTEMS =
              T.let(
                :"Industrial IoT & Monitoring Systems",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            CONSTRUCTION_HEAVY_EQUIPMENT =
              T.let(
                :"Construction & Heavy Equipment",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            MINING_NATURAL_RESOURCES =
              T.let(
                :"Mining & Natural Resources",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            ENVIRONMENTAL_ENGINEERING_SUSTAINABILITY =
              T.let(
                :"Environmental Engineering & Sustainability",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            ENERGY_STORAGE_BATTERY_TECHNOLOGY =
              T.let(
                :"Energy Storage & Battery Technology",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            AUTOMOTIVE_OE_MS_VEHICLE_MANUFACTURING =
              T.let(
                :"Automotive OEMs & Vehicle Manufacturing",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            ELECTRIC_VEHICLES_E_VS_CHARGING_INFRASTRUCTURE =
              T.let(
                :"Electric Vehicles (EVs) & Charging Infrastructure",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            MOBILITY_AS_A_SERVICE_MAA_S =
              T.let(
                :"Mobility-as-a-Service (MaaS)",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            FLEET_MANAGEMENT =
              T.let(
                :"Fleet Management",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            PUBLIC_TRANSIT_URBAN_MOBILITY =
              T.let(
                :"Public Transit & Urban Mobility",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            AUTONOMOUS_VEHICLES_ADAS =
              T.let(
                :"Autonomous Vehicles & ADAS",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            AFTERMARKET_PARTS_SERVICES =
              T.let(
                :"Aftermarket Parts & Services",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            TELEMATICS_VEHICLE_CONNECTIVITY =
              T.let(
                :"Telematics & Vehicle Connectivity",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            AVIATION_AEROSPACE_TRANSPORT =
              T.let(
                :"Aviation & Aerospace Transport",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            MARITIME_SHIPPING =
              T.let(
                :"Maritime Shipping",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            FITNESS_WELLNESS =
              T.let(
                :"Fitness & Wellness",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            BEAUTY_PERSONAL_CARE =
              T.let(
                :"Beauty & Personal Care",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            HOME_LIVING =
              T.let(
                :"Home & Living",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            DATING_RELATIONSHIPS =
              T.let(
                :"Dating & Relationships",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            HOBBIES_CRAFTS_DIY =
              T.let(
                :"Hobbies, Crafts & DIY",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            OUTDOOR_RECREATIONAL_GEAR =
              T.let(
                :"Outdoor & Recreational Gear",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            EVENTS_EXPERIENCES_TICKETING_PLATFORMS =
              T.let(
                :"Events, Experiences & Ticketing Platforms",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            DESIGNER_LUXURY_APPAREL =
              T.let(
                :"Designer & Luxury Apparel",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            ACCESSORIES_JEWELRY_WATCHES =
              T.let(
                :"Accessories, Jewelry & Watches",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            FOOTWEAR_LEATHER_GOODS =
              T.let(
                :"Footwear & Leather Goods",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            BEAUTY_FRAGRANCE_SKINCARE =
              T.let(
                :"Beauty, Fragrance & Skincare",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            FASHION_MARKETPLACES_RETAIL_PLATFORMS =
              T.let(
                :"Fashion Marketplaces & Retail Platforms",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            SUSTAINABLE_ETHICAL_FASHION =
              T.let(
                :"Sustainable & Ethical Fashion",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            RESALE_VINTAGE_CIRCULAR_FASHION =
              T.let(
                :"Resale, Vintage & Circular Fashion",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            FASHION_TECH_VIRTUAL_TRY_ONS =
              T.let(
                :"Fashion Tech & Virtual Try-Ons",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            STREETWEAR_EMERGING_LUXURY =
              T.let(
                :"Streetwear & Emerging Luxury",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            COUTURE_MADE_TO_MEASURE =
              T.let(
                :"Couture & Made-to-Measure",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            NEWS_PUBLISHING_JOURNALISM =
              T.let(
                :"News Publishing & Journalism",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            ADVERTISING_ADTECH_MEDIA_BUYING =
              T.let(
                :"Advertising, Adtech & Media Buying",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            DIGITAL_MEDIA_CONTENT_PLATFORMS =
              T.let(
                :"Digital Media & Content Platforms",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            BROADCASTING_TV_RADIO =
              T.let(
                :"Broadcasting (TV & Radio)",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            PODCASTING_AUDIO_MEDIA =
              T.let(
                :"Podcasting & Audio Media",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            NEWS_AGGREGATORS_CURATION_TOOLS =
              T.let(
                :"News Aggregators & Curation Tools",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            INDEPENDENT_CREATOR_LED_MEDIA =
              T.let(
                :"Independent & Creator-Led Media",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            NEWSLETTERS_SUBSTACK_STYLE_PLATFORMS =
              T.let(
                :"Newsletters & Substack-Style Platforms",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            POLITICAL_INVESTIGATIVE_MEDIA =
              T.let(
                :"Political & Investigative Media",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            TRADE_NICHE_PUBLICATIONS =
              T.let(
                :"Trade & Niche Publications",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            MEDIA_MONITORING_ANALYTICS =
              T.let(
                :"Media Monitoring & Analytics",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            PROFESSIONAL_TEAMS_LEAGUES =
              T.let(
                :"Professional Teams & Leagues",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            SPORTS_MEDIA_BROADCASTING =
              T.let(
                :"Sports Media & Broadcasting",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            SPORTS_BETTING_FANTASY_SPORTS =
              T.let(
                :"Sports Betting & Fantasy Sports",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            FITNESS_ATHLETIC_TRAINING_PLATFORMS =
              T.let(
                :"Fitness & Athletic Training Platforms",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            SPORTSWEAR_EQUIPMENT =
              T.let(
                :"Sportswear & Equipment",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            ESPORTS_COMPETITIVE_GAMING =
              T.let(
                :"Esports & Competitive Gaming",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            SPORTS_VENUES_EVENT_MANAGEMENT =
              T.let(
                :"Sports Venues & Event Management",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            ATHLETE_MANAGEMENT_TALENT_AGENCIES =
              T.let(
                :"Athlete Management & Talent Agencies",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            SPORTS_TECH_PERFORMANCE_ANALYTICS =
              T.let(
                :"Sports Tech & Performance Analytics",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            YOUTH_AMATEUR_COLLEGIATE_SPORTS =
              T.let(
                :"Youth, Amateur & Collegiate Sports",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            REAL_ESTATE_MARKETPLACES =
              T.let(
                :"Real Estate Marketplaces",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            PROPERTY_MANAGEMENT_SOFTWARE =
              T.let(
                :"Property Management Software",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            RENTAL_PLATFORMS =
              T.let(
                :"Rental Platforms",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            MORTGAGE_LENDING_TECH =
              T.let(
                :"Mortgage & Lending Tech",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            REAL_ESTATE_INVESTMENT_PLATFORMS =
              T.let(
                :"Real Estate Investment Platforms",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            LAW_FIRMS_LEGAL_SERVICES =
              T.let(
                :"Law Firms & Legal Services",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            LEGAL_TECH_AUTOMATION =
              T.let(
                :"Legal Tech & Automation",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            REGULATORY_COMPLIANCE =
              T.let(
                :"Regulatory Compliance",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            E_DISCOVERY_LITIGATION_TOOLS =
              T.let(
                :"E-Discovery & Litigation Tools",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            CONTRACT_MANAGEMENT =
              T.let(
                :"Contract Management",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            GOVERNANCE_RISK_COMPLIANCE_GRC =
              T.let(
                :"Governance, Risk & Compliance (GRC)",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            IP_TRADEMARK_MANAGEMENT =
              T.let(
                :"IP & Trademark Management",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            LEGAL_RESEARCH_INTELLIGENCE =
              T.let(
                :"Legal Research & Intelligence",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            COMPLIANCE_TRAINING_CERTIFICATION =
              T.let(
                :"Compliance Training & Certification",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            WHISTLEBLOWER_ETHICS_REPORTING =
              T.let(
                :"Whistleblower & Ethics Reporting",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            MOBILE_WIRELESS_NETWORKS_3_G_4_G_5_G =
              T.let(
                :"Mobile & Wireless Networks (3G/4G/5G)",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            BROADBAND_FIBER_INTERNET =
              T.let(
                :"Broadband & Fiber Internet",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            SATELLITE_SPACE_BASED_COMMUNICATIONS =
              T.let(
                :"Satellite & Space-Based Communications",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            NETWORK_EQUIPMENT_INFRASTRUCTURE =
              T.let(
                :"Network Equipment & Infrastructure",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            TELECOM_BILLING_OSS_BSS_SYSTEMS =
              T.let(
                :"Telecom Billing & OSS/BSS Systems",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            VO_IP_UNIFIED_COMMUNICATIONS =
              T.let(
                :"VoIP & Unified Communications",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            INTERNET_SERVICE_PROVIDERS_IS_PS =
              T.let(
                :"Internet Service Providers (ISPs)",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            EDGE_COMPUTING_NETWORK_VIRTUALIZATION =
              T.let(
                :"Edge Computing & Network Virtualization",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            IO_T_CONNECTIVITY_PLATFORMS =
              T.let(
                :"IoT Connectivity Platforms",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            PRECISION_AGRICULTURE_AG_TECH =
              T.let(
                :"Precision Agriculture & AgTech",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            CROP_LIVESTOCK_PRODUCTION =
              T.let(
                :"Crop & Livestock Production",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            FOOD_BEVERAGE_MANUFACTURING_PROCESSING =
              T.let(
                :"Food & Beverage Manufacturing & Processing",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            FOOD_DISTRIBUTION =
              T.let(
                :"Food Distribution",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            RESTAURANTS_FOOD_SERVICE =
              T.let(
                :"Restaurants & Food Service",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            AGRICULTURAL_INPUTS_EQUIPMENT =
              T.let(
                :"Agricultural Inputs & Equipment",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            SUSTAINABLE_REGENERATIVE_AGRICULTURE =
              T.let(
                :"Sustainable & Regenerative Agriculture",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            SEAFOOD_AQUACULTURE =
              T.let(
                :"Seafood & Aquaculture",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            MANAGEMENT_CONSULTING =
              T.let(
                :"Management Consulting",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            MARKETING_ADVERTISING_AGENCIES =
              T.let(
                :"Marketing & Advertising Agencies",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            DESIGN_BRANDING_CREATIVE_STUDIOS =
              T.let(
                :"Design, Branding & Creative Studios",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            IT_SERVICES_MANAGED_SERVICES =
              T.let(
                :"IT Services & Managed Services",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            STAFFING_RECRUITING_TALENT =
              T.let(
                :"Staffing, Recruiting & Talent",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            ACCOUNTING_TAX_FIRMS =
              T.let(
                :"Accounting & Tax Firms",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            PUBLIC_RELATIONS_COMMUNICATIONS =
              T.let(
                :"Public Relations & Communications",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            BUSINESS_PROCESS_OUTSOURCING_BPO =
              T.let(
                :"Business Process Outsourcing (BPO)",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            PROFESSIONAL_TRAINING_COACHING =
              T.let(
                :"Professional Training & Coaching",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            SPECIALTY_CHEMICALS =
              T.let(
                :"Specialty Chemicals",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            COMMODITY_PETROCHEMICALS =
              T.let(
                :"Commodity & Petrochemicals",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            POLYMERS_PLASTICS_RUBBER =
              T.let(
                :"Polymers, Plastics & Rubber",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            COATINGS_ADHESIVES_SEALANTS =
              T.let(
                :"Coatings, Adhesives & Sealants",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            INDUSTRIAL_GASES =
              T.let(
                :"Industrial Gases",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            ADVANCED_MATERIALS_COMPOSITES =
              T.let(
                :"Advanced Materials & Composites",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            BATTERY_MATERIALS_ENERGY_STORAGE =
              T.let(
                :"Battery Materials & Energy Storage",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            ELECTRONIC_MATERIALS_SEMICONDUCTOR_CHEMICALS =
              T.let(
                :"Electronic Materials & Semiconductor Chemicals",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            AGROCHEMICALS_FERTILIZERS =
              T.let(
                :"Agrochemicals & Fertilizers",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            FREIGHT_TRANSPORTATION_TECH =
              T.let(
                :"Freight & Transportation Tech",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            LAST_MILE_DELIVERY =
              T.let(
                :"Last-Mile Delivery",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            WAREHOUSE_AUTOMATION =
              T.let(
                :"Warehouse Automation",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            SUPPLY_CHAIN_VISIBILITY_PLATFORMS =
              T.let(
                :"Supply Chain Visibility Platforms",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            LOGISTICS_MARKETPLACES =
              T.let(
                :"Logistics Marketplaces",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            SHIPPING_FREIGHT_FORWARDING =
              T.let(
                :"Shipping & Freight Forwarding",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            COLD_CHAIN_LOGISTICS =
              T.let(
                :"Cold Chain Logistics",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            REVERSE_LOGISTICS_RETURNS =
              T.let(
                :"Reverse Logistics & Returns",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            CROSS_BORDER_TRADE_TECH =
              T.let(
                :"Cross-Border Trade Tech",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            TRANSPORTATION_MANAGEMENT_SYSTEMS_TMS =
              T.let(
                :"Transportation Management Systems (TMS)",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            HOTELS_ACCOMMODATION =
              T.let(
                :"Hotels & Accommodation",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            VACATION_RENTALS_SHORT_TERM_STAYS =
              T.let(
                :"Vacation Rentals & Short-Term Stays",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            RESTAURANT_TECH_MANAGEMENT =
              T.let(
                :"Restaurant Tech & Management",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            TRAVEL_BOOKING_PLATFORMS =
              T.let(
                :"Travel Booking Platforms",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            TOURISM_EXPERIENCES_ACTIVITIES =
              T.let(
                :"Tourism Experiences & Activities",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            CRUISE_LINES_MARINE_TOURISM =
              T.let(
                :"Cruise Lines & Marine Tourism",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            HOSPITALITY_MANAGEMENT_SYSTEMS =
              T.let(
                :"Hospitality Management Systems",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            EVENT_VENUE_MANAGEMENT =
              T.let(
                :"Event & Venue Management",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            CORPORATE_TRAVEL_MANAGEMENT =
              T.let(
                :"Corporate Travel Management",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            TRAVEL_INSURANCE_PROTECTION =
              T.let(
                :"Travel Insurance & Protection",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            CONSTRUCTION_MANAGEMENT_SOFTWARE =
              T.let(
                :"Construction Management Software",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            BIM_CAD_DESIGN_TOOLS =
              T.let(
                :"BIM/CAD & Design Tools",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            CONSTRUCTION_MARKETPLACES =
              T.let(
                :"Construction Marketplaces",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            EQUIPMENT_RENTAL_MANAGEMENT =
              T.let(
                :"Equipment Rental & Management",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            BUILDING_MATERIALS_PROCUREMENT =
              T.let(
                :"Building Materials & Procurement",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            CONSTRUCTION_WORKFORCE_MANAGEMENT =
              T.let(
                :"Construction Workforce Management",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            PROJECT_ESTIMATION_BIDDING =
              T.let(
                :"Project Estimation & Bidding",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            MODULAR_PREFAB_CONSTRUCTION =
              T.let(
                :"Modular & Prefab Construction",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            CONSTRUCTION_SAFETY_COMPLIANCE =
              T.let(
                :"Construction Safety & Compliance",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            SMART_BUILDING_TECHNOLOGY =
              T.let(
                :"Smart Building Technology",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            FOOD_BEVERAGE_CPG =
              T.let(
                :"Food & Beverage CPG",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            HOME_PERSONAL_CARE_CPG =
              T.let(
                :"Home & Personal Care CPG",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            CPG_ANALYTICS_INSIGHTS =
              T.let(
                :"CPG Analytics & Insights",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            DIRECT_TO_CONSUMER_CPG_BRANDS =
              T.let(
                :"Direct-to-Consumer CPG Brands",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            CPG_SUPPLY_CHAIN_DISTRIBUTION =
              T.let(
                :"CPG Supply Chain & Distribution",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            PRIVATE_LABEL_MANUFACTURING =
              T.let(
                :"Private Label Manufacturing",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            CPG_RETAIL_INTELLIGENCE =
              T.let(
                :"CPG Retail Intelligence",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            SUSTAINABLE_CPG_PACKAGING =
              T.let(
                :"Sustainable CPG & Packaging",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            BEAUTY_COSMETICS_CPG =
              T.let(
                :"Beauty & Cosmetics CPG",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )
            HEALTH_WELLNESS_CPG =
              T.let(
                :"Health & Wellness CPG",
                ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  ContextDev::Models::BrandLookupResponse::Brand::Industry::Subindustry::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class Links < ContextDev::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                ContextDev::Models::BrandLookupResponse::Brand::Links,
                ContextDev::Internal::AnyHash
              )
            end

          # URL of the blog or newsroom.
          sig { returns(T.nilable(String)) }
          attr_accessor :blog

          # URL of the careers page.
          sig { returns(T.nilable(String)) }
          attr_accessor :careers

          # URL of the contact page.
          sig { returns(T.nilable(String)) }
          attr_accessor :contact

          # URL of the pricing page.
          sig { returns(T.nilable(String)) }
          attr_accessor :pricing

          # URL of the privacy policy.
          sig { returns(T.nilable(String)) }
          attr_accessor :privacy

          # URL of the terms of service.
          sig { returns(T.nilable(String)) }
          attr_accessor :terms

          # Key pages on the brand's website.
          sig do
            params(
              blog: T.nilable(String),
              careers: T.nilable(String),
              contact: T.nilable(String),
              pricing: T.nilable(String),
              privacy: T.nilable(String),
              terms: T.nilable(String)
            ).returns(T.attached_class)
          end
          def self.new(
            # URL of the blog or newsroom.
            blog:,
            # URL of the careers page.
            careers:,
            # URL of the contact page.
            contact:,
            # URL of the pricing page.
            pricing:,
            # URL of the privacy policy.
            privacy:,
            # URL of the terms of service.
            terms:
          )
          end

          sig do
            override.returns(
              {
                blog: T.nilable(String),
                careers: T.nilable(String),
                contact: T.nilable(String),
                pricing: T.nilable(String),
                privacy: T.nilable(String),
                terms: T.nilable(String)
              }
            )
          end
          def to_hash
          end
        end

        class Logo < ContextDev::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                ContextDev::Models::BrandLookupResponse::Brand::Logo,
                ContextDev::Internal::AnyHash
              )
            end

          # Image to place on a dark background.
          sig do
            returns(
              T.nilable(
                ContextDev::Models::BrandLookupResponse::Brand::Logo::Dark
              )
            )
          end
          attr_reader :dark

          sig do
            params(
              dark:
                T.nilable(
                  ContextDev::Models::BrandLookupResponse::Brand::Logo::Dark::OrHash
                )
            ).void
          end
          attr_writer :dark

          # Image to place on a light background.
          sig do
            returns(
              T.nilable(
                ContextDev::Models::BrandLookupResponse::Brand::Logo::Light
              )
            )
          end
          attr_reader :light

          sig do
            params(
              light:
                T.nilable(
                  ContextDev::Models::BrandLookupResponse::Brand::Logo::Light::OrHash
                )
            ).void
          end
          attr_writer :light

          # Best wide logo for each background.
          sig do
            params(
              dark:
                T.nilable(
                  ContextDev::Models::BrandLookupResponse::Brand::Logo::Dark::OrHash
                ),
              light:
                T.nilable(
                  ContextDev::Models::BrandLookupResponse::Brand::Logo::Light::OrHash
                )
            ).returns(T.attached_class)
          end
          def self.new(
            # Image to place on a dark background.
            dark:,
            # Image to place on a light background.
            light:
          )
          end

          sig do
            override.returns(
              {
                dark:
                  T.nilable(
                    ContextDev::Models::BrandLookupResponse::Brand::Logo::Dark
                  ),
                light:
                  T.nilable(
                    ContextDev::Models::BrandLookupResponse::Brand::Logo::Light
                  )
              }
            )
          end
          def to_hash
          end

          class Dark < ContextDev::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  ContextDev::Models::BrandLookupResponse::Brand::Logo::Dark,
                  ContextDev::Internal::AnyHash
                )
              end

            # Height, in pixels.
            sig { returns(Integer) }
            attr_accessor :height

            # URL of the hosted image.
            sig { returns(String) }
            attr_accessor :url

            # Width, in pixels.
            sig { returns(Integer) }
            attr_accessor :width

            # Image to place on a dark background.
            sig do
              params(height: Integer, url: String, width: Integer).returns(
                T.attached_class
              )
            end
            def self.new(
              # Height, in pixels.
              height:,
              # URL of the hosted image.
              url:,
              # Width, in pixels.
              width:
            )
            end

            sig do
              override.returns({ height: Integer, url: String, width: Integer })
            end
            def to_hash
            end
          end

          class Light < ContextDev::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  ContextDev::Models::BrandLookupResponse::Brand::Logo::Light,
                  ContextDev::Internal::AnyHash
                )
              end

            # Height, in pixels.
            sig { returns(Integer) }
            attr_accessor :height

            # URL of the hosted image.
            sig { returns(String) }
            attr_accessor :url

            # Width, in pixels.
            sig { returns(Integer) }
            attr_accessor :width

            # Image to place on a light background.
            sig do
              params(height: Integer, url: String, width: Integer).returns(
                T.attached_class
              )
            end
            def self.new(
              # Height, in pixels.
              height:,
              # URL of the hosted image.
              url:,
              # Width, in pixels.
              width:
            )
            end

            sig do
              override.returns({ height: Integer, url: String, width: Integer })
            end
            def to_hash
            end
          end
        end

        class Socials < ContextDev::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                ContextDev::Models::BrandLookupResponse::Brand::Socials,
                ContextDev::Internal::AnyHash
              )
            end

          sig { returns(T.nilable(String)) }
          attr_reader :appstore

          sig { params(appstore: String).void }
          attr_writer :appstore

          sig { returns(T.nilable(String)) }
          attr_reader :behance

          sig { params(behance: String).void }
          attr_writer :behance

          sig { returns(T.nilable(String)) }
          attr_reader :crunchbase

          sig { params(crunchbase: String).void }
          attr_writer :crunchbase

          sig { returns(T.nilable(String)) }
          attr_reader :discord

          sig { params(discord: String).void }
          attr_writer :discord

          sig { returns(T.nilable(String)) }
          attr_reader :dribbble

          sig { params(dribbble: String).void }
          attr_writer :dribbble

          sig { returns(T.nilable(String)) }
          attr_reader :facebook

          sig { params(facebook: String).void }
          attr_writer :facebook

          sig { returns(T.nilable(String)) }
          attr_reader :flickr

          sig { params(flickr: String).void }
          attr_writer :flickr

          sig { returns(T.nilable(String)) }
          attr_reader :giphy

          sig { params(giphy: String).void }
          attr_writer :giphy

          sig { returns(T.nilable(String)) }
          attr_reader :github

          sig { params(github: String).void }
          attr_writer :github

          sig { returns(T.nilable(String)) }
          attr_reader :imdb

          sig { params(imdb: String).void }
          attr_writer :imdb

          sig { returns(T.nilable(String)) }
          attr_reader :instagram

          sig { params(instagram: String).void }
          attr_writer :instagram

          sig { returns(T.nilable(String)) }
          attr_reader :line

          sig { params(line: String).void }
          attr_writer :line

          sig { returns(T.nilable(String)) }
          attr_reader :linkedin

          sig { params(linkedin: String).void }
          attr_writer :linkedin

          sig { returns(T.nilable(String)) }
          attr_reader :medium

          sig { params(medium: String).void }
          attr_writer :medium

          sig { returns(T.nilable(String)) }
          attr_reader :pinterest

          sig { params(pinterest: String).void }
          attr_writer :pinterest

          sig { returns(T.nilable(String)) }
          attr_reader :playstore

          sig { params(playstore: String).void }
          attr_writer :playstore

          sig { returns(T.nilable(String)) }
          attr_reader :producthunt

          sig { params(producthunt: String).void }
          attr_writer :producthunt

          sig { returns(T.nilable(String)) }
          attr_reader :reddit

          sig { params(reddit: String).void }
          attr_writer :reddit

          sig { returns(T.nilable(String)) }
          attr_reader :snapchat

          sig { params(snapchat: String).void }
          attr_writer :snapchat

          sig { returns(T.nilable(String)) }
          attr_reader :soundcloud

          sig { params(soundcloud: String).void }
          attr_writer :soundcloud

          sig { returns(T.nilable(String)) }
          attr_reader :spotify

          sig { params(spotify: String).void }
          attr_writer :spotify

          sig { returns(T.nilable(String)) }
          attr_reader :telegram

          sig { params(telegram: String).void }
          attr_writer :telegram

          sig { returns(T.nilable(String)) }
          attr_reader :tiktok

          sig { params(tiktok: String).void }
          attr_writer :tiktok

          sig { returns(T.nilable(String)) }
          attr_reader :tripadvisor

          sig { params(tripadvisor: String).void }
          attr_writer :tripadvisor

          sig { returns(T.nilable(String)) }
          attr_reader :tumblr

          sig { params(tumblr: String).void }
          attr_writer :tumblr

          sig { returns(T.nilable(String)) }
          attr_reader :twitch

          sig { params(twitch: String).void }
          attr_writer :twitch

          sig { returns(T.nilable(String)) }
          attr_reader :vimeo

          sig { params(vimeo: String).void }
          attr_writer :vimeo

          sig { returns(T.nilable(String)) }
          attr_reader :whatsapp

          sig { params(whatsapp: String).void }
          attr_writer :whatsapp

          sig { returns(T.nilable(String)) }
          attr_reader :x

          sig { params(x: String).void }
          attr_writer :x

          sig { returns(T.nilable(String)) }
          attr_reader :yelp

          sig { params(yelp: String).void }
          attr_writer :yelp

          sig { returns(T.nilable(String)) }
          attr_reader :youtube

          sig { params(youtube: String).void }
          attr_writer :youtube

          # Social profile URLs by platform. Only platforms the brand is on are present.
          sig do
            params(
              appstore: String,
              behance: String,
              crunchbase: String,
              discord: String,
              dribbble: String,
              facebook: String,
              flickr: String,
              giphy: String,
              github: String,
              imdb: String,
              instagram: String,
              line: String,
              linkedin: String,
              medium: String,
              pinterest: String,
              playstore: String,
              producthunt: String,
              reddit: String,
              snapchat: String,
              soundcloud: String,
              spotify: String,
              telegram: String,
              tiktok: String,
              tripadvisor: String,
              tumblr: String,
              twitch: String,
              vimeo: String,
              whatsapp: String,
              x: String,
              yelp: String,
              youtube: String
            ).returns(T.attached_class)
          end
          def self.new(
            appstore: nil,
            behance: nil,
            crunchbase: nil,
            discord: nil,
            dribbble: nil,
            facebook: nil,
            flickr: nil,
            giphy: nil,
            github: nil,
            imdb: nil,
            instagram: nil,
            line: nil,
            linkedin: nil,
            medium: nil,
            pinterest: nil,
            playstore: nil,
            producthunt: nil,
            reddit: nil,
            snapchat: nil,
            soundcloud: nil,
            spotify: nil,
            telegram: nil,
            tiktok: nil,
            tripadvisor: nil,
            tumblr: nil,
            twitch: nil,
            vimeo: nil,
            whatsapp: nil,
            x: nil,
            yelp: nil,
            youtube: nil
          )
          end

          sig do
            override.returns(
              {
                appstore: String,
                behance: String,
                crunchbase: String,
                discord: String,
                dribbble: String,
                facebook: String,
                flickr: String,
                giphy: String,
                github: String,
                imdb: String,
                instagram: String,
                line: String,
                linkedin: String,
                medium: String,
                pinterest: String,
                playstore: String,
                producthunt: String,
                reddit: String,
                snapchat: String,
                soundcloud: String,
                spotify: String,
                telegram: String,
                tiktok: String,
                tripadvisor: String,
                tumblr: String,
                twitch: String,
                vimeo: String,
                whatsapp: String,
                x: String,
                yelp: String,
                youtube: String
              }
            )
          end
          def to_hash
          end
        end

        class Stock < ContextDev::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                ContextDev::Models::BrandLookupResponse::Brand::Stock,
                ContextDev::Internal::AnyHash
              )
            end

          # Exchange the stock trades on.
          sig { returns(String) }
          attr_accessor :exchange

          # Stock ticker symbol.
          sig { returns(String) }
          attr_accessor :ticker

          # Stock listing. `null` when the company is not publicly traded.
          sig do
            params(exchange: String, ticker: String).returns(T.attached_class)
          end
          def self.new(
            # Exchange the stock trades on.
            exchange:,
            # Stock ticker symbol.
            ticker:
          )
          end

          sig { override.returns({ exchange: String, ticker: String }) }
          def to_hash
          end
        end

        class Styleguide < ContextDev::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                ContextDev::Models::BrandLookupResponse::Brand::Styleguide,
                ContextDev::Internal::AnyHash
              )
            end

          # Component styles.
          sig do
            returns(
              ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Components
            )
          end
          attr_reader :components

          sig do
            params(
              components:
                ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Components::OrHash
            ).void
          end
          attr_writer :components

          # Whether the website is mainly light or dark.
          sig do
            returns(
              ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Mode::TaggedSymbol
            )
          end
          attr_accessor :mode

          # Box shadow scale, plus the inset shadow.
          sig do
            returns(
              ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Shadows
            )
          end
          attr_reader :shadows

          sig do
            params(
              shadows:
                ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Shadows::OrHash
            ).void
          end
          attr_writer :shadows

          # Spacing scale.
          sig do
            returns(
              T.nilable(
                ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Spacing
              )
            )
          end
          attr_reader :spacing

          sig do
            params(
              spacing:
                T.nilable(
                  ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Spacing::OrHash
                )
            ).void
          end
          attr_writer :spacing

          # Heading and paragraph styles.
          sig do
            returns(
              ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Typography
            )
          end
          attr_reader :typography

          sig do
            params(
              typography:
                ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Typography::OrHash
            ).void
          end
          attr_writer :typography

          # Styles measured on the live website. `null` when the website couldn't be read,
          # or for any style it doesn't use.
          sig do
            params(
              components:
                ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Components::OrHash,
              mode:
                ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Mode::OrSymbol,
              shadows:
                ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Shadows::OrHash,
              spacing:
                T.nilable(
                  ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Spacing::OrHash
                ),
              typography:
                ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Typography::OrHash
            ).returns(T.attached_class)
          end
          def self.new(
            # Component styles.
            components:,
            # Whether the website is mainly light or dark.
            mode:,
            # Box shadow scale, plus the inset shadow.
            shadows:,
            # Spacing scale.
            spacing:,
            # Heading and paragraph styles.
            typography:
          )
          end

          sig do
            override.returns(
              {
                components:
                  ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Components,
                mode:
                  ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Mode::TaggedSymbol,
                shadows:
                  ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Shadows,
                spacing:
                  T.nilable(
                    ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Spacing
                  ),
                typography:
                  ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Typography
              }
            )
          end
          def to_hash
          end

          class Components < ContextDev::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Components,
                  ContextDev::Internal::AnyHash
                )
              end

            # Button and text link styles.
            sig do
              returns(
                ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Components::Button
              )
            end
            attr_reader :button

            sig do
              params(
                button:
                  ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Components::Button::OrHash
              ).void
            end
            attr_writer :button

            # Card style.
            sig do
              returns(
                T.nilable(
                  ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Components::Card
                )
              )
            end
            attr_reader :card

            sig do
              params(
                card:
                  T.nilable(
                    ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Components::Card::OrHash
                  )
              ).void
            end
            attr_writer :card

            # Component styles.
            sig do
              params(
                button:
                  ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Components::Button::OrHash,
                card:
                  T.nilable(
                    ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Components::Card::OrHash
                  )
              ).returns(T.attached_class)
            end
            def self.new(
              # Button and text link styles.
              button:,
              # Card style.
              card:
            )
            end

            sig do
              override.returns(
                {
                  button:
                    ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Components::Button,
                  card:
                    T.nilable(
                      ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Components::Card
                    )
                }
              )
            end
            def to_hash
            end

            class Button < ContextDev::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Components::Button,
                    ContextDev::Internal::AnyHash
                  )
                end

              sig do
                returns(
                  T.nilable(
                    ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Components::Button::Link
                  )
                )
              end
              attr_reader :link

              sig do
                params(
                  link:
                    T.nilable(
                      ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Components::Button::Link::OrHash
                    )
                ).void
              end
              attr_writer :link

              sig do
                returns(
                  T.nilable(
                    ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Components::Button::Primary
                  )
                )
              end
              attr_reader :primary

              sig do
                params(
                  primary:
                    T.nilable(
                      ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Components::Button::Primary::OrHash
                    )
                ).void
              end
              attr_writer :primary

              sig do
                returns(
                  T.nilable(
                    ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Components::Button::Secondary
                  )
                )
              end
              attr_reader :secondary

              sig do
                params(
                  secondary:
                    T.nilable(
                      ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Components::Button::Secondary::OrHash
                    )
                ).void
              end
              attr_writer :secondary

              # Button and text link styles.
              sig do
                params(
                  link:
                    T.nilable(
                      ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Components::Button::Link::OrHash
                    ),
                  primary:
                    T.nilable(
                      ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Components::Button::Primary::OrHash
                    ),
                  secondary:
                    T.nilable(
                      ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Components::Button::Secondary::OrHash
                    )
                ).returns(T.attached_class)
              end
              def self.new(link:, primary:, secondary:)
              end

              sig do
                override.returns(
                  {
                    link:
                      T.nilable(
                        ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Components::Button::Link
                      ),
                    primary:
                      T.nilable(
                        ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Components::Button::Primary
                      ),
                    secondary:
                      T.nilable(
                        ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Components::Button::Secondary
                      )
                  }
                )
              end
              def to_hash
              end

              class Link < ContextDev::Internal::Type::BaseModel
                OrHash =
                  T.type_alias do
                    T.any(
                      ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Components::Button::Link,
                      ContextDev::Internal::AnyHash
                    )
                  end

                sig { returns(String) }
                attr_accessor :background_color

                sig { returns(String) }
                attr_accessor :border_color

                sig { returns(String) }
                attr_accessor :border_radius

                sig { returns(String) }
                attr_accessor :border_style

                sig { returns(String) }
                attr_accessor :border_width

                sig { returns(String) }
                attr_accessor :box_shadow

                # Text color.
                sig { returns(String) }
                attr_accessor :color

                # Ready-to-use CSS declarations for this style.
                sig { returns(String) }
                attr_accessor :css

                # Full font stack, in order.
                sig { returns(T::Array[String]) }
                attr_accessor :font_fallbacks

                # First font in the stack.
                sig { returns(String) }
                attr_accessor :font_family

                sig { returns(String) }
                attr_accessor :font_size

                sig { returns(Float) }
                attr_accessor :font_weight

                sig { returns(String) }
                attr_accessor :min_height

                sig { returns(String) }
                attr_accessor :min_width

                sig { returns(String) }
                attr_accessor :padding

                sig { returns(String) }
                attr_accessor :text_decoration

                # Underline color, when it differs from the text color.
                sig { returns(T.nilable(String)) }
                attr_accessor :text_decoration_color

                sig do
                  params(
                    background_color: String,
                    border_color: String,
                    border_radius: String,
                    border_style: String,
                    border_width: String,
                    box_shadow: String,
                    color: String,
                    css: String,
                    font_fallbacks: T::Array[String],
                    font_family: String,
                    font_size: String,
                    font_weight: Float,
                    min_height: String,
                    min_width: String,
                    padding: String,
                    text_decoration: String,
                    text_decoration_color: T.nilable(String)
                  ).returns(T.attached_class)
                end
                def self.new(
                  background_color:,
                  border_color:,
                  border_radius:,
                  border_style:,
                  border_width:,
                  box_shadow:,
                  # Text color.
                  color:,
                  # Ready-to-use CSS declarations for this style.
                  css:,
                  # Full font stack, in order.
                  font_fallbacks:,
                  # First font in the stack.
                  font_family:,
                  font_size:,
                  font_weight:,
                  min_height:,
                  min_width:,
                  padding:,
                  text_decoration:,
                  # Underline color, when it differs from the text color.
                  text_decoration_color:
                )
                end

                sig do
                  override.returns(
                    {
                      background_color: String,
                      border_color: String,
                      border_radius: String,
                      border_style: String,
                      border_width: String,
                      box_shadow: String,
                      color: String,
                      css: String,
                      font_fallbacks: T::Array[String],
                      font_family: String,
                      font_size: String,
                      font_weight: Float,
                      min_height: String,
                      min_width: String,
                      padding: String,
                      text_decoration: String,
                      text_decoration_color: T.nilable(String)
                    }
                  )
                end
                def to_hash
                end
              end

              class Primary < ContextDev::Internal::Type::BaseModel
                OrHash =
                  T.type_alias do
                    T.any(
                      ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Components::Button::Primary,
                      ContextDev::Internal::AnyHash
                    )
                  end

                sig { returns(String) }
                attr_accessor :background_color

                sig { returns(String) }
                attr_accessor :border_color

                sig { returns(String) }
                attr_accessor :border_radius

                sig { returns(String) }
                attr_accessor :border_style

                sig { returns(String) }
                attr_accessor :border_width

                sig { returns(String) }
                attr_accessor :box_shadow

                # Text color.
                sig { returns(String) }
                attr_accessor :color

                # Ready-to-use CSS declarations for this style.
                sig { returns(String) }
                attr_accessor :css

                # Full font stack, in order.
                sig { returns(T::Array[String]) }
                attr_accessor :font_fallbacks

                # First font in the stack.
                sig { returns(String) }
                attr_accessor :font_family

                sig { returns(String) }
                attr_accessor :font_size

                sig { returns(Float) }
                attr_accessor :font_weight

                sig { returns(String) }
                attr_accessor :min_height

                sig { returns(String) }
                attr_accessor :min_width

                sig { returns(String) }
                attr_accessor :padding

                sig { returns(String) }
                attr_accessor :text_decoration

                # Underline color, when it differs from the text color.
                sig { returns(T.nilable(String)) }
                attr_accessor :text_decoration_color

                sig do
                  params(
                    background_color: String,
                    border_color: String,
                    border_radius: String,
                    border_style: String,
                    border_width: String,
                    box_shadow: String,
                    color: String,
                    css: String,
                    font_fallbacks: T::Array[String],
                    font_family: String,
                    font_size: String,
                    font_weight: Float,
                    min_height: String,
                    min_width: String,
                    padding: String,
                    text_decoration: String,
                    text_decoration_color: T.nilable(String)
                  ).returns(T.attached_class)
                end
                def self.new(
                  background_color:,
                  border_color:,
                  border_radius:,
                  border_style:,
                  border_width:,
                  box_shadow:,
                  # Text color.
                  color:,
                  # Ready-to-use CSS declarations for this style.
                  css:,
                  # Full font stack, in order.
                  font_fallbacks:,
                  # First font in the stack.
                  font_family:,
                  font_size:,
                  font_weight:,
                  min_height:,
                  min_width:,
                  padding:,
                  text_decoration:,
                  # Underline color, when it differs from the text color.
                  text_decoration_color:
                )
                end

                sig do
                  override.returns(
                    {
                      background_color: String,
                      border_color: String,
                      border_radius: String,
                      border_style: String,
                      border_width: String,
                      box_shadow: String,
                      color: String,
                      css: String,
                      font_fallbacks: T::Array[String],
                      font_family: String,
                      font_size: String,
                      font_weight: Float,
                      min_height: String,
                      min_width: String,
                      padding: String,
                      text_decoration: String,
                      text_decoration_color: T.nilable(String)
                    }
                  )
                end
                def to_hash
                end
              end

              class Secondary < ContextDev::Internal::Type::BaseModel
                OrHash =
                  T.type_alias do
                    T.any(
                      ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Components::Button::Secondary,
                      ContextDev::Internal::AnyHash
                    )
                  end

                sig { returns(String) }
                attr_accessor :background_color

                sig { returns(String) }
                attr_accessor :border_color

                sig { returns(String) }
                attr_accessor :border_radius

                sig { returns(String) }
                attr_accessor :border_style

                sig { returns(String) }
                attr_accessor :border_width

                sig { returns(String) }
                attr_accessor :box_shadow

                # Text color.
                sig { returns(String) }
                attr_accessor :color

                # Ready-to-use CSS declarations for this style.
                sig { returns(String) }
                attr_accessor :css

                # Full font stack, in order.
                sig { returns(T::Array[String]) }
                attr_accessor :font_fallbacks

                # First font in the stack.
                sig { returns(String) }
                attr_accessor :font_family

                sig { returns(String) }
                attr_accessor :font_size

                sig { returns(Float) }
                attr_accessor :font_weight

                sig { returns(String) }
                attr_accessor :min_height

                sig { returns(String) }
                attr_accessor :min_width

                sig { returns(String) }
                attr_accessor :padding

                sig { returns(String) }
                attr_accessor :text_decoration

                # Underline color, when it differs from the text color.
                sig { returns(T.nilable(String)) }
                attr_accessor :text_decoration_color

                sig do
                  params(
                    background_color: String,
                    border_color: String,
                    border_radius: String,
                    border_style: String,
                    border_width: String,
                    box_shadow: String,
                    color: String,
                    css: String,
                    font_fallbacks: T::Array[String],
                    font_family: String,
                    font_size: String,
                    font_weight: Float,
                    min_height: String,
                    min_width: String,
                    padding: String,
                    text_decoration: String,
                    text_decoration_color: T.nilable(String)
                  ).returns(T.attached_class)
                end
                def self.new(
                  background_color:,
                  border_color:,
                  border_radius:,
                  border_style:,
                  border_width:,
                  box_shadow:,
                  # Text color.
                  color:,
                  # Ready-to-use CSS declarations for this style.
                  css:,
                  # Full font stack, in order.
                  font_fallbacks:,
                  # First font in the stack.
                  font_family:,
                  font_size:,
                  font_weight:,
                  min_height:,
                  min_width:,
                  padding:,
                  text_decoration:,
                  # Underline color, when it differs from the text color.
                  text_decoration_color:
                )
                end

                sig do
                  override.returns(
                    {
                      background_color: String,
                      border_color: String,
                      border_radius: String,
                      border_style: String,
                      border_width: String,
                      box_shadow: String,
                      color: String,
                      css: String,
                      font_fallbacks: T::Array[String],
                      font_family: String,
                      font_size: String,
                      font_weight: Float,
                      min_height: String,
                      min_width: String,
                      padding: String,
                      text_decoration: String,
                      text_decoration_color: T.nilable(String)
                    }
                  )
                end
                def to_hash
                end
              end
            end

            class Card < ContextDev::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Components::Card,
                    ContextDev::Internal::AnyHash
                  )
                end

              sig { returns(String) }
              attr_accessor :background_color

              sig { returns(String) }
              attr_accessor :border_color

              sig { returns(String) }
              attr_accessor :border_radius

              sig { returns(String) }
              attr_accessor :border_style

              sig { returns(String) }
              attr_accessor :border_width

              sig { returns(String) }
              attr_accessor :box_shadow

              # Text color.
              sig { returns(String) }
              attr_accessor :color

              # Ready-to-use CSS declarations for this style.
              sig { returns(String) }
              attr_accessor :css

              sig { returns(String) }
              attr_accessor :padding

              # Card style.
              sig do
                params(
                  background_color: String,
                  border_color: String,
                  border_radius: String,
                  border_style: String,
                  border_width: String,
                  box_shadow: String,
                  color: String,
                  css: String,
                  padding: String
                ).returns(T.attached_class)
              end
              def self.new(
                background_color:,
                border_color:,
                border_radius:,
                border_style:,
                border_width:,
                box_shadow:,
                # Text color.
                color:,
                # Ready-to-use CSS declarations for this style.
                css:,
                padding:
              )
              end

              sig do
                override.returns(
                  {
                    background_color: String,
                    border_color: String,
                    border_radius: String,
                    border_style: String,
                    border_width: String,
                    box_shadow: String,
                    color: String,
                    css: String,
                    padding: String
                  }
                )
              end
              def to_hash
              end
            end
          end

          # Whether the website is mainly light or dark.
          module Mode
            extend ContextDev::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Mode
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            LIGHT =
              T.let(
                :light,
                ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Mode::TaggedSymbol
              )
            DARK =
              T.let(
                :dark,
                ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Mode::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Mode::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          class Shadows < ContextDev::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Shadows,
                  ContextDev::Internal::AnyHash
                )
              end

            sig { returns(T.nilable(String)) }
            attr_accessor :inner

            sig { returns(T.nilable(String)) }
            attr_accessor :lg

            sig { returns(T.nilable(String)) }
            attr_accessor :md

            sig { returns(T.nilable(String)) }
            attr_accessor :sm

            sig { returns(T.nilable(String)) }
            attr_accessor :xl

            # Box shadow scale, plus the inset shadow.
            sig do
              params(
                inner: T.nilable(String),
                lg: T.nilable(String),
                md: T.nilable(String),
                sm: T.nilable(String),
                xl: T.nilable(String)
              ).returns(T.attached_class)
            end
            def self.new(inner:, lg:, md:, sm:, xl:)
            end

            sig do
              override.returns(
                {
                  inner: T.nilable(String),
                  lg: T.nilable(String),
                  md: T.nilable(String),
                  sm: T.nilable(String),
                  xl: T.nilable(String)
                }
              )
            end
            def to_hash
            end
          end

          class Spacing < ContextDev::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Spacing,
                  ContextDev::Internal::AnyHash
                )
              end

            sig { returns(String) }
            attr_accessor :lg

            sig { returns(String) }
            attr_accessor :md

            sig { returns(String) }
            attr_accessor :sm

            sig { returns(String) }
            attr_accessor :xl

            sig { returns(String) }
            attr_accessor :xs

            # Spacing scale.
            sig do
              params(
                lg: String,
                md: String,
                sm: String,
                xl: String,
                xs: String
              ).returns(T.attached_class)
            end
            def self.new(lg:, md:, sm:, xl:, xs:)
            end

            sig do
              override.returns(
                { lg: String, md: String, sm: String, xl: String, xs: String }
              )
            end
            def to_hash
            end
          end

          class Typography < ContextDev::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Typography,
                  ContextDev::Internal::AnyHash
                )
              end

            sig do
              returns(
                T.nilable(
                  ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Typography::H1
                )
              )
            end
            attr_reader :h1

            sig do
              params(
                h1:
                  T.nilable(
                    ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Typography::H1::OrHash
                  )
              ).void
            end
            attr_writer :h1

            sig do
              returns(
                T.nilable(
                  ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Typography::H2
                )
              )
            end
            attr_reader :h2

            sig do
              params(
                h2:
                  T.nilable(
                    ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Typography::H2::OrHash
                  )
              ).void
            end
            attr_writer :h2

            sig do
              returns(
                T.nilable(
                  ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Typography::H3
                )
              )
            end
            attr_reader :h3

            sig do
              params(
                h3:
                  T.nilable(
                    ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Typography::H3::OrHash
                  )
              ).void
            end
            attr_writer :h3

            sig do
              returns(
                T.nilable(
                  ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Typography::H4
                )
              )
            end
            attr_reader :h4

            sig do
              params(
                h4:
                  T.nilable(
                    ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Typography::H4::OrHash
                  )
              ).void
            end
            attr_writer :h4

            sig do
              returns(
                T.nilable(
                  ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Typography::P
                )
              )
            end
            attr_reader :p_

            sig do
              params(
                p_:
                  T.nilable(
                    ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Typography::P::OrHash
                  )
              ).void
            end
            attr_writer :p_

            # Heading and paragraph styles.
            sig do
              params(
                h1:
                  T.nilable(
                    ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Typography::H1::OrHash
                  ),
                h2:
                  T.nilable(
                    ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Typography::H2::OrHash
                  ),
                h3:
                  T.nilable(
                    ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Typography::H3::OrHash
                  ),
                h4:
                  T.nilable(
                    ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Typography::H4::OrHash
                  ),
                p_:
                  T.nilable(
                    ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Typography::P::OrHash
                  )
              ).returns(T.attached_class)
            end
            def self.new(h1:, h2:, h3:, h4:, p_:)
            end

            sig do
              override.returns(
                {
                  h1:
                    T.nilable(
                      ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Typography::H1
                    ),
                  h2:
                    T.nilable(
                      ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Typography::H2
                    ),
                  h3:
                    T.nilable(
                      ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Typography::H3
                    ),
                  h4:
                    T.nilable(
                      ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Typography::H4
                    ),
                  p_:
                    T.nilable(
                      ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Typography::P
                    )
                }
              )
            end
            def to_hash
            end

            class H1 < ContextDev::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Typography::H1,
                    ContextDev::Internal::AnyHash
                  )
                end

              # Full font stack, in order.
              sig { returns(T::Array[String]) }
              attr_accessor :font_fallbacks

              # First font in the stack.
              sig { returns(String) }
              attr_accessor :font_family

              sig { returns(String) }
              attr_accessor :font_size

              sig { returns(Float) }
              attr_accessor :font_weight

              sig { returns(String) }
              attr_accessor :letter_spacing

              sig { returns(String) }
              attr_accessor :line_height

              sig do
                params(
                  font_fallbacks: T::Array[String],
                  font_family: String,
                  font_size: String,
                  font_weight: Float,
                  letter_spacing: String,
                  line_height: String
                ).returns(T.attached_class)
              end
              def self.new(
                # Full font stack, in order.
                font_fallbacks:,
                # First font in the stack.
                font_family:,
                font_size:,
                font_weight:,
                letter_spacing:,
                line_height:
              )
              end

              sig do
                override.returns(
                  {
                    font_fallbacks: T::Array[String],
                    font_family: String,
                    font_size: String,
                    font_weight: Float,
                    letter_spacing: String,
                    line_height: String
                  }
                )
              end
              def to_hash
              end
            end

            class H2 < ContextDev::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Typography::H2,
                    ContextDev::Internal::AnyHash
                  )
                end

              # Full font stack, in order.
              sig { returns(T::Array[String]) }
              attr_accessor :font_fallbacks

              # First font in the stack.
              sig { returns(String) }
              attr_accessor :font_family

              sig { returns(String) }
              attr_accessor :font_size

              sig { returns(Float) }
              attr_accessor :font_weight

              sig { returns(String) }
              attr_accessor :letter_spacing

              sig { returns(String) }
              attr_accessor :line_height

              sig do
                params(
                  font_fallbacks: T::Array[String],
                  font_family: String,
                  font_size: String,
                  font_weight: Float,
                  letter_spacing: String,
                  line_height: String
                ).returns(T.attached_class)
              end
              def self.new(
                # Full font stack, in order.
                font_fallbacks:,
                # First font in the stack.
                font_family:,
                font_size:,
                font_weight:,
                letter_spacing:,
                line_height:
              )
              end

              sig do
                override.returns(
                  {
                    font_fallbacks: T::Array[String],
                    font_family: String,
                    font_size: String,
                    font_weight: Float,
                    letter_spacing: String,
                    line_height: String
                  }
                )
              end
              def to_hash
              end
            end

            class H3 < ContextDev::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Typography::H3,
                    ContextDev::Internal::AnyHash
                  )
                end

              # Full font stack, in order.
              sig { returns(T::Array[String]) }
              attr_accessor :font_fallbacks

              # First font in the stack.
              sig { returns(String) }
              attr_accessor :font_family

              sig { returns(String) }
              attr_accessor :font_size

              sig { returns(Float) }
              attr_accessor :font_weight

              sig { returns(String) }
              attr_accessor :letter_spacing

              sig { returns(String) }
              attr_accessor :line_height

              sig do
                params(
                  font_fallbacks: T::Array[String],
                  font_family: String,
                  font_size: String,
                  font_weight: Float,
                  letter_spacing: String,
                  line_height: String
                ).returns(T.attached_class)
              end
              def self.new(
                # Full font stack, in order.
                font_fallbacks:,
                # First font in the stack.
                font_family:,
                font_size:,
                font_weight:,
                letter_spacing:,
                line_height:
              )
              end

              sig do
                override.returns(
                  {
                    font_fallbacks: T::Array[String],
                    font_family: String,
                    font_size: String,
                    font_weight: Float,
                    letter_spacing: String,
                    line_height: String
                  }
                )
              end
              def to_hash
              end
            end

            class H4 < ContextDev::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Typography::H4,
                    ContextDev::Internal::AnyHash
                  )
                end

              # Full font stack, in order.
              sig { returns(T::Array[String]) }
              attr_accessor :font_fallbacks

              # First font in the stack.
              sig { returns(String) }
              attr_accessor :font_family

              sig { returns(String) }
              attr_accessor :font_size

              sig { returns(Float) }
              attr_accessor :font_weight

              sig { returns(String) }
              attr_accessor :letter_spacing

              sig { returns(String) }
              attr_accessor :line_height

              sig do
                params(
                  font_fallbacks: T::Array[String],
                  font_family: String,
                  font_size: String,
                  font_weight: Float,
                  letter_spacing: String,
                  line_height: String
                ).returns(T.attached_class)
              end
              def self.new(
                # Full font stack, in order.
                font_fallbacks:,
                # First font in the stack.
                font_family:,
                font_size:,
                font_weight:,
                letter_spacing:,
                line_height:
              )
              end

              sig do
                override.returns(
                  {
                    font_fallbacks: T::Array[String],
                    font_family: String,
                    font_size: String,
                    font_weight: Float,
                    letter_spacing: String,
                    line_height: String
                  }
                )
              end
              def to_hash
              end
            end

            class P < ContextDev::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    ContextDev::Models::BrandLookupResponse::Brand::Styleguide::Typography::P,
                    ContextDev::Internal::AnyHash
                  )
                end

              # Full font stack, in order.
              sig { returns(T::Array[String]) }
              attr_accessor :font_fallbacks

              # First font in the stack.
              sig { returns(String) }
              attr_accessor :font_family

              sig { returns(String) }
              attr_accessor :font_size

              sig { returns(Float) }
              attr_accessor :font_weight

              sig { returns(String) }
              attr_accessor :letter_spacing

              sig { returns(String) }
              attr_accessor :line_height

              sig do
                params(
                  font_fallbacks: T::Array[String],
                  font_family: String,
                  font_size: String,
                  font_weight: Float,
                  letter_spacing: String,
                  line_height: String
                ).returns(T.attached_class)
              end
              def self.new(
                # Full font stack, in order.
                font_fallbacks:,
                # First font in the stack.
                font_family:,
                font_size:,
                font_weight:,
                letter_spacing:,
                line_height:
              )
              end

              sig do
                override.returns(
                  {
                    font_fallbacks: T::Array[String],
                    font_family: String,
                    font_size: String,
                    font_weight: Float,
                    letter_spacing: String,
                    line_height: String
                  }
                )
              end
              def to_hash
              end
            end
          end
        end
      end

      class CacheMetadata < ContextDev::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              ContextDev::Models::BrandLookupResponse::CacheMetadata,
              ContextDev::Internal::AnyHash
            )
          end

        # Age of the cached data, in milliseconds. `0` for `miss` and `zdr`.
        sig { returns(Integer) }
        attr_accessor :age_ms

        # `hit` when served from cache, `miss` when fetched fresh, `zdr` when zero data
        # retention bypassed the cache.
        sig do
          returns(
            ContextDev::Models::BrandLookupResponse::CacheMetadata::Status::TaggedSymbol
          )
        end
        attr_accessor :status

        # Cache status of this response.
        sig do
          params(
            age_ms: Integer,
            status:
              ContextDev::Models::BrandLookupResponse::CacheMetadata::Status::OrSymbol
          ).returns(T.attached_class)
        end
        def self.new(
          # Age of the cached data, in milliseconds. `0` for `miss` and `zdr`.
          age_ms:,
          # `hit` when served from cache, `miss` when fetched fresh, `zdr` when zero data
          # retention bypassed the cache.
          status:
        )
        end

        sig do
          override.returns(
            {
              age_ms: Integer,
              status:
                ContextDev::Models::BrandLookupResponse::CacheMetadata::Status::TaggedSymbol
            }
          )
        end
        def to_hash
        end

        # `hit` when served from cache, `miss` when fetched fresh, `zdr` when zero data
        # retention bypassed the cache.
        module Status
          extend ContextDev::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                ContextDev::Models::BrandLookupResponse::CacheMetadata::Status
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          HIT =
            T.let(
              :hit,
              ContextDev::Models::BrandLookupResponse::CacheMetadata::Status::TaggedSymbol
            )
          MISS =
            T.let(
              :miss,
              ContextDev::Models::BrandLookupResponse::CacheMetadata::Status::TaggedSymbol
            )
          ZDR =
            T.let(
              :zdr,
              ContextDev::Models::BrandLookupResponse::CacheMetadata::Status::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                ContextDev::Models::BrandLookupResponse::CacheMetadata::Status::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end
      end

      class KeyMetadata < ContextDev::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              ContextDev::Models::BrandLookupResponse::KeyMetadata,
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
    end
  end
end
