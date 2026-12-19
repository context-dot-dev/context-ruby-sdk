# frozen_string_literal: true

module ContextDev
  module Models
    # @see ContextDev::Resources::Industry#retrieve_sic
    class IndustryRetrieveSicResponse < ContextDev::Internal::Type::BaseModel
      # @!attribute request_id
      #   Unique ID of this request, also in `X-Request-Id`. Include it when contacting
      #   support.
      #
      #   @return [String]
      required :request_id, String

      # @!attribute classification
      #   SIC list used for this result.
      #
      #   @return [Symbol, ContextDev::Models::IndustryRetrieveSicResponse::Classification, nil]
      optional :classification, enum: -> { ContextDev::Models::IndustryRetrieveSicResponse::Classification }

      # @!attribute codes
      #   SIC codes for the company.
      #
      #   @return [Array<ContextDev::Models::IndustryRetrieveSicResponse::Code>, nil]
      optional :codes,
               -> { ContextDev::Internal::Type::ArrayOf[ContextDev::Models::IndustryRetrieveSicResponse::Code] }

      # @!attribute domain
      #   Domain of the company.
      #
      #   @return [String, nil]
      optional :domain, String

      # @!attribute key_metadata
      #   Credits this request used and your remaining balance.
      #
      #   @return [ContextDev::Models::IndustryRetrieveSicResponse::KeyMetadata, nil]
      optional :key_metadata, -> { ContextDev::Models::IndustryRetrieveSicResponse::KeyMetadata }

      # @!attribute partial
      #   `true` when time ran out, so only the results that finished are included.
      #
      #   @return [Boolean, nil]
      optional :partial, ContextDev::Internal::Type::Boolean

      # @!attribute status
      #   Always `ok` on success.
      #
      #   @return [String, nil]
      optional :status, String

      # @!attribute type
      #   Always `sic`.
      #
      #   @return [String, nil]
      optional :type, String

      # @!method initialize(request_id:, classification: nil, codes: nil, domain: nil, key_metadata: nil, partial: nil, status: nil, type: nil)
      #   Some parameter documentations has been truncated, see
      #   {ContextDev::Models::IndustryRetrieveSicResponse} for more details.
      #
      #   @param request_id [String] Unique ID of this request, also in `X-Request-Id`. Include it when contacting su
      #
      #   @param classification [Symbol, ContextDev::Models::IndustryRetrieveSicResponse::Classification] SIC list used for this result.
      #
      #   @param codes [Array<ContextDev::Models::IndustryRetrieveSicResponse::Code>] SIC codes for the company.
      #
      #   @param domain [String] Domain of the company.
      #
      #   @param key_metadata [ContextDev::Models::IndustryRetrieveSicResponse::KeyMetadata] Credits this request used and your remaining balance.
      #
      #   @param partial [Boolean] `true` when time ran out, so only the results that finished are included.
      #
      #   @param status [String] Always `ok` on success.
      #
      #   @param type [String] Always `sic`.

      # SIC list used for this result.
      #
      # @see ContextDev::Models::IndustryRetrieveSicResponse#classification
      module Classification
        extend ContextDev::Internal::Type::Enum

        ORIGINAL_SIC = :original_sic
        LATEST_SEC = :latest_sec

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      class Code < ContextDev::Internal::Type::BaseModel
        # @!attribute code
        #   Four-digit SIC code.
        #
        #   @return [String]
        required :code, String

        # @!attribute confidence
        #   How well this code fits the company.
        #
        #   @return [Symbol, ContextDev::Models::IndustryRetrieveSicResponse::Code::Confidence]
        required :confidence, enum: -> { ContextDev::Models::IndustryRetrieveSicResponse::Code::Confidence }

        # @!attribute name
        #   Title of the SIC code.
        #
        #   @return [String]
        required :name, String

        # @!attribute major_group
        #   Two-digit major group, from the first two digits of the code. Only with
        #   `original_sic`.
        #
        #   @return [String, nil]
        optional :major_group, String, api_name: :majorGroup

        # @!attribute major_group_name
        #   Name of the major group. Only with `original_sic`.
        #
        #   @return [String, nil]
        optional :major_group_name, String, api_name: :majorGroupName

        # @!attribute office
        #   SEC office that reviews filings under this code. Only with `latest_sec`.
        #
        #   @return [String, nil]
        optional :office, String

        # @!method initialize(code:, confidence:, name:, major_group: nil, major_group_name: nil, office: nil)
        #   Some parameter documentations has been truncated, see
        #   {ContextDev::Models::IndustryRetrieveSicResponse::Code} for more details.
        #
        #   @param code [String] Four-digit SIC code.
        #
        #   @param confidence [Symbol, ContextDev::Models::IndustryRetrieveSicResponse::Code::Confidence] How well this code fits the company.
        #
        #   @param name [String] Title of the SIC code.
        #
        #   @param major_group [String] Two-digit major group, from the first two digits of the code. Only with `origina
        #
        #   @param major_group_name [String] Name of the major group. Only with `original_sic`.
        #
        #   @param office [String] SEC office that reviews filings under this code. Only with `latest_sec`.

        # How well this code fits the company.
        #
        # @see ContextDev::Models::IndustryRetrieveSicResponse::Code#confidence
        module Confidence
          extend ContextDev::Internal::Type::Enum

          HIGH = :high
          MEDIUM = :medium
          LOW = :low

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end

      # @see ContextDev::Models::IndustryRetrieveSicResponse#key_metadata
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
        #   {ContextDev::Models::IndustryRetrieveSicResponse::KeyMetadata} for more details.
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
