public import JSON
public import JSON_Macros

extension Algolia.Analytics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetTopFilterForAttribute: Hashable, Sendable, JSON.Coded {
        public var attribute: String
        public var `operator`: String
        public var value: String
        public var count: Int64

        public init(attribute: String, operator: String, value: String, count: Int64) {
            self.attribute = attribute
            self.`operator` = `operator`
            self.value = value
            self.count = count
        }
    }
}
