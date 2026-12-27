public import JSON
public import JSON_Macros

extension Algolia.Analytics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DistributionDefinition: Hashable, Sendable, JSON.Coded {
        public var kind: String
        public var bins: [Algolia.Analytics.BinEdge]
        public var domain: String?
        public var continuous: Bool?

        public init(kind: String, bins: [Algolia.Analytics.BinEdge], domain: String? = nil, continuous: Bool? = nil) {
            self.kind = kind
            self.bins = bins
            self.domain = domain
            self.continuous = continuous
        }
    }
}
