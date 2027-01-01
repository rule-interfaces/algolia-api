public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompositionPassthroughBehavior: Hashable, Sendable, JSON.Coded {
        public var passthrough: Algolia.Passthrough

        @inline(never)
        public init(passthrough: Algolia.Passthrough) {
            self.passthrough = passthrough
        }
    }
}
