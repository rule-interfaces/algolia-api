public import JSON
public import JSON_Macros

extension Algolia.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BigCommerceChannel: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var currencies: [String]?

        public init(id: Int64, currencies: [String]? = nil) {
            self.id = id
            self.currencies = currencies
        }
    }
}
