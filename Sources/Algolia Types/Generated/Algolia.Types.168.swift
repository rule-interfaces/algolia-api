public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InjectionMainSearch: Hashable, Sendable, JSON.Coded {
        public var index: String
        public var params: Algolia.MainInjectionQueryParameters?

        @inline(never)
        public init(index: String, params: Algolia.MainInjectionQueryParameters? = nil) {
            self.index = index
            self.params = params
        }
    }
}
