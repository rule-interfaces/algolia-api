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

extension AlgoliaContracts.API.V1.Dictionaries.All {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Languages: Languages.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Dictionaries.All.Languages.Reply.GetHeaders, [String: Algolia.Languages]>
        }
    }
}

extension AlgoliaContracts.API.V1.Dictionaries.All.Languages: HTTP.Interface {}

extension AlgoliaContracts.API.V1.Dictionaries.All.Languages.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "1/dictionaries/*/languages"
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AlgoliaContracts.API.V1.Dictionaries.All.Languages.Reply.GetHeaders>, HTTP.Reply.JSON<[String: Algolia.Languages].Codec>>,
            Algolia.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AlgoliaContracts.API.V1.Dictionaries.All.Languages.Reply.GetHeaders.self), HTTP.Reply.JSON([String: Algolia.Languages].coder)),
            or: Algolia.Failure.refusal
        )
    }
}

extension AlgoliaContracts.API.V1.Dictionaries.All.Languages {
    public enum Reply {}
}

extension AlgoliaContracts.API.V1.Dictionaries.All.Languages.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Dictionaries.All.Languages.Reply.GetHeaders {
    public static var names: [String] { ["Correlation-ID"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(correlationId: values.correlationId)
    }

    public var values: Values { .init(correlationId: correlationId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaContracts.API.V1.Dictionaries.All.Languages.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Correlation-ID")
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}
