public import Algolia_Crawler_Types
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AlgoliaCrawlerContracts.API.V1.Crawlers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Download: Download.Interface, Sendable {
        public protocol Interface {
            func get(id: String, logId: String) async throws(Algolia.Crawler.Failure) -> AlgoliaCrawlerContracts.API.V1.Crawlers.Download.Reply.Get
        }
    }
}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.Download: HTTP.Interface {}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.Download.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/1/crawlers/{}/tasks/{}")
        "api/1/crawlers"
        \.id
        \.logId
        "download"
    }
}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.Download {
    public enum Reply {}
}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.Download.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var file: String

        public init(file: String) {
            self.file = file
        }
    }
}
