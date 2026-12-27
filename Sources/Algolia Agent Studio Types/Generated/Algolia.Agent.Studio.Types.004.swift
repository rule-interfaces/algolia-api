import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaginatedConversationsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Algolia.Agent.Studio.ConversationBaseResponse]
        public var pagination: Algolia.Agent.Studio.PaginationMetadata
        @Named("analyticsDegraded")
        public var analyticsDegraded: Bool?

        public init(data: [Algolia.Agent.Studio.ConversationBaseResponse], pagination: Algolia.Agent.Studio.PaginationMetadata, analyticsDegraded: Bool? = nil) {
            self.data = data
            self.pagination = pagination
            self.analyticsDegraded = analyticsDegraded
        }
    }
}
