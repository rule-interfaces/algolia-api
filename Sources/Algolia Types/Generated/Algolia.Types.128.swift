public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GlobalRequestScope: Hashable, Sendable, JSON.Coded {
        public var global: Bool

        public init(global: Bool) {
            self.global = global
        }
    }
}
