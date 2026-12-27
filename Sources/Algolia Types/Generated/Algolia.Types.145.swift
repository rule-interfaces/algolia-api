import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResultsCompositionInfoResponse: Hashable, Sendable, JSON.Coded {
        @Named("injectedItems")
        public var injectedItems: [Algolia.ResultsInjectedItemInfoResponse]

        public init(injectedItems: [Algolia.ResultsInjectedItemInfoResponse]) {
            self.injectedItems = injectedItems
        }
    }
}
