public import JSON
public import JSON_Macros

extension Algolia.Crawler {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Facets: Hashable, Sendable, JSON.Coded {
        public var order: [String]?

        public init(order: [String]? = nil) {
            self.order = order
        }
    }
}
