public import JSON
public import JSON_Macros

extension Algolia.Query.Suggestions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Facet: Hashable, Sendable, JSON.Coded {
        public var attribute: String?
        public var amount: Int64?

        public init(attribute: String? = nil, amount: Int64? = nil) {
            self.attribute = attribute
            self.amount = amount
        }
    }
}
