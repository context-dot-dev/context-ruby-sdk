# typed: strong

module ContextDev
  module Resources
    class Browser
      # See the saved sign-ins your organization can scrape with.
      class Profiles
        # See every saved sign-in your organization can scrape with, newest first. Pass a
        # profile's `id` to `POST /web/scrape` as `sharedParams.profile.profileId` to
        # scrape as that user.
        sig do
          params(
            cursor: String,
            limit: Integer,
            request_options: ContextDev::RequestOptions::OrHash
          ).returns(ContextDev::Models::Browser::ProfileListResponse)
        end
        def list(
          # Cursor from the previous page's `next_cursor`. Omit for the first page.
          cursor: nil,
          # Maximum number of profiles to return per page.
          limit: nil,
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
end
