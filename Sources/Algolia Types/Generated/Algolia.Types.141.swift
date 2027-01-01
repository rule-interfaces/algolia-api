import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PassthroughExternalProviderSource: Hashable, Sendable, JSON.Coded {
        @Named("externalProvider")
        public var externalProvider: Algolia.PassthroughExternalProvider

        @inline(never)
        public init(externalProvider: Algolia.PassthroughExternalProvider) {
            self.externalProvider = externalProvider
        }
    }
}
