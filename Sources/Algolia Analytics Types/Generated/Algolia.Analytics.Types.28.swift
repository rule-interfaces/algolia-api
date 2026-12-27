public import JSON
public import JSON_Macros

extension Algolia.Analytics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateMetric: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var dimension: String?

        public init(name: String, dimension: String? = nil) {
            self.name = name
            self.dimension = dimension
        }
    }
}
