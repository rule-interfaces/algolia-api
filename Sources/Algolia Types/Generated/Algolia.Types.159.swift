public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InjectionMainSearchSource: Hashable, Sendable, JSON.Coded {
        public var search: Algolia.InjectionMainSearch

        public init(search: Algolia.InjectionMainSearch) {
            self.search = search
        }
    }
}
