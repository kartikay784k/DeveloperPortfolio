# API Summary

## What is a REST API?
A REST API is a way for two programs to talk over the web using standard HTTP requests like GET. One program asks for data from a URL, and the server sends back structured data, usually in JSON format.

## HTTP Status Codes
- **200 (OK):** The request succeeded and the server returned the requested data.
- **404 (Not Found):** The requested resource or URL could not be found on the server.

## Explaining the `jq` Filter
Command used:
`cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'`

- `{ ... }` builds a new, smaller JSON object with only the fields I want.
- `name:.name` keeps the `name` key and pulls `.name` from the GitHub JSON.
- `repos:.public_repos` creates a `repos` key using `.public_repos`.
- `followers:.followers` keeps the `followers` count.
- `joined:.created_at` renames `created_at` to `joined` so it is easier to read.
