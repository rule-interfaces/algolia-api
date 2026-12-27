public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InjectedItemSearch: Hashable, Sendable, JSON.Coded {
        public var index: String
        public var params: Algolia.BaseInjectionQueryParameters?

        public init(index: String, params: Algolia.BaseInjectionQueryParameters? = nil) {
            self.index = index
            self.params = params
        }
    }
}
