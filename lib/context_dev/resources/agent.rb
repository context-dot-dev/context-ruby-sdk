# frozen_string_literal: true

module ContextDev
  module Resources
    # Give an agent a task and collect an answer or a list as it researches the web.
    class Agent
      # Follow activity through run.finished. Breaking out closes the active response.
      def stream(run_id)
        return enum_for(__method__, run_id) unless block_given?

        last = nil
        failures = 0
        in_consumer = false
        finished = false
        until finished
          before = last
          events = nil
          begin
            options = {request_options: {timeout: 120.0}}
            options[:last_event_id] = last if last
            events = events_streaming(run_id, options)
            started = Process.clock_gettime(Process::CLOCK_MONOTONIC)
            return if events.status == 204

            finished = events.any? do |event|
              last = event.id
              in_consumer = true
              yield(event)
              in_consumer = false
              event.type.to_s == "run.finished"
            end
            break if finished

            # A healthy idle window closes after 50 seconds.
            idle = Process.clock_gettime(Process::CLOCK_MONOTONIC) - started >= 30
            failures = before != last || idle ? 0 : failures + 1
            raise ContextDev::Errors::Error, "Agent stream repeatedly disconnected" if failures > 3
          rescue ContextDev::Errors::APIConnectionError
            # A request made by the caller is not a failure of this connection.
            raise if in_consumer || events.nil?

            failures = before == last ? failures + 1 : 1
            raise if failures > 3
          ensure
            events&.close
          end
          sleep(0.25 * [1, failures].max)
        end
      end

      # Some parameter documentations has been truncated, see
      # {ContextDev::Models::AgentCreateParams} for more details.
      #
      # Send a task for a report or list. Supply inputs to research known subjects or
      # output.count to discover matches. Use follow_up.run_id to build on existing
      # research in a new, separately billed run. Preview the plan with POST
      # /agent/preview. Read results as they arrive, stream activity or receive a
      # webhook. Check `usage.credits` for charges so far, which may include metered
      # research on unresolved inputs.
      #
      # @overload create(task:, effort: nil, follow_up: nil, inputs: nil, max_credits: nil, output: nil, policies: nil, tags: nil, webhook: nil, idempotency_key: nil, request_options: {})
      #
      # @param task [String] Body param: What to find or answer, in plain language, up to 10,000 characters.
      #
      # @param effort [Symbol, ContextDev::Models::AgentCreateParams::Effort] Body param: How much work goes into each result. Choose `fast` for speed and low
      #
      # @param follow_up [ContextDev::Models::AgentCreateParams::FollowUp] Body param: Continue a finished run in this workspace. Ask a question, find more
      #
      # @param inputs [Array<String, Hash{Symbol=>String, Float, Boolean, nil}>] Body param: Research each supplied name, URL or flat object independently, in or
      #
      # @param max_credits [Integer] Body param: Maximum credits for the run. Each verified result costs at least one
      #
      # @param output [ContextDev::Models::AgentCreateParams::Output] Body param: Choose an answer or list and define the fields of each result. Omit
      #
      # @param policies [Array<String>] Body param: IDs of access policies to apply to every page the run reads. Access
      #
      # @param tags [Array<String>] Body param: Tags to store on the run. Filter `GET /agent` by them later.
      #
      # @param webhook [ContextDev::Models::AgentCreateParams::Webhook] Body param: Where to send an event when the run ends. Omit `retry` for a single
      #
      # @param idempotency_key [String] Header param: Use a unique nonblank key for each run. To retry, send the same re
      #
      # @param request_options [ContextDev::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [ContextDev::Models::AgentCreateResponse]
      #
      # @see ContextDev::Models::AgentCreateParams
      def create(params)
        parsed, options = ContextDev::AgentCreateParams.dump_request(params)
        header_params = {idempotency_key: "idempotency-key"}
        @client.request(
          method: :post,
          path: "agent",
          headers: parsed.slice(*header_params.keys).transform_keys(header_params),
          body: parsed.except(*header_params.keys),
          model: ContextDev::Models::AgentCreateResponse,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {ContextDev::Models::AgentRetrieveParams} for more details.
      #
      # Retrieve a run with the results found so far. Poll with the last
      # `output.next_cursor` to get only new list items. Results are kept for 180 days.
      #
      # @overload retrieve(run_id, cursor: nil, include_inputs: nil, include_schema: nil, limit: nil, request_options: {})
      #
      # @param run_id [String] ID of the run.
      #
      # @param cursor [String] `next_cursor` from an earlier response, to get only the results after it. Omit t
      #
      # @param include_inputs [Boolean] Include the original subjects to edit or repeat this run.
      #
      # @param include_schema [Boolean] Include the original output schema for a structured run.
      #
      # @param limit [Integer] Maximum number of results to return.
      #
      # @param request_options [ContextDev::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [ContextDev::Models::AgentRetrieveResponse]
      #
      # @see ContextDev::Models::AgentRetrieveParams
      def retrieve(run_id, params = {})
        parsed, options = ContextDev::AgentRetrieveParams.dump_request(params)
        query = ContextDev::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: ["agent/%1$s", run_id],
          query: query,
          model: ContextDev::Models::AgentRetrieveResponse,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {ContextDev::Models::AgentListParams} for more details.
      #
      # List your runs, newest first. Filter by status or tags.
      #
      # @overload list(cursor: nil, limit: nil, search: nil, status: nil, tags: nil, request_options: {})
      #
      # @param cursor [String] Cursor from the previous page's `next_cursor`. Omit for the first page.
      #
      # @param limit [Integer] Maximum number of runs to return per page.
      #
      # @param search [String] Case-insensitive text in the task or a tag. Each request checks up to 100 runs a
      #
      # @param status [Symbol, ContextDev::Models::AgentListParams::Status] Only return runs with this status.
      #
      # @param tags [String, Array<String>] Comma-separated tags. Returns runs that have any of them.
      #
      # @param request_options [ContextDev::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [ContextDev::Models::AgentListResponse]
      #
      # @see ContextDev::Models::AgentListParams
      def list(params = {})
        parsed, options = ContextDev::AgentListParams.dump_request(params)
        query = ContextDev::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: "agent",
          query: query,
          model: ContextDev::Models::AgentListResponse,
          options: options
        )
      end

      # Request that a run stop. Results and charges can still change while it is
      # cancelling. Read `usage.credits` on the terminal run for the final charge,
      # including metered work on unresolved inputs. A run that has already ended is
      # returned unchanged.
      #
      # @overload cancel(run_id, request_options: {})
      #
      # @param run_id [String] ID of the run.
      #
      # @param request_options [ContextDev::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [ContextDev::Models::AgentCancelResponse]
      #
      # @see ContextDev::Models::AgentCancelParams
      def cancel(run_id, params = {})
        @client.request(
          method: :post,
          path: ["agent/%1$s/cancel", run_id],
          model: ContextDev::Models::AgentCancelResponse,
          options: params[:request_options]
        )
      end

      # See {ContextDev::Resources::Agent#events_streaming} for streaming counterpart.
      #
      # Some parameter documentations has been truncated, see
      # {ContextDev::Models::AgentEventsParams} for more details.
      #
      # Poll for public research activity with next_cursor. Set stream=true or send
      # Accept: text/event-stream for an ascending stream. Each SSE data field is one
      # event. Reconnect with Last-Event-ID after 50 seconds or a disconnect. Stop at
      # run.finished. Older runs only include their start and end.
      #
      # @overload events(run_id, cursor: nil, limit: nil, order: nil, last_event_id: nil, request_options: {})
      #
      # @param run_id [String] Path param: ID of the run.
      #
      # @param cursor [String] Query param: Fetch activity after this event in the requested order.
      #
      # @param limit [Integer] Query param: Maximum events per page. A stream can send multiple pages.
      #
      # @param order [Symbol, ContextDev::Models::AgentEventsParams::Order] Query param: Use desc for newest first. Streams use asc.
      #
      # @param last_event_id [String] Header param: Resume a stream after the last event you processed. This header ta
      #
      # @param request_options [ContextDev::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [ContextDev::Models::AgentEventsResponse]
      #
      # @see ContextDev::Models::AgentEventsParams
      def events(run_id, params = {})
        query_params = [:cursor, :limit, :order, :stream]
        parsed, options = ContextDev::AgentEventsParams.dump_request(params)
        query = ContextDev::Internal::Util.encode_query_params(parsed.slice(*query_params))
        if parsed[:stream]
          message = "Please use `#events_streaming` for the streaming use case."
          raise ArgumentError.new(message)
        end
        @client.request(
          method: :get,
          path: ["agent/%1$s/events", run_id],
          query: query,
          headers: parsed.except(*query_params).transform_keys(last_event_id: "last-event-id"),
          model: ContextDev::Models::AgentEventsResponse,
          options: options
        )
      end

      # See {ContextDev::Resources::Agent#events} for non-streaming counterpart.
      #
      # Some parameter documentations has been truncated, see
      # {ContextDev::Models::AgentEventsParams} for more details.
      #
      # Poll for public research activity with next_cursor. Set stream=true or send
      # Accept: text/event-stream for an ascending stream. Each SSE data field is one
      # event. Reconnect with Last-Event-ID after 50 seconds or a disconnect. Stop at
      # run.finished. Older runs only include their start and end.
      #
      # @overload events_streaming(run_id, cursor: nil, limit: nil, order: nil, last_event_id: nil, request_options: {})
      #
      # @param run_id [String] Path param: ID of the run.
      #
      # @param cursor [String] Query param: Fetch activity after this event in the requested order.
      #
      # @param limit [Integer] Query param: Maximum events per page. A stream can send multiple pages.
      #
      # @param order [Symbol, ContextDev::Models::AgentEventsParams::Order] Query param: Use desc for newest first. Streams use asc.
      #
      # @param last_event_id [String] Header param: Resume a stream after the last event you processed. This header ta
      #
      # @param request_options [ContextDev::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [ContextDev::Internal::Stream<ContextDev::Models::AgentEvent::UnionMember0, ContextDev::Models::AgentEvent::UnionMember1, ContextDev::Models::AgentEvent::UnionMember2, ContextDev::Models::AgentEvent::UnionMember3, ContextDev::Models::AgentEvent::UnionMember4, ContextDev::Models::AgentEvent::UnionMember5, ContextDev::Models::AgentEvent::UnionMember6, ContextDev::Models::AgentEvent::UnionMember7, ContextDev::Models::AgentEvent::UnionMember8, ContextDev::Models::AgentEvent::UnionMember9>]
      #
      # @see ContextDev::Models::AgentEventsParams
      def events_streaming(run_id, params = {})
        query_params = [:cursor, :limit, :order, :stream]
        parsed, options = ContextDev::AgentEventsParams.dump_request(params)
        query = ContextDev::Internal::Util.encode_query_params(parsed.slice(*query_params))
        unless parsed.fetch(:stream, true)
          message = "Please use `#events` for the non-streaming use case."
          raise ArgumentError.new(message)
        end
        parsed.store(:stream, true)
        @client.request(
          method: :get,
          path: ["agent/%1$s/events", run_id],
          query: query,
          headers: {
            "accept" => "text/event-stream",
            "accept-encoding" => "identity",
            **parsed.except(*query_params)
          }.transform_keys(
            last_event_id: "last-event-id"
          ),
          stream: ContextDev::Internal::Stream,
          model: ContextDev::AgentEvent,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {ContextDev::Models::AgentPreviewParams} for more details.
      #
      # Inspect the fields, planned results and credit ceiling without starting a run.
      # Copy the output type, optional schema and non-null count or entity into output.
      # Omit fields. For follow-ups, keep follow_up and omit entity and inputs.
      # Previews, follow-ups and runs that need output or list size planning share 30
      # requests per minute per organization.
      #
      # @overload preview(task:, effort: nil, follow_up: nil, inputs: nil, max_credits: nil, output: nil, request_options: {})
      #
      # @param task [String] What to find or answer, in plain language, up to 10,000 characters.
      #
      # @param effort [Symbol, ContextDev::Models::AgentPreviewParams::Effort] How much work goes into each result. Choose `fast` for speed and lower cost or `
      #
      # @param follow_up [ContextDev::Models::AgentPreviewParams::FollowUp] Continue a finished run in this workspace. Ask a question, find more matches or
      #
      # @param inputs [Array<String, Hash{Symbol=>String, Float, Boolean, nil}>] Research each supplied name, URL or flat object independently, in order. Provide
      #
      # @param max_credits [Integer] Maximum credits for the run. Each verified result costs at least one credit. If
      #
      # @param output [ContextDev::Models::AgentPreviewParams::Output] Choose an answer or list and define the fields of each result. Omit to infer fro
      #
      # @param request_options [ContextDev::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [ContextDev::Models::AgentPreviewResponse]
      #
      # @see ContextDev::Models::AgentPreviewParams
      def preview(params)
        parsed, options = ContextDev::AgentPreviewParams.dump_request(params)
        @client.request(
          method: :post,
          path: "agent/preview",
          body: parsed,
          model: ContextDev::Models::AgentPreviewResponse,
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
