# Notice

The fifteen `*.yml` files in this folder are Algolia's description of its API, copied from
https://github.com/algolia/api-clients-automation, where they stand in the folder `specs/bundled` on `main` under the
same names. The weekly update (`.github/workflows/update.yml`) copies them again, from the addresses in `source.json`, so the history
of each file says when its copy was made. They are unchanged.

They are Copyright (c) Algolia, Inc. and licensed under the MIT License, whose text stands in `LICENSE` beside them
as it stands in that repository (`LICENSE.md`); the update stops
when that text changes. No file states other terms. This package is not affiliated with
Algolia.

`specs/bundled/algoliasearch.yml` is not copied: it describes the small client, and each of its operations stands in
`search.yml` or `recommend.yml`.

## Parts

One namespace for each address of the API. A part with more than one file joins them with the profile's `also`, and a
schema that two files give one name and two shapes has a name of its own for the later one (`renames`).

| Namespace | Address | Files |
|---|---|---|
| `Algolia` | `{appId}.algolia.net` | `search`, `recommend`, `composition` |
| `Algolia.Agent.Studio` | `{appId}.algolia.net/agent-studio` | `agent-studio` |
| `Algolia.Analytics` | `analytics.{region}.algolia.com` | `analytics`, `abtesting-v3`, `abtesting` |
| `Algolia.Personalization.Advanced` | `ai-personalization.{region}.algolia.com` | `advanced-personalization` |
| `Algolia.Crawler` | `crawler.algolia.com/api` | `crawler` |
| `Algolia.Ingestion` | `data.{region}.algolia.com` | `ingestion` |
| `Algolia.Insights` | `insights.{region}.algolia.io` | `insights` |
| `Algolia.Monitoring` | `status.algolia.com` | `monitoring` |
| `Algolia.Personalization` | `personalization.{region}.algolia.com` | `personalization` |
| `Algolia.Query.Suggestions` | `query-suggestions.{region}.algolia.com` | `query-suggestions` |
| `Algolia.Suggested.Actions` | `sact.{region}.algolia.com` | `suggested-actions` |

## Corrections

The generator reads the descriptions with the corrections of the profiles. No description is changed.

| Correction | Source |
|---|---|
| `/{path}` (any request to any path) is left out | it names no operation; the other operations of each file |
| the operations marked `x-helper` are left out | they are methods of Algolia's own clients, not requests: `templates/` of that repository |
| the body and the reply of `POST /1/crawlers/{id}/delete_runs` are lists of `CrawlerLogID` | the file states the items as a list of schemas |
| `resultsCompositionsResponse.compositions` is an object | its `additionalProperties`, with the `type` left out |
| `LatencyResponse`'s `metrics.latency` is an object | the same |
| `searchParamsString` requires `params` and `SearchForFacets` requires `facet` and `type`, so that a choice between them and another object is read as what it is | `x-discriminator-fields` of `searchParamsString` and `SearchForFacets` in `search.yml` |
| `POST /1/agents/{agentId}/completions` streams server-sent events, each a JSON object, which end when Algolia closes the stream | `clients/algoliasearch-client-javascript/packages/agent-studio/src/agentStudioClient.ts` of that repository, `createAgentCompletionStream` |
