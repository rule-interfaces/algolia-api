#if (os(macOS) || os(Linux)) && !DEBUG
    import Algolia_Agent_Studio
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AlgoliaAgentStudioContracts.API.V1.Agents.AllowedDomains.Bulk.Create.route", expected: 3) {
                Benchmark.consume(AlgoliaAgentStudioContracts.API.V1.Agents.AllowedDomains.Bulk.Create.route)
            }
            Self.record("AlgoliaAgentStudioContracts.API.V1.Agents.AllowedDomains.Bulk.Delete.route", expected: 3) {
                Benchmark.consume(AlgoliaAgentStudioContracts.API.V1.Agents.AllowedDomains.Bulk.Delete.route)
            }
            Self.record("AlgoliaAgentStudioContracts.API.V1.Agents.AllowedDomains.List.route", expected: 3) { Benchmark.consume(AlgoliaAgentStudioContracts.API.V1.Agents.AllowedDomains.List.route) }
            Self.record("AlgoliaAgentStudioContracts.API.V1.Agents.AllowedDomains.Create.route", expected: 3) {
                Benchmark.consume(AlgoliaAgentStudioContracts.API.V1.Agents.AllowedDomains.Create.route)
            }
            Self.record("AlgoliaAgentStudioContracts.API.V1.Agents.AllowedDomains.Get.route", expected: 3) { Benchmark.consume(AlgoliaAgentStudioContracts.API.V1.Agents.AllowedDomains.Get.route) }
            Self.record("AlgoliaAgentStudioContracts.API.V1.Agents.AllowedDomains.Delete.route", expected: 4) {
                Benchmark.consume(AlgoliaAgentStudioContracts.API.V1.Agents.AllowedDomains.Delete.route)
            }
            Self.record("AlgoliaAgentStudioContracts.API.V1.Agents.Cache.Delete.route", expected: 3) { Benchmark.consume(AlgoliaAgentStudioContracts.API.V1.Agents.Cache.Delete.route) }
            Self.record("AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.Export.List.route", expected: 3) {
                Benchmark.consume(AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.Export.List.route)
            }
            Self.record("AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.List.route", expected: 3) { Benchmark.consume(AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.List.route) }
            Self.record("AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.DeleteAgentIdQuery.route", expected: 3) {
                Benchmark.consume(AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.DeleteAgentIdQuery.route)
            }
            Self.record("AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.Get.route", expected: 4) { Benchmark.consume(AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.Get.route) }
            Self.record("AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.DeleteAgentIdConversationId.route", expected: 3) {
                Benchmark.consume(AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.DeleteAgentIdConversationId.route)
            }
            Self.record("AlgoliaAgentStudioContracts.API.V1.Agents.List.route", expected: 2) { Benchmark.consume(AlgoliaAgentStudioContracts.API.V1.Agents.List.route) }
            Self.record("AlgoliaAgentStudioContracts.API.V1.Agents.Create.route", expected: 2) { Benchmark.consume(AlgoliaAgentStudioContracts.API.V1.Agents.Create.route) }
            Self.record("AlgoliaAgentStudioContracts.API.V1.Agents.Get.route", expected: 2) { Benchmark.consume(AlgoliaAgentStudioContracts.API.V1.Agents.Get.route) }
            Self.record("AlgoliaAgentStudioContracts.API.V1.Agents.Update.route", expected: 2) { Benchmark.consume(AlgoliaAgentStudioContracts.API.V1.Agents.Update.route) }
            Self.record("AlgoliaAgentStudioContracts.API.V1.Agents.Delete.route", expected: 2) { Benchmark.consume(AlgoliaAgentStudioContracts.API.V1.Agents.Delete.route) }
            Self.record("AlgoliaAgentStudioContracts.API.V1.Agents.Completions.route", expected: 3) { Benchmark.consume(AlgoliaAgentStudioContracts.API.V1.Agents.Completions.route) }
            Self.record("AlgoliaAgentStudioContracts.API.V1.Agents.CompletionsStream.route", expected: 3) { Benchmark.consume(AlgoliaAgentStudioContracts.API.V1.Agents.CompletionsStream.route) }
            Self.record("AlgoliaAgentStudioContracts.API.V1.Agents.Publish.route", expected: 3) { Benchmark.consume(AlgoliaAgentStudioContracts.API.V1.Agents.Publish.route) }
            Self.record("AlgoliaAgentStudioContracts.API.V1.Agents.Tasks.route", expected: 3) { Benchmark.consume(AlgoliaAgentStudioContracts.API.V1.Agents.Tasks.route) }
            Self.record("AlgoliaAgentStudioContracts.API.V1.Agents.Unpublish.route", expected: 3) { Benchmark.consume(AlgoliaAgentStudioContracts.API.V1.Agents.Unpublish.route) }
            Self.record("AlgoliaAgentStudioContracts.API.V1.Configuration.ConversationUsage.Get.route", expected: 3) {
                Benchmark.consume(AlgoliaAgentStudioContracts.API.V1.Configuration.ConversationUsage.Get.route)
            }
            Self.record("AlgoliaAgentStudioContracts.API.V1.Configuration.Get.route", expected: 2) { Benchmark.consume(AlgoliaAgentStudioContracts.API.V1.Configuration.Get.route) }
            Self.record("AlgoliaAgentStudioContracts.API.V1.Configuration.Update.route", expected: 2) { Benchmark.consume(AlgoliaAgentStudioContracts.API.V1.Configuration.Update.route) }
            Self.record("AlgoliaAgentStudioContracts.API.V1.Feedback.Create.route", expected: 2) { Benchmark.consume(AlgoliaAgentStudioContracts.API.V1.Feedback.Create.route) }
            Self.record("AlgoliaAgentStudioContracts.API.V1.Feedback.Update.route", expected: 2) { Benchmark.consume(AlgoliaAgentStudioContracts.API.V1.Feedback.Update.route) }
            Self.record("AlgoliaAgentStudioContracts.API.V1.Providers.Models.Get.route", expected: 2) { Benchmark.consume(AlgoliaAgentStudioContracts.API.V1.Providers.Models.Get.route) }
            Self.record("AlgoliaAgentStudioContracts.API.V1.Providers.Models.List.route", expected: 3) { Benchmark.consume(AlgoliaAgentStudioContracts.API.V1.Providers.Models.List.route) }
            Self.record("AlgoliaAgentStudioContracts.API.V1.Providers.List.route", expected: 2) { Benchmark.consume(AlgoliaAgentStudioContracts.API.V1.Providers.List.route) }
            Self.record("AlgoliaAgentStudioContracts.API.V1.Providers.Create.route", expected: 2) { Benchmark.consume(AlgoliaAgentStudioContracts.API.V1.Providers.Create.route) }
            Self.record("AlgoliaAgentStudioContracts.API.V1.Providers.Get.route", expected: 3) { Benchmark.consume(AlgoliaAgentStudioContracts.API.V1.Providers.Get.route) }
            Self.record("AlgoliaAgentStudioContracts.API.V1.Providers.Update.route", expected: 2) { Benchmark.consume(AlgoliaAgentStudioContracts.API.V1.Providers.Update.route) }
            Self.record("AlgoliaAgentStudioContracts.API.V1.Providers.Delete.route", expected: 2) { Benchmark.consume(AlgoliaAgentStudioContracts.API.V1.Providers.Delete.route) }
            Self.record("AlgoliaAgentStudioContracts.API.V1.SecretKeys.List.route", expected: 2) { Benchmark.consume(AlgoliaAgentStudioContracts.API.V1.SecretKeys.List.route) }
            Self.record("AlgoliaAgentStudioContracts.API.V1.SecretKeys.Create.route", expected: 2) { Benchmark.consume(AlgoliaAgentStudioContracts.API.V1.SecretKeys.Create.route) }
            Self.record("AlgoliaAgentStudioContracts.API.V1.SecretKeys.Get.route", expected: 2) { Benchmark.consume(AlgoliaAgentStudioContracts.API.V1.SecretKeys.Get.route) }
            Self.record("AlgoliaAgentStudioContracts.API.V1.SecretKeys.Update.route", expected: 2) { Benchmark.consume(AlgoliaAgentStudioContracts.API.V1.SecretKeys.Update.route) }
            Self.record("AlgoliaAgentStudioContracts.API.V1.SecretKeys.Delete.route", expected: 2) { Benchmark.consume(AlgoliaAgentStudioContracts.API.V1.SecretKeys.Delete.route) }
            Self.record("AlgoliaAgentStudioContracts.API.V1.Unstable.Context.Compact.Create.route", expected: 2) {
                Benchmark.consume(AlgoliaAgentStudioContracts.API.V1.Unstable.Context.Compact.Create.route)
            }
            Self.record("AlgoliaAgentStudioContracts.API.V1.Unstable.Context.Trim.Create.route", expected: 2) {
                Benchmark.consume(AlgoliaAgentStudioContracts.API.V1.Unstable.Context.Trim.Create.route)
            }
            Self.record("AlgoliaAgentStudioContracts.API.V1.UserData.Get.route", expected: 2) { Benchmark.consume(AlgoliaAgentStudioContracts.API.V1.UserData.Get.route) }
            Self.record("AlgoliaAgentStudioContracts.API.V1.UserData.Delete.route", expected: 2) { Benchmark.consume(AlgoliaAgentStudioContracts.API.V1.UserData.Delete.route) }
        }
    }
#endif
