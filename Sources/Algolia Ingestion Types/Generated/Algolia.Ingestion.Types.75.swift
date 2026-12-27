public import JSON
public import JSON_Macros

extension Algolia.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommercetoolsCustomFields: Hashable, Sendable, JSON.Coded {
        public var inventory: [String]?
        public var price: [String]?
        public var category: [String]?

        public init(inventory: [String]? = nil, price: [String]? = nil, category: [String]? = nil) {
            self.inventory = inventory
            self.price = price
            self.category = category
        }
    }
}
