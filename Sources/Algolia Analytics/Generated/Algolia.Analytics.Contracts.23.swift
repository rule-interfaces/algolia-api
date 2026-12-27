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
public import JSON
public import JSON_Macros

extension AlgoliaAnalyticsContracts.API.V2.Abtests {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Estimate: Estimate.Interface, Sendable {
        public protocol Interface {
            func create(
                _ request: AlgoliaAnalyticsContracts.API.V2.Abtests.Estimate.Request.Create
            ) async throws(Algolia.Analytics.Failure) -> HTTP.Reply.Message<AlgoliaAnalyticsContracts.API.V2.Abtests.Estimate.Reply.CreateHeaders, Algolia.Analytics.EstimateABTestResponse>
        }
    }
}

extension AlgoliaAnalyticsContracts.API.V2.Abtests.Estimate: HTTP.Interface {}

extension AlgoliaAnalyticsContracts.API.V2.Abtests.Estimate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/abtests/estimate"
        HTTP.Body.json(AlgoliaAnalyticsContracts.API.V2.Abtests.Estimate.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AlgoliaAnalyticsContracts.API.V2.Abtests.Estimate.Reply.CreateHeaders>,
                HTTP.Reply.JSON<Algolia.Analytics.EstimateABTestResponse.Codec>
            >,
            Algolia.Analytics.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AlgoliaAnalyticsContracts.API.V2.Abtests.Estimate.Reply.CreateHeaders.self), HTTP.Reply.JSON(Algolia.Analytics.EstimateABTestResponse.coder)),
            or: Algolia.Analytics.Failure.refusal
        )
    }
}

extension AlgoliaAnalyticsContracts.API.V2.Abtests.Estimate {
    public enum Request {}
}

extension AlgoliaAnalyticsContracts.API.V2.Abtests.Estimate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var configuration: AlgoliaAnalyticsContracts.API.V2.Abtests.Estimate.Request.Create.Configuration
        public var variants: [Algolia.Analytics.AddABTestsVariantV2]

        public init(configuration: AlgoliaAnalyticsContracts.API.V2.Abtests.Estimate.Request.Create.Configuration, variants: [Algolia.Analytics.AddABTestsVariantV2]) {
            self.configuration = configuration
            self.variants = variants
        }
    }
}

extension AlgoliaAnalyticsContracts.API.V2.Abtests.Estimate {
    public enum Reply {}
}

extension AlgoliaAnalyticsContracts.API.V2.Abtests.Estimate.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension AlgoliaAnalyticsContracts.API.V2.Abtests.Estimate.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Configuration: Hashable, Sendable, JSON.Coded {
        @Named("minimumDetectableEffect")
        public var minimumDetectableEffect: Algolia.Analytics.MinimumDetectableEffectV2
        @Named("featureFilters")
        public var featureFilters: Algolia.Analytics.FeatureFilters?
        public var outliers: Algolia.Analytics.Outliers?
        @Named("emptySearch")
        public var emptySearch: Algolia.Analytics.EmptySearch?

        public init(
            minimumDetectableEffect: Algolia.Analytics.MinimumDetectableEffectV2,
            featureFilters: Algolia.Analytics.FeatureFilters? = nil,
            outliers: Algolia.Analytics.Outliers? = nil,
            emptySearch: Algolia.Analytics.EmptySearch? = nil
        ) {
            self.minimumDetectableEffect = minimumDetectableEffect
            self.featureFilters = featureFilters
            self.outliers = outliers
            self.emptySearch = emptySearch
        }
    }
}

extension AlgoliaAnalyticsContracts.API.V2.Abtests.Estimate.Reply.CreateHeaders {
    public static var names: [String] { ["x-ratelimit-limit", "x-ratelimit-remaining", "x-ratelimit-reset"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xRatelimitLimit: values.xRatelimitLimit, xRatelimitRemaining: values.xRatelimitRemaining, xRatelimitReset: values.xRatelimitReset)
    }

    public var values: Values { .init(xRatelimitLimit: xRatelimitLimit, xRatelimitRemaining: xRatelimitRemaining, xRatelimitReset: xRatelimitReset) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaAnalyticsContracts.API.V2.Abtests.Estimate.Reply.CreateHeaders {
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
