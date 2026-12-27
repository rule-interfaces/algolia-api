public import JSON
public import JSON_Macros

extension Algolia.Analytics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetTopFilterAttribute: Hashable, Sendable, JSON.Coded {
        public var attribute: String
        public var count: Int64

        public init(attribute: String, count: Int64) {
            self.attribute = attribute
            self.count = count
        }
    }
}
