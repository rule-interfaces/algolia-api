public import Algolia_Types
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_791
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_791
public import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_791
public import JSON_Macros

extension AlgoliaContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Logs: Logs.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: AlgoliaContracts.API.V1.Logs.Request.ListQuery
            ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Logs.Reply.ListHeaders, AlgoliaContracts.API.V1.Logs.Reply.List>
        }
    }
}

extension AlgoliaContracts.API.V1.Logs: HTTP.Interface {}

extension AlgoliaContracts.API.V1.Logs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "1/logs"
        HTTP.Query.form(AlgoliaContracts.API.V1.Logs.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AlgoliaContracts.API.V1.Logs.Reply.ListHeaders>, HTTP.Reply.JSON<AlgoliaContracts.API.V1.Logs.Reply.List.Codec>>,
            Algolia.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(AlgoliaContracts.API.V1.Logs.Reply.ListHeaders.self), HTTP.Reply.JSON(AlgoliaContracts.API.V1.Logs.Reply.List.coder)), or: Algolia.Failure.refusal)
    }
}

extension AlgoliaContracts.API.V1.Logs {
    public enum Request {}
}

extension AlgoliaContracts.API.V1.Logs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var offset: Int64?
        public var length: Int64?
        @Named("indexName")
        public var indexName: String?
        public var type: AlgoliaContracts.API.V1.Logs.Request.ListQuery.TypeValue?

        public init(offset: Int64? = nil, length: Int64? = nil, indexName: String? = nil, type: AlgoliaContracts.API.V1.Logs.Request.ListQuery.TypeValue? = nil) {
            self.offset = offset
            self.length = length
            self.indexName = indexName
            self.type = type
        }
    }
}

extension AlgoliaContracts.API.V1.Logs {
    public enum Reply {}
}

extension AlgoliaContracts.API.V1.Logs.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Logs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var logs: [AlgoliaContracts.API.V1.Logs.Reply.List.Logs]

        public init(logs: [AlgoliaContracts.API.V1.Logs.Reply.List.Logs]) {
            self.logs = logs
        }
    }
}

extension AlgoliaContracts.API.V1.Logs.Request.ListQuery.TypeValue {
    public var description: String { rawValue }
}

extension AlgoliaContracts.API.V1.Logs.Request.ListQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case all
        case query
        case build
        case error
    }
}

extension AlgoliaContracts.API.V1.Logs.Reply.ListHeaders {
    public static var names: [String] { ["Correlation-ID"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(correlationId: values.correlationId)
    }

    public var values: Values { .init(correlationId: correlationId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaContracts.API.V1.Logs.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Correlation-ID")
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Logs.Reply.List.Logs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InnerQueries: Hashable, Sendable, JSON.Coded {
        public var indexName: String?
        public var userToken: String?
        public var queryId: String?

        public init(indexName: String? = nil, userToken: String? = nil, queryId: String? = nil) {
            self.indexName = indexName
            self.userToken = userToken
            self.queryId = queryId
        }
    }
}

extension AlgoliaContracts.API.V1.Logs.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Logs: Hashable, Sendable, JSON.Coded {
        public var timestamp: String
        public var method: String
        public var answerCode: String
        public var queryBody: String
        public var answer: String
        public var url: String
        public var ip: Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>
        public var queryHeaders: String
        public var sha1: String
        public var processingTimeMs: String
        public var cid: String?
        public var nbApiCalls: String?
        public var index: String?
        public var queryParams: String?
        public var queryNbHits: String?
        public var innerQueries: [AlgoliaContracts.API.V1.Logs.Reply.List.Logs.InnerQueries]?

        public init(
            timestamp: String,
            method: String,
            answerCode: String,
            queryBody: String,
            answer: String,
            url: String,
            ip: Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>,
            queryHeaders: String,
            sha1: String,
            processingTimeMs: String,
            cid: String? = nil,
            nbApiCalls: String? = nil,
            index: String? = nil,
            queryParams: String? = nil,
            queryNbHits: String? = nil,
            innerQueries: [AlgoliaContracts.API.V1.Logs.Reply.List.Logs.InnerQueries]? = nil
        ) {
            self.timestamp = timestamp
            self.method = method
            self.answerCode = answerCode
            self.queryBody = queryBody
            self.answer = answer
            self.url = url
            self.ip = ip
            self.queryHeaders = queryHeaders
            self.sha1 = sha1
            self.processingTimeMs = processingTimeMs
            self.cid = cid
            self.nbApiCalls = nbApiCalls
            self.index = index
            self.queryParams = queryParams
            self.queryNbHits = queryNbHits
            self.innerQueries = innerQueries
        }
    }
}
