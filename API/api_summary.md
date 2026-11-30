# API Summary

## What is a REST API?
A REST API lets one program talk to another over the internet using normal web requests (GET, POST and so on). The client asks for a resource at a URL, and the server sends back data, usually as JSON. It is like ordering from a menu: you ask for something specific and the server returns exactly that.

## HTTP Status Codes Observed
- **200 OK**: the request worked and the server returned the data. I got this when fetching my GitHub profile and the JSONPlaceholder posts.
- **404 Not Found**: the server could not find what I asked for. I got this when requesting a GitHub user that does not exist.

## jq Filter Used


| Part | What it does |
|------|--------------|
| `jq` | command-line tool for reading and filtering JSON |
| `{ ... }` | builds a new JSON object containing only the fields I choose |
| `name:.name` | takes the `name` field and keeps the key name `name` |
| `repos:.public_repos` | takes `public_repos` and renames it `repos` |
| `followers:.followers` | takes the follower count |
| `joined:.created_at` | takes the account creation date and renames it `joined` |

I also used `jq length` on the posts file, which counts the items in the JSON array (100 posts).

## The exact jq command I ran

    cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
