# REST API Interaction Summary

## What is a REST API?
A REST (Representational State Transfer) API is a web standard that lets applications exchange data over HTTP using methods like GET, POST, PUT, and DELETE. Clients request resources from URLs and typically receive structured responses in JSON format.

## HTTP Status Codes
* **200 OK:** The request succeeded and the server returned the expected data.
* **404 Not Found:** The requested resource or endpoint could not be found at that URL (for example, looking up a username that does not exist).

## `jq` Filter Breakdown
Filter used:
`cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'`

* `{ ... }` builds a new JSON object with only the selected fields.
* `name:.name` keeps the `name` field.
* `repos:.public_repos` pulls `public_repos` under the key `repos`.
* `followers:.followers` pulls `followers`.
* `joined:.created_at` pulls `created_at` under the key `joined`.
