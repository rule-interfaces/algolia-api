import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HitMetadata: Hashable, Sendable, JSON.Coded {
        @Named("_injectedItemKey")
        public var injectedItemKey: String?
        @Rest
        public var additional: [String: JSON]

        public init(injectedItemKey: String? = nil, additional: [String: JSON] = [:]) {
            self.injectedItemKey = injectedItemKey
            self.additional = additional
        }
    }
}
