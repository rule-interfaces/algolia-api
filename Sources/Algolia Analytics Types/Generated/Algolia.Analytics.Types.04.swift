public import JSON
public import JSON_Macros

extension Algolia.Analytics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetTopFilterAttributesResponse: Hashable, Sendable, JSON.Coded {
        public var attributes: [Algolia.Analytics.GetTopFilterAttribute]

        public init(attributes: [Algolia.Analytics.GetTopFilterAttribute]) {
            self.attributes = attributes
        }
    }
}
