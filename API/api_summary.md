# API Summary

## What is a REST API?
A REST API lets programs talk to a server over HTTP using URLs and methods like GET and POST. The server returns data, usually JSON, so different apps can share information without knowing each other's internals.

## HTTP status codes observed
- **200 OK**: the request succeeded and data was returned.
- **404 Not Found**: the requested resource or URL does not exist.

## jq filter used
`jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'`
- `{ ... }` builds a new JSON object from selected fields.
- `name:.name` picks the `name` field and keeps the key `name`.
- `repos:.public_repos` renames `public_repos` to `repos`.
- `followers:.followers` picks the follower count.
- `joined:.created_at` renames the account creation date to `joined`.
