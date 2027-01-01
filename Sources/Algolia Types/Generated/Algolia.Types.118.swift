public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Passthrough: Hashable, Sendable, JSON.Coded {
        public var source: Algolia.PassthroughExternalProviderSource

        @inline(never)
        public init(source: Algolia.PassthroughExternalProviderSource) {
            self.source = source
        }
    }
}
