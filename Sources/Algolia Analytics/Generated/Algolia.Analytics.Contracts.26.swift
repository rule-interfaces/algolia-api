public import Algolia_Analytics_Types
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
import JSON

extension AlgoliaAnalyticsContracts.API.V3.Patterns {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Fields: Fields.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Algolia.Analytics.Failure) -> HTTP.Reply.Message<AlgoliaAnalyticsContracts.API.V3.Patterns.Fields.Reply.GetHeaders, Algolia.Analytics.Catalog>
        }
    }
}

extension AlgoliaAnalyticsContracts.API.V3.Patterns.Fields: HTTP.Interface {}

extension AlgoliaAnalyticsContracts.API.V3.Patterns.Fields.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3/patterns/fields"
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AlgoliaAnalyticsContracts.API.V3.Patterns.Fields.Reply.GetHeaders>, HTTP.Reply.JSON<Algolia.Analytics.Catalog.Codec>>,
            Algolia.Analytics.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AlgoliaAnalyticsContracts.API.V3.Patterns.Fields.Reply.GetHeaders.self), HTTP.Reply.JSON(Algolia.Analytics.Catalog.coder)),
            or: Algolia.Analytics.Failure.refusal
        )
    }
}

extension AlgoliaAnalyticsContracts.API.V3.Patterns.Fields {
    public enum Reply {}
}

extension AlgoliaAnalyticsContracts.API.V3.Patterns.Fields.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var eTag: String?
        public var cacheControl: String?

        public init(eTag: String? = nil, cacheControl: String? = nil) {
            self.eTag = eTag
            self.cacheControl = cacheControl
        }
    }
}

extension AlgoliaAnalyticsContracts.API.V3.Patterns.Fields.Reply.GetHeaders {
    public static var names: [String] { ["ETag", "Cache-Control"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(eTag: values.eTag, cacheControl: values.cacheControl)
    }

    public var values: Values { .init(eTag: eTag, cacheControl: cacheControl) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaAnalyticsContracts.API.V3.Patterns.Fields.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("ETag")
        public var eTag: String?
        @Named("Cache-Control")
        public var cacheControl: String?

        public init(eTag: String? = nil, cacheControl: String? = nil) {
            self.eTag = eTag
            self.cacheControl = cacheControl
        }
    }
}
