public import JSON
public import JSON_Macros

extension Algolia.Analytics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmptySearch: Hashable, Sendable, JSON.Coded {
        public var exclude: Bool?

        public init(exclude: Bool? = nil) {
            self.exclude = exclude
        }
    }
}
