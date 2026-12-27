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

extension AlgoliaPersonalizationContracts.API.V1.Profiles {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Personalization: Personalization.Interface, Sendable {
        public protocol Interface {
            func get(
                userToken: String
            ) async throws(Algolia.Personalization.Failure)
                -> HTTP.Reply.Message<AlgoliaPersonalizationContracts.API.V1.Profiles.Personalization.Reply.GetHeaders, AlgoliaPersonalizationContracts.API.V1.Profiles.Personalization.Reply.Get>
        }
    }
}

extension AlgoliaPersonalizationContracts.API.V1.Profiles.Personalization: HTTP.Interface {}

extension AlgoliaPersonalizationContracts.API.V1.Profiles.Personalization.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "1/profiles/personalization"
        \.userToken
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AlgoliaPersonalizationContracts.API.V1.Profiles.Personalization.Reply.GetHeaders>,
                HTTP.Reply.JSON<AlgoliaPersonalizationContracts.API.V1.Profiles.Personalization.Reply.Get.Codec>
            >,
            Algolia.Personalization.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AlgoliaPersonalizationContracts.API.V1.Profiles.Personalization.Reply.GetHeaders.self),
                HTTP.Reply.JSON(AlgoliaPersonalizationContracts.API.V1.Profiles.Personalization.Reply.Get.coder)
            ),
            or: Algolia.Personalization.Failure.refusal
        )
    }
}

extension AlgoliaPersonalizationContracts.API.V1.Profiles.Personalization {
    public enum Reply {}
}

extension AlgoliaPersonalizationContracts.API.V1.Profiles.Personalization.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension AlgoliaPersonalizationContracts.API.V1.Profiles.Personalization.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("userToken")
        public var userToken: String
        @Named("lastEventAt")
        public var lastEventAt: String
        public var scores: JSON

        public init(userToken: String, lastEventAt: String, scores: JSON) {
            self.userToken = userToken
            self.lastEventAt = lastEventAt
            self.scores = scores
        }
    }
}

extension AlgoliaPersonalizationContracts.API.V1.Profiles.Personalization.Reply.GetHeaders {
    public static var names: [String] { ["x-ratelimit-limit", "x-ratelimit-remaining", "x-ratelimit-reset"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xRatelimitLimit: values.xRatelimitLimit, xRatelimitRemaining: values.xRatelimitRemaining, xRatelimitReset: values.xRatelimitReset)
    }

    public var values: Values { .init(xRatelimitLimit: xRatelimitLimit, xRatelimitRemaining: xRatelimitRemaining, xRatelimitReset: xRatelimitReset) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaPersonalizationContracts.API.V1.Profiles.Personalization.Reply.GetHeaders {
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
