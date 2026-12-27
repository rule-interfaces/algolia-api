public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Facets: Hashable, Sendable, JSON.Coded {
        public var order: [String]?
        @Rest
        public var additional: [String: JSON]

        public init(order: [String]? = nil, additional: [String: JSON] = [:]) {
            self.order = order
            self.additional = additional
        }
    }
}
