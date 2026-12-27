public import Algolia_Crawler_Types

extension Algolia.Crawler.Path.V1.Crawlers.Item.Urls {
    public struct Crawl: Sendable {
        package let contract: AlgoliaCrawlerContracts.API
        package let id: String
    }
}

extension Algolia.Crawler.Path.V1.Crawlers.Item.Urls {
    public var crawl: Algolia.Crawler.Path.V1.Crawlers.Item.Urls.Crawl { .init(contract: contract, id: id) }
}

extension Algolia.Crawler.Path.V1.Crawlers.Item.Urls.Crawl {
    public func create(urls: [String], save: Bool? = nil) async throws(Algolia.Crawler.Failure) -> AlgoliaCrawlerContracts.API.V1.Crawlers.Urls.Crawl.Reply.Create {
        try await self.contract.v1.crawlers.urls.crawl.create(id: self.id, AlgoliaCrawlerContracts.API.V1.Crawlers.Urls.Crawl.Request.Create(urls: urls, save: save))
    }
}
