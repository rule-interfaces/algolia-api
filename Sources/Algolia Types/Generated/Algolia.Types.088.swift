public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompositionMultifeedBehavior: Hashable, Sendable, JSON.Coded {
        public var multifeed: Algolia.Multifeed

        public init(multifeed: Algolia.Multifeed) {
            self.multifeed = multifeed
        }
    }
}
