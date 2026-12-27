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

extension AlgoliaContracts.API.V1.Security {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sources: Sources.Interface, Sendable {
        public protocol Interface {
            var append: AlgoliaContracts.API.V1.Security.Sources.Append { get }
            func list() async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Security.Sources.Reply.ListHeaders, [Algolia.Source]>
            func replace(
                _ request: [Algolia.Source]
            ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Security.Sources.Reply.ReplaceHeaders, AlgoliaContracts.API.V1.Security.Sources.Reply.Replace>
            func delete(
                source: String
            ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Security.Sources.Reply.DeleteHeaders, AlgoliaContracts.API.V1.Security.Sources.Reply.Delete>
        }
    }
}

extension AlgoliaContracts.API.V1.Security.Sources: HTTP.Interface {}

extension AlgoliaContracts.API.V1.Security.Sources.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "1/security/sources"
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AlgoliaContracts.API.V1.Security.Sources.Reply.ListHeaders>, HTTP.Reply.JSON<[Algolia.Source].Codec>>,
            Algolia.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(AlgoliaContracts.API.V1.Security.Sources.Reply.ListHeaders.self), HTTP.Reply.JSON([Algolia.Source].coder)), or: Algolia.Failure.refusal)
    }
}

extension AlgoliaContracts.API.V1.Security.Sources.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "1/security/sources"
        HTTP.Body.json([Algolia.Source].self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AlgoliaContracts.API.V1.Security.Sources.Reply.ReplaceHeaders>,
                HTTP.Reply.JSON<AlgoliaContracts.API.V1.Security.Sources.Reply.Replace.Codec>
            >,
            Algolia.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AlgoliaContracts.API.V1.Security.Sources.Reply.ReplaceHeaders.self), HTTP.Reply.JSON(AlgoliaContracts.API.V1.Security.Sources.Reply.Replace.coder)),
            or: Algolia.Failure.refusal
        )
    }
}

extension AlgoliaContracts.API.V1.Security.Sources.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "1/security/sources"
        \.source
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AlgoliaContracts.API.V1.Security.Sources.Reply.DeleteHeaders>,
                HTTP.Reply.JSON<AlgoliaContracts.API.V1.Security.Sources.Reply.Delete.Codec>
            >,
            Algolia.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AlgoliaContracts.API.V1.Security.Sources.Reply.DeleteHeaders.self), HTTP.Reply.JSON(AlgoliaContracts.API.V1.Security.Sources.Reply.Delete.coder)),
            or: Algolia.Failure.refusal
        )
    }
}

extension AlgoliaContracts.API.V1.Security.Sources {
    public enum Reply {}
}

extension AlgoliaContracts.API.V1.Security.Sources.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Security.Sources.Reply {
    public struct ReplaceHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Security.Sources.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("updatedAt")
        public var updatedAt: String

        public init(updatedAt: String) {
            self.updatedAt = updatedAt
        }
    }
}

extension AlgoliaContracts.API.V1.Security.Sources.Reply {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Security.Sources.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("deletedAt")
        public var deletedAt: String

        public init(deletedAt: String) {
            self.deletedAt = deletedAt
        }
    }
}

extension AlgoliaContracts.API.V1.Security.Sources.Reply.ListHeaders {
    public static var names: [String] { ["Correlation-ID"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(correlationId: values.correlationId)
    }

    public var values: Values { .init(correlationId: correlationId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaContracts.API.V1.Security.Sources.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Correlation-ID")
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Security.Sources.Reply.ReplaceHeaders {
    public static var names: [String] { ["Correlation-ID"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(correlationId: values.correlationId)
    }

    public var values: Values { .init(correlationId: correlationId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaContracts.API.V1.Security.Sources.Reply.ReplaceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Correlation-ID")
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Security.Sources.Reply.DeleteHeaders {
    public static var names: [String] { ["Correlation-ID"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(correlationId: values.correlationId)
    }

    public var values: Values { .init(correlationId: correlationId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaContracts.API.V1.Security.Sources.Reply.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Correlation-ID")
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}
