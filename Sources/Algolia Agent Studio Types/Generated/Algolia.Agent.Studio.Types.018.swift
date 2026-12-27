public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaginatedSecretKeysResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Algolia.Agent.Studio.SecretKeyResponse]
        public var pagination: Algolia.Agent.Studio.PaginationMetadata

        public init(data: [Algolia.Agent.Studio.SecretKeyResponse], pagination: Algolia.Agent.Studio.PaginationMetadata) {
            self.data = data
            self.pagination = pagination
        }
    }
}
