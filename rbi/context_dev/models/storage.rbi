# typed: strong

module ContextDev
  module Models
    class Storage < ContextDev::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(ContextDev::Storage, ContextDev::Internal::AnyHash)
        end

      # Destination service for batch result files.
      sig { returns(ContextDev::Storage::Type::OrSymbol) }
      attr_accessor :type

      # S3 bucket and optional prefix. Each gzipped NDJSON file is written under the
      # batch ID, for example
      # `s3://my-bucket/context-dev/batch_9f2c8a/part-0.ndjson.gz`.
      sig { returns(String) }
      attr_accessor :url

      # Amazon S3 destination for batch results. Allow the Context.dev delivery role to
      # use `s3:PutObject` on the prefix only when `aws:PrincipalTag/organization_id`
      # equals your Context.dev organization ID. Results remain available from
      # `GET /batch/{batch_id}/results` even if an upload fails.
      sig do
        params(type: ContextDev::Storage::Type::OrSymbol, url: String).returns(
          T.attached_class
        )
      end
      def self.new(
        # Destination service for batch result files.
        type:,
        # S3 bucket and optional prefix. Each gzipped NDJSON file is written under the
        # batch ID, for example
        # `s3://my-bucket/context-dev/batch_9f2c8a/part-0.ndjson.gz`.
        url:
      )
      end

      sig do
        override.returns(
          { type: ContextDev::Storage::Type::OrSymbol, url: String }
        )
      end
      def to_hash
      end

      # Destination service for batch result files.
      module Type
        extend ContextDev::Internal::Type::Enum

        TaggedSymbol = T.type_alias { T.all(Symbol, ContextDev::Storage::Type) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        S3 = T.let(:s3, ContextDev::Storage::Type::TaggedSymbol)

        sig do
          override.returns(T::Array[ContextDev::Storage::Type::TaggedSymbol])
        end
        def self.values
        end
      end
    end
  end
end
