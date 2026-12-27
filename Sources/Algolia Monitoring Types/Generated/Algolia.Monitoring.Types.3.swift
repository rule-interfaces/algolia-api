public import JSON
public import JSON_Macros

extension Algolia.Monitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProbesMetric: Hashable, Sendable, JSON.Coded {
        public var t: Int64?
        public var v: Int64?

        public init(t: Int64? = nil, v: Int64? = nil) {
            self.t = t
            self.v = v
        }
    }
}
