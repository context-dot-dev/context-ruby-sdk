# frozen_string_literal: true

module ContextDev
  module Resources
    # Watch pages, sitemaps, searches, and site data, and get alerted when something
    # changes.
    class Monitors
      # Some parameter documentations has been truncated, see
      # {ContextDev::Models::MonitorCreateParams} for more details.
      #
      # Get alerted when a page, a sitemap, search results, or data on a site changes.
      # Check as often as every 10 minutes and get a webhook for every change.
      #
      # Pass `webhook` to get notified. The first run starts right away and records a
      # baseline.
      #
      # @overload create(name:, target:, change_detection: nil, mode: nil, policies: nil, schedule: nil, tags: nil, webhook: nil, request_options: {})
      #
      # @param name [String] Display name for the monitor.
      #
      # @param target [ContextDev::Models::MonitorCreateParams::Target::Page, ContextDev::Models::MonitorCreateParams::Target::Sitemap, ContextDev::Models::MonitorCreateParams::Target::Extract, ContextDev::Models::MonitorCreateParams::Target::Search] What to watch: a page, a sitemap, data extracted from a site, or web search resu
      #
      # @param change_detection [ContextDev::Models::MonitorCreateParams::ChangeDetection::Exact, ContextDev::Models::MonitorCreateParams::ChangeDetection::Semantic] How changes are judged. Defaults to `semantic` for extract targets, search targe
      #
      # @param mode [Symbol, ContextDev::Models::MonitorCreateParams::Mode] Monitor category. Always `web`.
      #
      # @param policies [Array<String>] IDs of access policies to apply to every run. Access policies must be enabled fo
      #
      # @param schedule [ContextDev::Models::MonitorCreateParams::Schedule] Run at a fixed interval, anywhere from every 10 minutes to once a year.
      #
      # @param tags [Array<String>] Labels for grouping monitors. Filter monitors, changes, and credit usage by tag.
      #
      # @param webhook [ContextDev::Models::MonitorCreateParams::Webhook, nil] Webhook that receives monitor events. `null` when no webhook is configured.
      #
      # @param request_options [ContextDev::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [ContextDev::Models::MonitorCreateResponse]
      #
      # @see ContextDev::Models::MonitorCreateParams
      def create(params)
        parsed, options = ContextDev::MonitorCreateParams.dump_request(params)
        @client.request(
          method: :post,
          path: "monitors",
          body: parsed,
          model: ContextDev::Models::MonitorCreateResponse,
          options: options
        )
      end

      # See what a monitor is watching, whether it's healthy, and the baseline it
      # compares against.
      #
      # @overload retrieve(monitor_id, request_options: {})
      #
      # @param monitor_id [String] ID of the monitor.
      #
      # @param request_options [ContextDev::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [ContextDev::Models::MonitorRetrieveResponse]
      #
      # @see ContextDev::Models::MonitorRetrieveParams
      def retrieve(monitor_id, params = {})
        @client.request(
          method: :get,
          path: ["monitors/%1$s", monitor_id],
          model: ContextDev::Models::MonitorRetrieveResponse,
          options: params[:request_options]
        )
      end

      # Some parameter documentations has been truncated, see
      # {ContextDev::Models::MonitorUpdateParams} for more details.
      #
      # Change what you watch, how often, or who gets alerted. Pause and resume any
      # time.
      #
      # Changing the target or change detection replaces the baseline and queues a new
      # baseline run.
      #
      # @overload update(monitor_id, change_detection: nil, name: nil, policies: nil, schedule: nil, status: nil, tags: nil, target: nil, webhook: nil, request_options: {})
      #
      # @param monitor_id [String] ID of the monitor.
      #
      # @param change_detection [ContextDev::Models::MonitorUpdateParams::ChangeDetection::Exact, ContextDev::Models::MonitorUpdateParams::ChangeDetection::Semantic] How changes are judged. Defaults to `semantic` for extract targets, search targe
      #
      # @param name [String] Display name for the monitor.
      #
      # @param policies [Array<String>] IDs of access policies to apply to every run. Send an empty list to remove them.
      #
      # @param schedule [ContextDev::Models::MonitorUpdateParams::Schedule] Run at a fixed interval, anywhere from every 10 minutes to once a year.
      #
      # @param status [Symbol, ContextDev::Models::MonitorUpdateParams::Status] `paused` stops scheduled runs. `active` resumes them and runs the monitor prompt
      #
      # @param tags [Array<String>] Labels for grouping monitors. Filter monitors, changes, and credit usage by tag.
      #
      # @param target [ContextDev::Models::MonitorUpdateParams::Target::Page, ContextDev::Models::MonitorUpdateParams::Target::Sitemap, ContextDev::Models::MonitorUpdateParams::Target::Extract, ContextDev::Models::MonitorUpdateParams::Target::Search] What to watch: a page, a sitemap, data extracted from a site, or web search resu
      #
      # @param webhook [ContextDev::Models::MonitorUpdateParams::Webhook, nil] Set to `null` to remove the webhook. Changing `url` generates a new secret.
      #
      # @param request_options [ContextDev::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [ContextDev::Models::MonitorUpdateResponse]
      #
      # @see ContextDev::Models::MonitorUpdateParams
      def update(monitor_id, params = {})
        parsed, options = ContextDev::MonitorUpdateParams.dump_request(params)
        @client.request(
          method: :patch,
          path: ["monitors/%1$s", monitor_id],
          body: parsed,
          model: ContextDev::Models::MonitorUpdateResponse,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {ContextDev::Models::MonitorListParams} for more details.
      #
      # See everything you're watching, newest first. Search by name, URL, or
      # instructions, and filter by status, type, or tag.
      #
      # @overload list(change_detection_type: nil, cursor: nil, limit: nil, q: nil, search_by: nil, search_type: nil, status: nil, tags: nil, target_type: nil, request_options: {})
      #
      # @param change_detection_type [Symbol, ContextDev::Models::MonitorListParams::ChangeDetectionType] Filter by change detection type.
      #
      # @param cursor [String] Cursor from the previous page's `next_cursor`. Omit for the first page.
      #
      # @param limit [Integer] Maximum number of monitors to return per page. Defaults to 25.
      #
      # @param q [String] Text to search for in the fields listed in `search_by`.
      #
      # @param search_by [Array<Symbol, ContextDev::Models::MonitorListParams::SearchBy>, nil] Comma-separated fields to search with `q`. Defaults to all. For search monitors,
      #
      # @param search_type [Symbol, ContextDev::Models::MonitorListParams::SearchType] How `q` matches. `prefix` (default) matches the start of words and allows one ty
      #
      # @param status [Symbol, ContextDev::Models::MonitorListParams::Status] Filter by monitor status.
      #
      # @param tags [Array<String>, nil] Comma-separated tags. Returns monitors that have any of them.
      #
      # @param target_type [Symbol, ContextDev::Models::MonitorListParams::TargetType] Filter by target type.
      #
      # @param request_options [ContextDev::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [ContextDev::Models::MonitorListResponse]
      #
      # @see ContextDev::Models::MonitorListParams
      def list(params = {})
        parsed, options = ContextDev::MonitorListParams.dump_request(params)
        query = ContextDev::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: "monitors",
          query: query,
          model: ContextDev::Models::MonitorListResponse,
          options: options
        )
      end

      # Delete a monitor along with its runs, changes, and baseline. Future runs and
      # pending webhook retries stop.
      #
      # @overload delete(monitor_id, request_options: {})
      #
      # @param monitor_id [String] ID of the monitor.
      #
      # @param request_options [ContextDev::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [ContextDev::Models::MonitorDeleteResponse]
      #
      # @see ContextDev::Models::MonitorDeleteParams
      def delete(monitor_id, params = {})
        @client.request(
          method: :delete,
          path: ["monitors/%1$s", monitor_id],
          model: ContextDev::Models::MonitorDeleteResponse,
          options: params[:request_options]
        )
      end

      # Some parameter documentations has been truncated, see
      # {ContextDev::Models::MonitorGetCreditUsageParams} for more details.
      #
      # See which monitors use the most credits. Filter by tag to split costs by
      # customer, team, or project.
      #
      # Covers up to the 10,000 most recent runs in the time window.
      #
      # @overload get_credit_usage(since: nil, tag: nil, until_: nil, request_options: {})
      #
      # @param since [Time] Count only runs created at or after this time.
      #
      # @param tag [String] Only include monitors that currently have this tag. Deleted monitors are left ou
      #
      # @param until_ [Time] Count only runs created at or before this time.
      #
      # @param request_options [ContextDev::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [ContextDev::Models::MonitorGetCreditUsageResponse]
      #
      # @see ContextDev::Models::MonitorGetCreditUsageParams
      def get_credit_usage(params = {})
        parsed, options = ContextDev::MonitorGetCreditUsageParams.dump_request(params)
        query = ContextDev::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: "monitors/credit-usage",
          query: query.transform_keys(until_: "until"),
          model: ContextDev::Models::MonitorGetCreditUsageResponse,
          options: options
        )
      end

      # See how many monitors you have and how many your plan allows.
      #
      # @overload get_limits(request_options: {})
      #
      # @param request_options [ContextDev::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [ContextDev::Models::MonitorGetLimitsResponse]
      #
      # @see ContextDev::Models::MonitorGetLimitsParams
      def get_limits(params = {})
        @client.request(
          method: :get,
          path: "monitors/limits",
          model: ContextDev::Models::MonitorGetLimitsResponse,
          options: params[:request_options]
        )
      end

      # See every change across all your monitors in one feed, newest first. Filter by
      # monitor, type, tag, or time.
      #
      # @overload list_account_changes(change_detection_type: nil, cursor: nil, limit: nil, monitor_id: nil, since: nil, tag: nil, target_type: nil, until_: nil, request_options: {})
      #
      # @param change_detection_type [Symbol, ContextDev::Models::MonitorListAccountChangesParams::ChangeDetectionType] Filter by change detection type.
      #
      # @param cursor [String] Cursor from the previous page's `next_cursor`. Omit for the first page.
      #
      # @param limit [Integer] Maximum number of changes to return per page. Defaults to 25.
      #
      # @param monitor_id [String] Return only changes from this monitor.
      #
      # @param since [Time] Return only changes detected at or after this time.
      #
      # @param tag [String] Return only changes that have this tag.
      #
      # @param target_type [Symbol, ContextDev::Models::MonitorListAccountChangesParams::TargetType] Filter by target type.
      #
      # @param until_ [Time] Return only changes detected at or before this time.
      #
      # @param request_options [ContextDev::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [ContextDev::Models::MonitorListAccountChangesResponse]
      #
      # @see ContextDev::Models::MonitorListAccountChangesParams
      def list_account_changes(params = {})
        parsed, options = ContextDev::MonitorListAccountChangesParams.dump_request(params)
        query = ContextDev::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: "monitors/changes",
          query: query.transform_keys(until_: "until"),
          model: ContextDev::Models::MonitorListAccountChangesResponse,
          options: options
        )
      end

      # See every run across all your monitors in one feed, newest first.
      #
      # @overload list_account_runs(cursor: nil, limit: nil, status: nil, request_options: {})
      #
      # @param cursor [String] Cursor from the previous page's `next_cursor`. Omit for the first page.
      #
      # @param limit [Integer] Maximum number of runs to return per page. Defaults to 25.
      #
      # @param status [Symbol, ContextDev::Models::MonitorListAccountRunsParams::Status] Filter by run status.
      #
      # @param request_options [ContextDev::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [ContextDev::Models::MonitorListAccountRunsResponse]
      #
      # @see ContextDev::Models::MonitorListAccountRunsParams
      def list_account_runs(params = {})
        parsed, options = ContextDev::MonitorListAccountRunsParams.dump_request(params)
        query = ContextDev::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: "monitors/runs",
          query: query,
          model: ContextDev::Models::MonitorListAccountRunsResponse,
          options: options
        )
      end

      # See every change a monitor has caught, newest first, with the full diff and
      # evidence.
      #
      # @overload list_changes(monitor_id, cursor: nil, limit: nil, since: nil, tag: nil, until_: nil, request_options: {})
      #
      # @param monitor_id [String] ID of the monitor.
      #
      # @param cursor [String] Cursor from the previous page's `next_cursor`. Omit for the first page.
      #
      # @param limit [Integer] Maximum number of changes to return per page. Defaults to 25.
      #
      # @param since [Time] Return only changes detected at or after this time.
      #
      # @param tag [String] Return only changes that have this tag.
      #
      # @param until_ [Time] Return only changes detected at or before this time.
      #
      # @param request_options [ContextDev::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [ContextDev::Models::MonitorListChangesResponse]
      #
      # @see ContextDev::Models::MonitorListChangesParams
      def list_changes(monitor_id, params = {})
        parsed, options = ContextDev::MonitorListChangesParams.dump_request(params)
        query = ContextDev::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: ["monitors/%1$s/changes", monitor_id],
          query: query.transform_keys(until_: "until"),
          model: ContextDev::Models::MonitorListChangesResponse,
          options: options
        )
      end

      # See every check a monitor has run, newest first, with its status, timing, and
      # credits.
      #
      # @overload list_runs(monitor_id, cursor: nil, limit: nil, status: nil, request_options: {})
      #
      # @param monitor_id [String] ID of the monitor.
      #
      # @param cursor [String] Cursor from the previous page's `next_cursor`. Omit for the first page.
      #
      # @param limit [Integer] Maximum number of runs to return per page. Defaults to 25.
      #
      # @param status [Symbol, ContextDev::Models::MonitorListRunsParams::Status] Filter by run status.
      #
      # @param request_options [ContextDev::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [ContextDev::Models::MonitorListRunsResponse]
      #
      # @see ContextDev::Models::MonitorListRunsParams
      def list_runs(monitor_id, params = {})
        parsed, options = ContextDev::MonitorListRunsParams.dump_request(params)
        query = ContextDev::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: ["monitors/%1$s/runs", monitor_id],
          query: query,
          model: ContextDev::Models::MonitorListRunsResponse,
          options: options
        )
      end

      # See exactly what changed: a plain-language summary, the diff, the URLs, and the
      # evidence behind it.
      #
      # @overload retrieve_change(change_id, request_options: {})
      #
      # @param change_id [String] ID of the change.
      #
      # @param request_options [ContextDev::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [ContextDev::Models::MonitorRetrieveChangeResponse]
      #
      # @see ContextDev::Models::MonitorRetrieveChangeParams
      def retrieve_change(change_id, params = {})
        @client.request(
          method: :get,
          path: ["monitors/changes/%1$s", change_id],
          model: ContextDev::Models::MonitorRetrieveChangeResponse,
          options: params[:request_options]
        )
      end

      # See how a run went: status, timing, credits, webhook deliveries, and the change
      # it found, if any.
      #
      # @overload retrieve_run(run_id, monitor_id:, request_options: {})
      #
      # @param run_id [String] ID of the run.
      #
      # @param monitor_id [String] ID of the monitor.
      #
      # @param request_options [ContextDev::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [ContextDev::Models::MonitorRetrieveRunResponse]
      #
      # @see ContextDev::Models::MonitorRetrieveRunParams
      def retrieve_run(run_id, params)
        parsed, options = ContextDev::MonitorRetrieveRunParams.dump_request(params)
        monitor_id =
          parsed.delete(:monitor_id) do
            raise ArgumentError.new("missing required path argument #{_1}")
          end
        @client.request(
          method: :get,
          path: ["monitors/%1$s/runs/%2$s", monitor_id, run_id],
          model: ContextDev::Models::MonitorRetrieveRunResponse,
          options: options
        )
      end

      # Replace a monitor's webhook signing secret. The new one signs every delivery
      # from now on, including retries.
      #
      # @overload rotate_webhook_secret(monitor_id, request_options: {})
      #
      # @param monitor_id [String] ID of the monitor.
      #
      # @param request_options [ContextDev::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [ContextDev::Models::MonitorRotateWebhookSecretResponse]
      #
      # @see ContextDev::Models::MonitorRotateWebhookSecretParams
      def rotate_webhook_secret(monitor_id, params = {})
        @client.request(
          method: :post,
          path: ["monitors/%1$s/webhook/rotate-secret", monitor_id],
          model: ContextDev::Models::MonitorRotateWebhookSecretResponse,
          options: params[:request_options]
        )
      end

      # Check for changes right now, without touching the schedule. Returns a run ID to
      # poll.
      #
      # Paused monitors return `409`.
      #
      # @overload run(monitor_id, request_options: {})
      #
      # @param monitor_id [String] ID of the monitor.
      #
      # @param request_options [ContextDev::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [ContextDev::Models::MonitorRunResponse]
      #
      # @see ContextDev::Models::MonitorRunParams
      def run(monitor_id, params = {})
        @client.request(
          method: :post,
          path: ["monitors/%1$s/run", monitor_id],
          model: ContextDev::Models::MonitorRunResponse,
          options: params[:request_options]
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
