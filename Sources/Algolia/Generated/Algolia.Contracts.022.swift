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

extension AlgoliaContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Keys: Keys.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Keys.Reply.ListHeaders, AlgoliaContracts.API.V1.Keys.Reply.List>
            func create(
                _ request: AlgoliaContracts.API.V1.Keys.Request.Create
            ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Keys.Reply.CreateHeaders, Algolia.AddApiKeyResponse>
            func get(key: String) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Keys.Reply.GetHeaders, Algolia.GetApiKeyResponse>
            func replace(
                key: String,
                _ request: AlgoliaContracts.API.V1.Keys.Request.Replace
            ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Keys.Reply.ReplaceHeaders, AlgoliaContracts.API.V1.Keys.Reply.Replace>
            func delete(key: String) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Keys.Reply.DeleteHeaders, AlgoliaContracts.API.V1.Keys.Reply.Delete>
            func restore(key: String) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Keys.Reply.RestoreHeaders, Algolia.AddApiKeyResponse>
        }
    }
}

extension AlgoliaContracts.API.V1.Keys: HTTP.Interface {}

extension AlgoliaContracts.API.V1.Keys.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "1/keys"
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AlgoliaContracts.API.V1.Keys.Reply.ListHeaders>, HTTP.Reply.JSON<AlgoliaContracts.API.V1.Keys.Reply.List.Codec>>,
            Algolia.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(AlgoliaContracts.API.V1.Keys.Reply.ListHeaders.self), HTTP.Reply.JSON(AlgoliaContracts.API.V1.Keys.Reply.List.coder)), or: Algolia.Failure.refusal)
    }
}

extension AlgoliaContracts.API.V1.Keys.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "1/keys"
        HTTP.Body.json(AlgoliaContracts.API.V1.Keys.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AlgoliaContracts.API.V1.Keys.Reply.CreateHeaders>, HTTP.Reply.JSON<Algolia.AddApiKeyResponse.Codec>>,
            Algolia.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(AlgoliaContracts.API.V1.Keys.Reply.CreateHeaders.self), HTTP.Reply.JSON(Algolia.AddApiKeyResponse.coder)), or: Algolia.Failure.refusal)
    }
}

extension AlgoliaContracts.API.V1.Keys.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "1/keys"
        \.key
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AlgoliaContracts.API.V1.Keys.Reply.GetHeaders>, HTTP.Reply.JSON<Algolia.GetApiKeyResponse.Codec>>,
            Algolia.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(AlgoliaContracts.API.V1.Keys.Reply.GetHeaders.self), HTTP.Reply.JSON(Algolia.GetApiKeyResponse.coder)), or: Algolia.Failure.refusal)
    }
}

extension AlgoliaContracts.API.V1.Keys.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "1/keys"
        \.key
        HTTP.Body.json(AlgoliaContracts.API.V1.Keys.Request.Replace.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AlgoliaContracts.API.V1.Keys.Reply.ReplaceHeaders>, HTTP.Reply.JSON<AlgoliaContracts.API.V1.Keys.Reply.Replace.Codec>>,
            Algolia.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AlgoliaContracts.API.V1.Keys.Reply.ReplaceHeaders.self), HTTP.Reply.JSON(AlgoliaContracts.API.V1.Keys.Reply.Replace.coder)),
            or: Algolia.Failure.refusal
        )
    }
}

extension AlgoliaContracts.API.V1.Keys.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "1/keys"
        \.key
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AlgoliaContracts.API.V1.Keys.Reply.DeleteHeaders>, HTTP.Reply.JSON<AlgoliaContracts.API.V1.Keys.Reply.Delete.Codec>>,
            Algolia.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(AlgoliaContracts.API.V1.Keys.Reply.DeleteHeaders.self), HTTP.Reply.JSON(AlgoliaContracts.API.V1.Keys.Reply.Delete.coder)), or: Algolia.Failure.refusal)
    }
}

extension AlgoliaContracts.API.V1.Keys.Restore: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "1/keys"
        \.key
        "restore"
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AlgoliaContracts.API.V1.Keys.Reply.RestoreHeaders>, HTTP.Reply.JSON<Algolia.AddApiKeyResponse.Codec>>,
            Algolia.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(AlgoliaContracts.API.V1.Keys.Reply.RestoreHeaders.self), HTTP.Reply.JSON(Algolia.AddApiKeyResponse.coder)), or: Algolia.Failure.refusal)
    }
}

extension AlgoliaContracts.API.V1.Keys {
    public enum Request {}
}

extension AlgoliaContracts.API.V1.Keys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var acl: [AlgoliaContracts.API.V1.Keys.Request.Create.Acl]
        public var description: String?
        public var indexes: [String]?
        @Named("maxHitsPerQuery")
        public var maxHitsPerQuery: Int64?
        @Named("maxQueriesPerIPPerHour")
        public var maxQueriesPerIpPerHour: Int64?
        @Named("queryParameters")
        public var queryParameters: String?
        public var referers: [String]?
        public var validity: Int64?

        public init(
            acl: [AlgoliaContracts.API.V1.Keys.Request.Create.Acl],
            description: String? = nil,
            indexes: [String]? = nil,
            maxHitsPerQuery: Int64? = nil,
            maxQueriesPerIpPerHour: Int64? = nil,
            queryParameters: String? = nil,
            referers: [String]? = nil,
            validity: Int64? = nil
        ) {
            self.acl = acl
            self.description = description
            self.indexes = indexes
            self.maxHitsPerQuery = maxHitsPerQuery
            self.maxQueriesPerIpPerHour = maxQueriesPerIpPerHour
            self.queryParameters = queryParameters
            self.referers = referers
            self.validity = validity
        }
    }
}

extension AlgoliaContracts.API.V1.Keys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var acl: [AlgoliaContracts.API.V1.Keys.Request.Replace.Acl]
        public var description: String?
        public var indexes: [String]?
        @Named("maxHitsPerQuery")
        public var maxHitsPerQuery: Int64?
        @Named("maxQueriesPerIPPerHour")
        public var maxQueriesPerIpPerHour: Int64?
        @Named("queryParameters")
        public var queryParameters: String?
        public var referers: [String]?
        public var validity: Int64?

        public init(
            acl: [AlgoliaContracts.API.V1.Keys.Request.Replace.Acl],
            description: String? = nil,
            indexes: [String]? = nil,
            maxHitsPerQuery: Int64? = nil,
            maxQueriesPerIpPerHour: Int64? = nil,
            queryParameters: String? = nil,
            referers: [String]? = nil,
            validity: Int64? = nil
        ) {
            self.acl = acl
            self.description = description
            self.indexes = indexes
            self.maxHitsPerQuery = maxHitsPerQuery
            self.maxQueriesPerIpPerHour = maxQueriesPerIpPerHour
            self.queryParameters = queryParameters
            self.referers = referers
            self.validity = validity
        }
    }
}

extension AlgoliaContracts.API.V1.Keys {
    public enum Reply {}
}

extension AlgoliaContracts.API.V1.Keys.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Keys.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var keys: [Algolia.GetApiKeyResponse]

        public init(keys: [Algolia.GetApiKeyResponse]) {
            self.keys = keys
        }
    }
}

extension AlgoliaContracts.API.V1.Keys.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Keys.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Keys.Reply {
    public struct ReplaceHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Keys.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var key: String
        @Named("updatedAt")
        public var updatedAt: String

        public init(key: String, updatedAt: String) {
            self.key = key
            self.updatedAt = updatedAt
        }
    }
}

extension AlgoliaContracts.API.V1.Keys.Reply {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Keys.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("deletedAt")
        public var deletedAt: String

        public init(deletedAt: String) {
            self.deletedAt = deletedAt
        }
    }
}

extension AlgoliaContracts.API.V1.Keys.Reply {
    public struct RestoreHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Keys.Reply.ListHeaders {
    public static var names: [String] { ["Correlation-ID"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(correlationId: values.correlationId)
    }

    public var values: Values { .init(correlationId: correlationId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaContracts.API.V1.Keys.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Correlation-ID")
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Keys.Request.Create.Acl {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "addObject": .addObject
            case "analytics": .analytics
            case "browse": .browse
            case "deleteObject": .deleteObject
            case "deleteIndex": .deleteIndex
            case "editSettings": .editSettings
            case "inference": .inference
            case "listIndexes": .listIndexes
            case "logs": .logs
            case "personalization": .personalization
            case "recommendation": .recommendation
            case "search": .search
            case "seeUnretrievableAttributes": .seeUnretrievableAttributes
            case "settings": .settings
            case "usage": .usage
            case "nluWriteProject": .nluWriteProject
            case "nluReadProject": .nluReadProject
            case "nluWriteEntity": .nluWriteEntity
            case "nluReadEntity": .nluReadEntity
            case "nluWriteIntent": .nluWriteIntent
            case "nluReadIntent": .nluReadIntent
            case "nluPrediction": .nluPrediction
            case "nluReadAnswers": .nluReadAnswers
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .addObject: "addObject"
        case .analytics: "analytics"
        case .browse: "browse"
        case .deleteObject: "deleteObject"
        case .deleteIndex: "deleteIndex"
        case .editSettings: "editSettings"
        case .inference: "inference"
        case .listIndexes: "listIndexes"
        case .logs: "logs"
        case .personalization: "personalization"
        case .recommendation: "recommendation"
        case .search: "search"
        case .seeUnretrievableAttributes: "seeUnretrievableAttributes"
        case .settings: "settings"
        case .usage: "usage"
        case .nluWriteProject: "nluWriteProject"
        case .nluReadProject: "nluReadProject"
        case .nluWriteEntity: "nluWriteEntity"
        case .nluReadEntity: "nluReadEntity"
        case .nluWriteIntent: "nluWriteIntent"
        case .nluReadIntent: "nluReadIntent"
        case .nluPrediction: "nluPrediction"
        case .nluReadAnswers: "nluReadAnswers"
        case .other(let value): value
        }
    }
}

extension AlgoliaContracts.API.V1.Keys.Request.Create {
    public enum Acl: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case addObject
        case analytics
        case browse
        case deleteObject
        case deleteIndex
        case editSettings
        case inference
        case listIndexes
        case logs
        case personalization
        case recommendation
        case search
        case seeUnretrievableAttributes
        case settings
        case usage
        case nluWriteProject
        case nluReadProject
        case nluWriteEntity
        case nluReadEntity
        case nluWriteIntent
        case nluReadIntent
        case nluPrediction
        case nluReadAnswers
        case other(String)
    }
}

extension AlgoliaContracts.API.V1.Keys.Reply.CreateHeaders {
    public static var names: [String] { ["Correlation-ID"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(correlationId: values.correlationId)
    }

    public var values: Values { .init(correlationId: correlationId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaContracts.API.V1.Keys.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Correlation-ID")
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Keys.Reply.GetHeaders {
    public static var names: [String] { ["Correlation-ID"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(correlationId: values.correlationId)
    }

    public var values: Values { .init(correlationId: correlationId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaContracts.API.V1.Keys.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Correlation-ID")
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Keys.Request.Replace.Acl {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "addObject": .addObject
            case "analytics": .analytics
            case "browse": .browse
            case "deleteObject": .deleteObject
            case "deleteIndex": .deleteIndex
            case "editSettings": .editSettings
            case "inference": .inference
            case "listIndexes": .listIndexes
            case "logs": .logs
            case "personalization": .personalization
            case "recommendation": .recommendation
            case "search": .search
            case "seeUnretrievableAttributes": .seeUnretrievableAttributes
            case "settings": .settings
            case "usage": .usage
            case "nluWriteProject": .nluWriteProject
            case "nluReadProject": .nluReadProject
            case "nluWriteEntity": .nluWriteEntity
            case "nluReadEntity": .nluReadEntity
            case "nluWriteIntent": .nluWriteIntent
            case "nluReadIntent": .nluReadIntent
            case "nluPrediction": .nluPrediction
            case "nluReadAnswers": .nluReadAnswers
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .addObject: "addObject"
        case .analytics: "analytics"
        case .browse: "browse"
        case .deleteObject: "deleteObject"
        case .deleteIndex: "deleteIndex"
        case .editSettings: "editSettings"
        case .inference: "inference"
        case .listIndexes: "listIndexes"
        case .logs: "logs"
        case .personalization: "personalization"
        case .recommendation: "recommendation"
        case .search: "search"
        case .seeUnretrievableAttributes: "seeUnretrievableAttributes"
        case .settings: "settings"
        case .usage: "usage"
        case .nluWriteProject: "nluWriteProject"
        case .nluReadProject: "nluReadProject"
        case .nluWriteEntity: "nluWriteEntity"
        case .nluReadEntity: "nluReadEntity"
        case .nluWriteIntent: "nluWriteIntent"
        case .nluReadIntent: "nluReadIntent"
        case .nluPrediction: "nluPrediction"
        case .nluReadAnswers: "nluReadAnswers"
        case .other(let value): value
        }
    }
}

extension AlgoliaContracts.API.V1.Keys.Request.Replace {
    public enum Acl: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case addObject
        case analytics
        case browse
        case deleteObject
        case deleteIndex
        case editSettings
        case inference
        case listIndexes
        case logs
        case personalization
        case recommendation
        case search
        case seeUnretrievableAttributes
        case settings
        case usage
        case nluWriteProject
        case nluReadProject
        case nluWriteEntity
        case nluReadEntity
        case nluWriteIntent
        case nluReadIntent
        case nluPrediction
        case nluReadAnswers
        case other(String)
    }
}

extension AlgoliaContracts.API.V1.Keys.Reply.ReplaceHeaders {
    public static var names: [String] { ["Correlation-ID"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(correlationId: values.correlationId)
    }

    public var values: Values { .init(correlationId: correlationId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaContracts.API.V1.Keys.Reply.ReplaceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Correlation-ID")
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Keys.Reply.DeleteHeaders {
    public static var names: [String] { ["Correlation-ID"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(correlationId: values.correlationId)
    }

    public var values: Values { .init(correlationId: correlationId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaContracts.API.V1.Keys.Reply.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Correlation-ID")
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Keys.Reply.RestoreHeaders {
    public static var names: [String] { ["Correlation-ID"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(correlationId: values.correlationId)
    }

    public var values: Values { .init(correlationId: correlationId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaContracts.API.V1.Keys.Reply.RestoreHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Correlation-ID")
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}
