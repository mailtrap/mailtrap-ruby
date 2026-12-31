## [2.22.0] - 2026-12-30

<!-- Release notes generated using configuration in .github/release.yml at main -->

## What's Changed
### Changes
* Add Contact Segments API and contacts listing by @oshchyhol in https://github.com/mailtrap/mailtrap-ruby/pull/158
### Dependencies
* Bump yard from 0.9.46 to 0.9.47 in the minor-and-patch group by @dependabot[bot] in https://github.com/mailtrap/mailtrap-ruby/pull/160
* Bump webmock from 4.1.0 to 5.0.0 by @dependabot[bot] in https://github.com/mailtrap/mailtrap-ruby/pull/162
* Bump ruby/setup-ruby from 1.347.0 to 1.349.0 in the actions group by @dependabot[bot] in https://github.com/mailtrap/mailtrap-ruby/pull/161
* Bump webmock from 5.0.0 to 5.1.1 in the minor-and-patch group by @dependabot[bot] in https://github.com/mailtrap/mailtrap-ruby/pull/163


**Full Changelog**: https://github.com/mailtrap/mailtrap-ruby/compare/v2.21.1...v2.22.0

## [2.21.1] - 2026-12-16

<!-- Release notes generated using configuration in .github/release.yml at main -->

## What's Changed
### Dependencies
* Bump webmock from 3.42.0 to 4.1.0 by @dependabot[bot] in https://github.com/mailtrap/mailtrap-ruby/pull/157
* Bump ruby/setup-ruby from 1.345.0 to 1.347.0 in the actions group by @dependabot[bot] in https://github.com/mailtrap/mailtrap-ruby/pull/155
* Bump the minor-and-patch group with 2 updates by @dependabot[bot] in https://github.com/mailtrap/mailtrap-ruby/pull/156


**Full Changelog**: https://github.com/mailtrap/mailtrap-ruby/compare/v2.21.0...v2.21.1

## [2.21.0] - 2026-12-07

<!-- Release notes generated using configuration in .github/release.yml at main -->

## What's Changed
### Changes
* Add rejected_at to the thread message delivery by @piobeny in https://github.com/mailtrap/mailtrap-ruby/pull/143
* Update vulnerable dev dependencies and restrict CI token permissions by @izikaj in https://github.com/mailtrap/mailtrap-ruby/pull/145
* Require Ruby 3.2 or later by @izikaj in https://github.com/mailtrap/mailtrap-ruby/pull/147
* Pin actions/checkout and ruby/setup-ruby to commit SHAs by @izikaj in https://github.com/mailtrap/mailtrap-ruby/pull/148
* fix: don't send ActionMailer template fields as custom headers by @pcbeingused33 in https://github.com/mailtrap/mailtrap-ruby/pull/149
* Add Subscription Topics and topic fields on campaigns, contacts, imports, suppressions, email logs and webhooks by @Rabsztok in https://github.com/mailtrap/mailtrap-ruby/pull/144
### Dependencies
* Bump actions/checkout from 4 to 7 in the actions group by @dependabot[bot] in https://github.com/mailtrap/mailtrap-ruby/pull/146
* Bump the minor-and-patch group with 7 updates by @dependabot[bot] in https://github.com/mailtrap/mailtrap-ruby/pull/150
* Bump rdoc from 7.1.0 to 8.1.0 by @dependabot[bot] in https://github.com/mailtrap/mailtrap-ruby/pull/151
* Bump the minor-and-patch group with 2 updates by @dependabot[bot] in https://github.com/mailtrap/mailtrap-ruby/pull/153
* Bump rubygems/configure-rubygems-credentials from 2.1.0 to 2.2.0 in the actions group by @dependabot[bot] in https://github.com/mailtrap/mailtrap-ruby/pull/152

## New Contributors
* @pcbeingused33 made their first contribution in https://github.com/mailtrap/mailtrap-ruby/pull/149

**Full Changelog**: https://github.com/mailtrap/mailtrap-ruby/compare/v2.20.1...v2.21.0

## [2.20.1] - 2026-11-12

## What's Changed
* Add release workflow by @IgorDobryn in https://github.com/mailtrap/mailtrap-ruby/pull/141


**Full Changelog**: https://github.com/mailtrap/mailtrap-ruby/compare/v2.20.0...v2.20.1

## [2.20.0] - 2026-11-09

## What's Changed
* add sub account deletion by @oshchyhol in https://github.com/mailtrap/mailtrap-ruby/pull/130
* Add Sandbox and Domain names; deprecate the Inbox and SendingDomain names by @Rabsztok in https://github.com/mailtrap/mailtrap-ruby/pull/139


**Full Changelog**: https://github.com/mailtrap/mailtrap-ruby/compare/v2.19.0...v2.20.0

## [2.19.0] - 2026-10-29

## What's Changed
* Add MarketingStatsAPI for GET /api/marketing/stats by @Rabsztok in https://github.com/mailtrap/mailtrap-ruby/pull/136
* Fix CI on Ubuntu 26.04 by testing Ruby series, not exact patches by @Rabsztok in https://github.com/mailtrap/mailtrap-ruby/pull/137


**Full Changelog**: https://github.com/mailtrap/mailtrap-ruby/compare/v2.18.0...v2.19.0

## [2.18.0] - 2026-10-07

## What's Changed
* Add inbound forward rules, forward outcomes, thread delivery and search by @mklocek in https://github.com/mailtrap/mailtrap-ruby/pull/132


**Full Changelog**: https://github.com/mailtrap/mailtrap-ruby/compare/v2.17.0...v2.18.0

## [2.17.0] - 2026-10-07

## What's Changed
* Add TemplatesAPI for the paginated /api/templates endpoints by @izikaj in https://github.com/mailtrap/mailtrap-ruby/pull/133

## New Contributors
* @izikaj made their first contribution in https://github.com/mailtrap/mailtrap-ruby/pull/133

**Full Changelog**: https://github.com/mailtrap/mailtrap-ruby/compare/v2.16.0...v2.17.0

## [2.16.0] - 2026-08-31

## What's Changed
* MT-23076: support expires_at for api token create and reset by @oshchyhol in https://github.com/mailtrap/mailtrap-ruby/pull/122
* MT-23762: redact api token values from VCR cassettes by @oshchyhol in https://github.com/mailtrap/mailtrap-ruby/pull/125

## New Contributors
* @oshchyhol made their first contribution in https://github.com/mailtrap/mailtrap-ruby/pull/122

**Full Changelog**: https://github.com/mailtrap/mailtrap-ruby/compare/v2.15.0...v2.16.0

## [2.15.0] - 2026-08-28

## What's Changed
* Accept all sending domain update options by @mklocek in https://github.com/mailtrap/mailtrap-ruby/pull/126
* Add tracking opt-outs and create-suppression endpoints by @mklocek in https://github.com/mailtrap/mailtrap-ruby/pull/127


**Full Changelog**: https://github.com/mailtrap/mailtrap-ruby/compare/v2.14.0...v2.15.0

## [2.14.0] - 2026-08-14

## What's Changed
* MT-22401: Add Email Campaigns API by @Rabsztok in https://github.com/mailtrap/mailtrap-ruby/pull/119


**Full Changelog**: https://github.com/mailtrap/mailtrap-ruby/compare/v2.13.0...v2.14.0

## [2.13.0] - 2026-08-04

## What's Changed
* Add inbound_receiving webhook support by @mklocek in https://github.com/mailtrap/mailtrap-ruby/pull/120


**Full Changelog**: https://github.com/mailtrap/mailtrap-ruby/compare/v2.12.0...v2.13.0

## [2.12.0] - 2026-07-24

## What's Changed
* MT-22678: Add name search filter to contact lists listing by @Rabsztok in https://github.com/mailtrap/mailtrap-ruby/pull/116
* Add Inbound Email v2 API support by @mklocek in https://github.com/mailtrap/mailtrap-ruby/pull/117


**Full Changelog**: https://github.com/mailtrap/mailtrap-ruby/compare/v2.11.1...v2.12.0

## [2.11.1] - 2026-07-02

## What's Changed
* Release v2.11.0 by @IgorDobryn in https://github.com/mailtrap/mailtrap-ruby/pull/109
* MT-22022: Add webhook signature verification helper by @Rabsztok in https://github.com/mailtrap/mailtrap-ruby/pull/110
* Add draft-release workflow placeholder by @IgorDobryn in https://github.com/mailtrap/mailtrap-ruby/pull/111
* Implement draft-release workflow by @IgorDobryn in https://github.com/mailtrap/mailtrap-ruby/pull/112

## New Contributors
* @Rabsztok made their first contribution in https://github.com/mailtrap/mailtrap-ruby/pull/110

**Full Changelog**: https://github.com/mailtrap/mailtrap-ruby/compare/v2.11.0...v2.11.1

## [2.11.0] - 2026-05-14
## What's Changed
* Update sandboxes api by @IgorDobryn in https://github.com/mailtrap/mailtrap-ruby/pull/103
* Sending domains endpoints by @IgorDobryn in https://github.com/mailtrap/mailtrap-ruby/pull/104
* Add contact endpoints by @IgorDobryn in https://github.com/mailtrap/mailtrap-ruby/pull/105
* Account management API by @IgorDobryn in https://github.com/mailtrap/mailtrap-ruby/pull/106
* Add api token endpoints by @IgorDobryn in https://github.com/mailtrap/mailtrap-ruby/pull/107
* Add webhook endpoints by @IgorDobryn in https://github.com/mailtrap/mailtrap-ruby/pull/108


## [2.10.0] - 2026-03-23

- Add Email Logs API (list and get email sending logs with filters and cursor pagination)
- Add `list_each` to Sandbox Messages API for automatic pagination over all messages

## [2.9.0] - 2026-03-13

- Add Sending Stats API
- Parse `reply_to` as a structured address field instead of passing it as a raw
  header when sending with Action Mailer

## [2.8.0] - 2026-03-03

- Add Account Accesses API
- Add Billing API

## [2.7.0] - 2026-02-24

- Add Sandbox Messages API
- Add Sending Domains API
- Add Sandbox Attachments API
- Add Accounts API

## [2.6.0] - 2026-01-27

- Add Inboxes API
- Add Projects API
- Models' `to_h` now returns all fields without compacting

## [2.5.0] - 2025-11-10

- Add Contact Imports API
- Add Suppressions API
- Write the message IDs to the message when sending with Action Mailer
- Fix versioning :)

## [2.4.1] - 2025-08-21

- Set `template_uuid` and `template_variables` when building mail from `Mail::Message`

## [2.4.0] - 2025-08-04

- Add Email Templates API
- Add Contacts API
- Add Contact Fields API
- Add Contact Lists API
- Add Batch Sending
- Deprecate `Mailtrap::Mail::FromTemplate` in favour of `Mailtrap::Mail.from_template`

## [2.3.0] - 2025-03-06

- Drop Ruby 3.0 support
- Update dependencies

## [2.2.0] - 2024-12-18

- Added `reply_to` parameter support

## [2.1.2] - 2024-12-13

- Improved handling of invalid `from`, `to`, `cc`, `bcc` headers when sending
  with Action Mailer

## [2.1.1] - 2024-12-11

- Improved handling of empty `from` header when sending with Action Mailer

## [2.1.0] - 2024-07-08

- Fixed extraneous headers added by ActionMailer #21
- Dropped Ruby 2.7 support and added test coverage for Ruby up to 3.3 #22

## [2.0.0] - 2024-03-20

- Added arguments for `Mailtrap::Client`
  - `bulk` to use Mailtrap bulk sending API
  - `sandbox` to use Mailtrap sandbox API
  - `inbox_id` required when using Mailtrap sandbox API

- Removed Sending namespace, affected classes:
  - `Mailtrap::Sending::Client` -> `Mailtrap::Client`
  - `Mailtrap::Sending::Error` -> `Mailtrap::Error`
  - `Mailtrap::Sending::AttachmentContentError` -> `Mailtrap::AttachmentContentError`
  - `Mailtrap::Sending::AuthorizationError` -> `Mailtrap::AuthorizationError`
  - `Mailtrap::Sending::MailSizeError` -> `Mailtrap::MailSizeError`
  - `Mailtrap::Sending::RateLimitError` -> `Mailtrap::RateLimitError`
  - `Mailtrap::Sending::RejectionError` -> `Mailtrap::RejectionError`

## [1.2.2] - 2023-11-01

- Improved error handling

## [1.2.1] - 2023-04-12

- Set custom user agent

## [1.2.0] - 2023-01-27

- Breaking changes:
  - move `Mailtrap::Sending::Mail` class to `Mailtrap::Mail::Base`
  - move `Mailtrap::Sending::Convert` to `Mailtrap::Mail`
- Add mail gem 2.8 support
- Add email template support

## [1.1.1] - 2022-10-14

- Fix custom port and host usage

## [1.1.0] - 2022-07-22

- Add ActionMailer support

## [1.0.1] - 2022-06-20

- Update packed files list

## [1.0.0] - 2022-06-14

- Initial release
