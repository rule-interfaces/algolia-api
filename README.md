# algolia-api

An unofficial interface for the Algolia API. Not affiliated with or endorsed by Algolia.

Swift types and calls for the whole Algolia API, written by the generator from Algolia's own description.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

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

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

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

## Interface

### Algolia

- `Algolia.API` (typealias)
- `Algolia.Path` (struct)
- `Algolia.Path.V1` (struct)
- `Algolia.Path.V1.Clusters` (struct)
- `Algolia.Path.V1.Clusters.Mapping` (struct)
- `Algolia.Path.V1.Clusters.Mapping.Batch` (struct)
- `Algolia.Path.V1.Clusters.Mapping.Pending` (struct)
- `Algolia.Path.V1.Clusters.Mapping.Search` (struct)
- `Algolia.Path.V1.Clusters.Mapping.Top` (struct)
- `Algolia.Path.V1.Clusters.User` (struct)
- `Algolia.Path.V1.Composition` (struct)
- `Algolia.Path.V1.Composition.Facet` (struct)
- `Algolia.Path.V1.Composition.Facets` (struct)
- `Algolia.Path.V1.Composition.Object` (struct)
- `Algolia.Path.V1.Composition.Rules` (struct)
- `Algolia.Path.V1.Composition.Rules.Batch` (struct)
- `Algolia.Path.V1.Composition.Rules.Search` (struct)
- `Algolia.Path.V1.Composition.Task` (struct)
- `Algolia.Path.V1.Composition.TaskStep` (struct)
- `Algolia.Path.V1.Compositions` (struct)
- `Algolia.Path.V1.Compositions.All` (struct)
- `Algolia.Path.V1.Compositions.All.Batch` (struct)
- `Algolia.Path.V1.Dictionaries` (struct)
- `Algolia.Path.V1.Dictionaries.All` (struct)
- `Algolia.Path.V1.Dictionaries.All.Languages` (struct)
- `Algolia.Path.V1.Dictionaries.All.Settings` (struct)
- `Algolia.Path.V1.Dictionary` (struct)
- `Algolia.Path.V1.Index` (struct)
- `Algolia.Path.V1.Index.Facet` (struct)
- `Algolia.Path.V1.Index.Facets` (struct)
- `Algolia.Path.V1.Index.Rules` (struct)
- `Algolia.Path.V1.Index.Rules.Batch` (struct)
- `Algolia.Path.V1.Index.Rules.Clear` (struct)
- `Algolia.Path.V1.Index.Rules.Item` (struct)
- `Algolia.Path.V1.Index.Rules.Search` (struct)
- `Algolia.Path.V1.Index.Settings` (struct)
- `Algolia.Path.V1.Index.Synonyms` (struct)
- `Algolia.Path.V1.Index.Synonyms.Batch` (struct)
- `Algolia.Path.V1.Index.Synonyms.Clear` (struct)
- `Algolia.Path.V1.Index.Synonyms.Item` (struct)
- `Algolia.Path.V1.Index.Synonyms.Search` (struct)
- `Algolia.Path.V1.Index.Task` (struct)
- `Algolia.Path.V1.Index.TaskStep` (struct)
- `Algolia.Path.V1.Indexes` (struct)
- `Algolia.Path.V1.Indexes.All` (struct)
- `Algolia.Path.V1.Indexes.All.Batch` (struct)
- `Algolia.Path.V1.Indexes.All.Objects` (struct)
- `Algolia.Path.V1.Indexes.All.Queries` (struct)
- `Algolia.Path.V1.Indexes.All.Recommendations` (struct)
- `Algolia.Path.V1.Key` (struct)
- `Algolia.Path.V1.Keys` (struct)
- `Algolia.Path.V1.Logs` (struct)
- `Algolia.Path.V1.Model` (struct)
- `Algolia.Path.V1.Model.Recommend` (struct)
- `Algolia.Path.V1.Model.Recommend.Object` (struct)
- `Algolia.Path.V1.Model.Recommend.Rules` (struct)
- `Algolia.Path.V1.Model.Recommend.Rules.Batch` (struct)
- `Algolia.Path.V1.Model.Recommend.Rules.Search` (struct)
- `Algolia.Path.V1.Model.Task` (struct)
- `Algolia.Path.V1.Model.TaskStep` (struct)
- `Algolia.Path.V1.Object` (struct)
- `Algolia.Path.V1.Security` (struct)
- `Algolia.Path.V1.Security.Source` (struct)
- `Algolia.Path.V1.Security.Sources` (struct)
- `Algolia.Path.V1.Security.Sources.Append` (struct)
- `Algolia.Path.V1.Task` (struct)
- `Algolia.Path.V1.TaskStep` (struct)
- `AlgoliaContracts` (enum)
- `AlgoliaContracts.API` (struct)
- `AlgoliaContracts.API.Interface` (protocol)
- `AlgoliaContracts.API.V1` (struct)
- `AlgoliaContracts.API.V1.Clusters` (struct)
- `AlgoliaContracts.API.V1.Clusters.Interface` (protocol)
- `AlgoliaContracts.API.V1.Clusters.Mapping` (struct)
- `AlgoliaContracts.API.V1.Clusters.Mapping.Batch` (struct)
- `AlgoliaContracts.API.V1.Clusters.Mapping.Batch.Interface` (protocol)
- `AlgoliaContracts.API.V1.Clusters.Mapping.Batch.Reply` (enum)
- `AlgoliaContracts.API.V1.Clusters.Mapping.Batch.Reply.Create` (struct)
- `AlgoliaContracts.API.V1.Clusters.Mapping.Batch.Reply.CreateHeaders` (struct)
- `AlgoliaContracts.API.V1.Clusters.Mapping.Batch.Reply.CreateHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Clusters.Mapping.Batch.Request` (enum)
- `AlgoliaContracts.API.V1.Clusters.Mapping.Batch.Request.Create` (struct)
- `AlgoliaContracts.API.V1.Clusters.Mapping.Batch.Request.CreateHeaders` (struct)
- `AlgoliaContracts.API.V1.Clusters.Mapping.Batch.Request.CreateHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Clusters.Mapping.Interface` (protocol)
- `AlgoliaContracts.API.V1.Clusters.Mapping.Pending` (struct)
- `AlgoliaContracts.API.V1.Clusters.Mapping.Pending.Interface` (protocol)
- `AlgoliaContracts.API.V1.Clusters.Mapping.Pending.Reply` (enum)
- `AlgoliaContracts.API.V1.Clusters.Mapping.Pending.Reply.Get` (struct)
- `AlgoliaContracts.API.V1.Clusters.Mapping.Pending.Reply.GetHeaders` (struct)
- `AlgoliaContracts.API.V1.Clusters.Mapping.Pending.Reply.GetHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Clusters.Mapping.Pending.Request` (enum)
- `AlgoliaContracts.API.V1.Clusters.Mapping.Pending.Request.GetQuery` (struct)
- `AlgoliaContracts.API.V1.Clusters.Mapping.Reply` (enum)
- `AlgoliaContracts.API.V1.Clusters.Mapping.Reply.Create` (struct)
- `AlgoliaContracts.API.V1.Clusters.Mapping.Reply.CreateHeaders` (struct)
- `AlgoliaContracts.API.V1.Clusters.Mapping.Reply.CreateHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Clusters.Mapping.Reply.Delete` (struct)
- `AlgoliaContracts.API.V1.Clusters.Mapping.Reply.DeleteHeaders` (struct)
- `AlgoliaContracts.API.V1.Clusters.Mapping.Reply.DeleteHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Clusters.Mapping.Reply.GetHeaders` (struct)
- `AlgoliaContracts.API.V1.Clusters.Mapping.Reply.GetHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Clusters.Mapping.Reply.List` (struct)
- `AlgoliaContracts.API.V1.Clusters.Mapping.Reply.ListHeaders` (struct)
- `AlgoliaContracts.API.V1.Clusters.Mapping.Reply.ListHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Clusters.Mapping.Request` (enum)
- `AlgoliaContracts.API.V1.Clusters.Mapping.Request.Create` (struct)
- `AlgoliaContracts.API.V1.Clusters.Mapping.Request.CreateHeaders` (struct)
- `AlgoliaContracts.API.V1.Clusters.Mapping.Request.CreateHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Clusters.Mapping.Request.ListQuery` (struct)
- `AlgoliaContracts.API.V1.Clusters.Mapping.Search` (struct)
- `AlgoliaContracts.API.V1.Clusters.Mapping.Search.Interface` (protocol)
- `AlgoliaContracts.API.V1.Clusters.Mapping.Search.Reply` (enum)
- `AlgoliaContracts.API.V1.Clusters.Mapping.Search.Reply.Create` (struct)
- `AlgoliaContracts.API.V1.Clusters.Mapping.Search.Reply.Create.Hits` (struct)
- `AlgoliaContracts.API.V1.Clusters.Mapping.Search.Reply.Create.Hits.HighlightResult` (struct)
- `AlgoliaContracts.API.V1.Clusters.Mapping.Search.Reply.CreateHeaders` (struct)
- `AlgoliaContracts.API.V1.Clusters.Mapping.Search.Reply.CreateHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Clusters.Mapping.Search.Request` (enum)
- `AlgoliaContracts.API.V1.Clusters.Mapping.Search.Request.Create` (struct)
- `AlgoliaContracts.API.V1.Clusters.Mapping.Top` (struct)
- `AlgoliaContracts.API.V1.Clusters.Mapping.Top.Interface` (protocol)
- `AlgoliaContracts.API.V1.Clusters.Mapping.Top.Reply` (enum)
- `AlgoliaContracts.API.V1.Clusters.Mapping.Top.Reply.Get` (struct)
- `AlgoliaContracts.API.V1.Clusters.Mapping.Top.Reply.GetHeaders` (struct)
- `AlgoliaContracts.API.V1.Clusters.Mapping.Top.Reply.GetHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Clusters.Reply` (enum)
- `AlgoliaContracts.API.V1.Clusters.Reply.List` (struct)
- `AlgoliaContracts.API.V1.Clusters.Reply.ListHeaders` (struct)
- `AlgoliaContracts.API.V1.Clusters.Reply.ListHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Compositions` (struct)
- `AlgoliaContracts.API.V1.Compositions.All` (struct)
- `AlgoliaContracts.API.V1.Compositions.All.Batch` (struct)
- `AlgoliaContracts.API.V1.Compositions.All.Batch.Interface` (protocol)
- `AlgoliaContracts.API.V1.Compositions.All.Batch.Reply` (enum)
- `AlgoliaContracts.API.V1.Compositions.All.Batch.Reply.Create` (struct)
- `AlgoliaContracts.API.V1.Compositions.All.Batch.Reply.CreateHeaders` (struct)
- `AlgoliaContracts.API.V1.Compositions.All.Batch.Reply.CreateHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Compositions.All.Batch.Request` (enum)
- `AlgoliaContracts.API.V1.Compositions.All.Batch.Request.Create` (struct)
- `AlgoliaContracts.API.V1.Compositions.All.Batch.Request.Create.Requests` (struct)
- `AlgoliaContracts.API.V1.Compositions.All.Batch.Request.Create.Requests.Action` (enum)
- `AlgoliaContracts.API.V1.Compositions.All.Interface` (protocol)
- `AlgoliaContracts.API.V1.Compositions.Facets` (struct)
- `AlgoliaContracts.API.V1.Compositions.Facets.Interface` (protocol)
- `AlgoliaContracts.API.V1.Compositions.Facets.Reply` (enum)
- `AlgoliaContracts.API.V1.Compositions.Facets.Reply.QueryHeaders` (struct)
- `AlgoliaContracts.API.V1.Compositions.Facets.Reply.QueryHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Compositions.Facets.Request` (enum)
- `AlgoliaContracts.API.V1.Compositions.Facets.Request.Query` (struct)
- `AlgoliaContracts.API.V1.Compositions.Facets.Request.Query.Params` (struct)
- `AlgoliaContracts.API.V1.Compositions.Interface` (protocol)
- `AlgoliaContracts.API.V1.Compositions.Reply` (enum)
- `AlgoliaContracts.API.V1.Compositions.Reply.Delete` (struct)
- `AlgoliaContracts.API.V1.Compositions.Reply.DeleteHeaders` (struct)
- `AlgoliaContracts.API.V1.Compositions.Reply.DeleteHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Compositions.Reply.GetHeaders` (struct)
- `AlgoliaContracts.API.V1.Compositions.Reply.GetHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Compositions.Reply.ListHeaders` (struct)
- `AlgoliaContracts.API.V1.Compositions.Reply.ListHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Compositions.Reply.Replace` (struct)
- `AlgoliaContracts.API.V1.Compositions.Reply.ReplaceHeaders` (struct)
- `AlgoliaContracts.API.V1.Compositions.Reply.ReplaceHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Compositions.Reply.RunHeaders` (struct)
- `AlgoliaContracts.API.V1.Compositions.Reply.RunHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Compositions.Reply.SortingStrategy` (struct)
- `AlgoliaContracts.API.V1.Compositions.Reply.SortingStrategyHeaders` (struct)
- `AlgoliaContracts.API.V1.Compositions.Reply.SortingStrategyHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Compositions.Request` (enum)
- `AlgoliaContracts.API.V1.Compositions.Request.ListQuery` (struct)
- `AlgoliaContracts.API.V1.Compositions.Request.Replace` (struct)
- `AlgoliaContracts.API.V1.Compositions.Request.Run` (struct)
- `AlgoliaContracts.API.V1.Compositions.Request.Run.Feeds` (struct)
- `AlgoliaContracts.API.V1.Compositions.Rules` (struct)
- `AlgoliaContracts.API.V1.Compositions.Rules.Batch` (struct)
- `AlgoliaContracts.API.V1.Compositions.Rules.Batch.Interface` (protocol)
- `AlgoliaContracts.API.V1.Compositions.Rules.Batch.Reply` (enum)
- `AlgoliaContracts.API.V1.Compositions.Rules.Batch.Reply.Create` (struct)
- `AlgoliaContracts.API.V1.Compositions.Rules.Batch.Reply.CreateHeaders` (struct)
- `AlgoliaContracts.API.V1.Compositions.Rules.Batch.Reply.CreateHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Compositions.Rules.Batch.Request` (enum)
- `AlgoliaContracts.API.V1.Compositions.Rules.Batch.Request.Create` (struct)
- `AlgoliaContracts.API.V1.Compositions.Rules.Batch.Request.Create.Requests` (struct)
- `AlgoliaContracts.API.V1.Compositions.Rules.Batch.Request.Create.Requests.Action` (enum)
- `AlgoliaContracts.API.V1.Compositions.Rules.Interface` (protocol)
- `AlgoliaContracts.API.V1.Compositions.Rules.Reply` (enum)
- `AlgoliaContracts.API.V1.Compositions.Rules.Reply.Delete` (struct)
- `AlgoliaContracts.API.V1.Compositions.Rules.Reply.DeleteHeaders` (struct)
- `AlgoliaContracts.API.V1.Compositions.Rules.Reply.DeleteHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Compositions.Rules.Reply.GetHeaders` (struct)
- `AlgoliaContracts.API.V1.Compositions.Rules.Reply.GetHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Compositions.Rules.Reply.Replace` (struct)
- `AlgoliaContracts.API.V1.Compositions.Rules.Reply.ReplaceHeaders` (struct)
- `AlgoliaContracts.API.V1.Compositions.Rules.Reply.ReplaceHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Compositions.Rules.Request` (enum)
- `AlgoliaContracts.API.V1.Compositions.Rules.Request.Replace` (struct)
- `AlgoliaContracts.API.V1.Compositions.Rules.Request.Replace.Consequence` (struct)
- `AlgoliaContracts.API.V1.Compositions.Rules.Search` (struct)
- `AlgoliaContracts.API.V1.Compositions.Rules.Search.Interface` (protocol)
- `AlgoliaContracts.API.V1.Compositions.Rules.Search.Reply` (enum)
- `AlgoliaContracts.API.V1.Compositions.Rules.Search.Reply.Create` (struct)
- `AlgoliaContracts.API.V1.Compositions.Rules.Search.Reply.CreateHeaders` (struct)
- `AlgoliaContracts.API.V1.Compositions.Rules.Search.Reply.CreateHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Compositions.Rules.Search.Request` (enum)
- `AlgoliaContracts.API.V1.Compositions.Rules.Search.Request.Create` (struct)
- `AlgoliaContracts.API.V1.Compositions.Rules.Search.Request.Create.Anchoring` (enum)
- `AlgoliaContracts.API.V1.Compositions.Task` (struct)
- `AlgoliaContracts.API.V1.Compositions.Task.Interface` (protocol)
- `AlgoliaContracts.API.V1.Compositions.Task.Reply` (enum)
- `AlgoliaContracts.API.V1.Compositions.Task.Reply.GetHeaders` (struct)
- `AlgoliaContracts.API.V1.Compositions.Task.Reply.GetHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Dictionaries` (struct)
- `AlgoliaContracts.API.V1.Dictionaries.All` (struct)
- `AlgoliaContracts.API.V1.Dictionaries.All.Interface` (protocol)
- `AlgoliaContracts.API.V1.Dictionaries.All.Languages` (struct)
- `AlgoliaContracts.API.V1.Dictionaries.All.Languages.Interface` (protocol)
- `AlgoliaContracts.API.V1.Dictionaries.All.Languages.Reply` (enum)
- `AlgoliaContracts.API.V1.Dictionaries.All.Languages.Reply.GetHeaders` (struct)
- `AlgoliaContracts.API.V1.Dictionaries.All.Languages.Reply.GetHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Dictionaries.All.Settings` (struct)
- `AlgoliaContracts.API.V1.Dictionaries.All.Settings.Interface` (protocol)
- `AlgoliaContracts.API.V1.Dictionaries.All.Settings.Reply` (enum)
- `AlgoliaContracts.API.V1.Dictionaries.All.Settings.Reply.Get` (struct)
- `AlgoliaContracts.API.V1.Dictionaries.All.Settings.Reply.GetHeaders` (struct)
- `AlgoliaContracts.API.V1.Dictionaries.All.Settings.Reply.GetHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Dictionaries.All.Settings.Reply.ReplaceHeaders` (struct)
- `AlgoliaContracts.API.V1.Dictionaries.All.Settings.Reply.ReplaceHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Dictionaries.All.Settings.Request` (enum)
- `AlgoliaContracts.API.V1.Dictionaries.All.Settings.Request.Replace` (struct)
- `AlgoliaContracts.API.V1.Dictionaries.Interface` (protocol)
- `AlgoliaContracts.API.V1.Dictionaries.Reply` (enum)
- `AlgoliaContracts.API.V1.Dictionaries.Reply.BatchHeaders` (struct)
- `AlgoliaContracts.API.V1.Dictionaries.Reply.BatchHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Dictionaries.Reply.SearchHeaders` (struct)
- `AlgoliaContracts.API.V1.Dictionaries.Reply.SearchHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Dictionaries.Request` (enum)
- `AlgoliaContracts.API.V1.Dictionaries.Request.Batch` (struct)
- `AlgoliaContracts.API.V1.Dictionaries.Request.Batch.Requests` (struct)
- `AlgoliaContracts.API.V1.Dictionaries.Request.Batch.Requests.Action` (enum)
- `AlgoliaContracts.API.V1.Dictionaries.Request.Search` (struct)
- `AlgoliaContracts.API.V1.Dictionaries.Request.Search.Language` (enum)
- `AlgoliaContracts.API.V1.Indexes` (struct)
- `AlgoliaContracts.API.V1.Indexes.All` (struct)
- `AlgoliaContracts.API.V1.Indexes.All.Batch` (struct)
- `AlgoliaContracts.API.V1.Indexes.All.Batch.Interface` (protocol)
- `AlgoliaContracts.API.V1.Indexes.All.Batch.Reply` (enum)
- `AlgoliaContracts.API.V1.Indexes.All.Batch.Reply.Create` (struct)
- `AlgoliaContracts.API.V1.Indexes.All.Batch.Reply.CreateHeaders` (struct)
- `AlgoliaContracts.API.V1.Indexes.All.Batch.Reply.CreateHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Indexes.All.Batch.Request` (enum)
- `AlgoliaContracts.API.V1.Indexes.All.Batch.Request.Create` (struct)
- `AlgoliaContracts.API.V1.Indexes.All.Batch.Request.Create.Requests` (struct)
- `AlgoliaContracts.API.V1.Indexes.All.Batch.Request.Create.Requests.Action` (enum)
- `AlgoliaContracts.API.V1.Indexes.All.Interface` (protocol)
- `AlgoliaContracts.API.V1.Indexes.All.Objects` (struct)
- `AlgoliaContracts.API.V1.Indexes.All.Objects.Interface` (protocol)
- `AlgoliaContracts.API.V1.Indexes.All.Objects.Reply` (enum)
- `AlgoliaContracts.API.V1.Indexes.All.Objects.Reply.Create` (struct)
- `AlgoliaContracts.API.V1.Indexes.All.Objects.Reply.CreateHeaders` (struct)
- `AlgoliaContracts.API.V1.Indexes.All.Objects.Reply.CreateHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Indexes.All.Objects.Request` (enum)
- `AlgoliaContracts.API.V1.Indexes.All.Objects.Request.Create` (struct)
- `AlgoliaContracts.API.V1.Indexes.All.Objects.Request.Create.Requests` (struct)
- `AlgoliaContracts.API.V1.Indexes.All.Queries` (struct)
- `AlgoliaContracts.API.V1.Indexes.All.Queries.Interface` (protocol)
- `AlgoliaContracts.API.V1.Indexes.All.Queries.Reply` (enum)
- `AlgoliaContracts.API.V1.Indexes.All.Queries.Reply.Create` (struct)
- `AlgoliaContracts.API.V1.Indexes.All.Queries.Reply.CreateHeaders` (struct)
- `AlgoliaContracts.API.V1.Indexes.All.Queries.Reply.CreateHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Indexes.All.Queries.Request` (enum)
- `AlgoliaContracts.API.V1.Indexes.All.Queries.Request.Create` (struct)
- `AlgoliaContracts.API.V1.Indexes.All.Queries.Request.Create.Strategy` (enum)
- `AlgoliaContracts.API.V1.Indexes.All.Recommendations` (struct)
- `AlgoliaContracts.API.V1.Indexes.All.Recommendations.Interface` (protocol)
- `AlgoliaContracts.API.V1.Indexes.All.Recommendations.Reply` (enum)
- `AlgoliaContracts.API.V1.Indexes.All.Recommendations.Reply.Create` (struct)
- `AlgoliaContracts.API.V1.Indexes.All.Recommendations.Reply.CreateHeaders` (struct)
- `AlgoliaContracts.API.V1.Indexes.All.Recommendations.Reply.CreateHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Indexes.All.Recommendations.Request` (enum)
- `AlgoliaContracts.API.V1.Indexes.All.Recommendations.Request.Create` (struct)
- `AlgoliaContracts.API.V1.Indexes.Facets` (struct)
- `AlgoliaContracts.API.V1.Indexes.Facets.Interface` (protocol)
- `AlgoliaContracts.API.V1.Indexes.Facets.Reply` (enum)
- `AlgoliaContracts.API.V1.Indexes.Facets.Reply.QueryHeaders` (struct)
- `AlgoliaContracts.API.V1.Indexes.Facets.Reply.QueryHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Indexes.Facets.Request` (enum)
- `AlgoliaContracts.API.V1.Indexes.Facets.Request.Query` (struct)
- `AlgoliaContracts.API.V1.Indexes.Interface` (protocol)
- `AlgoliaContracts.API.V1.Indexes.Recommend` (struct)
- `AlgoliaContracts.API.V1.Indexes.Recommend.Interface` (protocol)
- `AlgoliaContracts.API.V1.Indexes.Recommend.Rules` (struct)
- `AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Batch` (struct)
- `AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Batch.Interface` (protocol)
- `AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Batch.Reply` (enum)
- `AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Batch.Reply.CreateHeaders` (struct)
- `AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Batch.Reply.CreateHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Interface` (protocol)
- `AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Reply` (enum)
- `AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Reply.Delete` (struct)
- `AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Reply.DeleteHeaders` (struct)
- `AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Reply.DeleteHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Reply.GetHeaders` (struct)
- `AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Reply.GetHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Search` (struct)
- `AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Search.Interface` (protocol)
- `AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Search.Reply` (enum)
- `AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Search.Reply.Create` (struct)
- `AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Search.Reply.CreateHeaders` (struct)
- `AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Search.Reply.CreateHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Search.Request` (enum)
- `AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Search.Request.Create` (struct)
- `AlgoliaContracts.API.V1.Indexes.Reply` (enum)
- `AlgoliaContracts.API.V1.Indexes.Reply.BatchHeaders` (struct)
- `AlgoliaContracts.API.V1.Indexes.Reply.BatchHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Indexes.Reply.BrowseHeaders` (struct)
- `AlgoliaContracts.API.V1.Indexes.Reply.BrowseHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Indexes.Reply.ClearHeaders` (struct)
- `AlgoliaContracts.API.V1.Indexes.Reply.ClearHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Indexes.Reply.Create` (struct)
- `AlgoliaContracts.API.V1.Indexes.Reply.CreateHeaders` (struct)
- `AlgoliaContracts.API.V1.Indexes.Reply.CreateHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Indexes.Reply.DeleteByQueryHeaders` (struct)
- `AlgoliaContracts.API.V1.Indexes.Reply.DeleteByQueryHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Indexes.Reply.DeleteIndexName` (struct)
- `AlgoliaContracts.API.V1.Indexes.Reply.DeleteIndexNameHeaders` (struct)
- `AlgoliaContracts.API.V1.Indexes.Reply.DeleteIndexNameHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Indexes.Reply.DeleteIndexNameObjectId` (struct)
- `AlgoliaContracts.API.V1.Indexes.Reply.DeleteIndexNameObjectIdHeaders` (struct)
- `AlgoliaContracts.API.V1.Indexes.Reply.DeleteIndexNameObjectIdHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Indexes.Reply.GetHeaders` (struct)
- `AlgoliaContracts.API.V1.Indexes.Reply.GetHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Indexes.Reply.ListHeaders` (struct)
- `AlgoliaContracts.API.V1.Indexes.Reply.ListHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Indexes.Reply.OperationHeaders` (struct)
- `AlgoliaContracts.API.V1.Indexes.Reply.OperationHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Indexes.Reply.Partial` (struct)
- `AlgoliaContracts.API.V1.Indexes.Reply.PartialHeaders` (struct)
- `AlgoliaContracts.API.V1.Indexes.Reply.PartialHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Indexes.Reply.QueryHeaders` (struct)
- `AlgoliaContracts.API.V1.Indexes.Reply.QueryHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Indexes.Reply.Replace` (struct)
- `AlgoliaContracts.API.V1.Indexes.Reply.ReplaceHeaders` (struct)
- `AlgoliaContracts.API.V1.Indexes.Reply.ReplaceHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Indexes.Request` (enum)
- `AlgoliaContracts.API.V1.Indexes.Request.Batch` (struct)
- `AlgoliaContracts.API.V1.Indexes.Request.Batch.Requests` (struct)
- `AlgoliaContracts.API.V1.Indexes.Request.Batch.Requests.Action` (enum)
- `AlgoliaContracts.API.V1.Indexes.Request.DeleteByQuery` (struct)
- `AlgoliaContracts.API.V1.Indexes.Request.GetQuery` (struct)
- `AlgoliaContracts.API.V1.Indexes.Request.ListQuery` (struct)
- `AlgoliaContracts.API.V1.Indexes.Request.Operation` (struct)
- `AlgoliaContracts.API.V1.Indexes.Request.Operation.OperationValue` (enum)
- `AlgoliaContracts.API.V1.Indexes.Request.Operation.Scope` (enum)
- `AlgoliaContracts.API.V1.Indexes.Request.PartialQuery` (struct)
- `AlgoliaContracts.API.V1.Indexes.Rules` (struct)
- `AlgoliaContracts.API.V1.Indexes.Rules.Batch` (struct)
- `AlgoliaContracts.API.V1.Indexes.Rules.Batch.Interface` (protocol)
- `AlgoliaContracts.API.V1.Indexes.Rules.Batch.Reply` (enum)
- `AlgoliaContracts.API.V1.Indexes.Rules.Batch.Reply.CreateHeaders` (struct)
- `AlgoliaContracts.API.V1.Indexes.Rules.Batch.Reply.CreateHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Indexes.Rules.Batch.Request` (enum)
- `AlgoliaContracts.API.V1.Indexes.Rules.Batch.Request.CreateQuery` (struct)
- `AlgoliaContracts.API.V1.Indexes.Rules.Clear` (struct)
- `AlgoliaContracts.API.V1.Indexes.Rules.Clear.Interface` (protocol)
- `AlgoliaContracts.API.V1.Indexes.Rules.Clear.Reply` (enum)
- `AlgoliaContracts.API.V1.Indexes.Rules.Clear.Reply.CreateHeaders` (struct)
- `AlgoliaContracts.API.V1.Indexes.Rules.Clear.Reply.CreateHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Indexes.Rules.Clear.Request` (enum)
- `AlgoliaContracts.API.V1.Indexes.Rules.Clear.Request.CreateQuery` (struct)
- `AlgoliaContracts.API.V1.Indexes.Rules.Interface` (protocol)
- `AlgoliaContracts.API.V1.Indexes.Rules.Reply` (enum)
- `AlgoliaContracts.API.V1.Indexes.Rules.Reply.DeleteHeaders` (struct)
- `AlgoliaContracts.API.V1.Indexes.Rules.Reply.DeleteHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Indexes.Rules.Reply.GetHeaders` (struct)
- `AlgoliaContracts.API.V1.Indexes.Rules.Reply.GetHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Indexes.Rules.Reply.ReplaceHeaders` (struct)
- `AlgoliaContracts.API.V1.Indexes.Rules.Reply.ReplaceHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Indexes.Rules.Request` (enum)
- `AlgoliaContracts.API.V1.Indexes.Rules.Request.DeleteQuery` (struct)
- `AlgoliaContracts.API.V1.Indexes.Rules.Request.Replace` (struct)
- `AlgoliaContracts.API.V1.Indexes.Rules.Request.ReplaceQuery` (struct)
- `AlgoliaContracts.API.V1.Indexes.Rules.Search` (struct)
- `AlgoliaContracts.API.V1.Indexes.Rules.Search.Interface` (protocol)
- `AlgoliaContracts.API.V1.Indexes.Rules.Search.Reply` (enum)
- `AlgoliaContracts.API.V1.Indexes.Rules.Search.Reply.Create` (struct)
- `AlgoliaContracts.API.V1.Indexes.Rules.Search.Reply.CreateHeaders` (struct)
- `AlgoliaContracts.API.V1.Indexes.Rules.Search.Reply.CreateHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Indexes.Rules.Search.Request` (enum)
- `AlgoliaContracts.API.V1.Indexes.Rules.Search.Request.Create` (struct)
- `AlgoliaContracts.API.V1.Indexes.Rules.Search.Request.Create.Anchoring` (enum)
- `AlgoliaContracts.API.V1.Indexes.Settings` (struct)
- `AlgoliaContracts.API.V1.Indexes.Settings.Interface` (protocol)
- `AlgoliaContracts.API.V1.Indexes.Settings.Reply` (enum)
- `AlgoliaContracts.API.V1.Indexes.Settings.Reply.GetHeaders` (struct)
- `AlgoliaContracts.API.V1.Indexes.Settings.Reply.GetHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Indexes.Settings.Reply.ReplaceHeaders` (struct)
- `AlgoliaContracts.API.V1.Indexes.Settings.Reply.ReplaceHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Indexes.Settings.Request` (enum)
- `AlgoliaContracts.API.V1.Indexes.Settings.Request.GetQuery` (struct)
- `AlgoliaContracts.API.V1.Indexes.Settings.Request.Replace` (struct)
- `AlgoliaContracts.API.V1.Indexes.Settings.Request.Replace.AdvancedSyntaxFeatures` (enum)
- `AlgoliaContracts.API.V1.Indexes.Settings.Request.Replace.AlternativesAsExact` (enum)
- `AlgoliaContracts.API.V1.Indexes.Settings.Request.Replace.AttributeCriteriaComputedBy` (enum)
- `AlgoliaContracts.API.V1.Indexes.Settings.Request.Replace.ExactOnSingleWordQuery` (enum)
- `AlgoliaContracts.API.V1.Indexes.Settings.Request.Replace.IndexLanguages` (enum)
- `AlgoliaContracts.API.V1.Indexes.Settings.Request.Replace.Mode` (enum)
- `AlgoliaContracts.API.V1.Indexes.Settings.Request.Replace.QueryLanguages` (enum)
- `AlgoliaContracts.API.V1.Indexes.Settings.Request.Replace.QueryType` (enum)
- `AlgoliaContracts.API.V1.Indexes.Settings.Request.Replace.RemoveWordsIfNoResults` (enum)
- `AlgoliaContracts.API.V1.Indexes.Settings.Request.ReplaceQuery` (struct)
- `AlgoliaContracts.API.V1.Indexes.Synonyms` (struct)
- `AlgoliaContracts.API.V1.Indexes.Synonyms.Batch` (struct)
- `AlgoliaContracts.API.V1.Indexes.Synonyms.Batch.Interface` (protocol)
- `AlgoliaContracts.API.V1.Indexes.Synonyms.Batch.Reply` (enum)
- `AlgoliaContracts.API.V1.Indexes.Synonyms.Batch.Reply.CreateHeaders` (struct)
- `AlgoliaContracts.API.V1.Indexes.Synonyms.Batch.Reply.CreateHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Indexes.Synonyms.Batch.Request` (enum)
- `AlgoliaContracts.API.V1.Indexes.Synonyms.Batch.Request.CreateQuery` (struct)
- `AlgoliaContracts.API.V1.Indexes.Synonyms.Clear` (struct)
- `AlgoliaContracts.API.V1.Indexes.Synonyms.Clear.Interface` (protocol)
- `AlgoliaContracts.API.V1.Indexes.Synonyms.Clear.Reply` (enum)
- `AlgoliaContracts.API.V1.Indexes.Synonyms.Clear.Reply.CreateHeaders` (struct)
- `AlgoliaContracts.API.V1.Indexes.Synonyms.Clear.Reply.CreateHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Indexes.Synonyms.Clear.Request` (enum)
- `AlgoliaContracts.API.V1.Indexes.Synonyms.Clear.Request.CreateQuery` (struct)
- `AlgoliaContracts.API.V1.Indexes.Synonyms.Interface` (protocol)
- `AlgoliaContracts.API.V1.Indexes.Synonyms.Reply` (enum)
- `AlgoliaContracts.API.V1.Indexes.Synonyms.Reply.Delete` (struct)
- `AlgoliaContracts.API.V1.Indexes.Synonyms.Reply.DeleteHeaders` (struct)
- `AlgoliaContracts.API.V1.Indexes.Synonyms.Reply.DeleteHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Indexes.Synonyms.Reply.GetHeaders` (struct)
- `AlgoliaContracts.API.V1.Indexes.Synonyms.Reply.GetHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Indexes.Synonyms.Reply.Replace` (struct)
- `AlgoliaContracts.API.V1.Indexes.Synonyms.Reply.ReplaceHeaders` (struct)
- `AlgoliaContracts.API.V1.Indexes.Synonyms.Reply.ReplaceHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Indexes.Synonyms.Request` (enum)
- `AlgoliaContracts.API.V1.Indexes.Synonyms.Request.DeleteQuery` (struct)
- `AlgoliaContracts.API.V1.Indexes.Synonyms.Request.Replace` (struct)
- `AlgoliaContracts.API.V1.Indexes.Synonyms.Request.Replace.TypeValue` (enum)
- `AlgoliaContracts.API.V1.Indexes.Synonyms.Request.ReplaceQuery` (struct)
- `AlgoliaContracts.API.V1.Indexes.Synonyms.Search` (struct)
- `AlgoliaContracts.API.V1.Indexes.Synonyms.Search.Interface` (protocol)
- `AlgoliaContracts.API.V1.Indexes.Synonyms.Search.Reply` (enum)
- `AlgoliaContracts.API.V1.Indexes.Synonyms.Search.Reply.CreateHeaders` (struct)
- `AlgoliaContracts.API.V1.Indexes.Synonyms.Search.Reply.CreateHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Indexes.Synonyms.Search.Request` (enum)
- `AlgoliaContracts.API.V1.Indexes.Synonyms.Search.Request.Create` (struct)
- `AlgoliaContracts.API.V1.Indexes.Synonyms.Search.Request.Create.TypeValue` (enum)
- `AlgoliaContracts.API.V1.Indexes.Task` (struct)
- `AlgoliaContracts.API.V1.Indexes.Task.Interface` (protocol)
- `AlgoliaContracts.API.V1.Indexes.Task.Reply` (enum)
- `AlgoliaContracts.API.V1.Indexes.Task.Reply.GetIndexNameModel` (struct)
- `AlgoliaContracts.API.V1.Indexes.Task.Reply.GetIndexNameModel.Status` (enum)
- `AlgoliaContracts.API.V1.Indexes.Task.Reply.GetIndexNameModelHeaders` (struct)
- `AlgoliaContracts.API.V1.Indexes.Task.Reply.GetIndexNameModelHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Indexes.Task.Reply.GetIndexNameTaskIdHeaders` (struct)
- `AlgoliaContracts.API.V1.Indexes.Task.Reply.GetIndexNameTaskIdHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Interface` (protocol)
- `AlgoliaContracts.API.V1.Keys` (struct)
- `AlgoliaContracts.API.V1.Keys.Interface` (protocol)
- `AlgoliaContracts.API.V1.Keys.Reply` (enum)
- `AlgoliaContracts.API.V1.Keys.Reply.CreateHeaders` (struct)
- `AlgoliaContracts.API.V1.Keys.Reply.CreateHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Keys.Reply.Delete` (struct)
- `AlgoliaContracts.API.V1.Keys.Reply.DeleteHeaders` (struct)
- `AlgoliaContracts.API.V1.Keys.Reply.DeleteHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Keys.Reply.GetHeaders` (struct)
- `AlgoliaContracts.API.V1.Keys.Reply.GetHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Keys.Reply.List` (struct)
- `AlgoliaContracts.API.V1.Keys.Reply.ListHeaders` (struct)
- `AlgoliaContracts.API.V1.Keys.Reply.ListHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Keys.Reply.Replace` (struct)
- `AlgoliaContracts.API.V1.Keys.Reply.ReplaceHeaders` (struct)
- `AlgoliaContracts.API.V1.Keys.Reply.ReplaceHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Keys.Reply.RestoreHeaders` (struct)
- `AlgoliaContracts.API.V1.Keys.Reply.RestoreHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Keys.Request` (enum)
- `AlgoliaContracts.API.V1.Keys.Request.Create` (struct)
- `AlgoliaContracts.API.V1.Keys.Request.Create.Acl` (enum)
- `AlgoliaContracts.API.V1.Keys.Request.Replace` (struct)
- `AlgoliaContracts.API.V1.Keys.Request.Replace.Acl` (enum)
- `AlgoliaContracts.API.V1.Logs` (struct)
- `AlgoliaContracts.API.V1.Logs.Interface` (protocol)
- `AlgoliaContracts.API.V1.Logs.Reply` (enum)
- `AlgoliaContracts.API.V1.Logs.Reply.List` (struct)
- `AlgoliaContracts.API.V1.Logs.Reply.List.Logs` (struct)
- `AlgoliaContracts.API.V1.Logs.Reply.List.Logs.InnerQueries` (struct)
- `AlgoliaContracts.API.V1.Logs.Reply.ListHeaders` (struct)
- `AlgoliaContracts.API.V1.Logs.Reply.ListHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Logs.Request` (enum)
- `AlgoliaContracts.API.V1.Logs.Request.ListQuery` (struct)
- `AlgoliaContracts.API.V1.Logs.Request.ListQuery.TypeValue` (enum)
- `AlgoliaContracts.API.V1.Security` (struct)
- `AlgoliaContracts.API.V1.Security.Interface` (protocol)
- `AlgoliaContracts.API.V1.Security.Sources` (struct)
- `AlgoliaContracts.API.V1.Security.Sources.Append` (struct)
- `AlgoliaContracts.API.V1.Security.Sources.Append.Interface` (protocol)
- `AlgoliaContracts.API.V1.Security.Sources.Append.Reply` (enum)
- `AlgoliaContracts.API.V1.Security.Sources.Append.Reply.Create` (struct)
- `AlgoliaContracts.API.V1.Security.Sources.Append.Reply.CreateHeaders` (struct)
- `AlgoliaContracts.API.V1.Security.Sources.Append.Reply.CreateHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Security.Sources.Append.Request` (enum)
- `AlgoliaContracts.API.V1.Security.Sources.Append.Request.Create` (struct)
- `AlgoliaContracts.API.V1.Security.Sources.Interface` (protocol)
- `AlgoliaContracts.API.V1.Security.Sources.Reply` (enum)
- `AlgoliaContracts.API.V1.Security.Sources.Reply.Delete` (struct)
- `AlgoliaContracts.API.V1.Security.Sources.Reply.DeleteHeaders` (struct)
- `AlgoliaContracts.API.V1.Security.Sources.Reply.DeleteHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Security.Sources.Reply.ListHeaders` (struct)
- `AlgoliaContracts.API.V1.Security.Sources.Reply.ListHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Security.Sources.Reply.Replace` (struct)
- `AlgoliaContracts.API.V1.Security.Sources.Reply.ReplaceHeaders` (struct)
- `AlgoliaContracts.API.V1.Security.Sources.Reply.ReplaceHeaders.Values` (struct)
- `AlgoliaContracts.API.V1.Task` (struct)
- `AlgoliaContracts.API.V1.Task.Interface` (protocol)
- `AlgoliaContracts.API.V1.Task.Reply` (enum)
- `AlgoliaContracts.API.V1.Task.Reply.GetHeaders` (struct)
- `AlgoliaContracts.API.V1.Task.Reply.GetHeaders.Values` (struct)

### Algolia_Access

- `Algolia` (enum)
- `Algolia.Agent` (enum)
- `Algolia.Application` (struct)
- `Algolia.Failure` (enum)
- `Algolia.Failure.Explanation` (struct)
- `Algolia.Failure.Refusal` (struct)
- `Algolia.Failure.Refusal.Body` (typealias)
- `Algolia.Failure.Refusal.Buffer` (typealias)
- `Algolia.Failure.Refusal.Failure` (typealias)
- `Algolia.Failure.Refusal.Input` (typealias)
- `Algolia.Failure.Refusal.Output` (typealias)
- `Algolia.Key` (struct)
- `Algolia.Personalization` (enum)
- `Algolia.Query` (enum)
- `Algolia.Region` (enum)
- `Algolia.Region.Analytics` (enum)
- `Algolia.Service` (enum)
- `Algolia.Suggested` (enum)
- `Algolia.User` (struct)

### Algolia_Agent_Studio

- `Algolia.Agent.Studio.API` (typealias)
- `Algolia.Agent.Studio.Path` (struct)
- `Algolia.Agent.Studio.Path.V1` (struct)
- `Algolia.Agent.Studio.Path.V1.Agent` (struct)
- `Algolia.Agent.Studio.Path.V1.Agent.AllowedDomains` (struct)
- `Algolia.Agent.Studio.Path.V1.Agent.AllowedDomains.Bulk` (struct)
- `Algolia.Agent.Studio.Path.V1.Agent.Cache` (struct)
- `Algolia.Agent.Studio.Path.V1.Agent.Conversation` (struct)
- `Algolia.Agent.Studio.Path.V1.Agent.Conversations` (struct)
- `Algolia.Agent.Studio.Path.V1.Agent.Conversations.Export` (struct)
- `Algolia.Agent.Studio.Path.V1.Agent.Domain` (struct)
- `Algolia.Agent.Studio.Path.V1.Agents` (struct)
- `Algolia.Agent.Studio.Path.V1.Configuration` (struct)
- `Algolia.Agent.Studio.Path.V1.Configuration.ConversationUsage` (struct)
- `Algolia.Agent.Studio.Path.V1.Feedback` (struct)
- `Algolia.Agent.Studio.Path.V1.Provider` (struct)
- `Algolia.Agent.Studio.Path.V1.Provider.Models` (struct)
- `Algolia.Agent.Studio.Path.V1.Providers` (struct)
- `Algolia.Agent.Studio.Path.V1.Providers.Models` (struct)
- `Algolia.Agent.Studio.Path.V1.SecretKey` (struct)
- `Algolia.Agent.Studio.Path.V1.SecretKeys` (struct)
- `Algolia.Agent.Studio.Path.V1.Unstable` (struct)
- `Algolia.Agent.Studio.Path.V1.Unstable.Context` (struct)
- `Algolia.Agent.Studio.Path.V1.Unstable.Context.Compact` (struct)
- `Algolia.Agent.Studio.Path.V1.Unstable.Context.Trim` (struct)
- `Algolia.Agent.Studio.Path.V1.UserData` (struct)
- `Algolia.Agent.Studio.Path.V1.UserToken` (struct)
- `AlgoliaAgentStudioContracts` (enum)
- `AlgoliaAgentStudioContracts.API` (struct)
- `AlgoliaAgentStudioContracts.API.Interface` (protocol)
- `AlgoliaAgentStudioContracts.API.V1` (struct)
- `AlgoliaAgentStudioContracts.API.V1.Agents` (struct)
- `AlgoliaAgentStudioContracts.API.V1.Agents.AllowedDomains` (struct)
- `AlgoliaAgentStudioContracts.API.V1.Agents.AllowedDomains.Bulk` (struct)
- `AlgoliaAgentStudioContracts.API.V1.Agents.AllowedDomains.Bulk.Interface` (protocol)
- `AlgoliaAgentStudioContracts.API.V1.Agents.AllowedDomains.Bulk.Request` (enum)
- `AlgoliaAgentStudioContracts.API.V1.Agents.AllowedDomains.Bulk.Request.Create` (struct)
- `AlgoliaAgentStudioContracts.API.V1.Agents.AllowedDomains.Bulk.Request.Delete` (struct)
- `AlgoliaAgentStudioContracts.API.V1.Agents.AllowedDomains.Interface` (protocol)
- `AlgoliaAgentStudioContracts.API.V1.Agents.AllowedDomains.Request` (enum)
- `AlgoliaAgentStudioContracts.API.V1.Agents.AllowedDomains.Request.Create` (struct)
- `AlgoliaAgentStudioContracts.API.V1.Agents.Cache` (struct)
- `AlgoliaAgentStudioContracts.API.V1.Agents.Cache.Interface` (protocol)
- `AlgoliaAgentStudioContracts.API.V1.Agents.Cache.Request` (enum)
- `AlgoliaAgentStudioContracts.API.V1.Agents.Cache.Request.DeleteQuery` (struct)
- `AlgoliaAgentStudioContracts.API.V1.Agents.CompletionsStream.Part` (typealias)
- `AlgoliaAgentStudioContracts.API.V1.Agents.Conversations` (struct)
- `AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.Export` (struct)
- `AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.Export.Interface` (protocol)
- `AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.Export.Request` (enum)
- `AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.Export.Request.ListHeaders` (struct)
- `AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.Export.Request.ListHeaders.Values` (struct)
- `AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.Export.Request.ListQuery` (struct)
- `AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.Interface` (protocol)
- `AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.Request` (enum)
- `AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.Request.DeleteAgentIdQuery` (struct)
- `AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.Request.GetHeaders` (struct)
- `AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.Request.GetHeaders.Values` (struct)
- `AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.Request.GetQuery` (struct)
- `AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.Request.ListHeaders` (struct)
- `AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.Request.ListHeaders.Values` (struct)
- `AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.Request.ListQuery` (struct)
- `AlgoliaAgentStudioContracts.API.V1.Agents.Interface` (protocol)
- `AlgoliaAgentStudioContracts.API.V1.Agents.Request` (enum)
- `AlgoliaAgentStudioContracts.API.V1.Agents.Request.CompletionsHeaders` (struct)
- `AlgoliaAgentStudioContracts.API.V1.Agents.Request.CompletionsHeaders.Values` (struct)
- `AlgoliaAgentStudioContracts.API.V1.Agents.Request.CompletionsQuery` (struct)
- `AlgoliaAgentStudioContracts.API.V1.Agents.Request.CompletionsQuery.CompatibilityMode` (enum)
- `AlgoliaAgentStudioContracts.API.V1.Agents.Request.Create` (struct)
- `AlgoliaAgentStudioContracts.API.V1.Agents.Request.ListQuery` (struct)
- `AlgoliaAgentStudioContracts.API.V1.Agents.Request.Tasks` (struct)
- `AlgoliaAgentStudioContracts.API.V1.Agents.Request.TasksQuery` (struct)
- `AlgoliaAgentStudioContracts.API.V1.Agents.Request.Update` (struct)
- `AlgoliaAgentStudioContracts.API.V1.Configuration` (struct)
- `AlgoliaAgentStudioContracts.API.V1.Configuration.ConversationUsage` (struct)
- `AlgoliaAgentStudioContracts.API.V1.Configuration.ConversationUsage.Interface` (protocol)
- `AlgoliaAgentStudioContracts.API.V1.Configuration.Interface` (protocol)
- `AlgoliaAgentStudioContracts.API.V1.Configuration.Request` (enum)
- `AlgoliaAgentStudioContracts.API.V1.Configuration.Request.Update` (struct)
- `AlgoliaAgentStudioContracts.API.V1.Feedback` (struct)
- `AlgoliaAgentStudioContracts.API.V1.Feedback.Interface` (protocol)
- `AlgoliaAgentStudioContracts.API.V1.Feedback.Request` (enum)
- `AlgoliaAgentStudioContracts.API.V1.Feedback.Request.Create` (struct)
- `AlgoliaAgentStudioContracts.API.V1.Feedback.Request.Update` (struct)
- `AlgoliaAgentStudioContracts.API.V1.Interface` (protocol)
- `AlgoliaAgentStudioContracts.API.V1.Providers` (struct)
- `AlgoliaAgentStudioContracts.API.V1.Providers.Interface` (protocol)
- `AlgoliaAgentStudioContracts.API.V1.Providers.Models` (struct)
- `AlgoliaAgentStudioContracts.API.V1.Providers.Models.Interface` (protocol)
- `AlgoliaAgentStudioContracts.API.V1.Providers.Request` (enum)
- `AlgoliaAgentStudioContracts.API.V1.Providers.Request.Create` (struct)
- `AlgoliaAgentStudioContracts.API.V1.Providers.Request.Create.ProviderName` (enum)
- `AlgoliaAgentStudioContracts.API.V1.Providers.Request.ListQuery` (struct)
- `AlgoliaAgentStudioContracts.API.V1.Providers.Request.Update` (struct)
- `AlgoliaAgentStudioContracts.API.V1.SecretKeys` (struct)
- `AlgoliaAgentStudioContracts.API.V1.SecretKeys.Interface` (protocol)
- `AlgoliaAgentStudioContracts.API.V1.SecretKeys.Request` (enum)
- `AlgoliaAgentStudioContracts.API.V1.SecretKeys.Request.Create` (struct)
- `AlgoliaAgentStudioContracts.API.V1.SecretKeys.Request.ListQuery` (struct)
- `AlgoliaAgentStudioContracts.API.V1.SecretKeys.Request.Update` (struct)
- `AlgoliaAgentStudioContracts.API.V1.Unstable` (struct)
- `AlgoliaAgentStudioContracts.API.V1.Unstable.Context` (struct)
- `AlgoliaAgentStudioContracts.API.V1.Unstable.Context.Compact` (struct)
- `AlgoliaAgentStudioContracts.API.V1.Unstable.Context.Compact.Interface` (protocol)
- `AlgoliaAgentStudioContracts.API.V1.Unstable.Context.Compact.Request` (enum)
- `AlgoliaAgentStudioContracts.API.V1.Unstable.Context.Compact.Request.Create` (struct)
- `AlgoliaAgentStudioContracts.API.V1.Unstable.Context.Interface` (protocol)
- `AlgoliaAgentStudioContracts.API.V1.Unstable.Context.Trim` (struct)
- `AlgoliaAgentStudioContracts.API.V1.Unstable.Context.Trim.Interface` (protocol)
- `AlgoliaAgentStudioContracts.API.V1.Unstable.Context.Trim.Request` (enum)
- `AlgoliaAgentStudioContracts.API.V1.Unstable.Context.Trim.Request.Create` (struct)
- `AlgoliaAgentStudioContracts.API.V1.Unstable.Interface` (protocol)
- `AlgoliaAgentStudioContracts.API.V1.UserData` (struct)
- `AlgoliaAgentStudioContracts.API.V1.UserData.Interface` (protocol)

### Algolia_Agent_Studio_Types

- `Algolia.Agent.Studio` (enum)
- `Algolia.Agent.Studio.AgentCompletionAlgoliaParams` (struct)
- `Algolia.Agent.Studio.AgentCompletionRequest` (struct)
- `Algolia.Agent.Studio.AgentCompletionRequestUnion` (enum)
- `Algolia.Agent.Studio.AgentTestConfiguration` (struct)
- `Algolia.Agent.Studio.AgentWithVersionResponse` (struct)
- `Algolia.Agent.Studio.AgentWithVersionResponse.Status` (enum)
- `Algolia.Agent.Studio.AguiCompletionRequest` (struct)
- `Algolia.Agent.Studio.AguiResume` (struct)
- `Algolia.Agent.Studio.AguiResume.Status` (enum)
- `Algolia.Agent.Studio.AlgoliaCompareProductsToolConfig` (struct)
- `Algolia.Agent.Studio.AlgoliaCompareProductsToolConfig.Name` (enum)
- `Algolia.Agent.Studio.AlgoliaCompareProductsToolConfig.TypeValue` (enum)
- `Algolia.Agent.Studio.AlgoliaGroupedResultsCompatToolConfig` (struct)
- `Algolia.Agent.Studio.AlgoliaGroupedResultsCompatToolConfig.Name` (enum)
- `Algolia.Agent.Studio.AlgoliaGroupedResultsCompatToolConfig.TypeValue` (enum)
- `Algolia.Agent.Studio.AlgoliaGroupedResultsToolConfig` (struct)
- `Algolia.Agent.Studio.AlgoliaGroupedResultsToolConfig.Name` (enum)
- `Algolia.Agent.Studio.AlgoliaGroupedResultsToolConfig.TypeValue` (enum)
- `Algolia.Agent.Studio.AlgoliaRecommendToolConfig` (struct)
- `Algolia.Agent.Studio.AlgoliaRecommendToolConfig.TypeValue` (enum)
- `Algolia.Agent.Studio.AlgoliaRecommendToolIndexConfig` (struct)
- `Algolia.Agent.Studio.AlgoliaSearchToolConfig` (struct)
- `Algolia.Agent.Studio.AlgoliaSearchToolConfig.Mode` (enum)
- `Algolia.Agent.Studio.AlgoliaSearchToolConfig.TypeValue` (enum)
- `Algolia.Agent.Studio.AlgoliaSearchToolIndexConfig` (struct)
- `Algolia.Agent.Studio.AllowedDomainListResponse` (struct)
- `Algolia.Agent.Studio.AllowedDomainResponse` (struct)
- `Algolia.Agent.Studio.Alternatives` (struct)
- `Algolia.Agent.Studio.Alternatives.Buffer` (typealias)
- `Algolia.Agent.Studio.Alternatives.Failure` (typealias)
- `Algolia.Agent.Studio.Alternatives.Input` (typealias)
- `Algolia.Agent.Studio.AnthropicProviderInput` (struct)
- `Algolia.Agent.Studio.ApplicationConfigResponse` (struct)
- `Algolia.Agent.Studio.AroundPrecisionUnion` (enum)
- `Algolia.Agent.Studio.AroundRadiusUnion` (enum)
- `Algolia.Agent.Studio.AssistantMessageAGUI` (struct)
- `Algolia.Agent.Studio.AssistantMessageAGUI.Role` (enum)
- `Algolia.Agent.Studio.AssistantMessageV4` (struct)
- `Algolia.Agent.Studio.AssistantMessageV4.Role` (enum)
- `Algolia.Agent.Studio.AssistantMessageV5` (struct)
- `Algolia.Agent.Studio.AssistantMessageV5.Role` (enum)
- `Algolia.Agent.Studio.AssistantPartV4` (enum)
- `Algolia.Agent.Studio.AssistantPartV5` (enum)
- `Algolia.Agent.Studio.AzureOpenAIProviderCreateInput` (struct)
- `Algolia.Agent.Studio.AzureOpenAIProviderCreateInput.ApiMode` (enum)
- `Algolia.Agent.Studio.AzureOpenAIProviderInput` (struct)
- `Algolia.Agent.Studio.AzureOpenAIProviderInput.ApiMode` (enum)
- `Algolia.Agent.Studio.BaseProviderInput` (struct)
- `Algolia.Agent.Studio.BooleanParam` (struct)
- `Algolia.Agent.Studio.ClientSideToolConfig` (struct)
- `Algolia.Agent.Studio.ClientSideToolConfig.TypeValue` (enum)
- `Algolia.Agent.Studio.ClientToolsArgsSchema` (struct)
- `Algolia.Agent.Studio.ClientToolsArgsSchema.TypeValue` (enum)
- `Algolia.Agent.Studio.CompactionStats` (struct)
- `Algolia.Agent.Studio.ContextResponse` (struct)
- `Algolia.Agent.Studio.ContextStats` (struct)
- `Algolia.Agent.Studio.ConversationBaseResponse` (struct)
- `Algolia.Agent.Studio.ConversationFullResponse` (struct)
- `Algolia.Agent.Studio.ConversationMetadata` (struct)
- `Algolia.Agent.Studio.ConversationUsageResponse` (struct)
- `Algolia.Agent.Studio.DataGuardrailViolationPartV5` (struct)
- `Algolia.Agent.Studio.DataGuardrailViolationPartV5.TypeValue` (enum)
- `Algolia.Agent.Studio.DataPartV5` (struct)
- `Algolia.Agent.Studio.DistinctUnion` (enum)
- `Algolia.Agent.Studio.Episode` (struct)
- `Algolia.Agent.Studio.FacetFiltersUnion` (enum)
- `Algolia.Agent.Studio.FacetFiltersUnionSearchParametersOverrides` (enum)
- `Algolia.Agent.Studio.Facets` (struct)
- `Algolia.Agent.Studio.FacetsParam` (struct)
- `Algolia.Agent.Studio.FacetsParam.Exposed` (enum)
- `Algolia.Agent.Studio.FacetsUnion` (enum)
- `Algolia.Agent.Studio.Failure` (typealias)
- `Algolia.Agent.Studio.FeedbackResponse` (struct)
- `Algolia.Agent.Studio.FiltersParam` (struct)
- `Algolia.Agent.Studio.ForwardedProps` (struct)
- `Algolia.Agent.Studio.FunctionCallAGUI` (struct)
- `Algolia.Agent.Studio.GoogleServiceAccountKey` (struct)
- `Algolia.Agent.Studio.GoogleServiceAccountKey.TypeValue` (enum)
- `Algolia.Agent.Studio.GuardrailOutcome` (struct)
- `Algolia.Agent.Studio.GuardrailOutcome.GuardrailType` (enum)
- `Algolia.Agent.Studio.GuardrailViolationDataV5` (struct)
- `Algolia.Agent.Studio.IgnorePluralsUnion` (enum)
- `Algolia.Agent.Studio.IgnorePluralsUnion.List` (enum)
- `Algolia.Agent.Studio.ImpactAnalytics` (struct)
- `Algolia.Agent.Studio.IndexSearchParameters` (struct)
- `Algolia.Agent.Studio.InputUnion` (enum)
- `Algolia.Agent.Studio.InputUnionProviderAuthenticationResponse` (enum)
- `Algolia.Agent.Studio.InsideBoundingBoxUnion` (enum)
- `Algolia.Agent.Studio.InsidePolygonUnion` (enum)
- `Algolia.Agent.Studio.ItemsUnion` (enum)
- `Algolia.Agent.Studio.ItemsUnionAguiCompletionRequest` (enum)
- `Algolia.Agent.Studio.ManagedProviderResponseInput` (struct)
- `Algolia.Agent.Studio.McpServerToolConfig` (struct)
- `Algolia.Agent.Studio.McpServerToolConfig.Transport` (enum)
- `Algolia.Agent.Studio.McpServerToolConfig.TypeValue` (enum)
- `Algolia.Agent.Studio.McpToolConfig` (struct)
- `Algolia.Agent.Studio.MemoryRecord` (struct)
- `Algolia.Agent.Studio.MemoryRecord.MemoryType` (enum)
- `Algolia.Agent.Studio.MessageEvent` (struct)
- `Algolia.Agent.Studio.MessagePart` (enum)
- `Algolia.Agent.Studio.MessagePartAssistantMessageAGUI` (enum)
- `Algolia.Agent.Studio.MessageResponse` (struct)
- `Algolia.Agent.Studio.MessageResponse.Role` (enum)
- `Algolia.Agent.Studio.MessageV4` (enum)
- `Algolia.Agent.Studio.MessageV5` (enum)
- `Algolia.Agent.Studio.MessagesUnion` (enum)
- `Algolia.Agent.Studio.MistralProviderInput` (struct)
- `Algolia.Agent.Studio.NumberParam` (struct)
- `Algolia.Agent.Studio.NumberParamConstraint` (struct)
- `Algolia.Agent.Studio.NumericFiltersUnion` (enum)
- `Algolia.Agent.Studio.OpenAICompatibleProviderInput` (struct)
- `Algolia.Agent.Studio.OpenAIProviderInput` (struct)
- `Algolia.Agent.Studio.OptionalFiltersUnion` (enum)
- `Algolia.Agent.Studio.OptionalWordsUnion` (enum)
- `Algolia.Agent.Studio.PaginatedAgentsResponse` (struct)
- `Algolia.Agent.Studio.PaginatedConversationsResponse` (struct)
- `Algolia.Agent.Studio.PaginatedProviderAuthenticationsResponse` (struct)
- `Algolia.Agent.Studio.PaginatedSecretKeysResponse` (struct)
- `Algolia.Agent.Studio.PaginationMetadata` (struct)
- `Algolia.Agent.Studio.PromptShortcutResponse` (struct)
- `Algolia.Agent.Studio.ProviderAuthenticationResponse` (struct)
- `Algolia.Agent.Studio.ProviderInput` (enum)
- `Algolia.Agent.Studio.ReRankingApplyFilterUnion` (enum)
- `Algolia.Agent.Studio.ReasoningMessageAGUI` (struct)
- `Algolia.Agent.Studio.ReasoningMessageAGUI.Role` (enum)
- `Algolia.Agent.Studio.ReasoningPart` (struct)
- `Algolia.Agent.Studio.ReasoningPart.TypeValue` (enum)
- `Algolia.Agent.Studio.ReasoningPartAGUI` (struct)
- `Algolia.Agent.Studio.ReasoningPartAGUI.TypeValue` (enum)
- `Algolia.Agent.Studio.ReasoningPartV4` (struct)
- `Algolia.Agent.Studio.ReasoningPartV4.TypeValue` (enum)
- `Algolia.Agent.Studio.ReasoningPartV5` (struct)
- `Algolia.Agent.Studio.ReasoningPartV5.TypeValue` (enum)
- `Algolia.Agent.Studio.RemoveStopWordsUnion` (enum)
- `Algolia.Agent.Studio.RemoveStopWordsUnion.List` (enum)
- `Algolia.Agent.Studio.SearchParameters` (struct)
- `Algolia.Agent.Studio.SearchParameters.AdvancedSyntaxFeatures` (enum)
- `Algolia.Agent.Studio.SearchParameters.AlternativesAsExact` (enum)
- `Algolia.Agent.Studio.SearchParameters.ExactOnSingleWordQuery` (enum)
- `Algolia.Agent.Studio.SearchParameters.NaturalLanguages` (enum)
- `Algolia.Agent.Studio.SearchParameters.QueryLanguages` (enum)
- `Algolia.Agent.Studio.SearchParameters.QueryType` (enum)
- `Algolia.Agent.Studio.SearchParameters.RemoveWordsIfNoResults` (enum)
- `Algolia.Agent.Studio.SearchParametersOverrides` (struct)
- `Algolia.Agent.Studio.SecretKeyResponse` (struct)
- `Algolia.Agent.Studio.StartPart` (struct)
- `Algolia.Agent.Studio.StartPart.TypeValue` (enum)
- `Algolia.Agent.Studio.StartStepPart` (struct)
- `Algolia.Agent.Studio.StartStepPart.TypeValue` (enum)
- `Algolia.Agent.Studio.StepStartPartV4` (struct)
- `Algolia.Agent.Studio.StepStartPartV4.TypeValue` (enum)
- `Algolia.Agent.Studio.StepStartPartV5` (struct)
- `Algolia.Agent.Studio.StepStartPartV5.TypeValue` (enum)
- `Algolia.Agent.Studio.StringArrayParam` (struct)
- `Algolia.Agent.Studio.StringArrayParamConstraint` (struct)
- `Algolia.Agent.Studio.TagFiltersUnion` (enum)
- `Algolia.Agent.Studio.TaskResponse` (struct)
- `Algolia.Agent.Studio.TextParam` (struct)
- `Algolia.Agent.Studio.TextPart` (struct)
- `Algolia.Agent.Studio.TextPart.TypeValue` (enum)
- `Algolia.Agent.Studio.TextPartAGUI` (struct)
- `Algolia.Agent.Studio.TextPartAGUI.TypeValue` (enum)
- `Algolia.Agent.Studio.TextPartV4` (struct)
- `Algolia.Agent.Studio.TextPartV4.TypeValue` (enum)
- `Algolia.Agent.Studio.TextPartV5` (struct)
- `Algolia.Agent.Studio.TextPartV5.TypeValue` (enum)
- `Algolia.Agent.Studio.ToolApprovalAGUI` (struct)
- `Algolia.Agent.Studio.ToolApprovalRequestPart` (struct)
- `Algolia.Agent.Studio.ToolApprovalRequestPart.TypeValue` (enum)
- `Algolia.Agent.Studio.ToolCallAGUI` (struct)
- `Algolia.Agent.Studio.ToolCallAGUI.TypeValue` (enum)
- `Algolia.Agent.Studio.ToolCallPart` (struct)
- `Algolia.Agent.Studio.ToolCallPart.TypeValue` (enum)
- `Algolia.Agent.Studio.ToolCallPartAGUI` (struct)
- `Algolia.Agent.Studio.ToolCallPartAGUI.TypeValue` (enum)
- `Algolia.Agent.Studio.ToolCallResultPartAGUI` (struct)
- `Algolia.Agent.Studio.ToolCallResultPartAGUI.TypeValue` (enum)
- `Algolia.Agent.Studio.ToolConfigInput` (enum)
- `Algolia.Agent.Studio.ToolConfigOrBooleanUnion` (enum)
- `Algolia.Agent.Studio.ToolConfigOutput` (enum)
- `Algolia.Agent.Studio.ToolInvocationPartV4` (struct)
- `Algolia.Agent.Studio.ToolInvocationPartV4.TypeValue` (enum)
- `Algolia.Agent.Studio.ToolInvocationV4` (struct)
- `Algolia.Agent.Studio.ToolMessageAGUI` (struct)
- `Algolia.Agent.Studio.ToolMessageAGUI.Role` (enum)
- `Algolia.Agent.Studio.ToolPartV5` (struct)
- `Algolia.Agent.Studio.ToolPartV5.State` (enum)
- `Algolia.Agent.Studio.ToolResultOutput` (struct)
- `Algolia.Agent.Studio.ToolResultOutput.TypeValue` (enum)
- `Algolia.Agent.Studio.ToolResultPart` (struct)
- `Algolia.Agent.Studio.ToolResultPart.TypeValue` (enum)
- `Algolia.Agent.Studio.TypoToleranceUnion` (enum)
- `Algolia.Agent.Studio.TypoToleranceUnion.Choice` (enum)
- `Algolia.Agent.Studio.UnknownToolConfig` (struct)
- `Algolia.Agent.Studio.UnknownToolConfig.TypeValue` (enum)
- `Algolia.Agent.Studio.UserDataResponse` (struct)
- `Algolia.Agent.Studio.UserMessageAGUI` (struct)
- `Algolia.Agent.Studio.UserMessageAGUI.Role` (enum)
- `Algolia.Agent.Studio.UserMessageMetadataAGUI` (struct)
- `Algolia.Agent.Studio.UserMessageMetadataV5` (struct)
- `Algolia.Agent.Studio.UserMessageV4` (struct)
- `Algolia.Agent.Studio.UserMessageV4.Role` (enum)
- `Algolia.Agent.Studio.UserMessageV5` (struct)
- `Algolia.Agent.Studio.UserMessageV5.Role` (enum)
- `Algolia.Agent.Studio.VertexAIProviderInput` (struct)
- `Algolia.Agent.Studio.XAIProviderInput` (struct)

### Algolia_Analytics

- `Algolia.Analytics.API` (typealias)
- `Algolia.Analytics.Path` (struct)
- `Algolia.Analytics.Path.V2` (struct)
- `Algolia.Analytics.Path.V2.Abtests` (struct)
- `Algolia.Analytics.Path.V2.Abtests.Estimate` (struct)
- `Algolia.Analytics.Path.V2.Abtests.Item` (struct)
- `Algolia.Analytics.Path.V2.Attribute` (struct)
- `Algolia.Analytics.Path.V2.Clicks` (struct)
- `Algolia.Analytics.Path.V2.Clicks.AverageClickPosition` (struct)
- `Algolia.Analytics.Path.V2.Clicks.ClickThroughRate` (struct)
- `Algolia.Analytics.Path.V2.Clicks.Positions` (struct)
- `Algolia.Analytics.Path.V2.Conversions` (struct)
- `Algolia.Analytics.Path.V2.Conversions.AddToCartRate` (struct)
- `Algolia.Analytics.Path.V2.Conversions.ConversionRate` (struct)
- `Algolia.Analytics.Path.V2.Conversions.PurchaseRate` (struct)
- `Algolia.Analytics.Path.V2.Conversions.Revenue` (struct)
- `Algolia.Analytics.Path.V2.Countries` (struct)
- `Algolia.Analytics.Path.V2.Filters` (struct)
- `Algolia.Analytics.Path.V2.Filters.NoResults` (struct)
- `Algolia.Analytics.Path.V2.Hits` (struct)
- `Algolia.Analytics.Path.V2.Searches` (struct)
- `Algolia.Analytics.Path.V2.Searches.Count` (struct)
- `Algolia.Analytics.Path.V2.Searches.NoClickRate` (struct)
- `Algolia.Analytics.Path.V2.Searches.NoClicks` (struct)
- `Algolia.Analytics.Path.V2.Searches.NoResultRate` (struct)
- `Algolia.Analytics.Path.V2.Searches.NoResults` (struct)
- `Algolia.Analytics.Path.V2.Status` (struct)
- `Algolia.Analytics.Path.V2.Users` (struct)
- `Algolia.Analytics.Path.V2.Users.Count` (struct)
- `Algolia.Analytics.Path.V3` (struct)
- `Algolia.Analytics.Path.V3.Abtests` (struct)
- `Algolia.Analytics.Path.V3.Abtests.Estimate` (struct)
- `Algolia.Analytics.Path.V3.Abtests.Item` (struct)
- `Algolia.Analytics.Path.V3.Abtests.Item.Settings` (struct)
- `Algolia.Analytics.Path.V3.Abtests.Item.Timeseries` (struct)
- `Algolia.Analytics.Path.V3.Abtests.Item.VariantId` (struct)
- `Algolia.Analytics.Path.V3.Patterns` (struct)
- `Algolia.Analytics.Path.V3.Patterns.Distribution` (struct)
- `Algolia.Analytics.Path.V3.Patterns.Fields` (struct)
- `Algolia.Analytics.Path.V3.Patterns.Scalar` (struct)
- `Algolia.Analytics.Path.V3.Patterns.Table` (struct)
- `Algolia.Analytics.Path.V3.Patterns.Timeseries` (struct)
- `AlgoliaAnalyticsContracts` (enum)
- `AlgoliaAnalyticsContracts.API` (struct)
- `AlgoliaAnalyticsContracts.API.Interface` (protocol)
- `AlgoliaAnalyticsContracts.API.V2` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Abtests` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Abtests.Estimate` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Abtests.Estimate.Interface` (protocol)
- `AlgoliaAnalyticsContracts.API.V2.Abtests.Estimate.Reply` (enum)
- `AlgoliaAnalyticsContracts.API.V2.Abtests.Estimate.Reply.CreateHeaders` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Abtests.Estimate.Reply.CreateHeaders.Values` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Abtests.Estimate.Request` (enum)
- `AlgoliaAnalyticsContracts.API.V2.Abtests.Estimate.Request.Create` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Abtests.Estimate.Request.Create.Configuration` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Abtests.Interface` (protocol)
- `AlgoliaAnalyticsContracts.API.V2.Abtests.Reply` (enum)
- `AlgoliaAnalyticsContracts.API.V2.Abtests.Reply.CreateHeaders` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Abtests.Reply.CreateHeaders.Values` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Abtests.Reply.DeleteHeaders` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Abtests.Reply.DeleteHeaders.Values` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Abtests.Reply.GetHeaders` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Abtests.Reply.GetHeaders.Values` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Abtests.Reply.List` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Abtests.Reply.ListHeaders` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Abtests.Reply.ListHeaders.Values` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Abtests.Reply.StopHeaders` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Abtests.Reply.StopHeaders.Values` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Abtests.Request` (enum)
- `AlgoliaAnalyticsContracts.API.V2.Abtests.Request.Create` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Abtests.Request.ListQuery` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Clicks` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Clicks.AverageClickPosition` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Clicks.AverageClickPosition.Interface` (protocol)
- `AlgoliaAnalyticsContracts.API.V2.Clicks.AverageClickPosition.Reply` (enum)
- `AlgoliaAnalyticsContracts.API.V2.Clicks.AverageClickPosition.Reply.Get` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Clicks.AverageClickPosition.Reply.Get.Dates` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Clicks.AverageClickPosition.Reply.GetHeaders` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Clicks.AverageClickPosition.Reply.GetHeaders.Values` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Clicks.AverageClickPosition.Request` (enum)
- `AlgoliaAnalyticsContracts.API.V2.Clicks.AverageClickPosition.Request.GetQuery` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Clicks.ClickThroughRate` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Clicks.ClickThroughRate.Interface` (protocol)
- `AlgoliaAnalyticsContracts.API.V2.Clicks.ClickThroughRate.Reply` (enum)
- `AlgoliaAnalyticsContracts.API.V2.Clicks.ClickThroughRate.Reply.Get` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Clicks.ClickThroughRate.Reply.Get.Dates` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Clicks.ClickThroughRate.Reply.GetHeaders` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Clicks.ClickThroughRate.Reply.GetHeaders.Values` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Clicks.ClickThroughRate.Request` (enum)
- `AlgoliaAnalyticsContracts.API.V2.Clicks.ClickThroughRate.Request.GetQuery` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Clicks.Interface` (protocol)
- `AlgoliaAnalyticsContracts.API.V2.Clicks.Positions` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Clicks.Positions.Interface` (protocol)
- `AlgoliaAnalyticsContracts.API.V2.Clicks.Positions.Reply` (enum)
- `AlgoliaAnalyticsContracts.API.V2.Clicks.Positions.Reply.Get` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Clicks.Positions.Reply.Get.Positions` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Clicks.Positions.Reply.GetHeaders` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Clicks.Positions.Reply.GetHeaders.Values` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Clicks.Positions.Request` (enum)
- `AlgoliaAnalyticsContracts.API.V2.Clicks.Positions.Request.GetQuery` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Conversions` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Conversions.AddToCartRate` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Conversions.AddToCartRate.Interface` (protocol)
- `AlgoliaAnalyticsContracts.API.V2.Conversions.AddToCartRate.Reply` (enum)
- `AlgoliaAnalyticsContracts.API.V2.Conversions.AddToCartRate.Reply.Get` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Conversions.AddToCartRate.Reply.Get.Dates` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Conversions.AddToCartRate.Reply.GetHeaders` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Conversions.AddToCartRate.Reply.GetHeaders.Values` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Conversions.AddToCartRate.Request` (enum)
- `AlgoliaAnalyticsContracts.API.V2.Conversions.AddToCartRate.Request.GetQuery` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Conversions.ConversionRate` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Conversions.ConversionRate.Interface` (protocol)
- `AlgoliaAnalyticsContracts.API.V2.Conversions.ConversionRate.Reply` (enum)
- `AlgoliaAnalyticsContracts.API.V2.Conversions.ConversionRate.Reply.Get` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Conversions.ConversionRate.Reply.Get.Dates` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Conversions.ConversionRate.Reply.GetHeaders` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Conversions.ConversionRate.Reply.GetHeaders.Values` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Conversions.ConversionRate.Request` (enum)
- `AlgoliaAnalyticsContracts.API.V2.Conversions.ConversionRate.Request.GetQuery` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Conversions.Interface` (protocol)
- `AlgoliaAnalyticsContracts.API.V2.Conversions.PurchaseRate` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Conversions.PurchaseRate.Interface` (protocol)
- `AlgoliaAnalyticsContracts.API.V2.Conversions.PurchaseRate.Reply` (enum)
- `AlgoliaAnalyticsContracts.API.V2.Conversions.PurchaseRate.Reply.Get` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Conversions.PurchaseRate.Reply.Get.Dates` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Conversions.PurchaseRate.Reply.GetHeaders` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Conversions.PurchaseRate.Reply.GetHeaders.Values` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Conversions.PurchaseRate.Request` (enum)
- `AlgoliaAnalyticsContracts.API.V2.Conversions.PurchaseRate.Request.GetQuery` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Conversions.Revenue` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Conversions.Revenue.Interface` (protocol)
- `AlgoliaAnalyticsContracts.API.V2.Conversions.Revenue.Reply` (enum)
- `AlgoliaAnalyticsContracts.API.V2.Conversions.Revenue.Reply.Get` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Conversions.Revenue.Reply.Get.Currencies` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Conversions.Revenue.Reply.Get.Dates` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Conversions.Revenue.Reply.Get.Dates.Currencies` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Conversions.Revenue.Request` (enum)
- `AlgoliaAnalyticsContracts.API.V2.Conversions.Revenue.Request.GetQuery` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Countries` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Countries.Interface` (protocol)
- `AlgoliaAnalyticsContracts.API.V2.Countries.Reply` (enum)
- `AlgoliaAnalyticsContracts.API.V2.Countries.Reply.Get` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Countries.Reply.Get.Countries` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Countries.Reply.GetHeaders` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Countries.Reply.GetHeaders.Values` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Countries.Request` (enum)
- `AlgoliaAnalyticsContracts.API.V2.Countries.Request.GetQuery` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Filters` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Filters.Interface` (protocol)
- `AlgoliaAnalyticsContracts.API.V2.Filters.NoResults` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Filters.NoResults.Interface` (protocol)
- `AlgoliaAnalyticsContracts.API.V2.Filters.NoResults.Reply` (enum)
- `AlgoliaAnalyticsContracts.API.V2.Filters.NoResults.Reply.GetHeaders` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Filters.NoResults.Reply.GetHeaders.Values` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Filters.NoResults.Request` (enum)
- `AlgoliaAnalyticsContracts.API.V2.Filters.NoResults.Request.GetQuery` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Filters.Reply` (enum)
- `AlgoliaAnalyticsContracts.API.V2.Filters.Reply.GetAttributeHeaders` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Filters.Reply.GetAttributeHeaders.Values` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Filters.Reply.GetQueryHeaders` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Filters.Reply.GetQueryHeaders.Values` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Filters.Request` (enum)
- `AlgoliaAnalyticsContracts.API.V2.Filters.Request.GetAttributeQuery` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Filters.Request.GetQuery` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Hits` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Hits.Interface` (protocol)
- `AlgoliaAnalyticsContracts.API.V2.Hits.Reply` (enum)
- `AlgoliaAnalyticsContracts.API.V2.Hits.Reply.GetHeaders` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Hits.Reply.GetHeaders.Values` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Hits.Request` (enum)
- `AlgoliaAnalyticsContracts.API.V2.Hits.Request.GetQuery` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Interface` (protocol)
- `AlgoliaAnalyticsContracts.API.V2.Searches` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Searches.Count` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Searches.Count.Interface` (protocol)
- `AlgoliaAnalyticsContracts.API.V2.Searches.Count.Reply` (enum)
- `AlgoliaAnalyticsContracts.API.V2.Searches.Count.Reply.Get` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Searches.Count.Reply.Get.Dates` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Searches.Count.Reply.GetHeaders` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Searches.Count.Reply.GetHeaders.Values` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Searches.Count.Request` (enum)
- `AlgoliaAnalyticsContracts.API.V2.Searches.Count.Request.GetQuery` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Searches.Interface` (protocol)
- `AlgoliaAnalyticsContracts.API.V2.Searches.NoClickRate` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Searches.NoClickRate.Interface` (protocol)
- `AlgoliaAnalyticsContracts.API.V2.Searches.NoClickRate.Reply` (enum)
- `AlgoliaAnalyticsContracts.API.V2.Searches.NoClickRate.Reply.Get` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Searches.NoClickRate.Reply.Get.Dates` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Searches.NoClickRate.Reply.GetHeaders` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Searches.NoClickRate.Reply.GetHeaders.Values` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Searches.NoClickRate.Request` (enum)
- `AlgoliaAnalyticsContracts.API.V2.Searches.NoClickRate.Request.GetQuery` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Searches.NoClicks` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Searches.NoClicks.Interface` (protocol)
- `AlgoliaAnalyticsContracts.API.V2.Searches.NoClicks.Reply` (enum)
- `AlgoliaAnalyticsContracts.API.V2.Searches.NoClicks.Reply.Get` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Searches.NoClicks.Reply.Get.Searches` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Searches.NoClicks.Reply.GetHeaders` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Searches.NoClicks.Reply.GetHeaders.Values` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Searches.NoClicks.Request` (enum)
- `AlgoliaAnalyticsContracts.API.V2.Searches.NoClicks.Request.GetQuery` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Searches.NoResultRate` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Searches.NoResultRate.Interface` (protocol)
- `AlgoliaAnalyticsContracts.API.V2.Searches.NoResultRate.Reply` (enum)
- `AlgoliaAnalyticsContracts.API.V2.Searches.NoResultRate.Reply.Get` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Searches.NoResultRate.Reply.Get.Dates` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Searches.NoResultRate.Reply.GetHeaders` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Searches.NoResultRate.Reply.GetHeaders.Values` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Searches.NoResultRate.Request` (enum)
- `AlgoliaAnalyticsContracts.API.V2.Searches.NoResultRate.Request.GetQuery` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Searches.NoResults` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Searches.NoResults.Interface` (protocol)
- `AlgoliaAnalyticsContracts.API.V2.Searches.NoResults.Reply` (enum)
- `AlgoliaAnalyticsContracts.API.V2.Searches.NoResults.Reply.Get` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Searches.NoResults.Reply.Get.Searches` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Searches.NoResults.Reply.GetHeaders` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Searches.NoResults.Reply.GetHeaders.Values` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Searches.NoResults.Request` (enum)
- `AlgoliaAnalyticsContracts.API.V2.Searches.NoResults.Request.GetQuery` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Searches.Reply` (enum)
- `AlgoliaAnalyticsContracts.API.V2.Searches.Reply.GetHeaders` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Searches.Reply.GetHeaders.Values` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Searches.Request` (enum)
- `AlgoliaAnalyticsContracts.API.V2.Searches.Request.GetQuery` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Searches.Request.GetQuery.Direction` (enum)
- `AlgoliaAnalyticsContracts.API.V2.Searches.Request.GetQuery.OrderBy` (enum)
- `AlgoliaAnalyticsContracts.API.V2.Status` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Status.Interface` (protocol)
- `AlgoliaAnalyticsContracts.API.V2.Status.Reply` (enum)
- `AlgoliaAnalyticsContracts.API.V2.Status.Reply.Get` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Status.Request` (enum)
- `AlgoliaAnalyticsContracts.API.V2.Status.Request.GetQuery` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Users` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Users.Count` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Users.Count.Interface` (protocol)
- `AlgoliaAnalyticsContracts.API.V2.Users.Count.Reply` (enum)
- `AlgoliaAnalyticsContracts.API.V2.Users.Count.Reply.Get` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Users.Count.Reply.Get.Dates` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Users.Count.Reply.GetHeaders` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Users.Count.Reply.GetHeaders.Values` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Users.Count.Request` (enum)
- `AlgoliaAnalyticsContracts.API.V2.Users.Count.Request.GetQuery` (struct)
- `AlgoliaAnalyticsContracts.API.V2.Users.Interface` (protocol)
- `AlgoliaAnalyticsContracts.API.V3` (struct)
- `AlgoliaAnalyticsContracts.API.V3.Abtests` (struct)
- `AlgoliaAnalyticsContracts.API.V3.Abtests.Estimate` (struct)
- `AlgoliaAnalyticsContracts.API.V3.Abtests.Estimate.Interface` (protocol)
- `AlgoliaAnalyticsContracts.API.V3.Abtests.Estimate.Reply` (enum)
- `AlgoliaAnalyticsContracts.API.V3.Abtests.Estimate.Reply.CreateHeaders` (struct)
- `AlgoliaAnalyticsContracts.API.V3.Abtests.Estimate.Reply.CreateHeaders.Values` (struct)
- `AlgoliaAnalyticsContracts.API.V3.Abtests.Estimate.Request` (enum)
- `AlgoliaAnalyticsContracts.API.V3.Abtests.Estimate.Request.Create` (struct)
- `AlgoliaAnalyticsContracts.API.V3.Abtests.Estimate.Request.Create.Configuration` (struct)
- `AlgoliaAnalyticsContracts.API.V3.Abtests.Interface` (protocol)
- `AlgoliaAnalyticsContracts.API.V3.Abtests.Reply` (enum)
- `AlgoliaAnalyticsContracts.API.V3.Abtests.Reply.CreateHeaders` (struct)
- `AlgoliaAnalyticsContracts.API.V3.Abtests.Reply.CreateHeaders.Values` (struct)
- `AlgoliaAnalyticsContracts.API.V3.Abtests.Reply.DeleteHeaders` (struct)
- `AlgoliaAnalyticsContracts.API.V3.Abtests.Reply.DeleteHeaders.Values` (struct)
- `AlgoliaAnalyticsContracts.API.V3.Abtests.Reply.GetHeaders` (struct)
- `AlgoliaAnalyticsContracts.API.V3.Abtests.Reply.GetHeaders.Values` (struct)
- `AlgoliaAnalyticsContracts.API.V3.Abtests.Reply.List` (struct)
- `AlgoliaAnalyticsContracts.API.V3.Abtests.Reply.ListHeaders` (struct)
- `AlgoliaAnalyticsContracts.API.V3.Abtests.Reply.ListHeaders.Values` (struct)
- `AlgoliaAnalyticsContracts.API.V3.Abtests.Reply.StopHeaders` (struct)
- `AlgoliaAnalyticsContracts.API.V3.Abtests.Reply.StopHeaders.Values` (struct)
- `AlgoliaAnalyticsContracts.API.V3.Abtests.Request` (enum)
- `AlgoliaAnalyticsContracts.API.V3.Abtests.Request.Create` (struct)
- `AlgoliaAnalyticsContracts.API.V3.Abtests.Request.GetQuery` (struct)
- `AlgoliaAnalyticsContracts.API.V3.Abtests.Request.GetQuery.Methods` (enum)
- `AlgoliaAnalyticsContracts.API.V3.Abtests.Request.ListQuery` (struct)
- `AlgoliaAnalyticsContracts.API.V3.Abtests.Request.ListQuery.Direction` (enum)
- `AlgoliaAnalyticsContracts.API.V3.Abtests.Request.ListQuery.Methods` (enum)
- `AlgoliaAnalyticsContracts.API.V3.Abtests.Settings` (struct)
- `AlgoliaAnalyticsContracts.API.V3.Abtests.Settings.Interface` (protocol)
- `AlgoliaAnalyticsContracts.API.V3.Abtests.Settings.Reply` (enum)
- `AlgoliaAnalyticsContracts.API.V3.Abtests.Settings.Reply.ApplyHeaders` (struct)
- `AlgoliaAnalyticsContracts.API.V3.Abtests.Settings.Reply.ApplyHeaders.Values` (struct)
- `AlgoliaAnalyticsContracts.API.V3.Abtests.Settings.Reply.GetHeaders` (struct)
- `AlgoliaAnalyticsContracts.API.V3.Abtests.Settings.Reply.GetHeaders.Values` (struct)
- `AlgoliaAnalyticsContracts.API.V3.Abtests.Settings.Reply.UpdateHeaders` (struct)
- `AlgoliaAnalyticsContracts.API.V3.Abtests.Settings.Reply.UpdateHeaders.Values` (struct)
- `AlgoliaAnalyticsContracts.API.V3.Abtests.Settings.Request` (enum)
- `AlgoliaAnalyticsContracts.API.V3.Abtests.Settings.Request.Update` (struct)
- `AlgoliaAnalyticsContracts.API.V3.Abtests.Timeseries` (struct)
- `AlgoliaAnalyticsContracts.API.V3.Abtests.Timeseries.Interface` (protocol)
- `AlgoliaAnalyticsContracts.API.V3.Abtests.Timeseries.Reply` (enum)
- `AlgoliaAnalyticsContracts.API.V3.Abtests.Timeseries.Reply.GetHeaders` (struct)
- `AlgoliaAnalyticsContracts.API.V3.Abtests.Timeseries.Reply.GetHeaders.Values` (struct)
- `AlgoliaAnalyticsContracts.API.V3.Abtests.Timeseries.Request` (enum)
- `AlgoliaAnalyticsContracts.API.V3.Abtests.Timeseries.Request.GetQuery` (struct)
- `AlgoliaAnalyticsContracts.API.V3.Abtests.Timeseries.Request.GetQuery.Methods` (enum)
- `AlgoliaAnalyticsContracts.API.V3.Abtests.Timeseries.Request.GetQuery.Metric` (enum)
- `AlgoliaAnalyticsContracts.API.V3.Interface` (protocol)
- `AlgoliaAnalyticsContracts.API.V3.Patterns` (struct)
- `AlgoliaAnalyticsContracts.API.V3.Patterns.Distribution` (struct)
- `AlgoliaAnalyticsContracts.API.V3.Patterns.Distribution.Interface` (protocol)
- `AlgoliaAnalyticsContracts.API.V3.Patterns.Distribution.Reply` (enum)
- `AlgoliaAnalyticsContracts.API.V3.Patterns.Distribution.Reply.CreateHeaders` (struct)
- `AlgoliaAnalyticsContracts.API.V3.Patterns.Distribution.Reply.CreateHeaders.Values` (struct)
- `AlgoliaAnalyticsContracts.API.V3.Patterns.Distribution.Request` (enum)
- `AlgoliaAnalyticsContracts.API.V3.Patterns.Distribution.Request.Create` (struct)
- `AlgoliaAnalyticsContracts.API.V3.Patterns.Distribution.Request.CreateQuery` (struct)
- `AlgoliaAnalyticsContracts.API.V3.Patterns.Fields` (struct)
- `AlgoliaAnalyticsContracts.API.V3.Patterns.Fields.Interface` (protocol)
- `AlgoliaAnalyticsContracts.API.V3.Patterns.Fields.Reply` (enum)
- `AlgoliaAnalyticsContracts.API.V3.Patterns.Fields.Reply.GetHeaders` (struct)
- `AlgoliaAnalyticsContracts.API.V3.Patterns.Fields.Reply.GetHeaders.Values` (struct)
- `AlgoliaAnalyticsContracts.API.V3.Patterns.Interface` (protocol)
- `AlgoliaAnalyticsContracts.API.V3.Patterns.Scalar` (struct)
- `AlgoliaAnalyticsContracts.API.V3.Patterns.Scalar.Interface` (protocol)
- `AlgoliaAnalyticsContracts.API.V3.Patterns.Scalar.Reply` (enum)
- `AlgoliaAnalyticsContracts.API.V3.Patterns.Scalar.Reply.CreateHeaders` (struct)
- `AlgoliaAnalyticsContracts.API.V3.Patterns.Scalar.Reply.CreateHeaders.Values` (struct)
- `AlgoliaAnalyticsContracts.API.V3.Patterns.Scalar.Request` (enum)
- `AlgoliaAnalyticsContracts.API.V3.Patterns.Scalar.Request.Create` (struct)
- `AlgoliaAnalyticsContracts.API.V3.Patterns.Scalar.Request.CreateQuery` (struct)
- `AlgoliaAnalyticsContracts.API.V3.Patterns.Table` (struct)
- `AlgoliaAnalyticsContracts.API.V3.Patterns.Table.Interface` (protocol)
- `AlgoliaAnalyticsContracts.API.V3.Patterns.Table.Reply` (enum)
- `AlgoliaAnalyticsContracts.API.V3.Patterns.Table.Reply.CreateHeaders` (struct)
- `AlgoliaAnalyticsContracts.API.V3.Patterns.Table.Reply.CreateHeaders.Values` (struct)
- `AlgoliaAnalyticsContracts.API.V3.Patterns.Table.Request` (enum)
- `AlgoliaAnalyticsContracts.API.V3.Patterns.Table.Request.Create` (struct)
- `AlgoliaAnalyticsContracts.API.V3.Patterns.Table.Request.CreateQuery` (struct)
- `AlgoliaAnalyticsContracts.API.V3.Patterns.Timeseries` (struct)
- `AlgoliaAnalyticsContracts.API.V3.Patterns.Timeseries.Interface` (protocol)
- `AlgoliaAnalyticsContracts.API.V3.Patterns.Timeseries.Reply` (enum)
- `AlgoliaAnalyticsContracts.API.V3.Patterns.Timeseries.Reply.CreateHeaders` (struct)
- `AlgoliaAnalyticsContracts.API.V3.Patterns.Timeseries.Reply.CreateHeaders.Values` (struct)
- `AlgoliaAnalyticsContracts.API.V3.Patterns.Timeseries.Request` (enum)
- `AlgoliaAnalyticsContracts.API.V3.Patterns.Timeseries.Request.Create` (struct)
- `AlgoliaAnalyticsContracts.API.V3.Patterns.Timeseries.Request.CreateQuery` (struct)

### Algolia_Analytics_Types

- `Algolia.Analytics` (enum)
- `Algolia.Analytics.ABTest` (struct)
- `Algolia.Analytics.ABTest.Status` (enum)
- `Algolia.Analytics.ABTestConfiguration` (struct)
- `Algolia.Analytics.ABTestConfiguration.ErrorCorrection` (enum)
- `Algolia.Analytics.ABTestConfiguration.Method` (enum)
- `Algolia.Analytics.ABTestConfiguration.PrimaryMetric` (enum)
- `Algolia.Analytics.ABTestConfigurationV2` (struct)
- `Algolia.Analytics.ABTestResponse` (struct)
- `Algolia.Analytics.ABTestSettingsResponse` (struct)
- `Algolia.Analytics.ABTestV2` (struct)
- `Algolia.Analytics.ABTestV2.Status` (enum)
- `Algolia.Analytics.AbTestsVariant` (struct)
- `Algolia.Analytics.AbTestsVariantSearchParams` (struct)
- `Algolia.Analytics.AbTestsVariantSearchParamsV2` (struct)
- `Algolia.Analytics.AbTestsVariantV2` (struct)
- `Algolia.Analytics.AddABTestsVariant` (enum)
- `Algolia.Analytics.AddABTestsVariantV2` (enum)
- `Algolia.Analytics.Alternatives` (struct)
- `Algolia.Analytics.Alternatives.Buffer` (typealias)
- `Algolia.Analytics.Alternatives.Failure` (typealias)
- `Algolia.Analytics.Alternatives.Input` (typealias)
- `Algolia.Analytics.BayesianMetricResult` (struct)
- `Algolia.Analytics.BinEdge` (enum)
- `Algolia.Analytics.Catalog` (struct)
- `Algolia.Analytics.CatalogEntry` (struct)
- `Algolia.Analytics.CreateMetric` (struct)
- `Algolia.Analytics.Currency` (struct)
- `Algolia.Analytics.Decision` (struct)
- `Algolia.Analytics.DistributionDefinition` (struct)
- `Algolia.Analytics.DomainCatalog` (struct)
- `Algolia.Analytics.EmptySearch` (struct)
- `Algolia.Analytics.EstimateABTestResponse` (struct)
- `Algolia.Analytics.Failure` (typealias)
- `Algolia.Analytics.FeatureFilters` (struct)
- `Algolia.Analytics.FeatureSettings` (struct)
- `Algolia.Analytics.FieldReference` (struct)
- `Algolia.Analytics.FilterDefinition` (struct)
- `Algolia.Analytics.FilterEffects` (struct)
- `Algolia.Analytics.FilterEffects.EmptySearch` (struct)
- `Algolia.Analytics.FilterEffects.Outliers` (struct)
- `Algolia.Analytics.GetTopFilterAttribute` (struct)
- `Algolia.Analytics.GetTopFilterAttributesResponse` (struct)
- `Algolia.Analytics.GetTopFilterForAttribute` (struct)
- `Algolia.Analytics.GetTopFilterForAttributeResponse` (struct)
- `Algolia.Analytics.GetTopFiltersNoResultsResponse` (struct)
- `Algolia.Analytics.GetTopFiltersNoResultsValue` (struct)
- `Algolia.Analytics.GetTopFiltersNoResultsValues` (struct)
- `Algolia.Analytics.GetTopHitsResponse` (enum)
- `Algolia.Analytics.GetTopSearchesResponse` (enum)
- `Algolia.Analytics.Joined` (struct)
- `Algolia.Analytics.Joined.Fields` (struct)
- `Algolia.Analytics.Joined.Fields.Buffer` (typealias)
- `Algolia.Analytics.Joined.Fields.Failure` (typealias)
- `Algolia.Analytics.Joined.Fields.Input` (typealias)
- `Algolia.Analytics.Joined.Fields.Output` (typealias)
- `Algolia.Analytics.MetricDate` (struct)
- `Algolia.Analytics.MetricEvidence` (struct)
- `Algolia.Analytics.MetricEvidence.Status` (enum)
- `Algolia.Analytics.MetricMetadata` (struct)
- `Algolia.Analytics.MetricResult` (struct)
- `Algolia.Analytics.MetricsFilter` (struct)
- `Algolia.Analytics.MetricsFilterParameters` (struct)
- `Algolia.Analytics.MinimumDetectableEffect` (struct)
- `Algolia.Analytics.MinimumDetectableEffect.Metric` (enum)
- `Algolia.Analytics.MinimumDetectableEffectV2` (struct)
- `Algolia.Analytics.MinimumDetectableEffectV2.Metric` (enum)
- `Algolia.Analytics.OrderDefinition` (struct)
- `Algolia.Analytics.OrderDefinition.Direction` (enum)
- `Algolia.Analytics.Outliers` (struct)
- `Algolia.Analytics.ParameterDefinition` (struct)
- `Algolia.Analytics.ParameterReference` (struct)
- `Algolia.Analytics.ParameterValue` (enum)
- `Algolia.Analytics.TableResponse` (struct)
- `Algolia.Analytics.Timeseries` (struct)
- `Algolia.Analytics.TimeseriesResponse` (struct)
- `Algolia.Analytics.TimeseriesResponse.Series` (struct)
- `Algolia.Analytics.TimeseriesResponse.Series.Dates` (struct)
- `Algolia.Analytics.TimeseriesVariant` (struct)
- `Algolia.Analytics.TopHitsResponse` (struct)
- `Algolia.Analytics.TopHitsResponse.Hits` (struct)
- `Algolia.Analytics.TopHitsResponseWithAnalytics` (struct)
- `Algolia.Analytics.TopHitsResponseWithAnalytics.Hits` (struct)
- `Algolia.Analytics.TopHitsResponseWithRevenueAnalytics` (struct)
- `Algolia.Analytics.TopHitsResponseWithRevenueAnalytics.Hits` (struct)
- `Algolia.Analytics.TopHitsResponseWithRevenueAnalytics.Hits.Currencies` (struct)
- `Algolia.Analytics.TopSearchesResponse` (struct)
- `Algolia.Analytics.TopSearchesResponse.Searches` (struct)
- `Algolia.Analytics.TopSearchesResponseWithAnalytics` (struct)
- `Algolia.Analytics.TopSearchesResponseWithAnalytics.Searches` (struct)
- `Algolia.Analytics.TopSearchesResponseWithAnalytics.Searches.ClickPositions` (struct)
- `Algolia.Analytics.TopSearchesResponseWithRevenueAnalytics` (struct)
- `Algolia.Analytics.TopSearchesResponseWithRevenueAnalytics.Searches` (struct)
- `Algolia.Analytics.TopSearchesResponseWithRevenueAnalytics.Searches.ClickPositions` (struct)
- `Algolia.Analytics.TopSearchesResponseWithRevenueAnalytics.Searches.Currencies` (struct)
- `Algolia.Analytics.Variant` (struct)
- `Algolia.Analytics.VariantMetadata` (struct)
- `Algolia.Analytics.VariantSettings` (struct)
- `Algolia.Analytics.VariantV2` (struct)

### Algolia_Crawler

- `Algolia.Crawler.API` (typealias)
- `Algolia.Crawler.Path` (struct)
- `Algolia.Crawler.Path.V1` (struct)
- `Algolia.Crawler.Path.V1.Crawlers` (struct)
- `Algolia.Crawler.Path.V1.Crawlers.Item` (struct)
- `Algolia.Crawler.Path.V1.Crawlers.Item.Config` (struct)
- `Algolia.Crawler.Path.V1.Crawlers.Item.Config.Version` (struct)
- `Algolia.Crawler.Path.V1.Crawlers.Item.Config.Versions` (struct)
- `Algolia.Crawler.Path.V1.Crawlers.Item.CrawlRuns` (struct)
- `Algolia.Crawler.Path.V1.Crawlers.Item.Stats` (struct)
- `Algolia.Crawler.Path.V1.Crawlers.Item.Stats.Urls` (struct)
- `Algolia.Crawler.Path.V1.Crawlers.Item.Task` (struct)
- `Algolia.Crawler.Path.V1.Crawlers.Item.Tasks` (struct)
- `Algolia.Crawler.Path.V1.Crawlers.Item.Urls` (struct)
- `Algolia.Crawler.Path.V1.Crawlers.Item.Urls.Crawl` (struct)
- `Algolia.Crawler.Path.V1.Domains` (struct)
- `Algolia.Crawler.Path.V1.LogId` (struct)
- `Algolia.Crawler.Path.V1.LogId.Download` (struct)
- `AlgoliaCrawlerContracts` (enum)
- `AlgoliaCrawlerContracts.API` (struct)
- `AlgoliaCrawlerContracts.API.Interface` (protocol)
- `AlgoliaCrawlerContracts.API.V1` (struct)
- `AlgoliaCrawlerContracts.API.V1.Crawlers` (struct)
- `AlgoliaCrawlerContracts.API.V1.Crawlers.Config` (struct)
- `AlgoliaCrawlerContracts.API.V1.Crawlers.Config.Interface` (protocol)
- `AlgoliaCrawlerContracts.API.V1.Crawlers.Config.Reply` (enum)
- `AlgoliaCrawlerContracts.API.V1.Crawlers.Config.Reply.Update` (struct)
- `AlgoliaCrawlerContracts.API.V1.Crawlers.Config.Request` (enum)
- `AlgoliaCrawlerContracts.API.V1.Crawlers.Config.Request.Update` (struct)
- `AlgoliaCrawlerContracts.API.V1.Crawlers.Config.Request.Update.LinkExtractor` (struct)
- `AlgoliaCrawlerContracts.API.V1.Crawlers.Config.Versions` (struct)
- `AlgoliaCrawlerContracts.API.V1.Crawlers.Config.Versions.Interface` (protocol)
- `AlgoliaCrawlerContracts.API.V1.Crawlers.Config.Versions.Reply` (enum)
- `AlgoliaCrawlerContracts.API.V1.Crawlers.Config.Versions.Reply.Get` (struct)
- `AlgoliaCrawlerContracts.API.V1.Crawlers.Config.Versions.Request` (enum)
- `AlgoliaCrawlerContracts.API.V1.Crawlers.Config.Versions.Request.ListQuery` (struct)
- `AlgoliaCrawlerContracts.API.V1.Crawlers.CrawlRuns` (struct)
- `AlgoliaCrawlerContracts.API.V1.Crawlers.CrawlRuns.Interface` (protocol)
- `AlgoliaCrawlerContracts.API.V1.Crawlers.CrawlRuns.Reply` (enum)
- `AlgoliaCrawlerContracts.API.V1.Crawlers.CrawlRuns.Reply.List` (struct)
- `AlgoliaCrawlerContracts.API.V1.Crawlers.CrawlRuns.Reply.List.Logs` (struct)
- `AlgoliaCrawlerContracts.API.V1.Crawlers.CrawlRuns.Reply.List.Meta` (struct)
- `AlgoliaCrawlerContracts.API.V1.Crawlers.CrawlRuns.Request` (enum)
- `AlgoliaCrawlerContracts.API.V1.Crawlers.CrawlRuns.Request.ListQuery` (struct)
- `AlgoliaCrawlerContracts.API.V1.Crawlers.CrawlRuns.Request.ListQuery.Order` (enum)
- `AlgoliaCrawlerContracts.API.V1.Crawlers.CrawlRuns.Request.ListQuery.Status` (enum)
- `AlgoliaCrawlerContracts.API.V1.Crawlers.Download` (struct)
- `AlgoliaCrawlerContracts.API.V1.Crawlers.Download.Interface` (protocol)
- `AlgoliaCrawlerContracts.API.V1.Crawlers.Download.Reply` (enum)
- `AlgoliaCrawlerContracts.API.V1.Crawlers.Download.Reply.Get` (struct)
- `AlgoliaCrawlerContracts.API.V1.Crawlers.Interface` (protocol)
- `AlgoliaCrawlerContracts.API.V1.Crawlers.Reply` (enum)
- `AlgoliaCrawlerContracts.API.V1.Crawlers.Reply.Create` (struct)
- `AlgoliaCrawlerContracts.API.V1.Crawlers.Reply.Delete` (struct)
- `AlgoliaCrawlerContracts.API.V1.Crawlers.Reply.Pause` (struct)
- `AlgoliaCrawlerContracts.API.V1.Crawlers.Reply.Reindex` (struct)
- `AlgoliaCrawlerContracts.API.V1.Crawlers.Reply.Run` (struct)
- `AlgoliaCrawlerContracts.API.V1.Crawlers.Reply.Test` (struct)
- `AlgoliaCrawlerContracts.API.V1.Crawlers.Reply.Test.Error` (struct)
- `AlgoliaCrawlerContracts.API.V1.Crawlers.Reply.Test.Records` (struct)
- `AlgoliaCrawlerContracts.API.V1.Crawlers.Reply.Test.Records.RecordsPerExtractor` (struct)
- `AlgoliaCrawlerContracts.API.V1.Crawlers.Reply.Update` (struct)
- `AlgoliaCrawlerContracts.API.V1.Crawlers.Request` (enum)
- `AlgoliaCrawlerContracts.API.V1.Crawlers.Request.Create` (struct)
- `AlgoliaCrawlerContracts.API.V1.Crawlers.Request.GetQuery` (struct)
- `AlgoliaCrawlerContracts.API.V1.Crawlers.Request.ListQuery` (struct)
- `AlgoliaCrawlerContracts.API.V1.Crawlers.Request.Test` (struct)
- `AlgoliaCrawlerContracts.API.V1.Crawlers.Request.Update` (struct)
- `AlgoliaCrawlerContracts.API.V1.Crawlers.Stats` (struct)
- `AlgoliaCrawlerContracts.API.V1.Crawlers.Stats.Interface` (protocol)
- `AlgoliaCrawlerContracts.API.V1.Crawlers.Stats.Urls` (struct)
- `AlgoliaCrawlerContracts.API.V1.Crawlers.Stats.Urls.Interface` (protocol)
- `AlgoliaCrawlerContracts.API.V1.Crawlers.Stats.Urls.Reply` (enum)
- `AlgoliaCrawlerContracts.API.V1.Crawlers.Stats.Urls.Reply.Get` (struct)
- `AlgoliaCrawlerContracts.API.V1.Crawlers.Tasks` (struct)
- `AlgoliaCrawlerContracts.API.V1.Crawlers.Tasks.Interface` (protocol)
- `AlgoliaCrawlerContracts.API.V1.Crawlers.Tasks.Reply` (enum)
- `AlgoliaCrawlerContracts.API.V1.Crawlers.Tasks.Reply.Get` (struct)
- `AlgoliaCrawlerContracts.API.V1.Crawlers.Urls` (struct)
- `AlgoliaCrawlerContracts.API.V1.Crawlers.Urls.Crawl` (struct)
- `AlgoliaCrawlerContracts.API.V1.Crawlers.Urls.Crawl.Interface` (protocol)
- `AlgoliaCrawlerContracts.API.V1.Crawlers.Urls.Crawl.Reply` (enum)
- `AlgoliaCrawlerContracts.API.V1.Crawlers.Urls.Crawl.Reply.Create` (struct)
- `AlgoliaCrawlerContracts.API.V1.Crawlers.Urls.Crawl.Request` (enum)
- `AlgoliaCrawlerContracts.API.V1.Crawlers.Urls.Crawl.Request.Create` (struct)
- `AlgoliaCrawlerContracts.API.V1.Crawlers.Urls.Interface` (protocol)
- `AlgoliaCrawlerContracts.API.V1.Domains` (struct)
- `AlgoliaCrawlerContracts.API.V1.Domains.Interface` (protocol)
- `AlgoliaCrawlerContracts.API.V1.Domains.Request` (enum)
- `AlgoliaCrawlerContracts.API.V1.Domains.Request.ListQuery` (struct)
- `AlgoliaCrawlerContracts.API.V1.Interface` (protocol)

### Algolia_Crawler_Types

- `Algolia.Crawler` (enum)
- `Algolia.Crawler.AccessTokenRequest` (struct)
- `Algolia.Crawler.AccessTokenRequest.GrantType` (enum)
- `Algolia.Crawler.Action` (struct)
- `Algolia.Crawler.Action.FileTypesToMatch` (enum)
- `Algolia.Crawler.Action.RecordExtractor` (struct)
- `Algolia.Crawler.Alternatives` (struct)
- `Algolia.Crawler.Alternatives.Buffer` (typealias)
- `Algolia.Crawler.Alternatives.Failure` (typealias)
- `Algolia.Crawler.Alternatives.Input` (typealias)
- `Algolia.Crawler.Banner` (struct)
- `Algolia.Crawler.BannerImage` (struct)
- `Algolia.Crawler.BannerImageUrl` (struct)
- `Algolia.Crawler.BannerLink` (struct)
- `Algolia.Crawler.BaseResponse` (struct)
- `Algolia.Crawler.BeforeIndexPublishing` (struct)
- `Algolia.Crawler.BrowserRequest` (struct)
- `Algolia.Crawler.Cache` (struct)
- `Algolia.Crawler.Configuration` (struct)
- `Algolia.Crawler.Configuration.LinkExtractor` (struct)
- `Algolia.Crawler.CrawlerConfigVersionsResponse` (struct)
- `Algolia.Crawler.CrawlerConfigVersionsResponse.Items` (struct)
- `Algolia.Crawler.CrawlersResponse` (struct)
- `Algolia.Crawler.CrawlersResponse.Items` (struct)
- `Algolia.Crawler.Distinct` (enum)
- `Algolia.Crawler.DomainsResponse` (struct)
- `Algolia.Crawler.DomainsResponse.Items` (struct)
- `Algolia.Crawler.ExtraParameters` (struct)
- `Algolia.Crawler.FacetOrdering` (struct)
- `Algolia.Crawler.Facets` (struct)
- `Algolia.Crawler.Failure` (typealias)
- `Algolia.Crawler.FetchRequest` (struct)
- `Algolia.Crawler.GetCrawlerResponse` (enum)
- `Algolia.Crawler.Headers` (struct)
- `Algolia.Crawler.IgnoreCanonicalTo` (enum)
- `Algolia.Crawler.IgnorePlurals` (enum)
- `Algolia.Crawler.IgnorePlurals.Choice` (enum)
- `Algolia.Crawler.IgnorePlurals.List` (enum)
- `Algolia.Crawler.IndexSettings` (struct)
- `Algolia.Crawler.IndexSettings.AdvancedSyntaxFeatures` (enum)
- `Algolia.Crawler.IndexSettings.AlternativesAsExact` (enum)
- `Algolia.Crawler.IndexSettings.AttributeCriteriaComputedBy` (enum)
- `Algolia.Crawler.IndexSettings.ExactOnSingleWordQuery` (enum)
- `Algolia.Crawler.IndexSettings.IndexLanguages` (enum)
- `Algolia.Crawler.IndexSettings.Mode` (enum)
- `Algolia.Crawler.IndexSettings.QueryLanguages` (enum)
- `Algolia.Crawler.IndexSettings.QueryType` (enum)
- `Algolia.Crawler.IndexSettings.RemoveWordsIfNoResults` (enum)
- `Algolia.Crawler.Login` (enum)
- `Algolia.Crawler.LoginRequestOptions` (struct)
- `Algolia.Crawler.OauthRequest` (struct)
- `Algolia.Crawler.OptionalWords` (enum)
- `Algolia.Crawler.PartialConfig` (struct)
- `Algolia.Crawler.PartialConfig.LinkExtractor` (struct)
- `Algolia.Crawler.ReRankingApplyFilter` (enum)
- `Algolia.Crawler.RedirectURL` (struct)
- `Algolia.Crawler.RemoveStopWords` (enum)
- `Algolia.Crawler.RemoveStopWords.List` (enum)
- `Algolia.Crawler.RenderJavaScript` (enum)
- `Algolia.Crawler.RenderJavaScript.HeadlessBrowserConfig` (struct)
- `Algolia.Crawler.RenderingContent` (struct)
- `Algolia.Crawler.RequestOptions` (struct)
- `Algolia.Crawler.ResultCard` (struct)
- `Algolia.Crawler.SafetyChecks` (struct)
- `Algolia.Crawler.SemanticSearch` (struct)
- `Algolia.Crawler.TypoTolerance` (enum)
- `Algolia.Crawler.TypoTolerance.Choice` (enum)
- `Algolia.Crawler.UrlsCrawledGroup` (struct)
- `Algolia.Crawler.UrlsCrawledGroup.Category` (enum)
- `Algolia.Crawler.UrlsCrawledGroup.Status` (enum)
- `Algolia.Crawler.Value` (struct)
- `Algolia.Crawler.Value.SortRemainingBy` (enum)
- `Algolia.Crawler.WaitTime` (struct)
- `Algolia.Crawler.Widgets` (struct)
- `Algolia.Crawler.WithConfiguration` (struct)

### Algolia_Ingestion

- `Algolia.Ingestion.API` (typealias)
- `Algolia.Ingestion.Path` (struct)
- `Algolia.Ingestion.Path.V1` (struct)
- `Algolia.Ingestion.Path.V1.Authentication` (struct)
- `Algolia.Ingestion.Path.V1.Authentications` (struct)
- `Algolia.Ingestion.Path.V1.Authentications.Search` (struct)
- `Algolia.Ingestion.Path.V1.Destination` (struct)
- `Algolia.Ingestion.Path.V1.Destinations` (struct)
- `Algolia.Ingestion.Path.V1.Destinations.Search` (struct)
- `Algolia.Ingestion.Path.V1.Index` (struct)
- `Algolia.Ingestion.Path.V1.Push` (struct)
- `Algolia.Ingestion.Path.V1.Run` (struct)
- `Algolia.Ingestion.Path.V1.Run.Event` (struct)
- `Algolia.Ingestion.Path.V1.Run.Events` (struct)
- `Algolia.Ingestion.Path.V1.Runs` (struct)
- `Algolia.Ingestion.Path.V1.Source` (struct)
- `Algolia.Ingestion.Path.V1.Sources` (struct)
- `Algolia.Ingestion.Path.V1.Sources.Search` (struct)
- `Algolia.Ingestion.Path.V1.Sources.Validate` (struct)
- `Algolia.Ingestion.Path.V1.Task` (struct)
- `Algolia.Ingestion.Path.V1.Task.Disable` (struct)
- `Algolia.Ingestion.Path.V1.Task.Enable` (struct)
- `Algolia.Ingestion.Path.V1.Tasks` (struct)
- `Algolia.Ingestion.Path.V1.Tasks.Search` (struct)
- `Algolia.Ingestion.Path.V1.Transformation` (struct)
- `Algolia.Ingestion.Path.V1.Transformations` (struct)
- `Algolia.Ingestion.Path.V1.Transformations.Search` (struct)
- `Algolia.Ingestion.Path.V1.Transformations.Try` (struct)
- `Algolia.Ingestion.Path.V2` (struct)
- `Algolia.Ingestion.Path.V2.Task` (struct)
- `Algolia.Ingestion.Path.V2.Task.Disable` (struct)
- `Algolia.Ingestion.Path.V2.Task.Enable` (struct)
- `Algolia.Ingestion.Path.V2.Tasks` (struct)
- `Algolia.Ingestion.Path.V2.Tasks.Search` (struct)
- `AlgoliaIngestionContracts` (enum)
- `AlgoliaIngestionContracts.API` (struct)
- `AlgoliaIngestionContracts.API.Interface` (protocol)
- `AlgoliaIngestionContracts.API.V1` (struct)
- `AlgoliaIngestionContracts.API.V1.Authentications` (struct)
- `AlgoliaIngestionContracts.API.V1.Authentications.Interface` (protocol)
- `AlgoliaIngestionContracts.API.V1.Authentications.Reply` (enum)
- `AlgoliaIngestionContracts.API.V1.Authentications.Reply.List` (struct)
- `AlgoliaIngestionContracts.API.V1.Authentications.Request` (enum)
- `AlgoliaIngestionContracts.API.V1.Authentications.Request.Create` (struct)
- `AlgoliaIngestionContracts.API.V1.Authentications.Request.Create.Platform` (enum)
- `AlgoliaIngestionContracts.API.V1.Authentications.Request.Create.TypeValue` (enum)
- `AlgoliaIngestionContracts.API.V1.Authentications.Request.ListQuery` (struct)
- `AlgoliaIngestionContracts.API.V1.Authentications.Request.ListQuery.Order` (enum)
- `AlgoliaIngestionContracts.API.V1.Authentications.Request.ListQuery.Sort` (enum)
- `AlgoliaIngestionContracts.API.V1.Authentications.Request.ListQuery.TypeValue` (enum)
- `AlgoliaIngestionContracts.API.V1.Authentications.Request.Update` (struct)
- `AlgoliaIngestionContracts.API.V1.Authentications.Search` (struct)
- `AlgoliaIngestionContracts.API.V1.Authentications.Search.Interface` (protocol)
- `AlgoliaIngestionContracts.API.V1.Authentications.Search.Request` (enum)
- `AlgoliaIngestionContracts.API.V1.Authentications.Search.Request.Create` (struct)
- `AlgoliaIngestionContracts.API.V1.Destinations` (struct)
- `AlgoliaIngestionContracts.API.V1.Destinations.Interface` (protocol)
- `AlgoliaIngestionContracts.API.V1.Destinations.Reply` (enum)
- `AlgoliaIngestionContracts.API.V1.Destinations.Reply.List` (struct)
- `AlgoliaIngestionContracts.API.V1.Destinations.Request` (enum)
- `AlgoliaIngestionContracts.API.V1.Destinations.Request.Create` (struct)
- `AlgoliaIngestionContracts.API.V1.Destinations.Request.Create.TypeValue` (enum)
- `AlgoliaIngestionContracts.API.V1.Destinations.Request.ListQuery` (struct)
- `AlgoliaIngestionContracts.API.V1.Destinations.Request.ListQuery.Order` (enum)
- `AlgoliaIngestionContracts.API.V1.Destinations.Request.ListQuery.Sort` (enum)
- `AlgoliaIngestionContracts.API.V1.Destinations.Request.ListQuery.TypeValue` (enum)
- `AlgoliaIngestionContracts.API.V1.Destinations.Request.Update` (struct)
- `AlgoliaIngestionContracts.API.V1.Destinations.Search` (struct)
- `AlgoliaIngestionContracts.API.V1.Destinations.Search.Interface` (protocol)
- `AlgoliaIngestionContracts.API.V1.Destinations.Search.Request` (enum)
- `AlgoliaIngestionContracts.API.V1.Destinations.Search.Request.Create` (struct)
- `AlgoliaIngestionContracts.API.V1.Interface` (protocol)
- `AlgoliaIngestionContracts.API.V1.Push` (struct)
- `AlgoliaIngestionContracts.API.V1.Push.Interface` (protocol)
- `AlgoliaIngestionContracts.API.V1.Push.Request` (enum)
- `AlgoliaIngestionContracts.API.V1.Push.Request.Create` (struct)
- `AlgoliaIngestionContracts.API.V1.Push.Request.Create.Action` (enum)
- `AlgoliaIngestionContracts.API.V1.Push.Request.Create.Records` (struct)
- `AlgoliaIngestionContracts.API.V1.Push.Request.CreateQuery` (struct)
- `AlgoliaIngestionContracts.API.V1.Runs` (struct)
- `AlgoliaIngestionContracts.API.V1.Runs.Events` (struct)
- `AlgoliaIngestionContracts.API.V1.Runs.Events.Interface` (protocol)
- `AlgoliaIngestionContracts.API.V1.Runs.Events.Reply` (enum)
- `AlgoliaIngestionContracts.API.V1.Runs.Events.Reply.List` (struct)
- `AlgoliaIngestionContracts.API.V1.Runs.Events.Request` (enum)
- `AlgoliaIngestionContracts.API.V1.Runs.Events.Request.ListQuery` (struct)
- `AlgoliaIngestionContracts.API.V1.Runs.Events.Request.ListQuery.Order` (enum)
- `AlgoliaIngestionContracts.API.V1.Runs.Events.Request.ListQuery.Sort` (enum)
- `AlgoliaIngestionContracts.API.V1.Runs.Events.Request.ListQuery.Status` (enum)
- `AlgoliaIngestionContracts.API.V1.Runs.Events.Request.ListQuery.TypeValue` (enum)
- `AlgoliaIngestionContracts.API.V1.Runs.Interface` (protocol)
- `AlgoliaIngestionContracts.API.V1.Runs.Request` (enum)
- `AlgoliaIngestionContracts.API.V1.Runs.Request.ListQuery` (struct)
- `AlgoliaIngestionContracts.API.V1.Runs.Request.ListQuery.Order` (enum)
- `AlgoliaIngestionContracts.API.V1.Runs.Request.ListQuery.Sort` (enum)
- `AlgoliaIngestionContracts.API.V1.Runs.Request.ListQuery.Status` (enum)
- `AlgoliaIngestionContracts.API.V1.Runs.Request.ListQuery.TypeValue` (enum)
- `AlgoliaIngestionContracts.API.V1.Sources` (struct)
- `AlgoliaIngestionContracts.API.V1.Sources.Interface` (protocol)
- `AlgoliaIngestionContracts.API.V1.Sources.Reply` (enum)
- `AlgoliaIngestionContracts.API.V1.Sources.Reply.List` (struct)
- `AlgoliaIngestionContracts.API.V1.Sources.Reply.Run` (struct)
- `AlgoliaIngestionContracts.API.V1.Sources.Request` (enum)
- `AlgoliaIngestionContracts.API.V1.Sources.Request.Create` (struct)
- `AlgoliaIngestionContracts.API.V1.Sources.Request.Create.TypeValue` (enum)
- `AlgoliaIngestionContracts.API.V1.Sources.Request.ListQuery` (struct)
- `AlgoliaIngestionContracts.API.V1.Sources.Request.ListQuery.Order` (enum)
- `AlgoliaIngestionContracts.API.V1.Sources.Request.ListQuery.Sort` (enum)
- `AlgoliaIngestionContracts.API.V1.Sources.Request.ListQuery.TypeValue` (enum)
- `AlgoliaIngestionContracts.API.V1.Sources.Request.Run` (struct)
- `AlgoliaIngestionContracts.API.V1.Sources.Request.Run.EntityType` (enum)
- `AlgoliaIngestionContracts.API.V1.Sources.Request.Update` (struct)
- `AlgoliaIngestionContracts.API.V1.Sources.Request.ValidateSourceID` (struct)
- `AlgoliaIngestionContracts.API.V1.Sources.Search` (struct)
- `AlgoliaIngestionContracts.API.V1.Sources.Search.Interface` (protocol)
- `AlgoliaIngestionContracts.API.V1.Sources.Search.Request` (enum)
- `AlgoliaIngestionContracts.API.V1.Sources.Search.Request.Create` (struct)
- `AlgoliaIngestionContracts.API.V1.Sources.Validate` (struct)
- `AlgoliaIngestionContracts.API.V1.Sources.Validate.Interface` (protocol)
- `AlgoliaIngestionContracts.API.V1.Sources.Validate.Request` (enum)
- `AlgoliaIngestionContracts.API.V1.Sources.Validate.Request.Create` (struct)
- `AlgoliaIngestionContracts.API.V1.Sources.Validate.Request.Create.TypeValue` (enum)
- `AlgoliaIngestionContracts.API.V1.Tasks` (struct)
- `AlgoliaIngestionContracts.API.V1.Tasks.Disable` (struct)
- `AlgoliaIngestionContracts.API.V1.Tasks.Disable.Interface` (protocol)
- `AlgoliaIngestionContracts.API.V1.Tasks.Enable` (struct)
- `AlgoliaIngestionContracts.API.V1.Tasks.Enable.Interface` (protocol)
- `AlgoliaIngestionContracts.API.V1.Tasks.Interface` (protocol)
- `AlgoliaIngestionContracts.API.V1.Tasks.Reply` (enum)
- `AlgoliaIngestionContracts.API.V1.Tasks.Reply.List` (struct)
- `AlgoliaIngestionContracts.API.V1.Tasks.Request` (enum)
- `AlgoliaIngestionContracts.API.V1.Tasks.Request.Create` (struct)
- `AlgoliaIngestionContracts.API.V1.Tasks.Request.Create.Action` (enum)
- `AlgoliaIngestionContracts.API.V1.Tasks.Request.ListQuery` (struct)
- `AlgoliaIngestionContracts.API.V1.Tasks.Request.ListQuery.Action` (enum)
- `AlgoliaIngestionContracts.API.V1.Tasks.Request.ListQuery.Order` (enum)
- `AlgoliaIngestionContracts.API.V1.Tasks.Request.ListQuery.Sort` (enum)
- `AlgoliaIngestionContracts.API.V1.Tasks.Request.ListQuery.TriggerType` (enum)
- `AlgoliaIngestionContracts.API.V1.Tasks.Request.Run` (struct)
- `AlgoliaIngestionContracts.API.V1.Tasks.Request.Update` (struct)
- `AlgoliaIngestionContracts.API.V1.Tasks.Search` (struct)
- `AlgoliaIngestionContracts.API.V1.Tasks.Search.Interface` (protocol)
- `AlgoliaIngestionContracts.API.V1.Tasks.Search.Request` (enum)
- `AlgoliaIngestionContracts.API.V1.Tasks.Search.Request.Create` (struct)
- `AlgoliaIngestionContracts.API.V1.Transformations` (struct)
- `AlgoliaIngestionContracts.API.V1.Transformations.Interface` (protocol)
- `AlgoliaIngestionContracts.API.V1.Transformations.Reply` (enum)
- `AlgoliaIngestionContracts.API.V1.Transformations.Reply.List` (struct)
- `AlgoliaIngestionContracts.API.V1.Transformations.Request` (enum)
- `AlgoliaIngestionContracts.API.V1.Transformations.Request.Create` (struct)
- `AlgoliaIngestionContracts.API.V1.Transformations.Request.Create.TypeValue` (enum)
- `AlgoliaIngestionContracts.API.V1.Transformations.Request.ListQuery` (struct)
- `AlgoliaIngestionContracts.API.V1.Transformations.Request.ListQuery.Order` (enum)
- `AlgoliaIngestionContracts.API.V1.Transformations.Request.ListQuery.Sort` (enum)
- `AlgoliaIngestionContracts.API.V1.Transformations.Request.ListQuery.TypeValue` (enum)
- `AlgoliaIngestionContracts.API.V1.Transformations.Request.Replace` (struct)
- `AlgoliaIngestionContracts.API.V1.Transformations.Request.Replace.TypeValue` (enum)
- `AlgoliaIngestionContracts.API.V1.Transformations.Request.TryTransformationID` (struct)
- `AlgoliaIngestionContracts.API.V1.Transformations.Request.TryTransformationID.TypeValue` (enum)
- `AlgoliaIngestionContracts.API.V1.Transformations.Search` (struct)
- `AlgoliaIngestionContracts.API.V1.Transformations.Search.Interface` (protocol)
- `AlgoliaIngestionContracts.API.V1.Transformations.Search.Request` (enum)
- `AlgoliaIngestionContracts.API.V1.Transformations.Search.Request.Create` (struct)
- `AlgoliaIngestionContracts.API.V1.Transformations.Try` (struct)
- `AlgoliaIngestionContracts.API.V1.Transformations.Try.Interface` (protocol)
- `AlgoliaIngestionContracts.API.V1.Transformations.Try.Request` (enum)
- `AlgoliaIngestionContracts.API.V1.Transformations.Try.Request.Create` (struct)
- `AlgoliaIngestionContracts.API.V1.Transformations.Try.Request.Create.TypeValue` (enum)
- `AlgoliaIngestionContracts.API.V2` (struct)
- `AlgoliaIngestionContracts.API.V2.Interface` (protocol)
- `AlgoliaIngestionContracts.API.V2.Tasks` (struct)
- `AlgoliaIngestionContracts.API.V2.Tasks.Disable` (struct)
- `AlgoliaIngestionContracts.API.V2.Tasks.Disable.Interface` (protocol)
- `AlgoliaIngestionContracts.API.V2.Tasks.Enable` (struct)
- `AlgoliaIngestionContracts.API.V2.Tasks.Enable.Interface` (protocol)
- `AlgoliaIngestionContracts.API.V2.Tasks.Interface` (protocol)
- `AlgoliaIngestionContracts.API.V2.Tasks.Reply` (enum)
- `AlgoliaIngestionContracts.API.V2.Tasks.Reply.List` (struct)
- `AlgoliaIngestionContracts.API.V2.Tasks.Request` (enum)
- `AlgoliaIngestionContracts.API.V2.Tasks.Request.Create` (struct)
- `AlgoliaIngestionContracts.API.V2.Tasks.Request.Create.Action` (enum)
- `AlgoliaIngestionContracts.API.V2.Tasks.Request.Create.SubscriptionAction` (enum)
- `AlgoliaIngestionContracts.API.V2.Tasks.Request.ListQuery` (struct)
- `AlgoliaIngestionContracts.API.V2.Tasks.Request.ListQuery.Action` (enum)
- `AlgoliaIngestionContracts.API.V2.Tasks.Request.ListQuery.Order` (enum)
- `AlgoliaIngestionContracts.API.V2.Tasks.Request.ListQuery.Sort` (enum)
- `AlgoliaIngestionContracts.API.V2.Tasks.Request.ListQuery.SourceType` (enum)
- `AlgoliaIngestionContracts.API.V2.Tasks.Request.ListQuery.TriggerType` (enum)
- `AlgoliaIngestionContracts.API.V2.Tasks.Request.Push` (struct)
- `AlgoliaIngestionContracts.API.V2.Tasks.Request.Push.Action` (enum)
- `AlgoliaIngestionContracts.API.V2.Tasks.Request.Push.Records` (struct)
- `AlgoliaIngestionContracts.API.V2.Tasks.Request.PushQuery` (struct)
- `AlgoliaIngestionContracts.API.V2.Tasks.Request.Replace` (struct)
- `AlgoliaIngestionContracts.API.V2.Tasks.Request.Replace.Action` (enum)
- `AlgoliaIngestionContracts.API.V2.Tasks.Request.Replace.SubscriptionAction` (enum)
- `AlgoliaIngestionContracts.API.V2.Tasks.Request.Run` (struct)
- `AlgoliaIngestionContracts.API.V2.Tasks.Request.Update` (struct)
- `AlgoliaIngestionContracts.API.V2.Tasks.Request.Update.SubscriptionAction` (enum)
- `AlgoliaIngestionContracts.API.V2.Tasks.Search` (struct)
- `AlgoliaIngestionContracts.API.V2.Tasks.Search.Interface` (protocol)
- `AlgoliaIngestionContracts.API.V2.Tasks.Search.Request` (enum)
- `AlgoliaIngestionContracts.API.V2.Tasks.Search.Request.Create` (struct)

### Algolia_Ingestion_Types

- `Algolia.Ingestion` (enum)
- `Algolia.Ingestion.Alternatives` (struct)
- `Algolia.Ingestion.Alternatives.Buffer` (typealias)
- `Algolia.Ingestion.Alternatives.Failure` (typealias)
- `Algolia.Ingestion.Alternatives.Input` (typealias)
- `Algolia.Ingestion.AuthAPIKey` (struct)
- `Algolia.Ingestion.AuthAPIKeyPartial` (struct)
- `Algolia.Ingestion.AuthAlgolia` (struct)
- `Algolia.Ingestion.AuthAlgoliaInsights` (struct)
- `Algolia.Ingestion.AuthAlgoliaInsightsPartial` (struct)
- `Algolia.Ingestion.AuthAlgoliaPartial` (struct)
- `Algolia.Ingestion.AuthBasic` (struct)
- `Algolia.Ingestion.AuthBasicPartial` (struct)
- `Algolia.Ingestion.AuthGoogleServiceAccount` (struct)
- `Algolia.Ingestion.AuthGoogleServiceAccountPartial` (struct)
- `Algolia.Ingestion.AuthInput` (enum)
- `Algolia.Ingestion.AuthInputPartial` (enum)
- `Algolia.Ingestion.AuthOAuth` (struct)
- `Algolia.Ingestion.AuthOAuthPartial` (struct)
- `Algolia.Ingestion.Authentication` (struct)
- `Algolia.Ingestion.Authentication.Platform` (enum)
- `Algolia.Ingestion.Authentication.TypeValue` (enum)
- `Algolia.Ingestion.AuthenticationCreate` (struct)
- `Algolia.Ingestion.AuthenticationCreate.Platform` (enum)
- `Algolia.Ingestion.AuthenticationCreate.TypeValue` (enum)
- `Algolia.Ingestion.AuthenticationCreateResponse` (struct)
- `Algolia.Ingestion.AuthenticationUpdateResponse` (struct)
- `Algolia.Ingestion.BigCommerceChannel` (struct)
- `Algolia.Ingestion.BigCommerceMetafield` (struct)
- `Algolia.Ingestion.Choices` (struct)
- `Algolia.Ingestion.Choices.Buffer` (typealias)
- `Algolia.Ingestion.Choices.Failure` (typealias)
- `Algolia.Ingestion.Choices.Input` (typealias)
- `Algolia.Ingestion.CommercetoolsCustomFields` (struct)
- `Algolia.Ingestion.DeleteResponse` (struct)
- `Algolia.Ingestion.Destination` (struct)
- `Algolia.Ingestion.Destination.TypeValue` (enum)
- `Algolia.Ingestion.DestinationCreateResponse` (struct)
- `Algolia.Ingestion.DestinationInput` (struct)
- `Algolia.Ingestion.DestinationInput.RecordType` (enum)
- `Algolia.Ingestion.DestinationUpdateInput` (struct)
- `Algolia.Ingestion.DestinationUpdateInput.RecordType` (enum)
- `Algolia.Ingestion.DestinationUpdateResponse` (struct)
- `Algolia.Ingestion.DockerStreams` (struct)
- `Algolia.Ingestion.DockerStreams.SyncMode` (enum)
- `Algolia.Ingestion.DockerStreamsInput` (struct)
- `Algolia.Ingestion.Event` (struct)
- `Algolia.Ingestion.Event.Status` (enum)
- `Algolia.Ingestion.Event.TypeValue` (enum)
- `Algolia.Ingestion.Failure` (typealias)
- `Algolia.Ingestion.Joined` (struct)
- `Algolia.Ingestion.Joined.Fields` (struct)
- `Algolia.Ingestion.Joined.Fields.Buffer` (typealias)
- `Algolia.Ingestion.Joined.Fields.Failure` (typealias)
- `Algolia.Ingestion.Joined.Fields.Input` (typealias)
- `Algolia.Ingestion.Joined.Fields.Output` (typealias)
- `Algolia.Ingestion.MappingFieldDirective` (struct)
- `Algolia.Ingestion.MappingInput` (struct)
- `Algolia.Ingestion.MappingInput.Format` (enum)
- `Algolia.Ingestion.MappingKitAction` (struct)
- `Algolia.Ingestion.Notifications` (struct)
- `Algolia.Ingestion.Notifications.Email` (struct)
- `Algolia.Ingestion.OnDemandTrigger` (struct)
- `Algolia.Ingestion.OnDemandTrigger.TypeValue` (enum)
- `Algolia.Ingestion.OnDemandTriggerInput` (struct)
- `Algolia.Ingestion.OnDemandTriggerInput.TypeValue` (enum)
- `Algolia.Ingestion.Pagination` (struct)
- `Algolia.Ingestion.PlatformWithNoneForm` (enum)
- `Algolia.Ingestion.PlatformWithNoneForm.Any` (enum)
- `Algolia.Ingestion.Policies` (struct)
- `Algolia.Ingestion.Run` (struct)
- `Algolia.Ingestion.Run.Outcome` (enum)
- `Algolia.Ingestion.Run.Progress` (struct)
- `Algolia.Ingestion.Run.ReasonCode` (enum)
- `Algolia.Ingestion.Run.Status` (enum)
- `Algolia.Ingestion.Run.TypeValue` (enum)
- `Algolia.Ingestion.RunListResponse` (struct)
- `Algolia.Ingestion.RunResponse` (struct)
- `Algolia.Ingestion.ScheduleTrigger` (struct)
- `Algolia.Ingestion.ScheduleTrigger.TypeValue` (enum)
- `Algolia.Ingestion.ScheduleTriggerInput` (struct)
- `Algolia.Ingestion.ScheduleTriggerInput.TypeValue` (enum)
- `Algolia.Ingestion.ShopifyInput` (struct)
- `Algolia.Ingestion.ShopifyMarket` (struct)
- `Algolia.Ingestion.ShopifyMetafield` (struct)
- `Algolia.Ingestion.Source` (struct)
- `Algolia.Ingestion.Source.TypeValue` (enum)
- `Algolia.Ingestion.SourceAlgoliaIndex` (struct)
- `Algolia.Ingestion.SourceBigCommerce` (struct)
- `Algolia.Ingestion.SourceBigQuery` (struct)
- `Algolia.Ingestion.SourceBigQuery.DataType` (enum)
- `Algolia.Ingestion.SourceCSV` (struct)
- `Algolia.Ingestion.SourceCSV.Mapping` (enum)
- `Algolia.Ingestion.SourceCSV.Method` (enum)
- `Algolia.Ingestion.SourceCommercetools` (struct)
- `Algolia.Ingestion.SourceCreateResponse` (struct)
- `Algolia.Ingestion.SourceDocker` (struct)
- `Algolia.Ingestion.SourceGA4BigQueryExport` (struct)
- `Algolia.Ingestion.SourceInput` (enum)
- `Algolia.Ingestion.SourceJSON` (struct)
- `Algolia.Ingestion.SourceJSON.Method` (enum)
- `Algolia.Ingestion.SourceShopify` (struct)
- `Algolia.Ingestion.SourceUpdateAlgoliaIndex` (struct)
- `Algolia.Ingestion.SourceUpdateCommercetools` (struct)
- `Algolia.Ingestion.SourceUpdateDocker` (struct)
- `Algolia.Ingestion.SourceUpdateInput` (enum)
- `Algolia.Ingestion.SourceUpdateResponse` (struct)
- `Algolia.Ingestion.SourceUpdateShopify` (struct)
- `Algolia.Ingestion.StreamingInput` (struct)
- `Algolia.Ingestion.StreamingTrigger` (struct)
- `Algolia.Ingestion.StreamingTrigger.TypeValue` (enum)
- `Algolia.Ingestion.SubscriptionTrigger` (struct)
- `Algolia.Ingestion.SubscriptionTrigger.TypeValue` (enum)
- `Algolia.Ingestion.Task` (struct)
- `Algolia.Ingestion.Task.Action` (enum)
- `Algolia.Ingestion.Task.SubscriptionAction` (enum)
- `Algolia.Ingestion.TaskCreateResponse` (struct)
- `Algolia.Ingestion.TaskCreateTrigger` (enum)
- `Algolia.Ingestion.TaskInput` (enum)
- `Algolia.Ingestion.TaskUpdateResponse` (struct)
- `Algolia.Ingestion.TaskV1` (struct)
- `Algolia.Ingestion.TaskV1.Action` (enum)
- `Algolia.Ingestion.Transformation` (struct)
- `Algolia.Ingestion.Transformation.TypeValue` (enum)
- `Algolia.Ingestion.TransformationCode` (struct)
- `Algolia.Ingestion.TransformationCreateResponse` (struct)
- `Algolia.Ingestion.TransformationInput` (enum)
- `Algolia.Ingestion.TransformationNoCode` (struct)
- `Algolia.Ingestion.TransformationTryResponse` (struct)
- `Algolia.Ingestion.TransformationTryResponse.Error` (struct)
- `Algolia.Ingestion.TransformationUpdateResponse` (struct)
- `Algolia.Ingestion.Trigger` (enum)
- `Algolia.Ingestion.TriggerUpdateInput` (struct)
- `Algolia.Ingestion.WatchResponse` (struct)
- `Algolia.Ingestion.Window` (struct)

### Algolia_Insights

- `Algolia.Insights.API` (typealias)
- `Algolia.Insights.Path` (struct)
- `Algolia.Insights.Path.V1` (struct)
- `Algolia.Insights.Path.V1.Events` (struct)
- `Algolia.Insights.Path.V1.UserToken` (struct)
- `Algolia.Insights.Path.V1.Usertokens` (struct)
- `AlgoliaInsightsContracts` (enum)
- `AlgoliaInsightsContracts.API` (struct)
- `AlgoliaInsightsContracts.API.Interface` (protocol)
- `AlgoliaInsightsContracts.API.V1` (struct)
- `AlgoliaInsightsContracts.API.V1.Events` (struct)
- `AlgoliaInsightsContracts.API.V1.Events.Interface` (protocol)
- `AlgoliaInsightsContracts.API.V1.Events.Request` (enum)
- `AlgoliaInsightsContracts.API.V1.Events.Request.Create` (struct)
- `AlgoliaInsightsContracts.API.V1.Interface` (protocol)
- `AlgoliaInsightsContracts.API.V1.Usertokens` (struct)
- `AlgoliaInsightsContracts.API.V1.Usertokens.Interface` (protocol)
- `AlgoliaInsightsContracts.API.V1.Usertokens.Reply` (enum)
- `AlgoliaInsightsContracts.API.V1.Usertokens.Reply.DeleteHeaders` (struct)
- `AlgoliaInsightsContracts.API.V1.Usertokens.Reply.DeleteHeaders.Values` (struct)

### Algolia_Insights_Types

- `Algolia.Insights` (enum)
- `Algolia.Insights.AddedToCartObjectIDs` (struct)
- `Algolia.Insights.AddedToCartObjectIDs.EventSubtype` (enum)
- `Algolia.Insights.AddedToCartObjectIDs.EventType` (enum)
- `Algolia.Insights.AddedToCartObjectIDsAfterSearch` (struct)
- `Algolia.Insights.AddedToCartObjectIDsAfterSearch.EventSubtype` (enum)
- `Algolia.Insights.AddedToCartObjectIDsAfterSearch.EventType` (enum)
- `Algolia.Insights.Alternatives` (struct)
- `Algolia.Insights.Alternatives.Buffer` (typealias)
- `Algolia.Insights.Alternatives.Failure` (typealias)
- `Algolia.Insights.Alternatives.Input` (typealias)
- `Algolia.Insights.ClickedFilters` (struct)
- `Algolia.Insights.ClickedFilters.EventType` (enum)
- `Algolia.Insights.ClickedObjectIDs` (struct)
- `Algolia.Insights.ClickedObjectIDs.EventType` (enum)
- `Algolia.Insights.ClickedObjectIDsAfterSearch` (struct)
- `Algolia.Insights.ClickedObjectIDsAfterSearch.EventType` (enum)
- `Algolia.Insights.ConvertedFilters` (struct)
- `Algolia.Insights.ConvertedFilters.EventType` (enum)
- `Algolia.Insights.ConvertedObjectIDs` (struct)
- `Algolia.Insights.ConvertedObjectIDs.EventType` (enum)
- `Algolia.Insights.ConvertedObjectIDsAfterSearch` (struct)
- `Algolia.Insights.ConvertedObjectIDsAfterSearch.EventType` (enum)
- `Algolia.Insights.Discount` (enum)
- `Algolia.Insights.EventsItems` (enum)
- `Algolia.Insights.EventsResponse` (struct)
- `Algolia.Insights.Failure` (typealias)
- `Algolia.Insights.Instantsearch` (struct)
- `Algolia.Insights.Instantsearch.EventType` (enum)
- `Algolia.Insights.ObjectData` (struct)
- `Algolia.Insights.ObjectDataAfterSearch` (struct)
- `Algolia.Insights.Price` (enum)
- `Algolia.Insights.PurchasedObjectIDs` (struct)
- `Algolia.Insights.PurchasedObjectIDs.EventSubtype` (enum)
- `Algolia.Insights.PurchasedObjectIDs.EventType` (enum)
- `Algolia.Insights.PurchasedObjectIDsAfterSearch` (struct)
- `Algolia.Insights.PurchasedObjectIDsAfterSearch.EventSubtype` (enum)
- `Algolia.Insights.PurchasedObjectIDsAfterSearch.EventType` (enum)
- `Algolia.Insights.Value` (enum)
- `Algolia.Insights.ViewedFilters` (struct)
- `Algolia.Insights.ViewedFilters.EventType` (enum)
- `Algolia.Insights.ViewedObjectIDs` (struct)
- `Algolia.Insights.ViewedObjectIDs.EventType` (enum)

### Algolia_Monitoring

- `Algolia.Monitoring.API` (typealias)
- `Algolia.Monitoring.Path` (struct)
- `Algolia.Monitoring.Path.V1` (struct)
- `Algolia.Monitoring.Path.V1.Incidents` (struct)
- `Algolia.Monitoring.Path.V1.Incidents.Item` (struct)
- `Algolia.Monitoring.Path.V1.Indexing` (struct)
- `Algolia.Monitoring.Path.V1.Indexing.Item` (struct)
- `Algolia.Monitoring.Path.V1.Infrastructure` (struct)
- `Algolia.Monitoring.Path.V1.Inventory` (struct)
- `Algolia.Monitoring.Path.V1.Inventory.Servers` (struct)
- `Algolia.Monitoring.Path.V1.Latency` (struct)
- `Algolia.Monitoring.Path.V1.Latency.Item` (struct)
- `Algolia.Monitoring.Path.V1.Metric` (struct)
- `Algolia.Monitoring.Path.V1.Metric.Period` (struct)
- `Algolia.Monitoring.Path.V1.Metric.PeriodStep` (struct)
- `Algolia.Monitoring.Path.V1.Reachability` (struct)
- `Algolia.Monitoring.Path.V1.Reachability.Item` (struct)
- `Algolia.Monitoring.Path.V1.Reachability.Item.Probes` (struct)
- `Algolia.Monitoring.Path.V1.Status` (struct)
- `Algolia.Monitoring.Path.V1.Status.Item` (struct)
- `AlgoliaMonitoringContracts` (enum)
- `AlgoliaMonitoringContracts.API` (struct)
- `AlgoliaMonitoringContracts.API.Interface` (protocol)
- `AlgoliaMonitoringContracts.API.V1` (struct)
- `AlgoliaMonitoringContracts.API.V1.Incidents` (struct)
- `AlgoliaMonitoringContracts.API.V1.Incidents.Interface` (protocol)
- `AlgoliaMonitoringContracts.API.V1.Incidents.Reply` (enum)
- `AlgoliaMonitoringContracts.API.V1.Incidents.Reply.Get` (struct)
- `AlgoliaMonitoringContracts.API.V1.Incidents.Reply.Get.Incidents` (struct)
- `AlgoliaMonitoringContracts.API.V1.Incidents.Reply.GetClusters` (struct)
- `AlgoliaMonitoringContracts.API.V1.Incidents.Reply.GetClusters.Incidents` (struct)
- `AlgoliaMonitoringContracts.API.V1.Indexing` (struct)
- `AlgoliaMonitoringContracts.API.V1.Indexing.Interface` (protocol)
- `AlgoliaMonitoringContracts.API.V1.Indexing.Reply` (enum)
- `AlgoliaMonitoringContracts.API.V1.Indexing.Reply.Get` (struct)
- `AlgoliaMonitoringContracts.API.V1.Indexing.Reply.Get.Metrics` (struct)
- `AlgoliaMonitoringContracts.API.V1.Infrastructure` (struct)
- `AlgoliaMonitoringContracts.API.V1.Infrastructure.Interface` (protocol)
- `AlgoliaMonitoringContracts.API.V1.Infrastructure.Period` (struct)
- `AlgoliaMonitoringContracts.API.V1.Infrastructure.Period.Interface` (protocol)
- `AlgoliaMonitoringContracts.API.V1.Infrastructure.Period.Reply` (enum)
- `AlgoliaMonitoringContracts.API.V1.Infrastructure.Period.Reply.Get` (struct)
- `AlgoliaMonitoringContracts.API.V1.Infrastructure.Period.Reply.Get.Metrics` (struct)
- `AlgoliaMonitoringContracts.API.V1.Interface` (protocol)
- `AlgoliaMonitoringContracts.API.V1.Inventory` (struct)
- `AlgoliaMonitoringContracts.API.V1.Inventory.Interface` (protocol)
- `AlgoliaMonitoringContracts.API.V1.Inventory.Servers` (struct)
- `AlgoliaMonitoringContracts.API.V1.Inventory.Servers.Interface` (protocol)
- `AlgoliaMonitoringContracts.API.V1.Inventory.Servers.Reply` (enum)
- `AlgoliaMonitoringContracts.API.V1.Inventory.Servers.Reply.Get` (struct)
- `AlgoliaMonitoringContracts.API.V1.Latency` (struct)
- `AlgoliaMonitoringContracts.API.V1.Latency.Interface` (protocol)
- `AlgoliaMonitoringContracts.API.V1.Latency.Reply` (enum)
- `AlgoliaMonitoringContracts.API.V1.Latency.Reply.Get` (struct)
- `AlgoliaMonitoringContracts.API.V1.Latency.Reply.Get.Metrics` (struct)
- `AlgoliaMonitoringContracts.API.V1.Latency.Reply.Get.Metrics.Latency` (struct)
- `AlgoliaMonitoringContracts.API.V1.Reachability` (struct)
- `AlgoliaMonitoringContracts.API.V1.Reachability.Interface` (protocol)
- `AlgoliaMonitoringContracts.API.V1.Reachability.Probes` (struct)
- `AlgoliaMonitoringContracts.API.V1.Reachability.Probes.Interface` (protocol)
- `AlgoliaMonitoringContracts.API.V1.Status` (struct)
- `AlgoliaMonitoringContracts.API.V1.Status.Interface` (protocol)
- `AlgoliaMonitoringContracts.API.V1.Status.Reply` (enum)
- `AlgoliaMonitoringContracts.API.V1.Status.Reply.Get` (struct)
- `AlgoliaMonitoringContracts.API.V1.Status.Reply.Get.Status` (enum)
- `AlgoliaMonitoringContracts.API.V1.Status.Reply.GetClusters` (struct)
- `AlgoliaMonitoringContracts.API.V1.Status.Reply.GetClusters.Status` (enum)

### Algolia_Monitoring_Types

- `Algolia.Monitoring` (enum)
- `Algolia.Monitoring.Failure` (typealias)
- `Algolia.Monitoring.Incident` (struct)
- `Algolia.Monitoring.Incident.Status` (enum)
- `Algolia.Monitoring.ProbesMetric` (struct)
- `Algolia.Monitoring.Server` (struct)
- `Algolia.Monitoring.Server.Region` (enum)

### Algolia_Personalization

- `Algolia.Personalization.API` (typealias)
- `Algolia.Personalization.Path` (struct)
- `Algolia.Personalization.Path.V1` (struct)
- `Algolia.Personalization.Path.V1.Profiles` (struct)
- `Algolia.Personalization.Path.V1.Profiles.Personalization` (struct)
- `Algolia.Personalization.Path.V1.Profiles.UserToken` (struct)
- `Algolia.Personalization.Path.V1.Strategies` (struct)
- `Algolia.Personalization.Path.V1.Strategies.Personalization` (struct)
- `Algolia.Personalization.Path.V1.UserToken` (struct)
- `AlgoliaPersonalizationContracts` (enum)
- `AlgoliaPersonalizationContracts.API` (struct)
- `AlgoliaPersonalizationContracts.API.Interface` (protocol)
- `AlgoliaPersonalizationContracts.API.V1` (struct)
- `AlgoliaPersonalizationContracts.API.V1.Interface` (protocol)
- `AlgoliaPersonalizationContracts.API.V1.Profiles` (struct)
- `AlgoliaPersonalizationContracts.API.V1.Profiles.Interface` (protocol)
- `AlgoliaPersonalizationContracts.API.V1.Profiles.Personalization` (struct)
- `AlgoliaPersonalizationContracts.API.V1.Profiles.Personalization.Interface` (protocol)
- `AlgoliaPersonalizationContracts.API.V1.Profiles.Personalization.Reply` (enum)
- `AlgoliaPersonalizationContracts.API.V1.Profiles.Personalization.Reply.Get` (struct)
- `AlgoliaPersonalizationContracts.API.V1.Profiles.Personalization.Reply.GetHeaders` (struct)
- `AlgoliaPersonalizationContracts.API.V1.Profiles.Personalization.Reply.GetHeaders.Values` (struct)
- `AlgoliaPersonalizationContracts.API.V1.Profiles.Reply` (enum)
- `AlgoliaPersonalizationContracts.API.V1.Profiles.Reply.Delete` (struct)
- `AlgoliaPersonalizationContracts.API.V1.Profiles.Reply.DeleteHeaders` (struct)
- `AlgoliaPersonalizationContracts.API.V1.Profiles.Reply.DeleteHeaders.Values` (struct)
- `AlgoliaPersonalizationContracts.API.V1.Strategies` (struct)
- `AlgoliaPersonalizationContracts.API.V1.Strategies.Interface` (protocol)
- `AlgoliaPersonalizationContracts.API.V1.Strategies.Personalization` (struct)
- `AlgoliaPersonalizationContracts.API.V1.Strategies.Personalization.Interface` (protocol)
- `AlgoliaPersonalizationContracts.API.V1.Strategies.Personalization.Reply` (enum)
- `AlgoliaPersonalizationContracts.API.V1.Strategies.Personalization.Reply.GetHeaders` (struct)
- `AlgoliaPersonalizationContracts.API.V1.Strategies.Personalization.Reply.GetHeaders.Values` (struct)
- `AlgoliaPersonalizationContracts.API.V1.Strategies.Personalization.Reply.Update` (struct)
- `AlgoliaPersonalizationContracts.API.V1.Strategies.Personalization.Request` (enum)
- `AlgoliaPersonalizationContracts.API.V1.Strategies.Personalization.Request.Update` (struct)

### Algolia_Personalization_Advanced

- `Algolia.Personalization.Advanced.API` (typealias)
- `Algolia.Personalization.Advanced.Path` (struct)
- `Algolia.Personalization.Advanced.Path.V2` (struct)
- `Algolia.Personalization.Advanced.Path.V2.Config` (struct)
- `Algolia.Personalization.Advanced.Path.V2.Realtime` (struct)
- `Algolia.Personalization.Advanced.Path.V2.Realtime.UserToken` (struct)
- `Algolia.Personalization.Advanced.Path.V2.Realtime.Users` (struct)
- `Algolia.Personalization.Advanced.Path.V2.User` (struct)
- `Algolia.Personalization.Advanced.Path.V2.Users` (struct)
- `AlgoliaPersonalizationAdvancedContracts` (enum)
- `AlgoliaPersonalizationAdvancedContracts.API` (struct)
- `AlgoliaPersonalizationAdvancedContracts.API.Interface` (protocol)
- `AlgoliaPersonalizationAdvancedContracts.API.V2` (struct)
- `AlgoliaPersonalizationAdvancedContracts.API.V2.Config` (struct)
- `AlgoliaPersonalizationAdvancedContracts.API.V2.Config.Interface` (protocol)
- `AlgoliaPersonalizationAdvancedContracts.API.V2.Config.Reply` (enum)
- `AlgoliaPersonalizationAdvancedContracts.API.V2.Config.Reply.Replace` (struct)
- `AlgoliaPersonalizationAdvancedContracts.API.V2.Config.Request` (enum)
- `AlgoliaPersonalizationAdvancedContracts.API.V2.Config.Request.Replace` (struct)
- `AlgoliaPersonalizationAdvancedContracts.API.V2.Config.Request.Replace.Indices` (struct)
- `AlgoliaPersonalizationAdvancedContracts.API.V2.Config.Request.Replace.Indices.Source` (struct)
- `AlgoliaPersonalizationAdvancedContracts.API.V2.Config.Request.Replace.Indices.Source.TypeValue` (enum)
- `AlgoliaPersonalizationAdvancedContracts.API.V2.Config.Request.Replace.PersonalizationReRanking` (enum)
- `AlgoliaPersonalizationAdvancedContracts.API.V2.Config.Request.Replace.ProfileType` (enum)
- `AlgoliaPersonalizationAdvancedContracts.API.V2.Interface` (protocol)
- `AlgoliaPersonalizationAdvancedContracts.API.V2.Realtime` (struct)
- `AlgoliaPersonalizationAdvancedContracts.API.V2.Realtime.Interface` (protocol)
- `AlgoliaPersonalizationAdvancedContracts.API.V2.Realtime.Users` (struct)
- `AlgoliaPersonalizationAdvancedContracts.API.V2.Realtime.Users.Interface` (protocol)
- `AlgoliaPersonalizationAdvancedContracts.API.V2.Realtime.Users.Reply` (enum)
- `AlgoliaPersonalizationAdvancedContracts.API.V2.Realtime.Users.Reply.Compute` (struct)
- `AlgoliaPersonalizationAdvancedContracts.API.V2.Users` (struct)
- `AlgoliaPersonalizationAdvancedContracts.API.V2.Users.Interface` (protocol)
- `AlgoliaPersonalizationAdvancedContracts.API.V2.Users.Reply` (enum)
- `AlgoliaPersonalizationAdvancedContracts.API.V2.Users.Reply.Delete` (struct)
- `AlgoliaPersonalizationAdvancedContracts.API.V2.Users.Reply.List` (struct)
- `AlgoliaPersonalizationAdvancedContracts.API.V2.Users.Request` (enum)
- `AlgoliaPersonalizationAdvancedContracts.API.V2.Users.Request.ListQuery` (struct)

### Algolia_Personalization_Advanced_Types

- `Algolia.Personalization.Advanced` (enum)
- `Algolia.Personalization.Advanced.ConfigurationObject` (struct)
- `Algolia.Personalization.Advanced.ConfigurationObject.Indices` (struct)
- `Algolia.Personalization.Advanced.ConfigurationObject.Indices.Source` (struct)
- `Algolia.Personalization.Advanced.ConfigurationObject.PersonalizationReRanking` (enum)
- `Algolia.Personalization.Advanced.ConfigurationObject.ProfileType` (enum)
- `Algolia.Personalization.Advanced.ConfigurationStatus` (struct)
- `Algolia.Personalization.Advanced.ConfigurationStatus.Errors` (enum)
- `Algolia.Personalization.Advanced.ConfigurationStatus.TypeValue` (enum)
- `Algolia.Personalization.Advanced.Event` (struct)
- `Algolia.Personalization.Advanced.Event.Subtype` (enum)
- `Algolia.Personalization.Advanced.Event.TypeValue` (enum)
- `Algolia.Personalization.Advanced.Events` (struct)
- `Algolia.Personalization.Advanced.Failure` (typealias)
- `Algolia.Personalization.Advanced.Features` (struct)
- `Algolia.Personalization.Advanced.Issue` (struct)
- `Algolia.Personalization.Advanced.Joined` (struct)
- `Algolia.Personalization.Advanced.Joined.Fields` (struct)
- `Algolia.Personalization.Advanced.Joined.Fields.Buffer` (typealias)
- `Algolia.Personalization.Advanced.Joined.Fields.Failure` (typealias)
- `Algolia.Personalization.Advanced.Joined.Fields.Input` (typealias)
- `Algolia.Personalization.Advanced.Joined.Fields.Output` (typealias)
- `Algolia.Personalization.Advanced.Realtime` (struct)
- `Algolia.Personalization.Advanced.RealtimeUser` (struct)
- `Algolia.Personalization.Advanced.SearchFilter` (struct)
- `Algolia.Personalization.Advanced.SearchFilters` (struct)
- `Algolia.Personalization.Advanced.SearchFilters.Strategy` (enum)
- `Algolia.Personalization.Advanced.User` (struct)
- `Algolia.Personalization.Advanced.User.Affinities` (struct)
- `Algolia.Personalization.Advanced.User.TypeValue` (enum)

### Algolia_Personalization_Types

- `Algolia.Personalization.EventsScoring` (struct)
- `Algolia.Personalization.EventsScoring.EventType` (enum)
- `Algolia.Personalization.FacetsScoring` (struct)
- `Algolia.Personalization.Failure` (typealias)
- `Algolia.Personalization.PersonalizationStrategyParams` (struct)

### Algolia_Query_Suggestions

- `Algolia.Query.Suggestions.API` (typealias)
- `Algolia.Query.Suggestions.Path` (struct)
- `Algolia.Query.Suggestions.Path.V1` (struct)
- `Algolia.Query.Suggestions.Path.V1.Configs` (struct)
- `Algolia.Query.Suggestions.Path.V1.Configs.Item` (struct)
- `Algolia.Query.Suggestions.Path.V1.Configs.Item.Status` (struct)
- `Algolia.Query.Suggestions.Path.V1.Logs` (struct)
- `Algolia.Query.Suggestions.Path.V1.Logs.Item` (struct)
- `AlgoliaQuerySuggestionsContracts` (enum)
- `AlgoliaQuerySuggestionsContracts.API` (struct)
- `AlgoliaQuerySuggestionsContracts.API.Interface` (protocol)
- `AlgoliaQuerySuggestionsContracts.API.V1` (struct)
- `AlgoliaQuerySuggestionsContracts.API.V1.Configs` (struct)
- `AlgoliaQuerySuggestionsContracts.API.V1.Configs.Interface` (protocol)
- `AlgoliaQuerySuggestionsContracts.API.V1.Configs.Request` (enum)
- `AlgoliaQuerySuggestionsContracts.API.V1.Configs.Request.Create` (struct)
- `AlgoliaQuerySuggestionsContracts.API.V1.Configs.Request.Replace` (struct)
- `AlgoliaQuerySuggestionsContracts.API.V1.Configs.Status` (struct)
- `AlgoliaQuerySuggestionsContracts.API.V1.Configs.Status.Interface` (protocol)
- `AlgoliaQuerySuggestionsContracts.API.V1.Configs.Status.Reply` (enum)
- `AlgoliaQuerySuggestionsContracts.API.V1.Configs.Status.Reply.Get` (struct)
- `AlgoliaQuerySuggestionsContracts.API.V1.Interface` (protocol)
- `AlgoliaQuerySuggestionsContracts.API.V1.Logs` (struct)
- `AlgoliaQuerySuggestionsContracts.API.V1.Logs.Interface` (protocol)
- `AlgoliaQuerySuggestionsContracts.API.V1.Logs.Reply` (enum)
- `AlgoliaQuerySuggestionsContracts.API.V1.Logs.Reply.Get` (struct)
- `AlgoliaQuerySuggestionsContracts.API.V1.Logs.Reply.Get.Level` (enum)

### Algolia_Query_Suggestions_Types

- `Algolia.Query.Suggestions` (enum)
- `Algolia.Query.Suggestions.Alternatives` (struct)
- `Algolia.Query.Suggestions.Alternatives.Buffer` (typealias)
- `Algolia.Query.Suggestions.Alternatives.Failure` (typealias)
- `Algolia.Query.Suggestions.Alternatives.Input` (typealias)
- `Algolia.Query.Suggestions.BaseResponse` (struct)
- `Algolia.Query.Suggestions.ConfigurationResponse` (struct)
- `Algolia.Query.Suggestions.Facet` (struct)
- `Algolia.Query.Suggestions.Failure` (typealias)
- `Algolia.Query.Suggestions.Languages` (enum)
- `Algolia.Query.Suggestions.SourceIndex` (struct)

### Algolia_Suggested_Actions

- `Algolia.Suggested.Actions.API` (typealias)
- `Algolia.Suggested.Actions.Path` (struct)
- `Algolia.Suggested.Actions.Path.V2` (struct)
- `Algolia.Suggested.Actions.Path.V2.Goal` (struct)
- `Algolia.Suggested.Actions.Path.V2.Goal.Suggestions` (struct)
- `Algolia.Suggested.Actions.Path.V2.Goals` (struct)
- `Algolia.Suggested.Actions.Path.V2.SuggestedActions` (struct)
- `Algolia.Suggested.Actions.Path.V2.Suggestion` (struct)
- `AlgoliaSuggestedActionsContracts` (enum)
- `AlgoliaSuggestedActionsContracts.API` (struct)
- `AlgoliaSuggestedActionsContracts.API.Interface` (protocol)
- `AlgoliaSuggestedActionsContracts.API.V2` (struct)
- `AlgoliaSuggestedActionsContracts.API.V2.Goals` (struct)
- `AlgoliaSuggestedActionsContracts.API.V2.Goals.Interface` (protocol)
- `AlgoliaSuggestedActionsContracts.API.V2.Goals.Request` (enum)
- `AlgoliaSuggestedActionsContracts.API.V2.Goals.Request.Create` (struct)
- `AlgoliaSuggestedActionsContracts.API.V2.Goals.Request.ListQuery` (struct)
- `AlgoliaSuggestedActionsContracts.API.V2.Goals.Request.Update` (struct)
- `AlgoliaSuggestedActionsContracts.API.V2.Goals.Suggestions` (struct)
- `AlgoliaSuggestedActionsContracts.API.V2.Goals.Suggestions.Interface` (protocol)
- `AlgoliaSuggestedActionsContracts.API.V2.Goals.Suggestions.Request` (enum)
- `AlgoliaSuggestedActionsContracts.API.V2.Goals.Suggestions.Request.Replace` (struct)
- `AlgoliaSuggestedActionsContracts.API.V2.Interface` (protocol)
- `AlgoliaSuggestedActionsContracts.API.V2.SuggestedActions` (struct)
- `AlgoliaSuggestedActionsContracts.API.V2.SuggestedActions.Interface` (protocol)
- `AlgoliaSuggestedActionsContracts.API.V2.SuggestedActions.Request` (enum)
- `AlgoliaSuggestedActionsContracts.API.V2.SuggestedActions.Request.Create` (struct)
- `AlgoliaSuggestedActionsContracts.API.V2.SuggestedActions.Request.Create.TypeValue` (enum)
- `AlgoliaSuggestedActionsContracts.API.V2.SuggestedActions.Request.Dismiss` (struct)
- `AlgoliaSuggestedActionsContracts.API.V2.SuggestedActions.Request.ListQuery` (struct)
- `AlgoliaSuggestedActionsContracts.API.V2.SuggestedActions.Request.UndoDismiss` (struct)

### Algolia_Suggested_Actions_Types

- `Algolia.Suggested.Actions` (enum)
- `Algolia.Suggested.Actions.Completion` (struct)
- `Algolia.Suggested.Actions.Completion.Source` (enum)
- `Algolia.Suggested.Actions.Creation` (struct)
- `Algolia.Suggested.Actions.Creation.Source` (enum)
- `Algolia.Suggested.Actions.EvidenceSource` (struct)
- `Algolia.Suggested.Actions.EvidenceSource.Kind` (enum)
- `Algolia.Suggested.Actions.Failure` (typealias)
- `Algolia.Suggested.Actions.Goal` (struct)
- `Algolia.Suggested.Actions.Goal.Kind` (enum)
- `Algolia.Suggested.Actions.Goal.Status` (enum)
- `Algolia.Suggested.Actions.Goal.SuggestionsGenerationStatus` (enum)
- `Algolia.Suggested.Actions.GuidedAction` (struct)
- `Algolia.Suggested.Actions.GuidedActionSequence` (struct)
- `Algolia.Suggested.Actions.ListGoalsResponse` (struct)
- `Algolia.Suggested.Actions.ListSuggestionsResponse` (struct)
- `Algolia.Suggested.Actions.OpenDashboardPageAction` (struct)
- `Algolia.Suggested.Actions.Provenance` (struct)
- `Algolia.Suggested.Actions.ReplaceGoalSuggestionsResponse` (struct)
- `Algolia.Suggested.Actions.Suggestion` (struct)
- `Algolia.Suggested.Actions.Suggestion.State` (enum)
- `Algolia.Suggested.Actions.Suggestion.TypeValue` (enum)
- `Algolia.Suggested.Actions.SuggestionOption` (struct)
- `Algolia.Suggested.Actions.Target` (struct)

### Algolia_Test_Support

- `AlgoliaAgentStudioContracts.API.Laws` (enum)
- `AlgoliaAnalyticsContracts.API.Laws` (enum)
- `AlgoliaContracts.API.Laws` (enum)
- `AlgoliaCrawlerContracts.API.Laws` (enum)
- `AlgoliaIngestionContracts.API.Laws` (enum)
- `AlgoliaInsightsContracts.API.Laws` (enum)
- `AlgoliaMonitoringContracts.API.Laws` (enum)
- `AlgoliaPersonalizationAdvancedContracts.API.Laws` (enum)
- `AlgoliaPersonalizationContracts.API.Laws` (enum)
- `AlgoliaQuerySuggestionsContracts.API.Laws` (enum)
- `AlgoliaSuggestedActionsContracts.API.Laws` (enum)

### Algolia_Types

- `Algolia.AddApiKeyResponse` (struct)
- `Algolia.Alternatives` (struct)
- `Algolia.Alternatives.Buffer` (typealias)
- `Algolia.Alternatives.Failure` (typealias)
- `Algolia.Alternatives.Input` (typealias)
- `Algolia.AroundPrecision` (enum)
- `Algolia.AroundPrecision.List` (struct)
- `Algolia.AroundRadius` (enum)
- `Algolia.AutoFacetFilter` (struct)
- `Algolia.AutoFilteringFilterEntry` (enum)
- `Algolia.AutoFilteringResult` (struct)
- `Algolia.AutomaticFacetFilter` (struct)
- `Algolia.AutomaticFacetFilters` (enum)
- `Algolia.Banner` (struct)
- `Algolia.BannerImage` (struct)
- `Algolia.BannerImageUrl` (struct)
- `Algolia.BannerLink` (struct)
- `Algolia.BaseInjectionQueryParameters` (struct)
- `Algolia.BaseInjectionQueryParameters.AdvancedSyntaxFeatures` (enum)
- `Algolia.BaseInjectionQueryParameters.AlternativesAsExact` (enum)
- `Algolia.BaseInjectionQueryParameters.ExactOnSingleWordQuery` (enum)
- `Algolia.BaseInjectionQueryParameters.NaturalLanguages` (enum)
- `Algolia.BaseInjectionQueryParameters.QueryLanguages` (enum)
- `Algolia.BaseInjectionQueryParameters.QueryType` (enum)
- `Algolia.BaseInjectionQueryParameters.RemoveWordsIfNoResults` (enum)
- `Algolia.BatchCompositionAction` (enum)
- `Algolia.BatchResponse` (struct)
- `Algolia.BoughtTogetherQuery` (struct)
- `Algolia.BoughtTogetherQuery.Model` (enum)
- `Algolia.BrowseParams` (enum)
- `Algolia.BrowseParamsObject` (struct)
- `Algolia.BrowseParamsObject.AdvancedSyntaxFeatures` (enum)
- `Algolia.BrowseParamsObject.AlternativesAsExact` (enum)
- `Algolia.BrowseParamsObject.AttributeCriteriaComputedBy` (enum)
- `Algolia.BrowseParamsObject.ExactOnSingleWordQuery` (enum)
- `Algolia.BrowseParamsObject.Mode` (enum)
- `Algolia.BrowseParamsObject.NaturalLanguages` (enum)
- `Algolia.BrowseParamsObject.QueryLanguages` (enum)
- `Algolia.BrowseParamsObject.QueryType` (enum)
- `Algolia.BrowseParamsObject.RemoveWordsIfNoResults` (enum)
- `Algolia.BrowseResponse` (struct)
- `Algolia.BrowseResponse.Exhaustive` (struct)
- `Algolia.BrowseResponse.FacetsStats` (struct)
- `Algolia.BrowseResponse.Redirect` (struct)
- `Algolia.CategoryPrediction` (struct)
- `Algolia.CategoryPrediction.Bin` (enum)
- `Algolia.Composition` (struct)
- `Algolia.CompositionBehavior` (enum)
- `Algolia.CompositionCondition` (struct)
- `Algolia.CompositionCondition.Anchoring` (enum)
- `Algolia.CompositionFacetOrdering` (struct)
- `Algolia.CompositionGetTaskResponse` (struct)
- `Algolia.CompositionGetTaskResponse.Status` (enum)
- `Algolia.CompositionHit` (struct)
- `Algolia.CompositionInjectionBehavior` (struct)
- `Algolia.CompositionMetadata` (struct)
- `Algolia.CompositionMultifeedBehavior` (struct)
- `Algolia.CompositionParams` (struct)
- `Algolia.CompositionParams.NaturalLanguages` (enum)
- `Algolia.CompositionParams.QueryLanguages` (enum)
- `Algolia.CompositionPassthroughBehavior` (struct)
- `Algolia.CompositionRenderingContent` (struct)
- `Algolia.CompositionRule` (struct)
- `Algolia.CompositionRule.Consequence` (struct)
- `Algolia.CompositionRunAppliedRules` (struct)
- `Algolia.CompositionRunSearchResponse` (struct)
- `Algolia.CompositionSearchForFacetValuesResponse` (struct)
- `Algolia.CompositionSearchResponse` (struct)
- `Algolia.CompositionsSearchResponse` (struct)
- `Algolia.Condition` (struct)
- `Algolia.Condition.Anchoring` (enum)
- `Algolia.Consequence` (struct)
- `Algolia.Consequence.Hide` (struct)
- `Algolia.Consequence.Redirect` (struct)
- `Algolia.ConsequenceParams` (struct)
- `Algolia.ConsequenceParams.AdvancedSyntaxFeatures` (enum)
- `Algolia.ConsequenceParams.AlternativesAsExact` (enum)
- `Algolia.ConsequenceParams.AttributeCriteriaComputedBy` (enum)
- `Algolia.ConsequenceParams.ExactOnSingleWordQuery` (enum)
- `Algolia.ConsequenceParams.Mode` (enum)
- `Algolia.ConsequenceParams.NaturalLanguages` (enum)
- `Algolia.ConsequenceParams.QueryLanguages` (enum)
- `Algolia.ConsequenceParams.QueryType` (enum)
- `Algolia.ConsequenceParams.RemoveWordsIfNoResults` (enum)
- `Algolia.ConsequenceQuery` (enum)
- `Algolia.ConsequenceQueryObject` (struct)
- `Algolia.DeleteCompositionAction` (struct)
- `Algolia.DeleteCompositionRuleAction` (struct)
- `Algolia.DictionaryEntry` (struct)
- `Algolia.DictionaryEntry.Language` (enum)
- `Algolia.DictionaryEntry.State` (enum)
- `Algolia.DictionaryEntry.TypeValue` (enum)
- `Algolia.Distinct` (enum)
- `Algolia.Edit` (struct)
- `Algolia.Edit.TypeValue` (enum)
- `Algolia.ExternalInjectedItem` (struct)
- `Algolia.ExternalInjectedItem.Items` (struct)
- `Algolia.ExternalProvider` (struct)
- `Algolia.FacetFilters` (enum)
- `Algolia.FacetOrdering` (struct)
- `Algolia.FacetRequestScope` (struct)
- `Algolia.Facets` (struct)
- `Algolia.FallbackParams` (struct)
- `Algolia.FallbackParams.AdvancedSyntaxFeatures` (enum)
- `Algolia.FallbackParams.AlternativesAsExact` (enum)
- `Algolia.FallbackParams.ExactOnSingleWordQuery` (enum)
- `Algolia.FallbackParams.IndexLanguages` (enum)
- `Algolia.FallbackParams.NaturalLanguages` (enum)
- `Algolia.FallbackParams.QueryLanguages` (enum)
- `Algolia.FallbackParams.QueryType` (enum)
- `Algolia.FallbackParams.RemoveWordsIfNoResults` (enum)
- `Algolia.FeedInjection` (struct)
- `Algolia.FeedParams` (struct)
- `Algolia.FeedParams.NaturalLanguages` (enum)
- `Algolia.FeedParams.QueryLanguages` (enum)
- `Algolia.FeedPassthrough` (struct)
- `Algolia.FeedResult` (enum)
- `Algolia.FetchedIndex` (struct)
- `Algolia.FetchedIndexAbTest` (struct)
- `Algolia.FetchedIndexAbTestTarget` (struct)
- `Algolia.FetchedIndexAbTestVariant` (struct)
- `Algolia.GetApiKeyResponse` (struct)
- `Algolia.GetApiKeyResponse.Acl` (enum)
- `Algolia.GetTaskResponse` (struct)
- `Algolia.GetTaskResponse.Status` (enum)
- `Algolia.GlobalRequestScope` (struct)
- `Algolia.HideConsequenceObject` (struct)
- `Algolia.HierarchyPathEntry` (struct)
- `Algolia.HighlightResult` (enum)
- `Algolia.HighlightResultOption` (struct)
- `Algolia.HighlightResultOption.MatchLevel` (enum)
- `Algolia.Hit` (struct)
- `Algolia.HitMetadata` (struct)
- `Algolia.HitRankingInfo` (struct)
- `Algolia.HitRankingInfo.Composed` (struct)
- `Algolia.IgnorePlurals` (enum)
- `Algolia.IgnorePlurals.Choice` (enum)
- `Algolia.IgnorePlurals.List` (enum)
- `Algolia.IndexSettingsFacets` (struct)
- `Algolia.InjectedItemExternal` (struct)
- `Algolia.InjectedItemExternal.Ordering` (enum)
- `Algolia.InjectedItemExternalProvider` (struct)
- `Algolia.InjectedItemExternalProvider.Ordering` (enum)
- `Algolia.InjectedItemExternalProviderSource` (struct)
- `Algolia.InjectedItemExternalSource` (struct)
- `Algolia.InjectedItemRecommend` (struct)
- `Algolia.InjectedItemRecommend.Model` (enum)
- `Algolia.InjectedItemRecommendSource` (struct)
- `Algolia.InjectedItemSearch` (struct)
- `Algolia.InjectedItemSearchSource` (struct)
- `Algolia.InjectedItemSource` (enum)
- `Algolia.Injection` (struct)
- `Algolia.Injection.Deduplication` (struct)
- `Algolia.Injection.Deduplication.Positioning` (enum)
- `Algolia.InjectionInjectedItem` (struct)
- `Algolia.InjectionInjectedItem.Metadata` (struct)
- `Algolia.InjectionInjectedItem.Metadata.Hits` (struct)
- `Algolia.InjectionMain` (struct)
- `Algolia.InjectionMainExternalProvider` (struct)
- `Algolia.InjectionMainExternalProvider.Ordering` (enum)
- `Algolia.InjectionMainExternalProviderSource` (struct)
- `Algolia.InjectionMainRecommend` (struct)
- `Algolia.InjectionMainRecommend.Model` (enum)
- `Algolia.InjectionMainRecommendSource` (struct)
- `Algolia.InjectionMainSearch` (struct)
- `Algolia.InjectionMainSearchSource` (struct)
- `Algolia.InjectionMainSource` (enum)
- `Algolia.InnerFeedID` (enum)
- `Algolia.InsideBoundingBox` (enum)
- `Algolia.Languages` (struct)
- `Algolia.Languages.Compounds` (struct)
- `Algolia.Languages.Plurals` (struct)
- `Algolia.Languages.Stopwords` (struct)
- `Algolia.ListCompositionsResponse` (struct)
- `Algolia.ListIndicesResponse` (struct)
- `Algolia.LookingSimilarQuery` (struct)
- `Algolia.LookingSimilarQuery.Model` (enum)
- `Algolia.MainInjectionQueryParameters` (struct)
- `Algolia.MainInjectionQueryParameters.AdvancedSyntaxFeatures` (enum)
- `Algolia.MainInjectionQueryParameters.AlternativesAsExact` (enum)
- `Algolia.MainInjectionQueryParameters.ExactOnSingleWordQuery` (enum)
- `Algolia.MainInjectionQueryParameters.NaturalLanguages` (enum)
- `Algolia.MainInjectionQueryParameters.QueryLanguages` (enum)
- `Algolia.MainInjectionQueryParameters.QueryType` (enum)
- `Algolia.MainInjectionQueryParameters.RemoveWordsIfNoResults` (enum)
- `Algolia.MatchedGeoLocation` (struct)
- `Algolia.Multifeed` (struct)
- `Algolia.NumericFilters` (enum)
- `Algolia.OptionalFilters` (enum)
- `Algolia.OptionalWords` (enum)
- `Algolia.ParamsConsequence` (struct)
- `Algolia.Passthrough` (struct)
- `Algolia.PassthroughExternalProvider` (struct)
- `Algolia.PassthroughExternalProviderSource` (struct)
- `Algolia.PassthroughResult` (struct)
- `Algolia.PersonalizationScores` (struct)
- `Algolia.ProcessingError` (struct)
- `Algolia.Promote` (enum)
- `Algolia.PromoteConsequenceObject` (struct)
- `Algolia.PromoteObjectID` (struct)
- `Algolia.PromoteObjectIDs` (struct)
- `Algolia.QueryCategorization` (struct)
- `Algolia.QueryCategorization.TypeValue` (enum)
- `Algolia.RankingInfo` (struct)
- `Algolia.ReRankingApplyFilter` (enum)
- `Algolia.RecommendCondition` (struct)
- `Algolia.RecommendConsequence` (struct)
- `Algolia.RecommendFacetOrdering` (struct)
- `Algolia.RecommendHit` (struct)
- `Algolia.RecommendRenderingContent` (struct)
- `Algolia.RecommendRule` (struct)
- `Algolia.RecommendRule.Metadata` (struct)
- `Algolia.RecommendSearchParams` (struct)
- `Algolia.RecommendSearchParams.AdvancedSyntaxFeatures` (enum)
- `Algolia.RecommendSearchParams.AlternativesAsExact` (enum)
- `Algolia.RecommendSearchParams.ExactOnSingleWordQuery` (enum)
- `Algolia.RecommendSearchParams.IndexLanguages` (enum)
- `Algolia.RecommendSearchParams.NaturalLanguages` (enum)
- `Algolia.RecommendSearchParams.QueryLanguages` (enum)
- `Algolia.RecommendSearchParams.QueryType` (enum)
- `Algolia.RecommendSearchParams.RemoveWordsIfNoResults` (enum)
- `Algolia.RecommendUpdatedAtResponse` (struct)
- `Algolia.RecommendationsHit` (enum)
- `Algolia.RecommendationsRequest` (enum)
- `Algolia.RecommendationsResults` (struct)
- `Algolia.RecommendationsResults.Exhaustive` (struct)
- `Algolia.RecommendationsResults.FacetsStats` (struct)
- `Algolia.RecommendationsResults.Redirect` (struct)
- `Algolia.RecommendedForYouQuery` (struct)
- `Algolia.RecommendedForYouQuery.Model` (enum)
- `Algolia.RecommendedForYouQueryParameters` (struct)
- `Algolia.RedirectRuleIndexMetadata` (struct)
- `Algolia.RedirectRuleIndexMetadata.Data` (struct)
- `Algolia.RedirectURL` (struct)
- `Algolia.RelatedQuery` (struct)
- `Algolia.RelatedQuery.Model` (enum)
- `Algolia.RemoveStopWords` (enum)
- `Algolia.RemoveStopWords.List` (enum)
- `Algolia.RenderingContent` (struct)
- `Algolia.RequestScope` (enum)
- `Algolia.ResponseExtensions` (struct)
- `Algolia.ResultCard` (struct)
- `Algolia.ResultsCompositionInfoResponse` (struct)
- `Algolia.ResultsInjectedItemAppliedRulesInfoResponse` (struct)
- `Algolia.ResultsInjectedItemInfoResponse` (struct)
- `Algolia.Rule` (struct)
- `Algolia.RulesBatchCompositionAction` (enum)
- `Algolia.SearchDictionaryEntriesResponse` (struct)
- `Algolia.SearchExtensions` (struct)
- `Algolia.SearchExtensionsQueryCategorization` (struct)
- `Algolia.SearchForFacetValuesResponse` (struct)
- `Algolia.SearchForFacetValuesResponse.FacetHits` (struct)
- `Algolia.SearchForFacetValuesResults` (struct)
- `Algolia.SearchForFacetValuesResults.FacetHits` (struct)
- `Algolia.SearchForFacets` (struct)
- `Algolia.SearchForFacets.AdvancedSyntaxFeatures` (enum)
- `Algolia.SearchForFacets.AlternativesAsExact` (enum)
- `Algolia.SearchForFacets.AttributeCriteriaComputedBy` (enum)
- `Algolia.SearchForFacets.ExactOnSingleWordQuery` (enum)
- `Algolia.SearchForFacets.Mode` (enum)
- `Algolia.SearchForFacets.NaturalLanguages` (enum)
- `Algolia.SearchForFacets.QueryLanguages` (enum)
- `Algolia.SearchForFacets.QueryType` (enum)
- `Algolia.SearchForFacets.RemoveWordsIfNoResults` (enum)
- `Algolia.SearchForFacets.TypeValue` (enum)
- `Algolia.SearchForHits` (struct)
- `Algolia.SearchForHits.AdvancedSyntaxFeatures` (enum)
- `Algolia.SearchForHits.AlternativesAsExact` (enum)
- `Algolia.SearchForHits.AttributeCriteriaComputedBy` (enum)
- `Algolia.SearchForHits.ExactOnSingleWordQuery` (enum)
- `Algolia.SearchForHits.Mode` (enum)
- `Algolia.SearchForHits.NaturalLanguages` (enum)
- `Algolia.SearchForHits.QueryLanguages` (enum)
- `Algolia.SearchForHits.QueryType` (enum)
- `Algolia.SearchForHits.RemoveWordsIfNoResults` (enum)
- `Algolia.SearchForHits.TypeValue` (enum)
- `Algolia.SearchParams` (enum)
- `Algolia.SearchParamsObject` (struct)
- `Algolia.SearchParamsObject.AdvancedSyntaxFeatures` (enum)
- `Algolia.SearchParamsObject.AlternativesAsExact` (enum)
- `Algolia.SearchParamsObject.AttributeCriteriaComputedBy` (enum)
- `Algolia.SearchParamsObject.ExactOnSingleWordQuery` (enum)
- `Algolia.SearchParamsObject.Mode` (enum)
- `Algolia.SearchParamsObject.NaturalLanguages` (enum)
- `Algolia.SearchParamsObject.QueryLanguages` (enum)
- `Algolia.SearchParamsObject.QueryType` (enum)
- `Algolia.SearchParamsObject.RemoveWordsIfNoResults` (enum)
- `Algolia.SearchParamsString` (struct)
- `Algolia.SearchQuery` (enum)
- `Algolia.SearchResponse` (struct)
- `Algolia.SearchResponse.Exhaustive` (struct)
- `Algolia.SearchResponse.FacetsStats` (struct)
- `Algolia.SearchResponse.Redirect` (struct)
- `Algolia.SearchResponsePartial` (struct)
- `Algolia.SearchResponsePartial.Exhaustive` (struct)
- `Algolia.SearchResponsePartial.FacetsStats` (struct)
- `Algolia.SearchResponsePartial.Redirect` (struct)
- `Algolia.SearchResult` (enum)
- `Algolia.SearchResultsItem` (struct)
- `Algolia.SearchResultsItem.Exhaustive` (struct)
- `Algolia.SearchResultsItem.FacetsStats` (struct)
- `Algolia.SearchResultsItem.Redirect` (struct)
- `Algolia.SearchSynonymsResponse` (struct)
- `Algolia.SemanticSearch` (struct)
- `Algolia.SettingsResponse` (struct)
- `Algolia.SettingsResponse.AdvancedSyntaxFeatures` (enum)
- `Algolia.SettingsResponse.AlternativesAsExact` (enum)
- `Algolia.SettingsResponse.AttributeCriteriaComputedBy` (enum)
- `Algolia.SettingsResponse.ExactOnSingleWordQuery` (enum)
- `Algolia.SettingsResponse.IndexLanguages` (enum)
- `Algolia.SettingsResponse.Mode` (enum)
- `Algolia.SettingsResponse.QueryLanguages` (enum)
- `Algolia.SettingsResponse.QueryType` (enum)
- `Algolia.SettingsResponse.RemoveWordsIfNoResults` (enum)
- `Algolia.SnippetResult` (enum)
- `Algolia.SnippetResultOption` (struct)
- `Algolia.SnippetResultOption.MatchLevel` (enum)
- `Algolia.Source` (struct)
- `Algolia.StandardEntries` (struct)
- `Algolia.SynonymHit` (struct)
- `Algolia.SynonymHit.TypeValue` (enum)
- `Algolia.TagFilters` (enum)
- `Algolia.TimeRange` (struct)
- `Algolia.TrendingFacetHit` (struct)
- `Algolia.TrendingFacetsQuery` (struct)
- `Algolia.TrendingFacetsQuery.Model` (enum)
- `Algolia.TrendingItemsQuery` (struct)
- `Algolia.TrendingItemsQuery.Model` (enum)
- `Algolia.TypoTolerance` (enum)
- `Algolia.TypoTolerance.Choice` (enum)
- `Algolia.UpdatedAtResponse` (struct)
- `Algolia.UserId` (struct)
- `Algolia.Value` (struct)
- `Algolia.Value.SortRemainingBy` (enum)
- `Algolia.Widgets` (struct)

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
