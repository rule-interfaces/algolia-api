public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimeRange: Hashable, Sendable, JSON.Coded {
        public var from: Int64?
        public var until: Int64?

        public init(from: Int64? = nil, until: Int64? = nil) {
            self.from = from
            self.until = until
        }
    }
}
