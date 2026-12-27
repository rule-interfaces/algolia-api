public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InjectionMain: Hashable, Sendable, JSON.Coded {
        public var source: Algolia.InjectionMainSource?

        public init(source: Algolia.InjectionMainSource? = nil) {
            self.source = source
        }
    }
}
