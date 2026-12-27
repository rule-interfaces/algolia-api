public import JSON
public import JSON_Macros

extension Algolia.Crawler {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExtraParameters: Hashable, Sendable, JSON.Coded {
        public var resource: String?

        public init(resource: String? = nil) {
            self.resource = resource
        }
    }
}
