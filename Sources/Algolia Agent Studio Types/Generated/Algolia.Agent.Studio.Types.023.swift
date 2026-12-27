import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationMetadata: Hashable, Sendable, JSON.Coded {
        @Named("cachedAt")
        public var cachedAt: String?

        public init(cachedAt: String? = nil) {
            self.cachedAt = cachedAt
        }
    }
}
