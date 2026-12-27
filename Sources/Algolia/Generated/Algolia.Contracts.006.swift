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

extension AlgoliaContracts.API.V1.Indexes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Facets: Facets.Interface, Sendable {
        public protocol Interface {
            func query(
                indexName: String,
                facetName: String,
                _ request: AlgoliaContracts.API.V1.Indexes.Facets.Request.Query
            ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Indexes.Facets.Reply.QueryHeaders, Algolia.SearchForFacetValuesResponse>
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Facets: HTTP.Interface {}

extension AlgoliaContracts.API.V1.Indexes.Facets.Query: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "1/indexes"
        \.indexName
        "facets"
        \.facetName
        "query"
        HTTP.Body.json(AlgoliaContracts.API.V1.Indexes.Facets.Request.Query.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AlgoliaContracts.API.V1.Indexes.Facets.Reply.QueryHeaders>, HTTP.Reply.JSON<Algolia.SearchForFacetValuesResponse.Codec>>,
            Algolia.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AlgoliaContracts.API.V1.Indexes.Facets.Reply.QueryHeaders.self), HTTP.Reply.JSON(Algolia.SearchForFacetValuesResponse.coder)),
            or: Algolia.Failure.refusal
        )
    }
}

extension AlgoliaContracts.API.V1.Indexes.Facets {
    public enum Request {}
}

extension AlgoliaContracts.API.V1.Indexes.Facets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Query: Hashable, Sendable, JSON.Coded {
        public var params: String?
        @Named("facetQuery")
        public var facetQuery: String?
        @Named("maxFacetHits")
        public var maxFacetHits: Int64?

        public init(params: String? = nil, facetQuery: String? = nil, maxFacetHits: Int64? = nil) {
            self.params = params
            self.facetQuery = facetQuery
            self.maxFacetHits = maxFacetHits
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Facets {
    public enum Reply {}
}

extension AlgoliaContracts.API.V1.Indexes.Facets.Reply {
    public struct QueryHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Facets.Reply.QueryHeaders {
    public static var names: [String] { ["Correlation-ID"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(correlationId: values.correlationId)
    }

    public var values: Values { .init(correlationId: correlationId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaContracts.API.V1.Indexes.Facets.Reply.QueryHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Correlation-ID")
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}
