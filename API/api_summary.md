# API Summary

## What is a REST API?
(2-3 sentences in your own words: what it is, how a client asks a server for data over HTTP, and that the data usually comes back as JSON.)

## HTTP Status Codes Observed
- **200 OK:** the request worked and the server returned the data. I saw this when fetching my own GitHub profile.
- **404 Not Found:** the server could not find what I asked for. I saw this when requesting a username that doesn't exist.

## jq Filter Used
`cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'`

- `cat API/github_profile.json`: prints the saved JSON file
- `|`: passes that output into jq
- `jq '...'`: reads and transforms JSON
- `{ ... }`: builds a new JSON object with only the fields I chose
- `name:.name`: takes the `name` field and keeps the key `name`
- `repos:.public_repos`: takes `public_repos` and renames it `repos`
- `followers:.followers`: takes the follower count
- `joined:.created_at`: takes the account creation date and renames it `joined`
