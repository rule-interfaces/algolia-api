public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllowedDomainListResponse: Hashable, Sendable, JSON.Coded {
        public var domains: [Algolia.Agent.Studio.AllowedDomainResponse]

        public init(domains: [Algolia.Agent.Studio.AllowedDomainResponse]) {
            self.domains = domains
        }
    }
}
