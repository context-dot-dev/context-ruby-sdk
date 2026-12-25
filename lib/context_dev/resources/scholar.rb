# frozen_string_literal: true

module ContextDev
  module Resources
    # Search research papers from arXiv, Europe PMC, bioRxiv, medRxiv, ChemRxiv and
    # PubMed.
    class Scholar
      # Some parameter documentations has been truncated, see
      # {ContextDev::Models::ScholarSearchParams} for more details.
      #
      # Search research papers from arXiv, Europe PMC, bioRxiv, medRxiv, ChemRxiv and
      # PubMed. Search covers the full text when available and the abstract otherwise.
      # Each result includes a matching passage and a link to the paper.
      #
      # @overload search(query:, cursor: nil, filter_by: nil, limit: nil, sort: nil, tags: nil, request_options: {})
      #
      # @param query [String] Topic or question to search for. Add an `arxiv:`, `pmcid:`, `pmid:`, or `doi:` I
      #
      # @param cursor [String, nil] Cursor from the previous page's `next_cursor`. Omit for the first page.
      #
      # @param filter_by [ContextDev::Models::ScholarSearchParams::FilterBy] Filter by publication date.
      #
      # @param limit [Integer] Maximum number of papers to return per page.
      #
      # @param sort [Symbol, ContextDev::Models::ScholarSearchParams::Sort] `relevance` puts the closest matches first. `date_desc` puts the newest first an
      #
      # @param tags [Array<String>] Labels for this request. Filter usage and logs by them in the dashboard or with
      #
      # @param request_options [ContextDev::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [ContextDev::Models::ScholarSearchResponse]
      #
      # @see ContextDev::Models::ScholarSearchParams
      def search(params)
        parsed, options = ContextDev::ScholarSearchParams.dump_request(params)
        @client.request(
          method: :post,
          path: "scholar/search",
          body: parsed,
          model: ContextDev::Models::ScholarSearchResponse,
          options: options
        )
      end

      # @api private
      #
      # @param client [ContextDev::Client]
      def initialize(client:)
        @client = client
      end
    end
  end
end
