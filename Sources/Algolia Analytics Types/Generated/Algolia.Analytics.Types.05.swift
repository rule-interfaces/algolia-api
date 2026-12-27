public import JSON
public import JSON_Macros

extension Algolia.Analytics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetTopFilterForAttributeResponse: Hashable, Sendable, JSON.Coded {
        public var values: [Algolia.Analytics.GetTopFilterForAttribute]

        public init(values: [Algolia.Analytics.GetTopFilterForAttribute]) {
            self.values = values
        }
    }
}
