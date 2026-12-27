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

extension AlgoliaPersonalizationContracts.API.V1.Strategies {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Personalization: Personalization.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Algolia.Personalization.Failure)
                -> HTTP.Reply.Message<AlgoliaPersonalizationContracts.API.V1.Strategies.Personalization.Reply.GetHeaders, Algolia.Personalization.PersonalizationStrategyParams>
            func update(
                _ request: AlgoliaPersonalizationContracts.API.V1.Strategies.Personalization.Request.Update
            ) async throws(Algolia.Personalization.Failure) -> AlgoliaPersonalizationContracts.API.V1.Strategies.Personalization.Reply.Update
        }
    }
}

extension AlgoliaPersonalizationContracts.API.V1.Strategies.Personalization: HTTP.Interface {}

extension AlgoliaPersonalizationContracts.API.V1.Strategies.Personalization.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "1/strategies/personalization"
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AlgoliaPersonalizationContracts.API.V1.Strategies.Personalization.Reply.GetHeaders>,
                HTTP.Reply.JSON<Algolia.Personalization.PersonalizationStrategyParams.Codec>
            >,
            Algolia.Personalization.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AlgoliaPersonalizationContracts.API.V1.Strategies.Personalization.Reply.GetHeaders.self),
                HTTP.Reply.JSON(Algolia.Personalization.PersonalizationStrategyParams.coder)
            ),
            or: Algolia.Personalization.Failure.refusal
        )
    }
}

extension AlgoliaPersonalizationContracts.API.V1.Strategies.Personalization.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "1/strategies/personalization"
        HTTP.Body.json(AlgoliaPersonalizationContracts.API.V1.Strategies.Personalization.Request.Update.self)
    }
}

extension AlgoliaPersonalizationContracts.API.V1.Strategies.Personalization {
    public enum Request {}
}

extension AlgoliaPersonalizationContracts.API.V1.Strategies.Personalization.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("eventsScoring")
        public var eventsScoring: [Algolia.Personalization.EventsScoring]
        @Named("facetsScoring")
        public var facetsScoring: [Algolia.Personalization.FacetsScoring]
        @Named("personalizationImpact")
        public var personalizationImpact: Int64

        public init(eventsScoring: [Algolia.Personalization.EventsScoring], facetsScoring: [Algolia.Personalization.FacetsScoring], personalizationImpact: Int64) {
            self.eventsScoring = eventsScoring
            self.facetsScoring = facetsScoring
            self.personalizationImpact = personalizationImpact
        }
    }
}

extension AlgoliaPersonalizationContracts.API.V1.Strategies.Personalization {
    public enum Reply {}
}

extension AlgoliaPersonalizationContracts.API.V1.Strategies.Personalization.Reply {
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

extension AlgoliaPersonalizationContracts.API.V1.Strategies.Personalization.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var message: String

        public init(message: String) {
            self.message = message
        }
    }
}

extension AlgoliaPersonalizationContracts.API.V1.Strategies.Personalization.Reply.GetHeaders {
    public static var names: [String] { ["x-ratelimit-limit", "x-ratelimit-remaining", "x-ratelimit-reset"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xRatelimitLimit: values.xRatelimitLimit, xRatelimitRemaining: values.xRatelimitRemaining, xRatelimitReset: values.xRatelimitReset)
    }

    public var values: Values { .init(xRatelimitLimit: xRatelimitLimit, xRatelimitRemaining: xRatelimitRemaining, xRatelimitReset: xRatelimitReset) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaPersonalizationContracts.API.V1.Strategies.Personalization.Reply.GetHeaders {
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
