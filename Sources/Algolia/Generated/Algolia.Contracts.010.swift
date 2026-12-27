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

extension AlgoliaContracts.API.V1.Indexes.Synonyms {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func create(
                indexName: String,
                _ request: AlgoliaContracts.API.V1.Indexes.Synonyms.Search.Request.Create
            ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Indexes.Synonyms.Search.Reply.CreateHeaders, Algolia.SearchSynonymsResponse>
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Synonyms.Search: HTTP.Interface {}

extension AlgoliaContracts.API.V1.Indexes.Synonyms.Search.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "1/indexes"
        \.indexName
        "synonyms/search"
        HTTP.Body.json(AlgoliaContracts.API.V1.Indexes.Synonyms.Search.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AlgoliaContracts.API.V1.Indexes.Synonyms.Search.Reply.CreateHeaders>, HTTP.Reply.JSON<Algolia.SearchSynonymsResponse.Codec>>,
            Algolia.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AlgoliaContracts.API.V1.Indexes.Synonyms.Search.Reply.CreateHeaders.self), HTTP.Reply.JSON(Algolia.SearchSynonymsResponse.coder)),
            or: Algolia.Failure.refusal
        )
    }
}

extension AlgoliaContracts.API.V1.Indexes.Synonyms.Search {
    public enum Request {}
}

extension AlgoliaContracts.API.V1.Indexes.Synonyms.Search.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var query: String?
        public var type: AlgoliaContracts.API.V1.Indexes.Synonyms.Search.Request.Create.TypeValue?
        public var page: Int64?
        @Named("hitsPerPage")
        public var hitsPerPage: Int64?

        public init(query: String? = nil, type: AlgoliaContracts.API.V1.Indexes.Synonyms.Search.Request.Create.TypeValue? = nil, page: Int64? = nil, hitsPerPage: Int64? = nil) {
            self.query = query
            self.type = type
            self.page = page
            self.hitsPerPage = hitsPerPage
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Synonyms.Search {
    public enum Reply {}
}

extension AlgoliaContracts.API.V1.Indexes.Synonyms.Search.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Synonyms.Search.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "synonym": .synonym
            case "onewaysynonym": .onewaysynonym
            case "altcorrection1": .altcorrection1
            case "altcorrection2": .altcorrection2
            case "placeholder": .placeholder
            case "oneWaySynonym": .oneWaySynonym
            case "altCorrection1": .altCorrection1
            case "altCorrection2": .altCorrection2
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .synonym: "synonym"
        case .onewaysynonym: "onewaysynonym"
        case .altcorrection1: "altcorrection1"
        case .altcorrection2: "altcorrection2"
        case .placeholder: "placeholder"
        case .oneWaySynonym: "oneWaySynonym"
        case .altCorrection1: "altCorrection1"
        case .altCorrection2: "altCorrection2"
        case .other(let value): value
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Synonyms.Search.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case synonym
        case onewaysynonym
        case altcorrection1
        case altcorrection2
        case placeholder
        case oneWaySynonym
        case altCorrection1
        case altCorrection2
        case other(String)
    }
}

extension AlgoliaContracts.API.V1.Indexes.Synonyms.Search.Reply.CreateHeaders {
    public static var names: [String] { ["Correlation-ID"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(correlationId: values.correlationId)
    }

    public var values: Values { .init(correlationId: correlationId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaContracts.API.V1.Indexes.Synonyms.Search.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Correlation-ID")
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}
