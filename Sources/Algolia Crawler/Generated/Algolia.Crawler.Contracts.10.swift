public import Algolia_Crawler_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AlgoliaCrawlerContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Crawlers: Crawlers.Interface, Sendable {
        public protocol Interface {
            var urls: AlgoliaCrawlerContracts.API.V1.Crawlers.Urls { get }
            var stats: AlgoliaCrawlerContracts.API.V1.Crawlers.Stats { get }
            var crawlRuns: AlgoliaCrawlerContracts.API.V1.Crawlers.CrawlRuns { get }
            var download: AlgoliaCrawlerContracts.API.V1.Crawlers.Download { get }
            var config: AlgoliaCrawlerContracts.API.V1.Crawlers.Config { get }
            var tasks: AlgoliaCrawlerContracts.API.V1.Crawlers.Tasks { get }
            func list(_ query: AlgoliaCrawlerContracts.API.V1.Crawlers.Request.ListQuery) async throws(Algolia.Crawler.Failure) -> Algolia.Crawler.CrawlersResponse
            func create(_ request: AlgoliaCrawlerContracts.API.V1.Crawlers.Request.Create) async throws(Algolia.Crawler.Failure) -> AlgoliaCrawlerContracts.API.V1.Crawlers.Reply.Create
            func get(id: String, _ query: AlgoliaCrawlerContracts.API.V1.Crawlers.Request.GetQuery) async throws(Algolia.Crawler.Failure) -> Algolia.Crawler.GetCrawlerResponse
            func update(id: String, _ request: AlgoliaCrawlerContracts.API.V1.Crawlers.Request.Update) async throws(Algolia.Crawler.Failure) -> AlgoliaCrawlerContracts.API.V1.Crawlers.Reply.Update
            func delete(id: String) async throws(Algolia.Crawler.Failure) -> AlgoliaCrawlerContracts.API.V1.Crawlers.Reply.Delete
            func run(id: String) async throws(Algolia.Crawler.Failure) -> AlgoliaCrawlerContracts.API.V1.Crawlers.Reply.Run
            func pause(id: String) async throws(Algolia.Crawler.Failure) -> AlgoliaCrawlerContracts.API.V1.Crawlers.Reply.Pause
            func reindex(id: String) async throws(Algolia.Crawler.Failure) -> AlgoliaCrawlerContracts.API.V1.Crawlers.Reply.Reindex
            func test(id: String, _ request: AlgoliaCrawlerContracts.API.V1.Crawlers.Request.Test) async throws(Algolia.Crawler.Failure) -> AlgoliaCrawlerContracts.API.V1.Crawlers.Reply.Test
            func deleteRuns(id: String, _ request: [String]) async throws(Algolia.Crawler.Failure) -> [String]
        }
    }
}

extension AlgoliaCrawlerContracts.API.V1.Crawlers: HTTP.Interface {}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/1/crawlers"
        HTTP.Query.form(AlgoliaCrawlerContracts.API.V1.Crawlers.Request.ListQuery.self)
    }
}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/1/crawlers"
        HTTP.Body.json(AlgoliaCrawlerContracts.API.V1.Crawlers.Request.Create.self)
    }
}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/1/crawlers"
        \.id
        HTTP.Query.form(AlgoliaCrawlerContracts.API.V1.Crawlers.Request.GetQuery.self)
    }
}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/1/crawlers"
        \.id
        HTTP.Body.json(AlgoliaCrawlerContracts.API.V1.Crawlers.Request.Update.self)
    }
}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/1/crawlers"
        \.id
    }
}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/1/crawlers"
        \.id
        "run"
    }
}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.Pause: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/1/crawlers"
        \.id
        "pause"
    }
}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.Reindex: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/1/crawlers"
        \.id
        "reindex"
    }
}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.Test: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/1/crawlers"
        \.id
        "test"
        HTTP.Body.json(AlgoliaCrawlerContracts.API.V1.Crawlers.Request.Test.self)
    }
}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.DeleteRuns: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/1/crawlers"
        \.id
        "delete_runs"
        HTTP.Body.json([String].self)
    }
}

extension AlgoliaCrawlerContracts.API.V1.Crawlers {
    public enum Request {}
}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("itemsPerPage")
        public var itemsPerPage: Int64?
        public var page: Int64?
        public var name: String?
        @Named("appID")
        public var appId: String?

        public init(itemsPerPage: Int64? = nil, page: Int64? = nil, name: String? = nil, appId: String? = nil) {
            self.itemsPerPage = itemsPerPage
            self.page = page
            self.name = name
            self.appId = appId
        }
    }
}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var config: Algolia.Crawler.Configuration

        public init(name: String, config: Algolia.Crawler.Configuration) {
            self.name = name
            self.config = config
        }
    }
}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("withConfig")
        public var withConfig: Bool?

        public init(withConfig: Bool? = nil) {
            self.withConfig = withConfig
        }
    }
}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var config: Algolia.Crawler.Configuration?

        public init(name: String? = nil, config: Algolia.Crawler.Configuration? = nil) {
            self.name = name
            self.config = config
        }
    }
}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Test: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var config: Algolia.Crawler.PartialConfig?

        public init(url: String, config: Algolia.Crawler.PartialConfig? = nil) {
            self.url = url
            self.config = config
        }
    }
}

extension AlgoliaCrawlerContracts.API.V1.Crawlers {
    public enum Reply {}
}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("taskId")
        public var taskId: String

        public init(taskId: String) {
            self.taskId = taskId
        }
    }
}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("taskId")
        public var taskId: String

        public init(taskId: String) {
            self.taskId = taskId
        }
    }
}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Run: Hashable, Sendable, JSON.Coded {
        @Named("taskId")
        public var taskId: String

        public init(taskId: String) {
            self.taskId = taskId
        }
    }
}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pause: Hashable, Sendable, JSON.Coded {
        @Named("taskId")
        public var taskId: String

        public init(taskId: String) {
            self.taskId = taskId
        }
    }
}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reindex: Hashable, Sendable, JSON.Coded {
        @Named("taskId")
        public var taskId: String

        public init(taskId: String) {
            self.taskId = taskId
        }
    }
}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Test: Hashable, Sendable, JSON.Coded {
        @Named("startDate")
        public var startDate: String
        @Named("endDate")
        public var endDate: String
        public var logs: [[String]]
        public var records: [AlgoliaCrawlerContracts.API.V1.Crawlers.Reply.Test.Records]
        public var links: [String]
        @Named("externalData")
        public var externalData: JSON?
        public var error: AlgoliaCrawlerContracts.API.V1.Crawlers.Reply.Test.Error?

        public init(
            startDate: String,
            endDate: String,
            logs: [[String]],
            records: [AlgoliaCrawlerContracts.API.V1.Crawlers.Reply.Test.Records],
            links: [String],
            externalData: JSON? = nil,
            error: AlgoliaCrawlerContracts.API.V1.Crawlers.Reply.Test.Error? = nil
        ) {
            self.startDate = startDate
            self.endDate = endDate
            self.logs = logs
            self.records = records
            self.links = links
            self.externalData = externalData
            self.error = error
        }
    }
}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.Reply.Test.Records {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecordsPerExtractor: Hashable, Sendable, JSON.Coded {
        public var index: Double?
        public var type: String?
        public var records: [JSON]?

        public init(index: Double? = nil, type: String? = nil, records: [JSON]? = nil) {
            self.index = index
            self.type = type
            self.records = records
        }
    }
}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.Reply.Test {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Records: Hashable, Sendable, JSON.Coded {
        @Named("indexName")
        public var indexName: String?
        public var records: [JSON]?
        @Named("recordsPerExtractor")
        public var recordsPerExtractor: [AlgoliaCrawlerContracts.API.V1.Crawlers.Reply.Test.Records.RecordsPerExtractor]?

        public init(indexName: String? = nil, records: [JSON]? = nil, recordsPerExtractor: [AlgoliaCrawlerContracts.API.V1.Crawlers.Reply.Test.Records.RecordsPerExtractor]? = nil) {
            self.indexName = indexName
            self.records = records
            self.recordsPerExtractor = recordsPerExtractor
        }
    }
}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.Reply.Test {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Error: Hashable, Sendable, JSON.Coded {
        public var code: String?
        public var message: String?

        public init(code: String? = nil, message: String? = nil) {
            self.code = code
            self.message = message
        }
    }
}
