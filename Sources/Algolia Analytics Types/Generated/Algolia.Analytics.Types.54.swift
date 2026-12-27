public import JSON
public import JSON_Macros

extension Algolia.Analytics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetTopFiltersNoResultsValue: Hashable, Sendable, JSON.Coded {
        public var attribute: String
        public var `operator`: String
        public var value: String

        public init(attribute: String, operator: String, value: String) {
            self.attribute = attribute
            self.`operator` = `operator`
            self.value = value
        }
    }
}
