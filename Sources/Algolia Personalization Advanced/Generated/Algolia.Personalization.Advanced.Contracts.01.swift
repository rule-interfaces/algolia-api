public import Algolia_Personalization_Advanced_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AlgoliaPersonalizationAdvancedContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Config: Config.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Algolia.Personalization.Advanced.Failure) -> Algolia.Personalization.Advanced.ConfigurationObject
            func replace(
                _ request: AlgoliaPersonalizationAdvancedContracts.API.V2.Config.Request.Replace
            ) async throws(Algolia.Personalization.Advanced.Failure) -> AlgoliaPersonalizationAdvancedContracts.API.V2.Config.Reply.Replace
        }
    }
}

extension AlgoliaPersonalizationAdvancedContracts.API.V2.Config: HTTP.Interface {}

extension AlgoliaPersonalizationAdvancedContracts.API.V2.Config.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/config"
    }
}

extension AlgoliaPersonalizationAdvancedContracts.API.V2.Config.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2/config"
        HTTP.Body.json(AlgoliaPersonalizationAdvancedContracts.API.V2.Config.Request.Replace.self)
    }
}

extension AlgoliaPersonalizationAdvancedContracts.API.V2.Config {
    public enum Request {}
}

extension AlgoliaPersonalizationAdvancedContracts.API.V2.Config.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var indices: [AlgoliaPersonalizationAdvancedContracts.API.V2.Config.Request.Replace.Indices]
        @Named("personalizationReRanking")
        public var personalizationReRanking: AlgoliaPersonalizationAdvancedContracts.API.V2.Config.Request.Replace.PersonalizationReRanking
        @Named("profileType")
        public let profileType: AlgoliaPersonalizationAdvancedContracts.API.V2.Config.Request.Replace.ProfileType
        public var features: Algolia.Personalization.Advanced.Features

        public init(
            indices: [AlgoliaPersonalizationAdvancedContracts.API.V2.Config.Request.Replace.Indices],
            personalizationReRanking: AlgoliaPersonalizationAdvancedContracts.API.V2.Config.Request.Replace.PersonalizationReRanking,
            features: Algolia.Personalization.Advanced.Features
        ) {
            self.indices = indices
            self.personalizationReRanking = personalizationReRanking
            self.features = features
            self.profileType = .basic
        }

        private init(
            indices: [AlgoliaPersonalizationAdvancedContracts.API.V2.Config.Request.Replace.Indices],
            personalizationReRanking: AlgoliaPersonalizationAdvancedContracts.API.V2.Config.Request.Replace.PersonalizationReRanking,
            profileType: AlgoliaPersonalizationAdvancedContracts.API.V2.Config.Request.Replace.ProfileType,
            features: Algolia.Personalization.Advanced.Features
        ) {
            self.indices = indices
            self.personalizationReRanking = personalizationReRanking
            self.profileType = profileType
            self.features = features
        }
    }
}

extension AlgoliaPersonalizationAdvancedContracts.API.V2.Config {
    public enum Reply {}
}

extension AlgoliaPersonalizationAdvancedContracts.API.V2.Config.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var status: Double
        public var errors: [Algolia.Personalization.Advanced.Issue]
        public var warnings: [Algolia.Personalization.Advanced.Issue]
        public var message: String

        public init(status: Double, errors: [Algolia.Personalization.Advanced.Issue], warnings: [Algolia.Personalization.Advanced.Issue], message: String) {
            self.status = status
            self.errors = errors
            self.warnings = warnings
            self.message = message
        }
    }
}

extension AlgoliaPersonalizationAdvancedContracts.API.V2.Config.Request.Replace.Indices.Source.TypeValue {
    public var description: String { rawValue }
}

extension AlgoliaPersonalizationAdvancedContracts.API.V2.Config.Request.Replace.Indices.Source {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case insights
    }
}

extension AlgoliaPersonalizationAdvancedContracts.API.V2.Config.Request.Replace.Indices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Source: Hashable, Sendable, JSON.Coded {
        public let type: AlgoliaPersonalizationAdvancedContracts.API.V2.Config.Request.Replace.Indices.Source.TypeValue
        public var events: Algolia.Personalization.Advanced.Events?

        public init(events: Algolia.Personalization.Advanced.Events? = nil) {
            self.events = events
            self.type = .insights
        }

        private init(type: AlgoliaPersonalizationAdvancedContracts.API.V2.Config.Request.Replace.Indices.Source.TypeValue, events: Algolia.Personalization.Advanced.Events?) {
            self.type = type
            self.events = events
        }
    }
}

extension AlgoliaPersonalizationAdvancedContracts.API.V2.Config.Request.Replace.PersonalizationReRanking {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "low": .low
            case "medium": .medium
            case "high": .high
            case "maximum": .maximum
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .maximum: "maximum"
        case .other(let value): value
        }
    }
}

extension AlgoliaPersonalizationAdvancedContracts.API.V2.Config.Request.Replace.ProfileType {
    public var description: String { rawValue }
}

extension AlgoliaPersonalizationAdvancedContracts.API.V2.Config.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Indices: Hashable, Sendable, JSON.Coded {
        public var index: String?
        public var affinities: [String]?
        public var source: AlgoliaPersonalizationAdvancedContracts.API.V2.Config.Request.Replace.Indices.Source?

        public init(index: String? = nil, affinities: [String]? = nil, source: AlgoliaPersonalizationAdvancedContracts.API.V2.Config.Request.Replace.Indices.Source? = nil) {
            self.index = index
            self.affinities = affinities
            self.source = source
        }
    }
}

extension AlgoliaPersonalizationAdvancedContracts.API.V2.Config.Request.Replace {
    public enum PersonalizationReRanking: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case low
        case medium
        case high
        case maximum
        case other(String)
    }
}

extension AlgoliaPersonalizationAdvancedContracts.API.V2.Config.Request.Replace {
    public enum ProfileType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case basic
    }
}
