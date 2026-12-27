import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Personalization.Advanced {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConfigurationObject: Hashable, Sendable, JSON.Coded {
        public var indices: [Algolia.Personalization.Advanced.ConfigurationObject.Indices]
        @Named("profileType")
        public let profileType: Algolia.Personalization.Advanced.ConfigurationObject.ProfileType
        public var status: Algolia.Personalization.Advanced.ConfigurationStatus
        public var features: Algolia.Personalization.Advanced.Features
        @Named("personalizationReRanking")
        public var personalizationReRanking: Algolia.Personalization.Advanced.ConfigurationObject.PersonalizationReRanking?

        public init(
            indices: [Algolia.Personalization.Advanced.ConfigurationObject.Indices],
            status: Algolia.Personalization.Advanced.ConfigurationStatus,
            features: Algolia.Personalization.Advanced.Features,
            personalizationReRanking: Algolia.Personalization.Advanced.ConfigurationObject.PersonalizationReRanking? = nil
        ) {
            self.indices = indices
            self.status = status
            self.features = features
            self.personalizationReRanking = personalizationReRanking
            self.profileType = .basic
        }

        private init(
            indices: [Algolia.Personalization.Advanced.ConfigurationObject.Indices],
            profileType: Algolia.Personalization.Advanced.ConfigurationObject.ProfileType,
            status: Algolia.Personalization.Advanced.ConfigurationStatus,
            features: Algolia.Personalization.Advanced.Features,
            personalizationReRanking: Algolia.Personalization.Advanced.ConfigurationObject.PersonalizationReRanking?
        ) {
            self.indices = indices
            self.profileType = profileType
            self.status = status
            self.features = features
            self.personalizationReRanking = personalizationReRanking
        }
    }
}

extension Algolia.Personalization.Advanced.ConfigurationObject.Indices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Source: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var events: Algolia.Personalization.Advanced.Events?

        public init(type: String? = nil, events: Algolia.Personalization.Advanced.Events? = nil) {
            self.type = type
            self.events = events
        }
    }
}

extension Algolia.Personalization.Advanced.ConfigurationObject.PersonalizationReRanking {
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

extension Algolia.Personalization.Advanced.ConfigurationObject.ProfileType {
    public var description: String { rawValue }
}

extension Algolia.Personalization.Advanced.ConfigurationObject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Indices: Hashable, Sendable, JSON.Coded {
        public var index: String
        public var affinities: [String]
        public var source: Algolia.Personalization.Advanced.ConfigurationObject.Indices.Source
        public var errors: [Algolia.Personalization.Advanced.Issue]
        public var warnings: [Algolia.Personalization.Advanced.Issue]
        @Named("lastUpdatedAt")
        public var lastUpdatedAt: String

        public init(
            index: String,
            affinities: [String],
            source: Algolia.Personalization.Advanced.ConfigurationObject.Indices.Source,
            errors: [Algolia.Personalization.Advanced.Issue],
            warnings: [Algolia.Personalization.Advanced.Issue],
            lastUpdatedAt: String
        ) {
            self.index = index
            self.affinities = affinities
            self.source = source
            self.errors = errors
            self.warnings = warnings
            self.lastUpdatedAt = lastUpdatedAt
        }
    }
}

extension Algolia.Personalization.Advanced.ConfigurationObject {
    public enum PersonalizationReRanking: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case low
        case medium
        case high
        case maximum
        case other(String)
    }
}

extension Algolia.Personalization.Advanced.ConfigurationObject {
    public enum ProfileType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case basic
    }
}
