#if (os(macOS) || os(Linux)) && !DEBUG
    import Algolia_Suggested_Actions
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AlgoliaSuggestedActionsContracts.API.V2.SuggestedActions.List.route", expected: 3) { Benchmark.consume(AlgoliaSuggestedActionsContracts.API.V2.SuggestedActions.List.route) }
            Self.record("AlgoliaSuggestedActionsContracts.API.V2.SuggestedActions.Create.route", expected: 3) {
                Benchmark.consume(AlgoliaSuggestedActionsContracts.API.V2.SuggestedActions.Create.route)
            }
            Self.record("AlgoliaSuggestedActionsContracts.API.V2.SuggestedActions.Get.route", expected: 3) { Benchmark.consume(AlgoliaSuggestedActionsContracts.API.V2.SuggestedActions.Get.route) }
            Self.record("AlgoliaSuggestedActionsContracts.API.V2.SuggestedActions.Dismiss.route", expected: 3) {
                Benchmark.consume(AlgoliaSuggestedActionsContracts.API.V2.SuggestedActions.Dismiss.route)
            }
            Self.record("AlgoliaSuggestedActionsContracts.API.V2.SuggestedActions.UndoDismiss.route", expected: 3) {
                Benchmark.consume(AlgoliaSuggestedActionsContracts.API.V2.SuggestedActions.UndoDismiss.route)
            }
            Self.record("AlgoliaSuggestedActionsContracts.API.V2.Goals.Suggestions.List.route", expected: 3) {
                Benchmark.consume(AlgoliaSuggestedActionsContracts.API.V2.Goals.Suggestions.List.route)
            }
            Self.record("AlgoliaSuggestedActionsContracts.API.V2.Goals.Suggestions.Replace.route", expected: 3) {
                Benchmark.consume(AlgoliaSuggestedActionsContracts.API.V2.Goals.Suggestions.Replace.route)
            }
            Self.record("AlgoliaSuggestedActionsContracts.API.V2.Goals.List.route", expected: 2) { Benchmark.consume(AlgoliaSuggestedActionsContracts.API.V2.Goals.List.route) }
            Self.record("AlgoliaSuggestedActionsContracts.API.V2.Goals.Create.route", expected: 2) { Benchmark.consume(AlgoliaSuggestedActionsContracts.API.V2.Goals.Create.route) }
            Self.record("AlgoliaSuggestedActionsContracts.API.V2.Goals.Get.route", expected: 2) { Benchmark.consume(AlgoliaSuggestedActionsContracts.API.V2.Goals.Get.route) }
            Self.record("AlgoliaSuggestedActionsContracts.API.V2.Goals.Update.route", expected: 2) { Benchmark.consume(AlgoliaSuggestedActionsContracts.API.V2.Goals.Update.route) }
            Self.record("AlgoliaSuggestedActionsContracts.API.V2.Goals.Delete.route", expected: 2) { Benchmark.consume(AlgoliaSuggestedActionsContracts.API.V2.Goals.Delete.route) }
        }
    }
#endif
