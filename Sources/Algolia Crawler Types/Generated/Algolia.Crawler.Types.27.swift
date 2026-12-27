public import JSON
public import JSON_Macros

extension Algolia.Crawler {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WaitTime: Hashable, Sendable, JSON.Coded {
        public var min: Int64?
        public var max: Int64?

        public init(min: Int64? = nil, max: Int64? = nil) {
            self.min = min
            self.max = max
        }
    }
}
