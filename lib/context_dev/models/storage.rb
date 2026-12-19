# frozen_string_literal: true

module ContextDev
  module Models
    class Storage < ContextDev::Internal::Type::BaseModel
      # @!attribute type
      #   Destination service for batch result files.
      #
      #   @return [Symbol, ContextDev::Models::Storage::Type]
      required :type, enum: -> { ContextDev::Storage::Type }

      # @!attribute url
      #   S3 bucket and optional prefix. Each gzipped NDJSON file is written under the
      #   batch ID, for example
      #   `s3://my-bucket/context-dev/batch_9f2c8a/part-0.ndjson.gz`.
      #
      #   @return [String]
      required :url, String

      # @!method initialize(type:, url:)
      #   Some parameter documentations has been truncated, see
      #   {ContextDev::Models::Storage} for more details.
      #
      #   Amazon S3 destination for batch results. Allow the Context.dev delivery role to
      #   use `s3:PutObject` on the prefix only when `aws:PrincipalTag/organization_id`
      #   equals your Context.dev organization ID. Results remain available from
      #   `GET /batch/{batch_id}/results` even if an upload fails.
      #
      #   @param type [Symbol, ContextDev::Models::Storage::Type] Destination service for batch result files.
      #
      #   @param url [String] S3 bucket and optional prefix. Each gzipped NDJSON file is written under the bat

      # Destination service for batch result files.
      #
      # @see ContextDev::Models::Storage#type
      module Type
        extend ContextDev::Internal::Type::Enum

        S3 = :s3

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
