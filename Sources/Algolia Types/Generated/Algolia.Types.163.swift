public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InjectedItemExternalSource: Hashable, Sendable, JSON.Coded {
        public var external: Algolia.InjectedItemExternal

        public init(external: Algolia.InjectedItemExternal) {
            self.external = external
        }
    }
}
