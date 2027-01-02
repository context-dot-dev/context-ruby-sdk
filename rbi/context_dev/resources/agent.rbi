# typed: strong

module ContextDev
  module Resources
    # Give an agent a task and collect an answer or a list as it researches the web.
    class Agent
      sig { params(run_id: String).returns(T::Enumerator[ContextDev::AgentEvent::Variants]) }
      def stream(run_id); end

      # Send a task for a report or list. Supply inputs to research known subjects or
      # output.count to discover matches. Use follow_up.run_id to build on existing
      # research in a new, separately billed run. Preview the plan with POST
      # /agent/preview. Read results as they arrive, stream activity or receive a
      # webhook. Check `usage.credits` for charges so far, which may include metered
      # research on unresolved inputs.
      sig do
        params(
          task: String,
          effort: ContextDev::AgentCreateParams::Effort::OrSymbol,
          follow_up: ContextDev::AgentCreateParams::FollowUp::OrHash,
          inputs: T::Array[ContextDev::AgentCreateParams::Input::Variants],
          max_credits: Integer,
          output: ContextDev::AgentCreateParams::Output::OrHash,
          policies: T::Array[String],
          tags: T::Array[String],
          webhook: ContextDev::AgentCreateParams::Webhook::OrHash,
          idempotency_key: String,
          request_options: ContextDev::RequestOptions::OrHash
        ).returns(ContextDev::Models::AgentCreateResponse)
      end
      def create(
        # Body param: What to find or answer, in plain language, up to 10,000 characters.
        task:,
        # Body param: How much work goes into each result. Choose `fast` for speed and
        # lower cost or `max` for deeper research.
        effort: nil,
        # Body param: Continue a finished run in this workspace. Ask a question, find more
        # matches or enrich each prior result.
        follow_up: nil,
        # Body param: Research each supplied name, URL or flat object independently, in
        # order. Provide up to 100 subjects, 4 KiB each and 64 KiB total. Omit
        # output.count.
        inputs: nil,
        # Body param: Maximum credits for the run. Each verified result costs at least one
        # credit. If this cap stops the run before it finishes, its status is
        # `incomplete`.
        max_credits: nil,
        # Body param: Choose an answer or list and define the fields of each result. Omit
        # to infer from the task. A count or entity implies a list.
        output: nil,
        # Body param: IDs of access policies to apply to every page the run reads. Access
        # policies must be enabled for your organization.
        policies: nil,
        # Body param: Tags to store on the run. Filter `GET /agent` by them later.
        tags: nil,
        # Body param: Where to send an event when the run ends. Omit `retry` for a single
        # attempt.
        webhook: nil,
        # Header param: Use a unique nonblank key for each run. To retry, send the same
        # request with the same nonblank key you sent originally. Reusing the key with a
        # different body returns `409`. If the original `Idempotency-Key` is missing,
        # empty or whitespace-only, deduplication is disabled and a retry may create a
        # second billable run.
        idempotency_key: nil,
        request_options: {}
      )
      end

      # Retrieve a run with the results found so far. Poll with the last
      # `output.next_cursor` to get only new list items. Results are kept for 180 days.
      sig do
        params(
          run_id: String,
          cursor: String,
          include_inputs: T::Boolean,
          include_schema: T::Boolean,
          limit: Integer,
          request_options: ContextDev::RequestOptions::OrHash
        ).returns(ContextDev::Models::AgentRetrieveResponse)
      end
      def retrieve(
        # ID of the run.
        run_id,
        # `next_cursor` from an earlier response, to get only the results after it. Omit
        # to start from the first result.
        cursor: nil,
        # Include the original subjects to edit or repeat this run.
        include_inputs: nil,
        # Include the original output schema for a structured run.
        include_schema: nil,
        # Maximum number of results to return.
        limit: nil,
        request_options: {}
      )
      end

      # List your runs, newest first. Filter by status or tags.
      sig do
        params(
          cursor: String,
          limit: Integer,
          search: String,
          status: ContextDev::AgentListParams::Status::OrSymbol,
          tags: ContextDev::AgentListParams::Tags::Variants,
          request_options: ContextDev::RequestOptions::OrHash
        ).returns(ContextDev::Models::AgentListResponse)
      end
      def list(
        # Cursor from the previous page's `next_cursor`. Omit for the first page.
        cursor: nil,
        # Maximum number of runs to return per page.
        limit: nil,
        # Case-insensitive text in the task or a tag. Each request checks up to 100 runs
        # after other filters. Follow next_cursor even if a page is empty.
        search: nil,
        # Only return runs with this status.
        status: nil,
        # Comma-separated tags. Returns runs that have any of them.
        tags: nil,
        request_options: {}
      )
      end

      # Request that a run stop. Results and charges can still change while it is
      # cancelling. Read `usage.credits` on the terminal run for the final charge,
      # including metered work on unresolved inputs. A run that has already ended is
      # returned unchanged.
      sig do
        params(
          run_id: String,
          request_options: ContextDev::RequestOptions::OrHash
        ).returns(ContextDev::Models::AgentCancelResponse)
      end
      def cancel(
        # ID of the run.
        run_id,
        request_options: {}
      )
      end

      # See {ContextDev::Resources::Agent#events_streaming} for streaming counterpart.
      #
      # Poll for public research activity with next_cursor. Set stream=true or send
      # Accept: text/event-stream for an ascending stream. Each SSE data field is one
      # event. Reconnect with Last-Event-ID after 50 seconds or a disconnect. Stop at
      # run.finished. Older runs only include their start and end.
      sig do
        params(
          run_id: String,
          cursor: String,
          limit: Integer,
          order: ContextDev::AgentEventsParams::Order::OrSymbol,
          last_event_id: String,
          stream: T.noreturn,
          request_options: ContextDev::RequestOptions::OrHash
        ).returns(ContextDev::Models::AgentEventsResponse)
      end
      def events(
        # Path param: ID of the run.
        run_id,
        # Query param: Fetch activity after this event in the requested order.
        cursor: nil,
        # Query param: Maximum events per page. A stream can send multiple pages.
        limit: nil,
        # Query param: Use desc for newest first. Streams use asc.
        order: nil,
        # Header param: Resume a stream after the last event you processed. This header
        # takes precedence over `cursor` when streaming.
        last_event_id: nil,
        # There is no need to provide `stream:`. Instead, use `#events_streaming` or
        # `#events` for streaming and non-streaming use cases, respectively.
        stream: false,
        request_options: {}
      )
      end

      # See {ContextDev::Resources::Agent#events} for non-streaming counterpart.
      #
      # Poll for public research activity with next_cursor. Set stream=true or send
      # Accept: text/event-stream for an ascending stream. Each SSE data field is one
      # event. Reconnect with Last-Event-ID after 50 seconds or a disconnect. Stop at
      # run.finished. Older runs only include their start and end.
      sig do
        params(
          run_id: String,
          cursor: String,
          limit: Integer,
          order: ContextDev::AgentEventsParams::Order::OrSymbol,
          last_event_id: String,
          stream: T.noreturn,
          request_options: ContextDev::RequestOptions::OrHash
        ).returns(
          ContextDev::Internal::Stream[ContextDev::AgentEvent::Variants]
        )
      end
      def events_streaming(
        # Path param: ID of the run.
        run_id,
        # Query param: Fetch activity after this event in the requested order.
        cursor: nil,
        # Query param: Maximum events per page. A stream can send multiple pages.
        limit: nil,
        # Query param: Use desc for newest first. Streams use asc.
        order: nil,
        # Header param: Resume a stream after the last event you processed. This header
        # takes precedence over `cursor` when streaming.
        last_event_id: nil,
        # There is no need to provide `stream:`. Instead, use `#events_streaming` or
        # `#events` for streaming and non-streaming use cases, respectively.
        stream: true,
        request_options: {}
      )
      end

      # Inspect the fields, planned results and credit ceiling without starting a run.
      # Copy the output type, optional schema and non-null count or entity into output.
      # Omit fields. For follow-ups, keep follow_up and omit entity and inputs.
      # Previews, follow-ups and runs that need output or list size planning share 30
      # requests per minute per organization.
      sig do
        params(
          task: String,
          effort: ContextDev::AgentPreviewParams::Effort::OrSymbol,
          follow_up: ContextDev::AgentPreviewParams::FollowUp::OrHash,
          inputs: T::Array[ContextDev::AgentPreviewParams::Input::Variants],
          max_credits: Integer,
          output: ContextDev::AgentPreviewParams::Output::OrHash,
          request_options: ContextDev::RequestOptions::OrHash
        ).returns(ContextDev::Models::AgentPreviewResponse)
      end
      def preview(
        # What to find or answer, in plain language, up to 10,000 characters.
        task:,
        # How much work goes into each result. Choose `fast` for speed and lower cost or
        # `max` for deeper research.
        effort: nil,
        # Continue a finished run in this workspace. Ask a question, find more matches or
        # enrich each prior result.
        follow_up: nil,
        # Research each supplied name, URL or flat object independently, in order. Provide
        # up to 100 subjects, 4 KiB each and 64 KiB total. Omit output.count.
        inputs: nil,
        # Maximum credits for the run. Each verified result costs at least one credit. If
        # this cap stops the run before it finishes, its status is `incomplete`.
        max_credits: nil,
        # Choose an answer or list and define the fields of each result. Omit to infer
        # from the task. A count or entity implies a list.
        output: nil,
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
