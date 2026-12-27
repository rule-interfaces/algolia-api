public import Algolia_Crawler_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AlgoliaCrawlerContracts.API.V1.Crawlers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tasks: Tasks.Interface, Sendable {
        public protocol Interface {
            func get(id: String, taskId: String) async throws(Algolia.Crawler.Failure) -> AlgoliaCrawlerContracts.API.V1.Crawlers.Tasks.Reply.Get
            func cancel(id: String, taskId: String) async throws(Algolia.Crawler.Failure)
        }
    }
}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.Tasks: HTTP.Interface {}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.Tasks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/1/crawlers"
        \.id
        "tasks"
        \.taskId
    }
}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.Tasks.Cancel: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/1/crawlers"
        \.id
        "tasks"
        \.taskId
        "cancel"
    }
}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.Tasks {
    public enum Reply {}
}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.Tasks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var pending: Bool

        public init(pending: Bool) {
            self.pending = pending
        }
    }
}
