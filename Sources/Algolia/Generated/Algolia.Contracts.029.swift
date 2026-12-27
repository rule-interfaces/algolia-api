public import Algolia_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AlgoliaContracts.API.V1.Clusters.Mapping {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func create(
                _ request: AlgoliaContracts.API.V1.Clusters.Mapping.Search.Request.Create
            ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Clusters.Mapping.Search.Reply.CreateHeaders, AlgoliaContracts.API.V1.Clusters.Mapping.Search.Reply.Create>
        }
    }
}

extension AlgoliaContracts.API.V1.Clusters.Mapping.Search: HTTP.Interface {}

extension AlgoliaContracts.API.V1.Clusters.Mapping.Search.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "1/clusters/mapping/search"
        HTTP.Body.json(AlgoliaContracts.API.V1.Clusters.Mapping.Search.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AlgoliaContracts.API.V1.Clusters.Mapping.Search.Reply.CreateHeaders>,
                HTTP.Reply.JSON<AlgoliaContracts.API.V1.Clusters.Mapping.Search.Reply.Create.Codec>
            >,
            Algolia.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AlgoliaContracts.API.V1.Clusters.Mapping.Search.Reply.CreateHeaders.self),
                HTTP.Reply.JSON(AlgoliaContracts.API.V1.Clusters.Mapping.Search.Reply.Create.coder)
            ),
            or: Algolia.Failure.refusal
        )
    }
}

extension AlgoliaContracts.API.V1.Clusters.Mapping.Search {
    public enum Request {}
}

extension AlgoliaContracts.API.V1.Clusters.Mapping.Search.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var query: String
        @Named("clusterName")
        public var clusterName: String?
        public var page: Int64?
        @Named("hitsPerPage")
        public var hitsPerPage: Int64?

        public init(query: String, clusterName: String? = nil, page: Int64? = nil, hitsPerPage: Int64? = nil) {
            self.query = query
            self.clusterName = clusterName
            self.page = page
            self.hitsPerPage = hitsPerPage
        }
    }
}

extension AlgoliaContracts.API.V1.Clusters.Mapping.Search {
    public enum Reply {}
}

extension AlgoliaContracts.API.V1.Clusters.Mapping.Search.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Clusters.Mapping.Search.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var hits: [AlgoliaContracts.API.V1.Clusters.Mapping.Search.Reply.Create.Hits]
        @Named("nbHits")
        public var nbHits: Int64
        public var page: Int64
        @Named("hitsPerPage")
        public var hitsPerPage: Int64
        @Named("updatedAt")
        public var updatedAt: String

        public init(hits: [AlgoliaContracts.API.V1.Clusters.Mapping.Search.Reply.Create.Hits], nbHits: Int64, page: Int64, hitsPerPage: Int64, updatedAt: String) {
            self.hits = hits
            self.nbHits = nbHits
            self.page = page
            self.hitsPerPage = hitsPerPage
            self.updatedAt = updatedAt
        }
    }
}

extension AlgoliaContracts.API.V1.Clusters.Mapping.Search.Reply.CreateHeaders {
    public static var names: [String] { ["Correlation-ID"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(correlationId: values.correlationId)
    }

    public var values: Values { .init(correlationId: correlationId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaContracts.API.V1.Clusters.Mapping.Search.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Correlation-ID")
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Clusters.Mapping.Search.Reply.Create.Hits {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HighlightResult: Hashable, Sendable, JSON.Coded {
        @Named("userID")
        public var userId: Algolia.HighlightResult
        @Named("clusterName")
        public var clusterName: Algolia.HighlightResult

        public init(userId: Algolia.HighlightResult, clusterName: Algolia.HighlightResult) {
            self.userId = userId
            self.clusterName = clusterName
        }
    }
}

extension AlgoliaContracts.API.V1.Clusters.Mapping.Search.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Hits: Hashable, Sendable, JSON.Coded {
        @Named("userID")
        public var userId: String
        @Named("clusterName")
        public var clusterName: String
        @Named("nbRecords")
        public var nbRecords: Int64
        @Named("dataSize")
        public var dataSize: Int64
        @Named("objectID")
        public var objectId: String
        @Named("_highlightResult")
        public var highlightResult: AlgoliaContracts.API.V1.Clusters.Mapping.Search.Reply.Create.Hits.HighlightResult

        public init(
            userId: String,
            clusterName: String,
            nbRecords: Int64,
            dataSize: Int64,
            objectId: String,
            highlightResult: AlgoliaContracts.API.V1.Clusters.Mapping.Search.Reply.Create.Hits.HighlightResult
        ) {
            self.userId = userId
            self.clusterName = clusterName
            self.nbRecords = nbRecords
            self.dataSize = dataSize
            self.objectId = objectId
            self.highlightResult = highlightResult
        }
    }
}
