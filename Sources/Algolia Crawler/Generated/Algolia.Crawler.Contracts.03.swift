public import Algolia_Crawler_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AlgoliaCrawlerContracts.API.V1.Crawlers.Stats {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Urls: Urls.Interface, Sendable {
        public protocol Interface {
            func get(id: String) async throws(Algolia.Crawler.Failure) -> AlgoliaCrawlerContracts.API.V1.Crawlers.Stats.Urls.Reply.Get
        }
    }
}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.Stats.Urls: HTTP.Interface {}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.Stats.Urls.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/1/crawlers"
        \.id
        "stats/urls"
    }
}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.Stats.Urls {
    public enum Reply {}
}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.Stats.Urls.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var data: [Algolia.Crawler.UrlsCrawledGroup]

        public init(count: Int64, data: [Algolia.Crawler.UrlsCrawledGroup]) {
            self.count = count
            self.data = data
        }
    }
}
