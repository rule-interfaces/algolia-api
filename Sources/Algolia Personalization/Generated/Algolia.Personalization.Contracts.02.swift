public import Algolia_Personalization_Types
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

extension AlgoliaPersonalizationContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Profiles: Profiles.Interface, Sendable {
        public protocol Interface {
            var personalization: AlgoliaPersonalizationContracts.API.V1.Profiles.Personalization { get }
            func delete(
                userToken: String
            ) async throws(Algolia.Personalization.Failure)
                -> HTTP.Reply.Message<AlgoliaPersonalizationContracts.API.V1.Profiles.Reply.DeleteHeaders, AlgoliaPersonalizationContracts.API.V1.Profiles.Reply.Delete>
        }
    }
}

extension AlgoliaPersonalizationContracts.API.V1.Profiles: HTTP.Interface {}

extension AlgoliaPersonalizationContracts.API.V1.Profiles.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "1/profiles"
        \.userToken
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AlgoliaPersonalizationContracts.API.V1.Profiles.Reply.DeleteHeaders>,
                HTTP.Reply.JSON<AlgoliaPersonalizationContracts.API.V1.Profiles.Reply.Delete.Codec>
            >,
            Algolia.Personalization.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AlgoliaPersonalizationContracts.API.V1.Profiles.Reply.DeleteHeaders.self),
                HTTP.Reply.JSON(AlgoliaPersonalizationContracts.API.V1.Profiles.Reply.Delete.coder)
            ),
            or: Algolia.Personalization.Failure.refusal
        )
    }
}

extension AlgoliaPersonalizationContracts.API.V1.Profiles {
    public enum Reply {}
}

extension AlgoliaPersonalizationContracts.API.V1.Profiles.Reply {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xRatelimitLimit: Int64?
        public var xRatelimitRemaining: Int64?
        public var xRatelimitReset: Int64?

        public init(xRatelimitLimit: Int64? = nil, xRatelimitRemaining: Int64? = nil, xRatelimitReset: Int64? = nil) {
            self.xRatelimitLimit = xRatelimitLimit
            self.xRatelimitRemaining = xRatelimitRemaining
            self.xRatelimitReset = xRatelimitReset
        }
    }
}

extension AlgoliaPersonalizationContracts.API.V1.Profiles.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("userToken")
        public var userToken: String
        @Named("deletedUntil")
        public var deletedUntil: String

        public init(userToken: String, deletedUntil: String) {
            self.userToken = userToken
            self.deletedUntil = deletedUntil
        }
    }
}

extension AlgoliaPersonalizationContracts.API.V1.Profiles.Reply.DeleteHeaders {
    public static var names: [String] { ["x-ratelimit-limit", "x-ratelimit-remaining", "x-ratelimit-reset"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xRatelimitLimit: values.xRatelimitLimit, xRatelimitRemaining: values.xRatelimitRemaining, xRatelimitReset: values.xRatelimitReset)
    }

    public var values: Values { .init(xRatelimitLimit: xRatelimitLimit, xRatelimitRemaining: xRatelimitRemaining, xRatelimitReset: xRatelimitReset) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaPersonalizationContracts.API.V1.Profiles.Reply.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ratelimit-limit")
        public var xRatelimitLimit: Int64?
        @Named("x-ratelimit-remaining")
        public var xRatelimitRemaining: Int64?
        @Named("x-ratelimit-reset")
        public var xRatelimitReset: Int64?

        public init(xRatelimitLimit: Int64? = nil, xRatelimitRemaining: Int64? = nil, xRatelimitReset: Int64? = nil) {
            self.xRatelimitLimit = xRatelimitLimit
            self.xRatelimitRemaining = xRatelimitRemaining
            self.xRatelimitReset = xRatelimitReset
        }
    }
}
