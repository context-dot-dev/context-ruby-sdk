# frozen_string_literal: true

module ContextDev
  module Models
    # @see ContextDev::Resources::Web#answers
    class WebAnswersParams < ContextDev::Internal::Type::BaseModel
      extend ContextDev::Internal::Type::RequestParameters::Converter
      include ContextDev::Internal::Type::RequestParameters

      # @!attribute task
      #   What to research, in plain language, up to 2000 characters. Add domains or URLs
      #   to focus the research.
      #
      #   @return [String]
      required :task, String

      # @!attribute controls
      #   Choose which sites the research can use.
      #
      #   @return [ContextDev::Models::WebAnswersParams::Controls, nil]
      optional :controls, -> { ContextDev::WebAnswersParams::Controls }

      # @!attribute json_format
      #   Example of the answer you want back, not a JSON Schema. Values that can't be
      #   found come back as `null`. Up to 8 levels deep, 500 values, and 16,000
      #   characters. Defaults to `{ "result": "" }`.
      #
      #   @return [Hash{Symbol=>Object}, nil]
      optional :json_format, ContextDev::Internal::Type::HashOf[ContextDev::Internal::Type::Unknown]

      # @!attribute mode
      #   `fast` (10 credits) answers quickly, in up to 30 seconds. `ultra` (100 credits,
      #   the default) reads more sources for deeper research, in up to 50 seconds.
      #
      #   @return [Symbol, ContextDev::Models::WebAnswersParams::Mode, nil]
      optional :mode, enum: -> { ContextDev::WebAnswersParams::Mode }

      # @!attribute policies
      #   IDs of access policies to apply. A URL must pass all of them. Access policies
      #   must be enabled for your organization.
      #
      #   @return [Array<String>, nil]
      optional :policies, ContextDev::Internal::Type::ArrayOf[String]

      # @!attribute tags
      #   Labels for this request. Filter usage and logs by them in the dashboard or with
      #   `GET /org/logs`.
      #
      #   @return [Array<String>, nil]
      optional :tags, ContextDev::Internal::Type::ArrayOf[String]

      # @!attribute timeout_opts
      #   How long to wait, and what to return when time runs out.
      #
      #   @return [ContextDev::Models::WebAnswersParams::TimeoutOpts, nil]
      optional :timeout_opts, -> { ContextDev::WebAnswersParams::TimeoutOpts }, api_name: :timeoutOpts

      # @!attribute zdr
      #   `enabled` turns on zero data retention. Returns 403 `ZDR_NOT_ENABLED` unless
      #   your organization has ZDR.
      #
      #   @return [Symbol, ContextDev::Models::WebAnswersParams::Zdr, nil]
      optional :zdr, enum: -> { ContextDev::WebAnswersParams::Zdr }

      # @!method initialize(task:, controls: nil, json_format: nil, mode: nil, policies: nil, tags: nil, timeout_opts: nil, zdr: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {ContextDev::Models::WebAnswersParams} for more details.
      #
      #   @param task [String] What to research, in plain language, up to 2000 characters. Add domains or URLs
      #
      #   @param controls [ContextDev::Models::WebAnswersParams::Controls] Choose which sites the research can use.
      #
      #   @param json_format [Hash{Symbol=>Object}] Example of the answer you want back, not a JSON Schema. Values that can't be fou
      #
      #   @param mode [Symbol, ContextDev::Models::WebAnswersParams::Mode] `fast` (10 credits) answers quickly, in up to 30 seconds. `ultra` (100 credits,
      #
      #   @param policies [Array<String>] IDs of access policies to apply. A URL must pass all of them. Access policies mu
      #
      #   @param tags [Array<String>] Labels for this request. Filter usage and logs by them in the dashboard or with
      #
      #   @param timeout_opts [ContextDev::Models::WebAnswersParams::TimeoutOpts] How long to wait, and what to return when time runs out.
      #
      #   @param zdr [Symbol, ContextDev::Models::WebAnswersParams::Zdr] `enabled` turns on zero data retention. Returns 403 `ZDR_NOT_ENABLED` unless you
      #
      #   @param request_options [ContextDev::RequestOptions, Hash{Symbol=>Object}]

      class Controls < ContextDev::Internal::Type::BaseModel
        # @!attribute exclude_sources
        #   Never use these sites, sections, or pages. Same format as `sources`.
        #
        #   @return [Array<String>, nil]
        optional :exclude_sources, ContextDev::Internal::Type::ArrayOf[String], api_name: :excludeSources

        # @!attribute sources
        #   Only use these sites, sections, or pages. `example.com` covers the whole site
        #   and its subdomains, `example.com/docs` one section, and
        #   `example.com/docs/setup.html` one page.
        #
        #   @return [Array<String>, nil]
        optional :sources, ContextDev::Internal::Type::ArrayOf[String]

        # @!method initialize(exclude_sources: nil, sources: nil)
        #   Some parameter documentations has been truncated, see
        #   {ContextDev::Models::WebAnswersParams::Controls} for more details.
        #
        #   Choose which sites the research can use.
        #
        #   @param exclude_sources [Array<String>] Never use these sites, sections, or pages. Same format as `sources`.
        #
        #   @param sources [Array<String>] Only use these sites, sections, or pages. `example.com` covers the whole site an
      end

      # `fast` (10 credits) answers quickly, in up to 30 seconds. `ultra` (100 credits,
      # the default) reads more sources for deeper research, in up to 50 seconds.
      module Mode
        extend ContextDev::Internal::Type::Enum

        FAST = :fast
        ULTRA = :ultra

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
        #   @return [Symbol, ContextDev::Models::WebAnswersParams::TimeoutOpts::Behavior, nil]
        optional :behavior, enum: -> { ContextDev::WebAnswersParams::TimeoutOpts::Behavior }

        # @!method initialize(milliseconds:, behavior: nil)
        #   Some parameter documentations has been truncated, see
        #   {ContextDev::Models::WebAnswersParams::TimeoutOpts} for more details.
        #
        #   How long to wait, and what to return when time runs out.
        #
        #   @param milliseconds [Integer] Time limit in milliseconds.
        #
        #   @param behavior [Symbol, ContextDev::Models::WebAnswersParams::TimeoutOpts::Behavior] `fail` returns 408 at the deadline. `return-partial` returns whatever finished i

        # `fail` returns 408 at the deadline. `return-partial` returns whatever finished
        # in time.
        #
        # @see ContextDev::Models::WebAnswersParams::TimeoutOpts#behavior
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
