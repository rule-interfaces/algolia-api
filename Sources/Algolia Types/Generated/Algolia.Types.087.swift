public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompositionInjectionBehavior: Hashable, Sendable, JSON.Coded {
        public var injection: Algolia.Injection

        public init(injection: Algolia.Injection) {
            self.injection = injection
        }
    }
}
