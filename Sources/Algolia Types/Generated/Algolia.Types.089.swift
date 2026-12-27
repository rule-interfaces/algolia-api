public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompositionPassthroughBehavior: Hashable, Sendable, JSON.Coded {
        public var passthrough: Algolia.Passthrough

        public init(passthrough: Algolia.Passthrough) {
            self.passthrough = passthrough
        }
    }
}
