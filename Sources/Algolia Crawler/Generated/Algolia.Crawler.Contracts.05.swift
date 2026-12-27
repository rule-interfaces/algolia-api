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

extension AlgoliaCrawlerContracts.API.V1.Crawlers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CrawlRuns: CrawlRuns.Interface, Sendable {
        public protocol Interface {
            func list(
                id: String,
                _ query: AlgoliaCrawlerContracts.API.V1.Crawlers.CrawlRuns.Request.ListQuery
            ) async throws(Algolia.Crawler.Failure) -> AlgoliaCrawlerContracts.API.V1.Crawlers.CrawlRuns.Reply.List
        }
    }
}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.CrawlRuns: HTTP.Interface {}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.CrawlRuns.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/1/crawlers"
        \.id
        "crawl_runs"
        HTTP.Query.form(AlgoliaCrawlerContracts.API.V1.Crawlers.CrawlRuns.Request.ListQuery.self)
    }
}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.CrawlRuns {
    public enum Request {}
}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.CrawlRuns.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var from: String?
        public var until: String?
        public var status: AlgoliaCrawlerContracts.API.V1.Crawlers.CrawlRuns.Request.ListQuery.Status?
        public var limit: Int64?
        public var offset: Int64?
        public var order: AlgoliaCrawlerContracts.API.V1.Crawlers.CrawlRuns.Request.ListQuery.Order?

        public init(
            from: String? = nil,
            until: String? = nil,
            status: AlgoliaCrawlerContracts.API.V1.Crawlers.CrawlRuns.Request.ListQuery.Status? = nil,
            limit: Int64? = nil,
            offset: Int64? = nil,
            order: AlgoliaCrawlerContracts.API.V1.Crawlers.CrawlRuns.Request.ListQuery.Order? = nil
        ) {
            self.from = from
            self.until = until
            self.status = status
            self.limit = limit
            self.offset = offset
            self.order = order
        }
    }
}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.CrawlRuns {
    public enum Reply {}
}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.CrawlRuns.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var logs: [AlgoliaCrawlerContracts.API.V1.Crawlers.CrawlRuns.Reply.List.Logs]
        public var meta: AlgoliaCrawlerContracts.API.V1.Crawlers.CrawlRuns.Reply.List.Meta

        public init(logs: [AlgoliaCrawlerContracts.API.V1.Crawlers.CrawlRuns.Reply.List.Logs], meta: AlgoliaCrawlerContracts.API.V1.Crawlers.CrawlRuns.Reply.List.Meta) {
            self.logs = logs
            self.meta = meta
        }
    }
}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.CrawlRuns.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.CrawlRuns.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.CrawlRuns.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case done = "DONE"
        case skipped = "SKIPPED"
        case failed = "FAILED"
    }
}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.CrawlRuns.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc = "ASC"
        case desc = "DESC"
    }
}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.CrawlRuns.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Logs: Hashable, Sendable, JSON.Coded {
        public var id: String?
        @Named("configId")
        public var configId: String?
        @Named("reindexId")
        public var reindexId: String?
        @Named("fileSizeBytes")
        public var fileSizeBytes: Int64?
        @Named("uncompressedSizeBytes")
        public var uncompressedSizeBytes: Int64?
        @Named("crawlStartedAt")
        public var crawlStartedAt: String?
        @Named("crawlCompletedAt")
        public var crawlCompletedAt: String?
        @Named("fileCreatedAt")
        public var fileCreatedAt: String?
        @Named("expiresAt")
        public var expiresAt: String?
        public var status: String?
        @Named("accessCount")
        public var accessCount: Int64?
        @Named("lastAccessedAt")
        public var lastAccessedAt: String?
        @Named("urlsDone")
        public var urlsDone: Int64?
        @Named("urlsSkipped")
        public var urlsSkipped: Int64?
        @Named("urlsFailed")
        public var urlsFailed: Int64?

        public init(
            id: String? = nil,
            configId: String? = nil,
            reindexId: String? = nil,
            fileSizeBytes: Int64? = nil,
            uncompressedSizeBytes: Int64? = nil,
            crawlStartedAt: String? = nil,
            crawlCompletedAt: String? = nil,
            fileCreatedAt: String? = nil,
            expiresAt: String? = nil,
            status: String? = nil,
            accessCount: Int64? = nil,
            lastAccessedAt: String? = nil,
            urlsDone: Int64? = nil,
            urlsSkipped: Int64? = nil,
            urlsFailed: Int64? = nil
        ) {
            self.id = id
            self.configId = configId
            self.reindexId = reindexId
            self.fileSizeBytes = fileSizeBytes
            self.uncompressedSizeBytes = uncompressedSizeBytes
            self.crawlStartedAt = crawlStartedAt
            self.crawlCompletedAt = crawlCompletedAt
            self.fileCreatedAt = fileCreatedAt
            self.expiresAt = expiresAt
            self.status = status
            self.accessCount = accessCount
            self.lastAccessedAt = lastAccessedAt
            self.urlsDone = urlsDone
            self.urlsSkipped = urlsSkipped
            self.urlsFailed = urlsFailed
        }
    }
}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.CrawlRuns.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        public var total: Int64?

        public init(total: Int64? = nil) {
            self.total = total
        }
    }
}
