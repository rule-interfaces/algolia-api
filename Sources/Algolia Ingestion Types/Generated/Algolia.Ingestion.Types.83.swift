public import JSON
public import JSON_Macros

extension Algolia.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShopifyMarket: Hashable, Sendable, JSON.Coded {
        public var countries: [String]
        public var currencies: [String]
        public var locales: [String]

        public init(countries: [String], currencies: [String], locales: [String]) {
            self.countries = countries
            self.currencies = currencies
            self.locales = locales
        }
    }
}
