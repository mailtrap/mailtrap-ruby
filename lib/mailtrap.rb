# frozen_string_literal: true

require_relative 'mailtrap/action_mailer' if defined? ActionMailer
require_relative 'mailtrap/mail'
require_relative 'mailtrap/errors'
require_relative 'mailtrap/version'
require_relative 'mailtrap/accounts_api'
require_relative 'mailtrap/account_accesses_api'
require_relative 'mailtrap/api_tokens_api'
require_relative 'mailtrap/permissions_api'
require_relative 'mailtrap/sub_accounts_api'
require_relative 'mailtrap/billing_api'
require_relative 'mailtrap/email_templates_api'
require_relative 'mailtrap/templates_api'
require_relative 'mailtrap/contacts_api'
require_relative 'mailtrap/contact_lists_api'
require_relative 'mailtrap/contact_segments_api'
require_relative 'mailtrap/contact_fields_api'
require_relative 'mailtrap/contact_imports_api'
require_relative 'mailtrap/contact_exports_api'
require_relative 'mailtrap/contact_events_api'
require_relative 'mailtrap/suppressions_api'
require_relative 'mailtrap/tracking_opt_outs_api'
require_relative 'mailtrap/email_campaigns_api'
require_relative 'mailtrap/subscription_topics_api'
require_relative 'mailtrap/marketing_stats_api'
require_relative 'mailtrap/domains_api'
require_relative 'mailtrap/sending_domains_api'
require_relative 'mailtrap/company_info_api'
require_relative 'mailtrap/email_logs_api'
require_relative 'mailtrap/projects_api'
require_relative 'mailtrap/sandboxes_api'
require_relative 'mailtrap/inboxes_api'
require_relative 'mailtrap/sandbox_messages_api'
require_relative 'mailtrap/sandbox_attachments_api'
require_relative 'mailtrap/stats_api'
require_relative 'mailtrap/webhooks_api'
require_relative 'mailtrap/webhooks'
require_relative 'mailtrap/inbound_folders_api'
require_relative 'mailtrap/inbound_inboxes_api'
require_relative 'mailtrap/inbound_messages_api'
require_relative 'mailtrap/inbound_threads_api'
require_relative 'mailtrap/inbound_forward_rules_api'

module Mailtrap
  # @!macro api_errors
  #   @raise [Mailtrap::Error] If the API request fails with a client or server error
  #   @raise [Mailtrap::AuthorizationError] If the API key is invalid
  #   @raise [Mailtrap::RejectionError] If the server refuses to process the request
  #   @raise [Mailtrap::RateLimitError] If too many requests are made
end
