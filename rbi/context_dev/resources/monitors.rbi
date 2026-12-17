# typed: strong

module ContextDev
  module Resources
    # Watch pages, sitemaps, searches, and site data, and get alerted when something
    # changes.
    class Monitors
      # Get alerted when a page, a sitemap, search results, or data on a site changes.
      # Check as often as every 10 minutes and get a webhook for every change.
      #
      # Pass `webhook` to get notified. The first run starts right away and records a
      # baseline.
      sig do
        params(
          name: String,
          target:
            T.any(
              ContextDev::MonitorCreateParams::Target::Page::OrHash,
              ContextDev::MonitorCreateParams::Target::Sitemap::OrHash,
              ContextDev::MonitorCreateParams::Target::Extract::OrHash,
              ContextDev::MonitorCreateParams::Target::Search::OrHash
            ),
          change_detection:
            T.any(
              ContextDev::MonitorCreateParams::ChangeDetection::Exact::OrHash,
              ContextDev::MonitorCreateParams::ChangeDetection::Semantic::OrHash
            ),
          mode: ContextDev::MonitorCreateParams::Mode::OrSymbol,
          policies: T::Array[String],
          schedule: ContextDev::MonitorCreateParams::Schedule::OrHash,
          tags: T::Array[String],
          webhook: T.nilable(ContextDev::MonitorCreateParams::Webhook::OrHash),
          request_options: ContextDev::RequestOptions::OrHash
        ).returns(ContextDev::Models::MonitorCreateResponse)
      end
      def create(
        # Display name for the monitor.
        name:,
        # What to watch: a page, a sitemap, data extracted from a site, or web search
        # results.
        target:,
        # How changes are judged. Defaults to `semantic` for extract targets, search
        # targets, and pages with `instructions`; otherwise `exact`. Sitemaps support only
        # `exact`, and extract targets only `semantic`.
        change_detection: nil,
        # Monitor category. Always `web`.
        mode: nil,
        # IDs of access policies to apply to every run. Access policies must be enabled
        # for your organization.
        policies: nil,
        # Run at a fixed interval, anywhere from every 10 minutes to once a year.
        schedule: nil,
        # Labels for grouping monitors. Filter monitors, changes, and credit usage by tag.
        tags: nil,
        # Webhook that receives monitor events. `null` when no webhook is configured.
        webhook: nil,
        request_options: {}
      )
      end

      # See what a monitor is watching, whether it's healthy, and the baseline it
      # compares against.
      sig do
        params(
          monitor_id: String,
          request_options: ContextDev::RequestOptions::OrHash
        ).returns(ContextDev::Models::MonitorRetrieveResponse)
      end
      def retrieve(
        # ID of the monitor.
        monitor_id,
        request_options: {}
      )
      end

      # Change what you watch, how often, or who gets alerted. Pause and resume any
      # time.
      #
      # Changing the target or change detection replaces the baseline and queues a new
      # baseline run.
      sig do
        params(
          monitor_id: String,
          change_detection:
            T.any(
              ContextDev::MonitorUpdateParams::ChangeDetection::Exact::OrHash,
              ContextDev::MonitorUpdateParams::ChangeDetection::Semantic::OrHash
            ),
          name: String,
          policies: T::Array[String],
          schedule: ContextDev::MonitorUpdateParams::Schedule::OrHash,
          status: ContextDev::MonitorUpdateParams::Status::OrSymbol,
          tags: T::Array[String],
          target:
            T.any(
              ContextDev::MonitorUpdateParams::Target::Page::OrHash,
              ContextDev::MonitorUpdateParams::Target::Sitemap::OrHash,
              ContextDev::MonitorUpdateParams::Target::Extract::OrHash,
              ContextDev::MonitorUpdateParams::Target::Search::OrHash
            ),
          webhook: T.nilable(ContextDev::MonitorUpdateParams::Webhook::OrHash),
          request_options: ContextDev::RequestOptions::OrHash
        ).returns(ContextDev::Models::MonitorUpdateResponse)
      end
      def update(
        # ID of the monitor.
        monitor_id,
        # How changes are judged. Defaults to `semantic` for extract targets, search
        # targets, and pages with `instructions`; otherwise `exact`. Sitemaps support only
        # `exact`, and extract targets only `semantic`.
        change_detection: nil,
        # Display name for the monitor.
        name: nil,
        # IDs of access policies to apply to every run. Send an empty list to remove them.
        # Access policies must be enabled for your organization.
        policies: nil,
        # Run at a fixed interval, anywhere from every 10 minutes to once a year.
        schedule: nil,
        # `paused` stops scheduled runs. `active` resumes them and runs the monitor
        # promptly.
        status: nil,
        # Labels for grouping monitors. Filter monitors, changes, and credit usage by tag.
        tags: nil,
        # What to watch: a page, a sitemap, data extracted from a site, or web search
        # results.
        target: nil,
        # Set to `null` to remove the webhook. Changing `url` generates a new secret.
        webhook: nil,
        request_options: {}
      )
      end

      # See everything you're watching, newest first. Search by name, URL, or
      # instructions, and filter by status, type, or tag.
      sig do
        params(
          change_detection_type:
            ContextDev::MonitorListParams::ChangeDetectionType::OrSymbol,
          cursor: String,
          limit: Integer,
          q: String,
          search_by:
            T.nilable(
              T::Array[ContextDev::MonitorListParams::SearchBy::OrSymbol]
            ),
          search_type: ContextDev::MonitorListParams::SearchType::OrSymbol,
          status: ContextDev::MonitorListParams::Status::OrSymbol,
          tags: T.nilable(T::Array[String]),
          target_type: ContextDev::MonitorListParams::TargetType::OrSymbol,
          request_options: ContextDev::RequestOptions::OrHash
        ).returns(ContextDev::Models::MonitorListResponse)
      end
      def list(
        # Filter by change detection type.
        change_detection_type: nil,
        # Cursor from the previous page's `next_cursor`. Omit for the first page.
        cursor: nil,
        # Maximum number of monitors to return per page. Defaults to 25.
        limit: nil,
        # Text to search for in the fields listed in `search_by`.
        q: nil,
        # Comma-separated fields to search with `q`. Defaults to all. For search monitors,
        # `url` matches the query.
        search_by: nil,
        # How `q` matches. `prefix` (default) matches the start of words and allows one
        # typo. `exact` matches whole words.
        search_type: nil,
        # Filter by monitor status.
        status: nil,
        # Comma-separated tags. Returns monitors that have any of them.
        tags: nil,
        # Filter by target type.
        target_type: nil,
        request_options: {}
      )
      end

      # Delete a monitor along with its runs, changes, and baseline. Future runs and
      # pending webhook retries stop.
      sig do
        params(
          monitor_id: String,
          request_options: ContextDev::RequestOptions::OrHash
        ).returns(ContextDev::Models::MonitorDeleteResponse)
      end
      def delete(
        # ID of the monitor.
        monitor_id,
        request_options: {}
      )
      end

      # See which monitors use the most credits. Filter by tag to split costs by
      # customer, team, or project.
      #
      # Covers up to the 10,000 most recent runs in the time window.
      sig do
        params(
          since: Time,
          tag: String,
          until_: Time,
          request_options: ContextDev::RequestOptions::OrHash
        ).returns(ContextDev::Models::MonitorGetCreditUsageResponse)
      end
      def get_credit_usage(
        # Count only runs created at or after this time.
        since: nil,
        # Only include monitors that currently have this tag. Deleted monitors are left
        # out.
        tag: nil,
        # Count only runs created at or before this time.
        until_: nil,
        request_options: {}
      )
      end

      # See how many monitors you have and how many your plan allows.
      sig do
        params(request_options: ContextDev::RequestOptions::OrHash).returns(
          ContextDev::Models::MonitorGetLimitsResponse
        )
      end
      def get_limits(request_options: {})
      end

      # See every change across all your monitors in one feed, newest first. Filter by
      # monitor, type, tag, or time.
      sig do
        params(
          change_detection_type:
            ContextDev::MonitorListAccountChangesParams::ChangeDetectionType::OrSymbol,
          cursor: String,
          limit: Integer,
          monitor_id: String,
          since: Time,
          tag: String,
          target_type:
            ContextDev::MonitorListAccountChangesParams::TargetType::OrSymbol,
          until_: Time,
          request_options: ContextDev::RequestOptions::OrHash
        ).returns(ContextDev::Models::MonitorListAccountChangesResponse)
      end
      def list_account_changes(
        # Filter by change detection type.
        change_detection_type: nil,
        # Cursor from the previous page's `next_cursor`. Omit for the first page.
        cursor: nil,
        # Maximum number of changes to return per page. Defaults to 25.
        limit: nil,
        # Return only changes from this monitor.
        monitor_id: nil,
        # Return only changes detected at or after this time.
        since: nil,
        # Return only changes that have this tag.
        tag: nil,
        # Filter by target type.
        target_type: nil,
        # Return only changes detected at or before this time.
        until_: nil,
        request_options: {}
      )
      end

      # See every run across all your monitors in one feed, newest first.
      sig do
        params(
          cursor: String,
          limit: Integer,
          status: ContextDev::MonitorListAccountRunsParams::Status::OrSymbol,
          request_options: ContextDev::RequestOptions::OrHash
        ).returns(ContextDev::Models::MonitorListAccountRunsResponse)
      end
      def list_account_runs(
        # Cursor from the previous page's `next_cursor`. Omit for the first page.
        cursor: nil,
        # Maximum number of runs to return per page. Defaults to 25.
        limit: nil,
        # Filter by run status.
        status: nil,
        request_options: {}
      )
      end

      # See every change a monitor has caught, newest first, with the full diff and
      # evidence.
      sig do
        params(
          monitor_id: String,
          cursor: String,
          limit: Integer,
          since: Time,
          tag: String,
          until_: Time,
          request_options: ContextDev::RequestOptions::OrHash
        ).returns(ContextDev::Models::MonitorListChangesResponse)
      end
      def list_changes(
        # ID of the monitor.
        monitor_id,
        # Cursor from the previous page's `next_cursor`. Omit for the first page.
        cursor: nil,
        # Maximum number of changes to return per page. Defaults to 25.
        limit: nil,
        # Return only changes detected at or after this time.
        since: nil,
        # Return only changes that have this tag.
        tag: nil,
        # Return only changes detected at or before this time.
        until_: nil,
        request_options: {}
      )
      end

      # See every check a monitor has run, newest first, with its status, timing, and
      # credits.
      sig do
        params(
          monitor_id: String,
          cursor: String,
          limit: Integer,
          status: ContextDev::MonitorListRunsParams::Status::OrSymbol,
          request_options: ContextDev::RequestOptions::OrHash
        ).returns(ContextDev::Models::MonitorListRunsResponse)
      end
      def list_runs(
        # ID of the monitor.
        monitor_id,
        # Cursor from the previous page's `next_cursor`. Omit for the first page.
        cursor: nil,
        # Maximum number of runs to return per page. Defaults to 25.
        limit: nil,
        # Filter by run status.
        status: nil,
        request_options: {}
      )
      end

      # See exactly what changed: a plain-language summary, the diff, the URLs, and the
      # evidence behind it.
      sig do
        params(
          change_id: String,
          request_options: ContextDev::RequestOptions::OrHash
        ).returns(ContextDev::Models::MonitorRetrieveChangeResponse)
      end
      def retrieve_change(
        # ID of the change.
        change_id,
        request_options: {}
      )
      end

      # See how a run went: status, timing, credits, webhook deliveries, and the change
      # it found, if any.
      sig do
        params(
          run_id: String,
          monitor_id: String,
          request_options: ContextDev::RequestOptions::OrHash
        ).returns(ContextDev::Models::MonitorRetrieveRunResponse)
      end
      def retrieve_run(
        # ID of the run.
        run_id,
        # ID of the monitor.
        monitor_id:,
        request_options: {}
      )
      end

      # Replace a monitor's webhook signing secret. The new one signs every delivery
      # from now on, including retries.
      sig do
        params(
          monitor_id: String,
          request_options: ContextDev::RequestOptions::OrHash
        ).returns(ContextDev::Models::MonitorRotateWebhookSecretResponse)
      end
      def rotate_webhook_secret(
        # ID of the monitor.
        monitor_id,
        request_options: {}
      )
      end

      # Check for changes right now, without touching the schedule. Returns a run ID to
      # poll.
      #
      # Paused monitors return `409`.
      sig do
        params(
          monitor_id: String,
          request_options: ContextDev::RequestOptions::OrHash
        ).returns(ContextDev::Models::MonitorRunResponse)
      end
      def run(
        # ID of the monitor.
        monitor_id,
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
