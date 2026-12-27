public import Algolia_Crawler_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AlgoliaCrawlerContracts.API.V1.Crawlers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Config: Config.Interface, Sendable {
        public protocol Interface {
            var versions: AlgoliaCrawlerContracts.API.V1.Crawlers.Config.Versions { get }
            func update(
                id: String,
                _ request: AlgoliaCrawlerContracts.API.V1.Crawlers.Config.Request.Update
            ) async throws(Algolia.Crawler.Failure) -> AlgoliaCrawlerContracts.API.V1.Crawlers.Config.Reply.Update
        }
    }
}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.Config: HTTP.Interface {}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.Config.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/1/crawlers"
        \.id
        "config"
        HTTP.Body.json(AlgoliaCrawlerContracts.API.V1.Crawlers.Config.Request.Update.self)
    }
}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.Config {
    public enum Request {}
}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.Config.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var actions: [Algolia.Crawler.Action]
        @Named("appId")
        public var appId: String
        @Named("rateLimit")
        public var rateLimit: Int64
        @Named("apiKey")
        public var apiKey: String?
        @Named("exclusionPatterns")
        public var exclusionPatterns: [String]?
        @Named("externalData")
        public var externalData: [String]?
        @Named("extraUrls")
        public var extraUrls: [String]?
        @Named("ignoreCanonicalTo")
        public var ignoreCanonicalTo: Algolia.Crawler.IgnoreCanonicalTo?
        @Named("ignoreNoFollowTo")
        public var ignoreNoFollowTo: Bool?
        @Named("ignoreNoIndex")
        public var ignoreNoIndex: Bool?
        @Named("ignorePaginationAttributes")
        public var ignorePaginationAttributes: Bool?
        @Named("ignoreQueryParams")
        public var ignoreQueryParams: [String]?
        @Named("ignoreRobotsTxtRules")
        public var ignoreRobotsTxtRules: Bool?
        @Named("indexPrefix")
        public var indexPrefix: String?
        @Named("initialIndexSettings")
        public var initialIndexSettings: [String: Algolia.Crawler.IndexSettings]?
        @Named("linkExtractor")
        public var linkExtractor: AlgoliaCrawlerContracts.API.V1.Crawlers.Config.Request.Update.LinkExtractor?
        public var login: Algolia.Crawler.Login?
        @Named("maxDepth")
        public var maxDepth: Int64?
        @Named("maxUrls")
        public var maxUrls: Int64?
        @Named("renderJavaScript")
        public var renderJavaScript: Algolia.Crawler.RenderJavaScript?
        @Named("requestOptions")
        public var requestOptions: Algolia.Crawler.RequestOptions?
        @Named("safetyChecks")
        public var safetyChecks: Algolia.Crawler.SafetyChecks?
        @Named("saveBackup")
        public var saveBackup: Bool?
        public var schedule: String?
        public var sitemaps: [String]?
        @Named("startUrls")
        public var startUrls: [String]?

        public init(
            actions: [Algolia.Crawler.Action],
            appId: String,
            rateLimit: Int64,
            apiKey: String? = nil,
            exclusionPatterns: [String]? = nil,
            externalData: [String]? = nil,
            extraUrls: [String]? = nil,
            ignoreCanonicalTo: Algolia.Crawler.IgnoreCanonicalTo? = nil,
            ignoreNoFollowTo: Bool? = nil,
            ignoreNoIndex: Bool? = nil,
            ignorePaginationAttributes: Bool? = nil,
            ignoreQueryParams: [String]? = nil,
            ignoreRobotsTxtRules: Bool? = nil,
            indexPrefix: String? = nil,
            initialIndexSettings: [String: Algolia.Crawler.IndexSettings]? = nil,
            linkExtractor: AlgoliaCrawlerContracts.API.V1.Crawlers.Config.Request.Update.LinkExtractor? = nil,
            login: Algolia.Crawler.Login? = nil,
            maxDepth: Int64? = nil,
            maxUrls: Int64? = nil,
            renderJavaScript: Algolia.Crawler.RenderJavaScript? = nil,
            requestOptions: Algolia.Crawler.RequestOptions? = nil,
            safetyChecks: Algolia.Crawler.SafetyChecks? = nil,
            saveBackup: Bool? = nil,
            schedule: String? = nil,
            sitemaps: [String]? = nil,
            startUrls: [String]? = nil
        ) {
            self.actions = actions
            self.appId = appId
            self.rateLimit = rateLimit
            self.apiKey = apiKey
            self.exclusionPatterns = exclusionPatterns
            self.externalData = externalData
            self.extraUrls = extraUrls
            self.ignoreCanonicalTo = ignoreCanonicalTo
            self.ignoreNoFollowTo = ignoreNoFollowTo
            self.ignoreNoIndex = ignoreNoIndex
            self.ignorePaginationAttributes = ignorePaginationAttributes
            self.ignoreQueryParams = ignoreQueryParams
            self.ignoreRobotsTxtRules = ignoreRobotsTxtRules
            self.indexPrefix = indexPrefix
            self.initialIndexSettings = initialIndexSettings
            self.linkExtractor = linkExtractor
            self.login = login
            self.maxDepth = maxDepth
            self.maxUrls = maxUrls
            self.renderJavaScript = renderJavaScript
            self.requestOptions = requestOptions
            self.safetyChecks = safetyChecks
            self.saveBackup = saveBackup
            self.schedule = schedule
            self.sitemaps = sitemaps
            self.startUrls = startUrls
        }
    }
}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.Config {
    public enum Reply {}
}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.Config.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("taskId")
        public var taskId: String

        public init(taskId: String) {
            self.taskId = taskId
        }
    }
}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.Config.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LinkExtractor: Hashable, Sendable, JSON.Coded {
        @Named("__type")
        public var type: String?
        public var source: String?

        public init(type: String? = nil, source: String? = nil) {
            self.type = type
            self.source = source
        }
    }
}
