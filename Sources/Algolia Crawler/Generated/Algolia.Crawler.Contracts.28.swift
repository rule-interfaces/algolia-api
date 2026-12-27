public import Algolia_Crawler_Types

extension Algolia.Crawler.Path.V1 {
    public struct Domains: Sendable {
        package let contract: AlgoliaCrawlerContracts.API
    }
}

extension Algolia.Crawler.Path.V1 {
    public var domains: Algolia.Crawler.Path.V1.Domains { .init(contract: contract) }
}

extension Algolia.Crawler.Path.V1.Domains {
    public func list(itemsPerPage: Int64? = nil, page: Int64? = nil, appId: String? = nil) async throws(Algolia.Crawler.Failure) -> Algolia.Crawler.DomainsResponse {
        try await self.contract.v1.domains.list(AlgoliaCrawlerContracts.API.V1.Domains.Request.ListQuery(itemsPerPage: itemsPerPage, page: page, appId: appId))
    }
}
