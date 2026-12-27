import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InjectedItemExternalProviderSource: Hashable, Sendable, JSON.Coded {
        @Named("externalProvider")
        public var externalProvider: Algolia.InjectedItemExternalProvider

        public init(externalProvider: Algolia.InjectedItemExternalProvider) {
            self.externalProvider = externalProvider
        }
    }
}
