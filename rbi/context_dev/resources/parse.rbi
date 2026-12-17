# typed: strong

module ContextDev
  module Resources
    # Turn PDFs, Word, Excel, PowerPoint, and 40+ other file types into clean
    # Markdown.
    class Parse
      # Turn PDFs, Word, Excel, PowerPoint, images, and 40+ other file types into clean
      # Markdown. Set `ocr=true` to read scanned pages and images.
      #
      # Send the raw file bytes as the request body.
      sig do
        params(
          body: ContextDev::Internal::FileInput,
          client: String,
          describe_figures: T::Boolean,
          extension: ContextDev::ParseHandleParams::Extension::OrSymbol,
          force_ocr: T::Boolean,
          include_images: T::Boolean,
          include_links: T::Boolean,
          include_numbered_pages: T::Boolean,
          ocr: T::Boolean,
          pdf: ContextDev::ParseHandleParams::Pdf::OrHash,
          shorten_base64_images: T::Boolean,
          tags: T::Array[String],
          use_main_content_only: T::Boolean,
          zdr: ContextDev::ParseHandleParams::Zdr::OrSymbol,
          request_options: ContextDev::RequestOptions::OrHash
        ).returns(ContextDev::Models::ParseHandleResponse)
      end
      def handle(
        # Body param
        body:,
        # Query param: Client identifier for usage attribution.
        client: nil,
        # Query param: Describe charts, diagrams, maps, and pictures in a PDF in words, so
        # figures are searchable. Added after each caption as a
        # `> **[Figure description]**` quote, without exact values. Adds 1 credit per page
        # with a described figure.
        describe_figures: nil,
        # Query param: File type, such as `pdf`, `docx`, `xlsx`, `pptx`, `html`, `csv`,
        # `png`, or `warc.gz`. Send it when `Content-Type` is missing or generic.
        extension: nil,
        # Query param: Read every PDF page with OCR, even pages that already have text.
        # Turns on `ocr`. Adds 1 credit per page read.
        force_ocr: nil,
        # Query param: Include image references in the Markdown.
        include_images: nil,
        # Query param: Keep link URLs in the Markdown.
        include_links: nil,
        # Query param: Start each PDF page with a `<!-- page N -->` marker, where `N` is
        # the original page number.
        include_numbered_pages: nil,
        # Query param: Read text in images and scanned PDF pages. Adds 1 credit per page
        # read.
        ocr: nil,
        # Query param: PDF page range as a JSON object, such as `{"start": 2, "end": 5}`.
        pdf: nil,
        # Query param: Shorten inline base64 image data.
        shorten_base64_images: nil,
        # Query param: Comma-separated labels, such as `production,team-alpha`. Filter
        # usage and logs by them.
        tags: nil,
        # Query param: Keep only the main content, without navigation, headers, footers,
        # or sidebars. Works on HTML-like files.
        use_main_content_only: nil,
        # Query param: `enabled` turns on zero data retention. Returns 403
        # `ZDR_NOT_ENABLED` unless your organization has ZDR.
        zdr: nil,
        request_options: {}
      )
      end

      # @api private
      sig { params(client: ContextDev::Client).returns(T.attached_class) }
      def self.new(client:)
      end
    end
  end
end
