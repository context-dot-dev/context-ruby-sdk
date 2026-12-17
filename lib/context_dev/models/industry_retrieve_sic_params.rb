# frozen_string_literal: true

module ContextDev
  module Models
    # @see ContextDev::Resources::Industry#retrieve_sic
    class IndustryRetrieveSicParams < ContextDev::Internal::Type::BaseModel
      extend ContextDev::Internal::Type::RequestParameters::Converter
      include ContextDev::Internal::Type::RequestParameters

      # @!attribute input
      #   Domain or name of the company to classify.
      #
      #   @return [String]
      required :input, String

      # @!attribute max_results
      #   Maximum number of codes to return, from 1 to 10. Defaults to 5.
      #
      #   @return [Integer, nil]
      optional :max_results, Integer

      # @!attribute min_results
      #   Minimum number of codes to return. Defaults to 1.
      #
      #   @return [Integer, nil]
      optional :min_results, Integer

      # @!attribute tags
      #   Comma-separated labels, such as `production,team-alpha`. Filter usage and logs
      #   by them.
      #
      #   @return [Array<String>, nil]
      optional :tags, ContextDev::Internal::Type::ArrayOf[String]

      # @!attribute timeout_opts
      #   How long to wait, and what to return when time runs out.
      #
      #   @return [ContextDev::Models::IndustryRetrieveSicParams::TimeoutOpts, nil]
      optional :timeout_opts, -> { ContextDev::IndustryRetrieveSicParams::TimeoutOpts }

      # @!attribute type
      #   SIC list to use: `original_sic` (1987) or `latest_sec` (the current SEC list).
      #
      #   @return [Symbol, ContextDev::Models::IndustryRetrieveSicParams::Type, nil]
      optional :type, enum: -> { ContextDev::IndustryRetrieveSicParams::Type }

      # @!attribute zdr
      #   `enabled` turns on zero data retention. Returns 403 `ZDR_NOT_ENABLED` unless
      #   your organization has ZDR.
      #
      #   @return [Symbol, ContextDev::Models::IndustryRetrieveSicParams::Zdr, nil]
      optional :zdr, enum: -> { ContextDev::IndustryRetrieveSicParams::Zdr }

      # @!method initialize(input:, max_results: nil, min_results: nil, tags: nil, timeout_opts: nil, type: nil, zdr: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {ContextDev::Models::IndustryRetrieveSicParams} for more details.
      #
      #   @param input [String] Domain or name of the company to classify.
      #
      #   @param max_results [Integer] Maximum number of codes to return, from 1 to 10. Defaults to 5.
      #
      #   @param min_results [Integer] Minimum number of codes to return. Defaults to 1.
      #
      #   @param tags [Array<String>] Comma-separated labels, such as `production,team-alpha`. Filter usage and logs b
      #
      #   @param timeout_opts [ContextDev::Models::IndustryRetrieveSicParams::TimeoutOpts] How long to wait, and what to return when time runs out.
      #
      #   @param type [Symbol, ContextDev::Models::IndustryRetrieveSicParams::Type] SIC list to use: `original_sic` (1987) or `latest_sec` (the current SEC list).
      #
      #   @param zdr [Symbol, ContextDev::Models::IndustryRetrieveSicParams::Zdr] `enabled` turns on zero data retention. Returns 403 `ZDR_NOT_ENABLED` unless you
      #
      #   @param request_options [ContextDev::RequestOptions, Hash{Symbol=>Object}]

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
        #   @return [Symbol, ContextDev::Models::IndustryRetrieveSicParams::TimeoutOpts::Behavior, nil]
        optional :behavior, enum: -> { ContextDev::IndustryRetrieveSicParams::TimeoutOpts::Behavior }

        # @!method initialize(milliseconds:, behavior: nil)
        #   Some parameter documentations has been truncated, see
        #   {ContextDev::Models::IndustryRetrieveSicParams::TimeoutOpts} for more details.
        #
        #   How long to wait, and what to return when time runs out.
        #
        #   @param milliseconds [Integer] Time limit in milliseconds.
        #
        #   @param behavior [Symbol, ContextDev::Models::IndustryRetrieveSicParams::TimeoutOpts::Behavior] `fail` returns 408 at the deadline. `return-partial` returns whatever finished i

        # `fail` returns 408 at the deadline. `return-partial` returns whatever finished
        # in time.
        #
        # @see ContextDev::Models::IndustryRetrieveSicParams::TimeoutOpts#behavior
        module Behavior
          extend ContextDev::Internal::Type::Enum

          FAIL = :fail
          RETURN_PARTIAL = :"return-partial"

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end

      # SIC list to use: `original_sic` (1987) or `latest_sec` (the current SEC list).
      module Type
        extend ContextDev::Internal::Type::Enum

        ORIGINAL_SIC = :original_sic
        LATEST_SEC = :latest_sec

        # @!method self.values
        #   @return [Array<Symbol>]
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
