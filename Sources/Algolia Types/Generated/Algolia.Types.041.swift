public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Source: Hashable, Sendable, JSON.Coded {
        public var source: String
        public var description: String?

        public init(source: String, description: String? = nil) {
            self.source = source
            self.description = description
        }
    }
}
