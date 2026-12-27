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
    public struct Synonyms: Synonyms.Interface, Sendable {
        public protocol Interface {
            var batch: AlgoliaContracts.API.V1.Indexes.Synonyms.Batch { get }
            var clear: AlgoliaContracts.API.V1.Indexes.Synonyms.Clear { get }
            var search: AlgoliaContracts.API.V1.Indexes.Synonyms.Search { get }
            func get(indexName: String, objectId: String) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Indexes.Synonyms.Reply.GetHeaders, Algolia.SynonymHit>
            func replace(
                indexName: String,
                objectId: String,
                _ query: AlgoliaContracts.API.V1.Indexes.Synonyms.Request.ReplaceQuery,
                _ request: AlgoliaContracts.API.V1.Indexes.Synonyms.Request.Replace
            ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Indexes.Synonyms.Reply.ReplaceHeaders, AlgoliaContracts.API.V1.Indexes.Synonyms.Reply.Replace>
            func delete(
                indexName: String,
                objectId: String,
                _ query: AlgoliaContracts.API.V1.Indexes.Synonyms.Request.DeleteQuery
            ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Indexes.Synonyms.Reply.DeleteHeaders, AlgoliaContracts.API.V1.Indexes.Synonyms.Reply.Delete>
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Synonyms: HTTP.Interface {}

extension AlgoliaContracts.API.V1.Indexes.Synonyms.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "1/indexes"
        \.indexName
        "synonyms"
        \.objectId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AlgoliaContracts.API.V1.Indexes.Synonyms.Reply.GetHeaders>, HTTP.Reply.JSON<Algolia.SynonymHit.Codec>>,
            Algolia.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(AlgoliaContracts.API.V1.Indexes.Synonyms.Reply.GetHeaders.self), HTTP.Reply.JSON(Algolia.SynonymHit.coder)), or: Algolia.Failure.refusal)
    }
}

extension AlgoliaContracts.API.V1.Indexes.Synonyms.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "1/indexes"
        \.indexName
        "synonyms"
        \.objectId
        HTTP.Query.form(AlgoliaContracts.API.V1.Indexes.Synonyms.Request.ReplaceQuery.self)
        HTTP.Body.json(AlgoliaContracts.API.V1.Indexes.Synonyms.Request.Replace.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AlgoliaContracts.API.V1.Indexes.Synonyms.Reply.ReplaceHeaders>,
                HTTP.Reply.JSON<AlgoliaContracts.API.V1.Indexes.Synonyms.Reply.Replace.Codec>
            >,
            Algolia.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AlgoliaContracts.API.V1.Indexes.Synonyms.Reply.ReplaceHeaders.self), HTTP.Reply.JSON(AlgoliaContracts.API.V1.Indexes.Synonyms.Reply.Replace.coder)),
            or: Algolia.Failure.refusal
        )
    }
}

extension AlgoliaContracts.API.V1.Indexes.Synonyms.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "1/indexes"
        \.indexName
        "synonyms"
        \.objectId
        HTTP.Query.form(AlgoliaContracts.API.V1.Indexes.Synonyms.Request.DeleteQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AlgoliaContracts.API.V1.Indexes.Synonyms.Reply.DeleteHeaders>,
                HTTP.Reply.JSON<AlgoliaContracts.API.V1.Indexes.Synonyms.Reply.Delete.Codec>
            >,
            Algolia.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AlgoliaContracts.API.V1.Indexes.Synonyms.Reply.DeleteHeaders.self), HTTP.Reply.JSON(AlgoliaContracts.API.V1.Indexes.Synonyms.Reply.Delete.coder)),
            or: Algolia.Failure.refusal
        )
    }
}

extension AlgoliaContracts.API.V1.Indexes.Synonyms {
    public enum Request {}
}

extension AlgoliaContracts.API.V1.Indexes.Synonyms.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        @Named("forwardToReplicas")
        public var forwardToReplicas: Bool?

        public init(forwardToReplicas: Bool? = nil) {
            self.forwardToReplicas = forwardToReplicas
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Synonyms.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("objectID")
        public var objectId: String
        public var type: AlgoliaContracts.API.V1.Indexes.Synonyms.Request.Replace.TypeValue
        public var synonyms: [String]?
        public var input: String?
        public var word: String?
        public var corrections: [String]?
        public var placeholder: String?
        public var replacements: [String]?

        public init(
            objectId: String,
            type: AlgoliaContracts.API.V1.Indexes.Synonyms.Request.Replace.TypeValue,
            synonyms: [String]? = nil,
            input: String? = nil,
            word: String? = nil,
            corrections: [String]? = nil,
            placeholder: String? = nil,
            replacements: [String]? = nil
        ) {
            self.objectId = objectId
            self.type = type
            self.synonyms = synonyms
            self.input = input
            self.word = word
            self.corrections = corrections
            self.placeholder = placeholder
            self.replacements = replacements
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Synonyms.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("forwardToReplicas")
        public var forwardToReplicas: Bool?

        public init(forwardToReplicas: Bool? = nil) {
            self.forwardToReplicas = forwardToReplicas
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Synonyms {
    public enum Reply {}
}

extension AlgoliaContracts.API.V1.Indexes.Synonyms.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Synonyms.Reply {
    public struct ReplaceHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Synonyms.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("taskID")
        public var taskId: Int64
        @Named("updatedAt")
        public var updatedAt: String
        public var id: String

        public init(taskId: Int64, updatedAt: String, id: String) {
            self.taskId = taskId
            self.updatedAt = updatedAt
            self.id = id
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Synonyms.Reply {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Synonyms.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("taskID")
        public var taskId: Int64
        @Named("deletedAt")
        public var deletedAt: String

        public init(taskId: Int64, deletedAt: String) {
            self.taskId = taskId
            self.deletedAt = deletedAt
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Synonyms.Reply.GetHeaders {
    public static var names: [String] { ["Correlation-ID"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(correlationId: values.correlationId)
    }

    public var values: Values { .init(correlationId: correlationId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaContracts.API.V1.Indexes.Synonyms.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Correlation-ID")
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Synonyms.Request.Replace.TypeValue {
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

extension AlgoliaContracts.API.V1.Indexes.Synonyms.Request.Replace {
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

extension AlgoliaContracts.API.V1.Indexes.Synonyms.Reply.ReplaceHeaders {
    public static var names: [String] { ["Correlation-ID"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(correlationId: values.correlationId)
    }

    public var values: Values { .init(correlationId: correlationId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaContracts.API.V1.Indexes.Synonyms.Reply.ReplaceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Correlation-ID")
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Synonyms.Reply.DeleteHeaders {
    public static var names: [String] { ["Correlation-ID"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(correlationId: values.correlationId)
    }

    public var values: Values { .init(correlationId: correlationId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaContracts.API.V1.Indexes.Synonyms.Reply.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Correlation-ID")
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}
