require 'mailtrap'

account_id = 3229
client = Mailtrap::Client.new(api_key: 'your-api-key')
contact_segments = Mailtrap::ContactSegmentsAPI.new(account_id, client)

# Set your API credentials as environment variables
# export MAILTRAP_API_KEY='your-api-key'
# export MAILTRAP_ACCOUNT_ID=your-account-id

# contact_segments = Mailtrap::ContactSegmentsAPI.new

# Get the contact segments (paginated, oldest first, without contact counts)
list = contact_segments.list(per_page: 50)
# => #<struct Mailtrap::ContactSegmentsListResponse
#      data=[#<struct Mailtrap::ContactSegment id=12, name="Engaged Acme customers", ...>],
#      pagination={:token=>1, :prev_token=>nil, :next_token=>2, ...}>

# Get the next page
next_token = list.pagination[:next_token]
contact_segments.list(per_page: 50, token: next_token) if next_token

# Create a contact segment. A contact matches when it matches every condition of at least one group;
# see the API docs for the fields, operators and values. Invalid conditions raise Mailtrap::Error
segment = contact_segments.create(
  name: 'Acme customers',
  conditions: [
    [
      { name: 'email', operator: 'ends_with', value: '@acme.com' }
    ]
  ]
)
# => #<struct Mailtrap::ContactSegment
#      id=13,
#      name="Acme customers",
#      conditions=[[{:name=>"email", :operator=>"ends_with", :value=>"@acme.com"}]],
#      created_at="2026-11-20T10:15:30.123Z",
#      updated_at="2026-11-20T10:15:30.123Z",
#      stats=nil>

# Get a contact segment with its contact counts
contact_segments.get(segment.id)
# => #<struct Mailtrap::ContactSegment
#      id=13,
#      name="Acme customers",
#      conditions=[[{:name=>"email", :operator=>"ends_with", :value=>"@acme.com"}]],
#      created_at="2026-11-20T10:15:30.123Z",
#      updated_at="2026-11-20T10:15:30.123Z",
#      stats={:contacts_count=>340, :subscribed_contacts_count=>310}>

# Get the subscribed contacts of the segment (see contacts_api.rb)
Mailtrap::ContactsAPI.new(account_id, client).list(segment_id: segment.id, status: 'subscribed')
# => #<struct Mailtrap::ContactsListResponse data=[#<struct Mailtrap::Contact ...>], pagination={...}>

# Rename the segment; the conditions are left out, so they stay as they are
contact_segments.update(segment.id, name: 'Acme customers 2')
# => #<struct Mailtrap::ContactSegment
#      id=13,
#      name="Acme customers 2",
#      conditions=[[{:name=>"email", :operator=>"ends_with", :value=>"@acme.com"}]],
#      ...>

# Remove all conditions
contact_segments.update(segment.id, conditions: [])
# => #<struct Mailtrap::ContactSegment id=13, name="Acme customers 2", conditions=[], ...>

# Delete the segment; raises Mailtrap::Error while a campaign that uses it is scheduled or sending
contact_segments.delete(segment.id)
