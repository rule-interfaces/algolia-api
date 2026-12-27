public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InjectedItemSearchSource: Hashable, Sendable, JSON.Coded {
        public var search: Algolia.InjectedItemSearch

        public init(search: Algolia.InjectedItemSearch) {
            self.search = search
        }
    }
}
