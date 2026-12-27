# algolia-api

An unofficial interface for the Algolia API. Not affiliated with Algolia.

Swift types and calls for the whole Algolia API, written by the generator from Algolia's own description.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/algolia-api", branch: "main")`
- `.product(name: "Algolia", package: "algolia-api")`
- `.product(name: "Algolia Personalization Advanced", package: "algolia-api")`
- `.product(name: "Algolia Agent Studio", package: "algolia-api")`
- `.product(name: "Algolia Analytics", package: "algolia-api")`
- `.product(name: "Algolia Crawler", package: "algolia-api")`
- `.product(name: "Algolia Ingestion", package: "algolia-api")`
- `.product(name: "Algolia Insights", package: "algolia-api")`
- `.product(name: "Algolia Monitoring", package: "algolia-api")`
- `.product(name: "Algolia Personalization", package: "algolia-api")`
- `.product(name: "Algolia Query Suggestions", package: "algolia-api")`
- `.product(name: "Algolia Suggested Actions", package: "algolia-api")`
- `.product(name: "Algolia HTTP Client", package: "algolia-api")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Algolia Test Support", package: "algolia-api")`

## Products

- `Algolia` (library)
- `Algolia Personalization Advanced` (library)
- `Algolia Agent Studio` (library)
- `Algolia Analytics` (library)
- `Algolia Crawler` (library)
- `Algolia Ingestion` (library)
- `Algolia Insights` (library)
- `Algolia Monitoring` (library)
- `Algolia Personalization` (library)
- `Algolia Query Suggestions` (library)
- `Algolia Suggested Actions` (library)
- `Algolia HTTP Client` (library)
- `Algolia Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Operations

### `AlgoliaAgentStudioContracts.API.V1.Agents`

- `list(_:)`: `GET /agent-studio/1/agents`
- `create(_:)`: `POST /agent-studio/1/agents`
- `get(agentId:)`: `GET /agent-studio/1/agents/{agentId}`
- `update(agentId:_:)`: `PATCH /agent-studio/1/agents/{agentId}`
- `delete(agentId:)`: `DELETE /agent-studio/1/agents/{agentId}`
- `completionsStream(agentId:_:_:_:)`: `POST /agent-studio/1/agents/{agentId}/completions?stream=true`
- `completions(agentId:_:_:_:)`: `POST /agent-studio/1/agents/{agentId}/completions?stream=false`
- `publish(agentId:)`: `POST /agent-studio/1/agents/{agentId}/publish`
- `tasks(agentId:_:_:)`: `POST /agent-studio/1/agents/{agentId}/tasks`
- `unpublish(agentId:)`: `POST /agent-studio/1/agents/{agentId}/unpublish`

### `AlgoliaAgentStudioContracts.API.V1.Agents.AllowedDomains`

- `list(agentId:)`: `GET /agent-studio/1/agents/{agentId}/allowed-domains`
- `create(agentId:_:)`: `POST /agent-studio/1/agents/{agentId}/allowed-domains`
- `get(agentId:domainId:)`: `GET /agent-studio/1/agents/{agentId}/allowed-domains/{domainId}`
- `delete(agentId:domainId:)`: `DELETE /agent-studio/1/agents/{agentId}/allowed-domains/{domainId}`

### `AlgoliaAgentStudioContracts.API.V1.Agents.AllowedDomains.Bulk`

- `create(agentId:_:)`: `POST /agent-studio/1/agents/{agentId}/allowed-domains/bulk`
- `delete(agentId:_:)`: `DELETE /agent-studio/1/agents/{agentId}/allowed-domains/bulk`

### `AlgoliaAgentStudioContracts.API.V1.Agents.Cache`

- `delete(agentId:_:)`: `DELETE /agent-studio/1/agents/{agentId}/cache`

### `AlgoliaAgentStudioContracts.API.V1.Agents.Conversations`

- `list(agentId:_:_:)`: `GET /agent-studio/1/agents/{agentId}/conversations`
- `delete(agentId:_:)`: `DELETE /agent-studio/1/agents/{agentId}/conversations`
- `get(agentId:conversationId:_:_:)`: `GET /agent-studio/1/agents/{agentId}/conversations/{conversationId}`
- `delete(agentId:conversationId:)`: `DELETE /agent-studio/1/agents/{agentId}/conversations/{conversationId}`

### `AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.Export`

- `list(agentId:_:_:)`: `GET /agent-studio/1/agents/{agentId}/conversations/export`

### `AlgoliaAgentStudioContracts.API.V1.Configuration`

- `get()`: `GET /agent-studio/1/configuration`
- `update(_:)`: `PATCH /agent-studio/1/configuration`

### `AlgoliaAgentStudioContracts.API.V1.Configuration.ConversationUsage`

- `get()`: `GET /agent-studio/1/configuration/conversation-usage`

### `AlgoliaAgentStudioContracts.API.V1.Feedback`

- `create(_:)`: `POST /agent-studio/1/feedback`
- `update(_:)`: `PATCH /agent-studio/1/feedback`

### `AlgoliaAgentStudioContracts.API.V1.Providers`

- `list(_:)`: `GET /agent-studio/1/providers`
- `create(_:)`: `POST /agent-studio/1/providers`
- `get(providerId:)`: `GET /agent-studio/1/providers/{providerId}`
- `update(providerId:_:)`: `PATCH /agent-studio/1/providers/{providerId}`
- `delete(providerId:)`: `DELETE /agent-studio/1/providers/{providerId}`

### `AlgoliaAgentStudioContracts.API.V1.Providers.Models`

- `get()`: `GET /agent-studio/1/providers/models`
- `list(providerId:)`: `GET /agent-studio/1/providers/{providerId}/models`

### `AlgoliaAgentStudioContracts.API.V1.SecretKeys`

- `list(_:)`: `GET /agent-studio/1/secret-keys`
- `create(_:)`: `POST /agent-studio/1/secret-keys`
- `get(secretKeyId:)`: `GET /agent-studio/1/secret-keys/{secretKeyId}`
- `update(secretKeyId:_:)`: `PATCH /agent-studio/1/secret-keys/{secretKeyId}`
- `delete(secretKeyId:)`: `DELETE /agent-studio/1/secret-keys/{secretKeyId}`

### `AlgoliaAgentStudioContracts.API.V1.Unstable.Context.Compact`

- `create(_:)`: `POST /agent-studio/1/unstable/context/compact`

### `AlgoliaAgentStudioContracts.API.V1.Unstable.Context.Trim`

- `create(_:)`: `POST /agent-studio/1/unstable/context/trim`

### `AlgoliaAgentStudioContracts.API.V1.UserData`

- `get(userToken:)`: `GET /agent-studio/1/user-data/{userToken}`
- `delete(userToken:)`: `DELETE /agent-studio/1/user-data/{userToken}`

### `AlgoliaAnalyticsContracts.API.V2.Abtests`

- `list(_:)`: `GET /2/abtests`
- `create(_:)`: `POST /2/abtests`
- `get(id:)`: `GET /2/abtests/{id}`
- `delete(id:)`: `DELETE /2/abtests/{id}`
- `stop(id:)`: `POST /2/abtests/{id}/stop`

### `AlgoliaAnalyticsContracts.API.V2.Abtests.Estimate`

- `create(_:)`: `POST /2/abtests/estimate`

### `AlgoliaAnalyticsContracts.API.V2.Clicks.AverageClickPosition`

- `get(_:)`: `GET /2/clicks/averageClickPosition`

### `AlgoliaAnalyticsContracts.API.V2.Clicks.ClickThroughRate`

- `get(_:)`: `GET /2/clicks/clickThroughRate`

### `AlgoliaAnalyticsContracts.API.V2.Clicks.Positions`

- `get(_:)`: `GET /2/clicks/positions`

### `AlgoliaAnalyticsContracts.API.V2.Conversions.AddToCartRate`

- `get(_:)`: `GET /2/conversions/addToCartRate`

### `AlgoliaAnalyticsContracts.API.V2.Conversions.ConversionRate`

- `get(_:)`: `GET /2/conversions/conversionRate`

### `AlgoliaAnalyticsContracts.API.V2.Conversions.PurchaseRate`

- `get(_:)`: `GET /2/conversions/purchaseRate`

### `AlgoliaAnalyticsContracts.API.V2.Conversions.Revenue`

- `get(_:)`: `GET /2/conversions/revenue`

### `AlgoliaAnalyticsContracts.API.V2.Countries`

- `get(_:)`: `GET /2/countries`

### `AlgoliaAnalyticsContracts.API.V2.Filters`

- `get(_:)`: `GET /2/filters`
- `get(attribute:_:)`: `GET /2/filters/{attribute}`

### `AlgoliaAnalyticsContracts.API.V2.Filters.NoResults`

- `get(_:)`: `GET /2/filters/noResults`

### `AlgoliaAnalyticsContracts.API.V2.Hits`

- `get(_:)`: `GET /2/hits`

### `AlgoliaAnalyticsContracts.API.V2.Searches`

- `get(_:)`: `GET /2/searches`

### `AlgoliaAnalyticsContracts.API.V2.Searches.Count`

- `get(_:)`: `GET /2/searches/count`

### `AlgoliaAnalyticsContracts.API.V2.Searches.NoClickRate`

- `get(_:)`: `GET /2/searches/noClickRate`

### `AlgoliaAnalyticsContracts.API.V2.Searches.NoClicks`

- `get(_:)`: `GET /2/searches/noClicks`

### `AlgoliaAnalyticsContracts.API.V2.Searches.NoResultRate`

- `get(_:)`: `GET /2/searches/noResultRate`

### `AlgoliaAnalyticsContracts.API.V2.Searches.NoResults`

- `get(_:)`: `GET /2/searches/noResults`

### `AlgoliaAnalyticsContracts.API.V2.Status`

- `get(_:)`: `GET /2/status`

### `AlgoliaAnalyticsContracts.API.V2.Users.Count`

- `get(_:)`: `GET /2/users/count`

### `AlgoliaAnalyticsContracts.API.V3.Abtests`

- `list(_:)`: `GET /3/abtests`
- `create(_:)`: `POST /3/abtests`
- `get(id:_:)`: `GET /3/abtests/{id}`
- `delete(id:)`: `DELETE /3/abtests/{id}`
- `stop(id:)`: `POST /3/abtests/{id}/stop`

### `AlgoliaAnalyticsContracts.API.V3.Abtests.Estimate`

- `create(_:)`: `POST /3/abtests/estimate`

### `AlgoliaAnalyticsContracts.API.V3.Abtests.Settings`

- `get(id:)`: `GET /3/abtests/{id}/settings`
- `update(id:variantId:_:)`: `POST /3/abtests/{id}/settings/{variantId}`
- `apply(id:variantId:)`: `POST /3/abtests/{id}/settings/{variantId}/apply`

### `AlgoliaAnalyticsContracts.API.V3.Abtests.Timeseries`

- `get(id:_:)`: `GET /3/abtests/{id}/timeseries`

### `AlgoliaAnalyticsContracts.API.V3.Patterns.Distribution`

- `create(_:_:)`: `POST /3/patterns/distribution`

### `AlgoliaAnalyticsContracts.API.V3.Patterns.Fields`

- `get()`: `GET /3/patterns/fields`

### `AlgoliaAnalyticsContracts.API.V3.Patterns.Scalar`

- `create(_:_:)`: `POST /3/patterns/scalar`

### `AlgoliaAnalyticsContracts.API.V3.Patterns.Table`

- `create(_:_:)`: `POST /3/patterns/table`

### `AlgoliaAnalyticsContracts.API.V3.Patterns.Timeseries`

- `create(_:_:)`: `POST /3/patterns/timeseries`

### `AlgoliaContracts.API.V1.Clusters`

- `list()`: `GET /1/clusters`

### `AlgoliaContracts.API.V1.Clusters.Mapping`

- `list(_:)`: `GET /1/clusters/mapping`
- `create(_:_:)`: `POST /1/clusters/mapping`
- `get(userId:)`: `GET /1/clusters/mapping/{userId}`
- `delete(userId:)`: `DELETE /1/clusters/mapping/{userId}`

### `AlgoliaContracts.API.V1.Clusters.Mapping.Batch`

- `create(_:_:)`: `POST /1/clusters/mapping/batch`

### `AlgoliaContracts.API.V1.Clusters.Mapping.Pending`

- `get(_:)`: `GET /1/clusters/mapping/pending`

### `AlgoliaContracts.API.V1.Clusters.Mapping.Search`

- `create(_:)`: `POST /1/clusters/mapping/search`

### `AlgoliaContracts.API.V1.Clusters.Mapping.Top`

- `get()`: `GET /1/clusters/mapping/top`

### `AlgoliaContracts.API.V1.Compositions`

- `run(compositionId:_:)`: `POST /1/compositions/{compositionId}/run`
- `list(_:)`: `GET /1/compositions`
- `get(compositionId:)`: `GET /1/compositions/{compositionId}`
- `replace(compositionId:_:)`: `PUT /1/compositions/{compositionId}`
- `delete(compositionId:)`: `DELETE /1/compositions/{compositionId}`
- `sortingStrategy(compositionId:_:)`: `POST /1/compositions/{compositionId}/sortingStrategy`

### `AlgoliaContracts.API.V1.Compositions.All.Batch`

- `create(_:)`: `POST /1/compositions/*/batch`

### `AlgoliaContracts.API.V1.Compositions.Facets`

- `query(compositionId:facetName:_:)`: `POST /1/compositions/{compositionId}/facets/{facetName}/query`

### `AlgoliaContracts.API.V1.Compositions.Rules`

- `get(compositionId:objectId:)`: `GET /1/compositions/{compositionId}/rules/{objectId}`
- `replace(compositionId:objectId:_:)`: `PUT /1/compositions/{compositionId}/rules/{objectId}`
- `delete(compositionId:objectId:)`: `DELETE /1/compositions/{compositionId}/rules/{objectId}`

### `AlgoliaContracts.API.V1.Compositions.Rules.Batch`

- `create(compositionId:_:)`: `POST /1/compositions/{compositionId}/rules/batch`

### `AlgoliaContracts.API.V1.Compositions.Rules.Search`

- `create(compositionId:_:)`: `POST /1/compositions/{compositionId}/rules/search`

### `AlgoliaContracts.API.V1.Compositions.Task`

- `get(compositionId:taskId:)`: `GET /1/compositions/{compositionId}/task/{taskId}`

### `AlgoliaContracts.API.V1.Dictionaries`

- `batch(dictionaryName:_:)`: `POST /1/dictionaries/{dictionaryName}/batch`
- `search(dictionaryName:_:)`: `POST /1/dictionaries/{dictionaryName}/search`

### `AlgoliaContracts.API.V1.Dictionaries.All.Languages`

- `get()`: `GET /1/dictionaries/*/languages`

### `AlgoliaContracts.API.V1.Dictionaries.All.Settings`

- `get()`: `GET /1/dictionaries/*/settings`
- `replace(_:)`: `PUT /1/dictionaries/*/settings`

### `AlgoliaContracts.API.V1.Indexes`

- `query(indexName:_:)`: `POST /1/indexes/{indexName}/query`
- `browse(indexName:_:)`: `POST /1/indexes/{indexName}/browse`
- `create(indexName:_:)`: `POST /1/indexes/{indexName}`
- `delete(indexName:)`: `DELETE /1/indexes/{indexName}`
- `get(indexName:objectId:_:)`: `GET /1/indexes/{indexName}/{objectId}`
- `replace(indexName:objectId:_:)`: `PUT /1/indexes/{indexName}/{objectId}`
- `delete(indexName:objectId:)`: `DELETE /1/indexes/{indexName}/{objectId}`
- `deleteByQuery(indexName:_:)`: `POST /1/indexes/{indexName}/deleteByQuery`
- `clear(indexName:)`: `POST /1/indexes/{indexName}/clear`
- `partial(indexName:objectId:_:_:)`: `POST /1/indexes/{indexName}/{objectId}/partial`
- `batch(indexName:_:)`: `POST /1/indexes/{indexName}/batch`
- `operation(indexName:_:)`: `POST /1/indexes/{indexName}/operation`
- `list(_:)`: `GET /1/indexes`

### `AlgoliaContracts.API.V1.Indexes.All.Batch`

- `create(_:)`: `POST /1/indexes/*/batch`

### `AlgoliaContracts.API.V1.Indexes.All.Objects`

- `create(_:)`: `POST /1/indexes/*/objects`

### `AlgoliaContracts.API.V1.Indexes.All.Queries`

- `create(_:)`: `POST /1/indexes/*/queries`

### `AlgoliaContracts.API.V1.Indexes.All.Recommendations`

- `create(_:)`: `POST /1/indexes/*/recommendations`

### `AlgoliaContracts.API.V1.Indexes.Facets`

- `query(indexName:facetName:_:)`: `POST /1/indexes/{indexName}/facets/{facetName}/query`

### `AlgoliaContracts.API.V1.Indexes.Recommend.Rules`

- `get(indexName:model:objectId:)`: `GET /1/indexes/{indexName}/{model}/recommend/rules/{objectId}`
- `delete(indexName:model:objectId:)`: `DELETE /1/indexes/{indexName}/{model}/recommend/rules/{objectId}`

### `AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Batch`

- `create(indexName:model:_:)`: `POST /1/indexes/{indexName}/{model}/recommend/rules/batch`

### `AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Search`

- `create(indexName:model:_:)`: `POST /1/indexes/{indexName}/{model}/recommend/rules/search`

### `AlgoliaContracts.API.V1.Indexes.Rules`

- `get(indexName:objectId:)`: `GET /1/indexes/{indexName}/rules/{objectId}`
- `replace(indexName:objectId:_:_:)`: `PUT /1/indexes/{indexName}/rules/{objectId}`
- `delete(indexName:objectId:_:)`: `DELETE /1/indexes/{indexName}/rules/{objectId}`

### `AlgoliaContracts.API.V1.Indexes.Rules.Batch`

- `create(indexName:_:_:)`: `POST /1/indexes/{indexName}/rules/batch`

### `AlgoliaContracts.API.V1.Indexes.Rules.Clear`

- `create(indexName:_:)`: `POST /1/indexes/{indexName}/rules/clear`

### `AlgoliaContracts.API.V1.Indexes.Rules.Search`

- `create(indexName:_:)`: `POST /1/indexes/{indexName}/rules/search`

### `AlgoliaContracts.API.V1.Indexes.Settings`

- `get(indexName:_:)`: `GET /1/indexes/{indexName}/settings`
- `replace(indexName:_:_:)`: `PUT /1/indexes/{indexName}/settings`

### `AlgoliaContracts.API.V1.Indexes.Synonyms`

- `get(indexName:objectId:)`: `GET /1/indexes/{indexName}/synonyms/{objectId}`
- `replace(indexName:objectId:_:_:)`: `PUT /1/indexes/{indexName}/synonyms/{objectId}`
- `delete(indexName:objectId:_:)`: `DELETE /1/indexes/{indexName}/synonyms/{objectId}`

### `AlgoliaContracts.API.V1.Indexes.Synonyms.Batch`

- `create(indexName:_:_:)`: `POST /1/indexes/{indexName}/synonyms/batch`

### `AlgoliaContracts.API.V1.Indexes.Synonyms.Clear`

- `create(indexName:_:)`: `POST /1/indexes/{indexName}/synonyms/clear`

### `AlgoliaContracts.API.V1.Indexes.Synonyms.Search`

- `create(indexName:_:)`: `POST /1/indexes/{indexName}/synonyms/search`

### `AlgoliaContracts.API.V1.Indexes.Task`

- `get(indexName:taskId:)`: `GET /1/indexes/{indexName}/task/{taskId}`
- `get(indexName:model:taskId:)`: `GET /1/indexes/{indexName}/{model}/task/{taskId}`

### `AlgoliaContracts.API.V1.Keys`

- `list()`: `GET /1/keys`
- `create(_:)`: `POST /1/keys`
- `get(key:)`: `GET /1/keys/{key}`
- `replace(key:_:)`: `PUT /1/keys/{key}`
- `delete(key:)`: `DELETE /1/keys/{key}`
- `restore(key:)`: `POST /1/keys/{key}/restore`

### `AlgoliaContracts.API.V1.Logs`

- `list(_:)`: `GET /1/logs`

### `AlgoliaContracts.API.V1.Security.Sources`

- `list()`: `GET /1/security/sources`
- `replace(_:)`: `PUT /1/security/sources`
- `delete(source:)`: `DELETE /1/security/sources/{source}`

### `AlgoliaContracts.API.V1.Security.Sources.Append`

- `create(_:)`: `POST /1/security/sources/append`

### `AlgoliaContracts.API.V1.Task`

- `get(taskId:)`: `GET /1/task/{taskId}`

### `AlgoliaCrawlerContracts.API.V1.Crawlers`

- `list(_:)`: `GET /api/1/crawlers`
- `create(_:)`: `POST /api/1/crawlers`
- `get(id:_:)`: `GET /api/1/crawlers/{id}`
- `update(id:_:)`: `PATCH /api/1/crawlers/{id}`
- `delete(id:)`: `DELETE /api/1/crawlers/{id}`
- `run(id:)`: `POST /api/1/crawlers/{id}/run`
- `pause(id:)`: `POST /api/1/crawlers/{id}/pause`
- `reindex(id:)`: `POST /api/1/crawlers/{id}/reindex`
- `test(id:_:)`: `POST /api/1/crawlers/{id}/test`
- `deleteRuns(id:_:)`: `POST /api/1/crawlers/{id}/delete_runs`

### `AlgoliaCrawlerContracts.API.V1.Crawlers.Config`

- `update(id:_:)`: `PATCH /api/1/crawlers/{id}/config`

### `AlgoliaCrawlerContracts.API.V1.Crawlers.Config.Versions`

- `list(id:_:)`: `GET /api/1/crawlers/{id}/config/versions`
- `get(id:version:)`: `GET /api/1/crawlers/{id}/config/versions/{version}`

### `AlgoliaCrawlerContracts.API.V1.Crawlers.CrawlRuns`

- `list(id:_:)`: `GET /api/1/crawlers/{id}/crawl_runs`

### `AlgoliaCrawlerContracts.API.V1.Crawlers.Download`

- `get(id:logId:)`: `GET /api/1/crawlers/{id}/{logId}/download`

### `AlgoliaCrawlerContracts.API.V1.Crawlers.Stats.Urls`

- `get(id:)`: `GET /api/1/crawlers/{id}/stats/urls`

### `AlgoliaCrawlerContracts.API.V1.Crawlers.Tasks`

- `get(id:taskId:)`: `GET /api/1/crawlers/{id}/tasks/{taskId}`
- `cancel(id:taskId:)`: `POST /api/1/crawlers/{id}/tasks/{taskId}/cancel`

### `AlgoliaCrawlerContracts.API.V1.Crawlers.Urls.Crawl`

- `create(id:_:)`: `POST /api/1/crawlers/{id}/urls/crawl`

### `AlgoliaCrawlerContracts.API.V1.Domains`

- `list(_:)`: `GET /api/1/domains`

### `AlgoliaIngestionContracts.API.V1.Authentications`

- `list(_:)`: `GET /1/authentications`
- `create(_:)`: `POST /1/authentications`
- `get(authenticationId:)`: `GET /1/authentications/{authenticationId}`
- `update(authenticationId:_:)`: `PATCH /1/authentications/{authenticationId}`
- `delete(authenticationId:)`: `DELETE /1/authentications/{authenticationId}`

### `AlgoliaIngestionContracts.API.V1.Authentications.Search`

- `create(_:)`: `POST /1/authentications/search`

### `AlgoliaIngestionContracts.API.V1.Destinations`

- `list(_:)`: `GET /1/destinations`
- `create(_:)`: `POST /1/destinations`
- `get(destinationId:)`: `GET /1/destinations/{destinationId}`
- `update(destinationId:_:)`: `PATCH /1/destinations/{destinationId}`
- `delete(destinationId:)`: `DELETE /1/destinations/{destinationId}`

### `AlgoliaIngestionContracts.API.V1.Destinations.Search`

- `create(_:)`: `POST /1/destinations/search`

### `AlgoliaIngestionContracts.API.V1.Push`

- `create(indexName:_:_:)`: `POST /1/push/{indexName}`

### `AlgoliaIngestionContracts.API.V1.Runs`

- `list(_:)`: `GET /1/runs`
- `get(runId:)`: `GET /1/runs/{runId}`

### `AlgoliaIngestionContracts.API.V1.Runs.Events`

- `list(runId:_:)`: `GET /1/runs/{runId}/events`
- `get(runId:eventId:)`: `GET /1/runs/{runId}/events/{eventId}`

### `AlgoliaIngestionContracts.API.V1.Sources`

- `list(_:)`: `GET /1/sources`
- `create(_:)`: `POST /1/sources`
- `get(sourceId:)`: `GET /1/sources/{sourceId}`
- `update(sourceId:_:)`: `PATCH /1/sources/{sourceId}`
- `delete(sourceId:)`: `DELETE /1/sources/{sourceId}`
- `validateSourceID(sourceId:_:)`: `POST /1/sources/{sourceId}/validate`
- `discover(sourceId:)`: `POST /1/sources/{sourceId}/discover`
- `run(sourceId:_:)`: `POST /1/sources/{sourceId}/run`

### `AlgoliaIngestionContracts.API.V1.Sources.Search`

- `create(_:)`: `POST /1/sources/search`

### `AlgoliaIngestionContracts.API.V1.Sources.Validate`

- `create(_:)`: `POST /1/sources/validate`

### `AlgoliaIngestionContracts.API.V1.Tasks`

- `list(_:)`: `GET /1/tasks`
- `create(_:)`: `POST /1/tasks`
- `get(taskId:)`: `GET /1/tasks/{taskId}`
- `update(taskId:_:)`: `PATCH /1/tasks/{taskId}`
- `delete(taskId:)`: `DELETE /1/tasks/{taskId}`
- `run(taskId:_:)`: `POST /1/tasks/{taskId}/run`

### `AlgoliaIngestionContracts.API.V1.Tasks.Disable`

- `replace(taskId:)`: `PUT /1/tasks/{taskId}/disable`

### `AlgoliaIngestionContracts.API.V1.Tasks.Enable`

- `replace(taskId:)`: `PUT /1/tasks/{taskId}/enable`

### `AlgoliaIngestionContracts.API.V1.Tasks.Search`

- `create(_:)`: `POST /1/tasks/search`

### `AlgoliaIngestionContracts.API.V1.Transformations`

- `list(_:)`: `GET /1/transformations`
- `create(_:)`: `POST /1/transformations`
- `get(transformationId:)`: `GET /1/transformations/{transformationId}`
- `replace(transformationId:_:)`: `PUT /1/transformations/{transformationId}`
- `delete(transformationId:)`: `DELETE /1/transformations/{transformationId}`
- `tryTransformationID(transformationId:_:)`: `POST /1/transformations/{transformationId}/try`

### `AlgoliaIngestionContracts.API.V1.Transformations.Search`

- `create(_:)`: `POST /1/transformations/search`

### `AlgoliaIngestionContracts.API.V1.Transformations.Try`

- `create(_:)`: `POST /1/transformations/try`

### `AlgoliaIngestionContracts.API.V2.Tasks`

- `list(_:)`: `GET /2/tasks`
- `create(_:)`: `POST /2/tasks`
- `get(taskId:)`: `GET /2/tasks/{taskId}`
- `replace(taskId:_:)`: `PUT /2/tasks/{taskId}`
- `update(taskId:_:)`: `PATCH /2/tasks/{taskId}`
- `delete(taskId:)`: `DELETE /2/tasks/{taskId}`
- `run(taskId:_:)`: `POST /2/tasks/{taskId}/run`
- `push(taskId:_:_:)`: `POST /2/tasks/{taskId}/push`

### `AlgoliaIngestionContracts.API.V2.Tasks.Disable`

- `replace(taskId:)`: `PUT /2/tasks/{taskId}/disable`

### `AlgoliaIngestionContracts.API.V2.Tasks.Enable`

- `replace(taskId:)`: `PUT /2/tasks/{taskId}/enable`

### `AlgoliaIngestionContracts.API.V2.Tasks.Search`

- `create(_:)`: `POST /2/tasks/search`

### `AlgoliaInsightsContracts.API.V1.Events`

- `create(_:)`: `POST /1/events`

### `AlgoliaInsightsContracts.API.V1.Usertokens`

- `delete(userToken:)`: `DELETE /1/usertokens/{userToken}`

### `AlgoliaMonitoringContracts.API.V1.Incidents`

- `get()`: `GET /1/incidents`
- `get(clusters:)`: `GET /1/incidents/{clusters}`

### `AlgoliaMonitoringContracts.API.V1.Indexing`

- `get(clusters:)`: `GET /1/indexing/{clusters}`

### `AlgoliaMonitoringContracts.API.V1.Infrastructure.Period`

- `get(metric:period:)`: `GET /1/infrastructure/{metric}/period/{period}`

### `AlgoliaMonitoringContracts.API.V1.Inventory.Servers`

- `get()`: `GET /1/inventory/servers`

### `AlgoliaMonitoringContracts.API.V1.Latency`

- `get(clusters:)`: `GET /1/latency/{clusters}`

### `AlgoliaMonitoringContracts.API.V1.Reachability.Probes`

- `get(clusters:)`: `GET /1/reachability/{clusters}/probes`

### `AlgoliaMonitoringContracts.API.V1.Status`

- `get()`: `GET /1/status`
- `get(clusters:)`: `GET /1/status/{clusters}`

### `AlgoliaPersonalizationAdvancedContracts.API.V2.Config`

- `get()`: `GET /2/config`
- `replace(_:)`: `PUT /2/config`

### `AlgoliaPersonalizationAdvancedContracts.API.V2.Realtime.Users`

- `get(userToken:)`: `GET /2/realtime/users/{userToken}`
- `compute(userToken:)`: `POST /2/realtime/users/{userToken}/compute`

### `AlgoliaPersonalizationAdvancedContracts.API.V2.Users`

- `list(_:)`: `GET /2/users`
- `get(userId:)`: `GET /2/users/{userId}`
- `delete(userId:)`: `DELETE /2/users/{userId}`

### `AlgoliaPersonalizationContracts.API.V1.Profiles`

- `delete(userToken:)`: `DELETE /1/profiles/{userToken}`

### `AlgoliaPersonalizationContracts.API.V1.Profiles.Personalization`

- `get(userToken:)`: `GET /1/profiles/personalization/{userToken}`

### `AlgoliaPersonalizationContracts.API.V1.Strategies.Personalization`

- `get()`: `GET /1/strategies/personalization`
- `update(_:)`: `POST /1/strategies/personalization`

### `AlgoliaQuerySuggestionsContracts.API.V1.Configs`

- `list()`: `GET /1/configs`
- `create(_:)`: `POST /1/configs`
- `get(indexName:)`: `GET /1/configs/{indexName}`
- `replace(indexName:_:)`: `PUT /1/configs/{indexName}`
- `delete(indexName:)`: `DELETE /1/configs/{indexName}`

### `AlgoliaQuerySuggestionsContracts.API.V1.Configs.Status`

- `get(indexName:)`: `GET /1/configs/{indexName}/status`

### `AlgoliaQuerySuggestionsContracts.API.V1.Logs`

- `get(indexName:)`: `GET /1/logs/{indexName}`

### `AlgoliaSuggestedActionsContracts.API.V2.Goals`

- `list(_:)`: `GET /2/goals`
- `create(_:)`: `POST /2/goals`
- `get(goalId:)`: `GET /2/goals/{goalId}`
- `update(goalId:_:)`: `PATCH /2/goals/{goalId}`
- `delete(goalId:)`: `DELETE /2/goals/{goalId}`

### `AlgoliaSuggestedActionsContracts.API.V2.Goals.Suggestions`

- `list(goalId:)`: `GET /2/goals/{goalId}/suggestions`
- `replace(goalId:_:)`: `PUT /2/goals/{goalId}/suggestions`

### `AlgoliaSuggestedActionsContracts.API.V2.SuggestedActions`

- `dismiss(suggestionId:_:)`: `POST /2/suggested-actions/{suggestionId}:dismiss`
- `undoDismiss(suggestionId:_:)`: `POST /2/suggested-actions/{suggestionId}:undoDismiss`
- `list(_:)`: `GET /2/suggested-actions`
- `create(_:)`: `POST /2/suggested-actions`
- `get(suggestionId:)`: `GET /2/suggested-actions/{suggestionId}`

## Laws

- `Algolia.API.Laws.reads(_:)`
- `Algolia.Agent.Studio.API.Laws.reads(_:)`
- `Algolia.Analytics.API.Laws.reads(_:)`
- `Algolia.Crawler.API.Laws.reads(_:)`
- `Algolia.Ingestion.API.Laws.reads(_:)`
- `Algolia.Insights.API.Laws.reads(_:)`
- `Algolia.Monitoring.API.Laws.reads(_:)`
- `Algolia.Personalization.API.Laws.reads(_:)`
- `Algolia.Personalization.Advanced.API.Laws.reads(_:)`
- `Algolia.Query.Suggestions.API.Laws.reads(_:)`
- `Algolia.Suggested.Actions.API.Laws.reads(_:)`

## Left out

- The operations of Algolia's own client libraries that are no request (`browseObjects`, `saveObjects`,
  `waitForTask`, `generateSecuredApiKey` and the others marked `x-helper`), and `customGet`, `customPost`, `customPut`
  and `customDelete`, which send a request to any path.
- The small search client's file, `algoliasearch.yml`: its calls stand in `Algolia`.
- The fallback hosts that Algolia's clients try in turn (`{appId}-dsn.algolia.net`, `{appId}-1.algolianet.com` and
  so on). A call goes to the one address the client has.
- Secured API keys, which are made on your side.
- The stream of `POST /1/agents/{agentId}/completions` gives each event as a JSON value, since Algolia states no type
  for it, and it ends where Algolia closes the stream. Nothing states an end, so a stream that is cut is not noticed.
- The stream of `POST /1/agents/{agentId}/tasks` (the raw text of the answer): the call without a stream is there.
- `AuthInput` and its partial forms are told apart by their required fields when read; a partial form that states none
  is read as the first of them.

## Notice

The descriptions in `Tests/Fixtures` are Algolia's, under the MIT License, which stands beside them, and keep that
licence. Our AGPL and commercial licence cover only what we add. This package is independent of Algolia and not
affiliated with it.
