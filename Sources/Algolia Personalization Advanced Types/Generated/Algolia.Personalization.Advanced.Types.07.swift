import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Personalization.Advanced {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConfigurationStatus: Hashable, Sendable, JSON.Coded {
        public var type: Algolia.Personalization.Advanced.ConfigurationStatus.TypeValue?
        public var errors: [Algolia.Personalization.Advanced.ConfigurationStatus.Errors]?
        @Named("lastUpdatedAt")
        public var lastUpdatedAt: String?

        public init(
            type: Algolia.Personalization.Advanced.ConfigurationStatus.TypeValue? = nil,
            errors: [Algolia.Personalization.Advanced.ConfigurationStatus.Errors]? = nil,
            lastUpdatedAt: String? = nil
        ) {
            self.type = type
            self.errors = errors
            self.lastUpdatedAt = lastUpdatedAt
        }
    }
}

extension Algolia.Personalization.Advanced.ConfigurationStatus.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "active": .active
            case "paused": .paused
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .active: "active"
        case .paused: "paused"
        case .other(let value): value
        }
    }
}

extension Algolia.Personalization.Advanced.ConfigurationStatus.Errors {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "blocked": .blocked
            case "deleted": .deleted
            case "no_perso_access": .noPersoAccess
            case "all_attr_value_filtered": .allAttrValueFiltered
            case "missing_index": .missingIndex
            case "no_events_last_30_days": .noEventsLast30Days
            case "pending_pipelines": .pendingPipelines
            case "invalid_config": .invalidConfig
            case "all_facets_invalid": .allFacetsInvalid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .blocked: "blocked"
        case .deleted: "deleted"
        case .noPersoAccess: "no_perso_access"
        case .allAttrValueFiltered: "all_attr_value_filtered"
        case .missingIndex: "missing_index"
        case .noEventsLast30Days: "no_events_last_30_days"
        case .pendingPipelines: "pending_pipelines"
        case .invalidConfig: "invalid_config"
        case .allFacetsInvalid: "all_facets_invalid"
        case .other(let value): value
        }
    }
}

extension Algolia.Personalization.Advanced.ConfigurationStatus {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case active
        case paused
        case other(String)
    }
}

extension Algolia.Personalization.Advanced.ConfigurationStatus {
    public enum Errors: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case blocked
        case deleted
        case noPersoAccess
        case allAttrValueFiltered
        case missingIndex
        case noEventsLast30Days
        case pendingPipelines
        case invalidConfig
        case allFacetsInvalid
        case other(String)
    }
}
