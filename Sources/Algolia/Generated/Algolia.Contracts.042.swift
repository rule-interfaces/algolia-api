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

extension AlgoliaContracts.API.V1.Compositions.Rules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func create(
                compositionId: String,
                _ request: AlgoliaContracts.API.V1.Compositions.Rules.Search.Request.Create
            ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Compositions.Rules.Search.Reply.CreateHeaders, AlgoliaContracts.API.V1.Compositions.Rules.Search.Reply.Create>
        }
    }
}

extension AlgoliaContracts.API.V1.Compositions.Rules.Search: HTTP.Interface {}

extension AlgoliaContracts.API.V1.Compositions.Rules.Search.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "1/compositions"
        \.compositionId
        "rules/search"
        HTTP.Body.json(AlgoliaContracts.API.V1.Compositions.Rules.Search.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AlgoliaContracts.API.V1.Compositions.Rules.Search.Reply.CreateHeaders>,
                HTTP.Reply.JSON<AlgoliaContracts.API.V1.Compositions.Rules.Search.Reply.Create.Codec>
            >,
            Algolia.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AlgoliaContracts.API.V1.Compositions.Rules.Search.Reply.CreateHeaders.self),
                HTTP.Reply.JSON(AlgoliaContracts.API.V1.Compositions.Rules.Search.Reply.Create.coder)
            ),
            or: Algolia.Failure.refusal
        )
    }
}

extension AlgoliaContracts.API.V1.Compositions.Rules.Search {
    public enum Request {}
}

extension AlgoliaContracts.API.V1.Compositions.Rules.Search.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var query: String?
        public var anchoring: AlgoliaContracts.API.V1.Compositions.Rules.Search.Request.Create.Anchoring?
        public var context: String?
        public var page: Int64?
        @Named("hitsPerPage")
        public var hitsPerPage: Int64?
        public var enabled: Bool?

        public init(
            query: String? = nil,
            anchoring: AlgoliaContracts.API.V1.Compositions.Rules.Search.Request.Create.Anchoring? = nil,
            context: String? = nil,
            page: Int64? = nil,
            hitsPerPage: Int64? = nil,
            enabled: Bool? = nil
        ) {
            self.query = query
            self.anchoring = anchoring
            self.context = context
            self.page = page
            self.hitsPerPage = hitsPerPage
            self.enabled = enabled
        }
    }
}

extension AlgoliaContracts.API.V1.Compositions.Rules.Search {
    public enum Reply {}
}

extension AlgoliaContracts.API.V1.Compositions.Rules.Search.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Compositions.Rules.Search.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var hits: [Algolia.CompositionRule]
        @Named("nbHits")
        public var nbHits: Int64
        public var page: Int64
        @Named("nbPages")
        public var nbPages: Int64

        public init(hits: [Algolia.CompositionRule], nbHits: Int64, page: Int64, nbPages: Int64) {
            self.hits = hits
            self.nbHits = nbHits
            self.page = page
            self.nbPages = nbPages
        }
    }
}

extension AlgoliaContracts.API.V1.Compositions.Rules.Search.Request.Create.Anchoring {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "is": .`is`
            case "startsWith": .startsWith
            case "endsWith": .endsWith
            case "contains": .contains
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`is`: "is"
        case .startsWith: "startsWith"
        case .endsWith: "endsWith"
        case .contains: "contains"
        case .other(let value): value
        }
    }
}

extension AlgoliaContracts.API.V1.Compositions.Rules.Search.Request.Create {
    public enum Anchoring: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `is`
        case startsWith
        case endsWith
        case contains
        case other(String)
    }
}

extension AlgoliaContracts.API.V1.Compositions.Rules.Search.Reply.CreateHeaders {
    public static var names: [String] { ["Correlation-ID"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(correlationId: values.correlationId)
    }

    public var values: Values { .init(correlationId: correlationId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaContracts.API.V1.Compositions.Rules.Search.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Correlation-ID")
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}
