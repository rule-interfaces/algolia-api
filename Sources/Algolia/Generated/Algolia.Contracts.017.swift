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

extension AlgoliaContracts.API.V1.Indexes.Recommend.Rules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func create(
                indexName: String,
                model: String,
                _ request: AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Search.Request.Create
            ) async throws(Algolia.Failure)
                -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Search.Reply.CreateHeaders, AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Search.Reply.Create>
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Search: HTTP.Interface {}

extension AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Search.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "1/indexes"
        \.indexName
        \.model
        "recommend/rules/search"
        HTTP.Body.json(AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Search.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Search.Reply.CreateHeaders>,
                HTTP.Reply.JSON<AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Search.Reply.Create.Codec>
            >,
            Algolia.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Search.Reply.CreateHeaders.self),
                HTTP.Reply.JSON(AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Search.Reply.Create.coder)
            ),
            or: Algolia.Failure.refusal
        )
    }
}

extension AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Search {
    public enum Request {}
}

extension AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Search.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var query: String?
        public var context: String?
        public var page: Int64?
        @Named("hitsPerPage")
        public var hitsPerPage: Int64?
        public var enabled: Bool?
        public var filters: String?
        public var facets: [String]?
        @Named("maxValuesPerFacet")
        public var maxValuesPerFacet: Int64?

        public init(
            query: String? = nil,
            context: String? = nil,
            page: Int64? = nil,
            hitsPerPage: Int64? = nil,
            enabled: Bool? = nil,
            filters: String? = nil,
            facets: [String]? = nil,
            maxValuesPerFacet: Int64? = nil
        ) {
            self.query = query
            self.context = context
            self.page = page
            self.hitsPerPage = hitsPerPage
            self.enabled = enabled
            self.filters = filters
            self.facets = facets
            self.maxValuesPerFacet = maxValuesPerFacet
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Search {
    public enum Reply {}
}

extension AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Search.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Search.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var hits: [Algolia.RecommendRule]
        @Named("nbHits")
        public var nbHits: Int64
        public var page: Int64
        @Named("nbPages")
        public var nbPages: Int64

        public init(hits: [Algolia.RecommendRule], nbHits: Int64, page: Int64, nbPages: Int64) {
            self.hits = hits
            self.nbHits = nbHits
            self.page = page
            self.nbPages = nbPages
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Search.Reply.CreateHeaders {
    public static var names: [String] { ["Correlation-ID"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(correlationId: values.correlationId)
    }

    public var values: Values { .init(correlationId: correlationId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Search.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Correlation-ID")
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}
