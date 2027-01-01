import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InjectionMainExternalProviderSource: Hashable, Sendable, JSON.Coded {
        @Named("externalProvider")
        public var externalProvider: Algolia.InjectionMainExternalProvider

        @inline(never)
        public init(externalProvider: Algolia.InjectionMainExternalProvider) {
            self.externalProvider = externalProvider
        }
    }
}
