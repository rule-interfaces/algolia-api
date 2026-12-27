public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Algolia.Suggested.Actions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Suggestion: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: Algolia.Suggested.Actions.Suggestion.TypeValue?
        public var description: String?
        public var title: String?
        public var target: Algolia.Suggested.Actions.Target?
        @Named("directAdoption")
        public var directAdoption: Algolia.Suggested.Actions.SuggestionOption?
        @Named("abTest")
        public var abTest: Algolia.Suggested.Actions.SuggestionOption?
        public var provenance: Algolia.Suggested.Actions.Provenance?
        public var state: Algolia.Suggested.Actions.Suggestion.State?
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("expiresAt")
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("adoptionDetectedAt")
        public var adoptionDetectedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("dismissedAt")
        public var dismissedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("withdrawnAt")
        public var withdrawnAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var payload: JSON?
        public var completion: Algolia.Suggested.Actions.Completion?
        public var metadata: JSON?
        public var creation: Algolia.Suggested.Actions.Creation?

        public init(
            id: String? = nil,
            type: Algolia.Suggested.Actions.Suggestion.TypeValue? = nil,
            description: String? = nil,
            title: String? = nil,
            target: Algolia.Suggested.Actions.Target? = nil,
            directAdoption: Algolia.Suggested.Actions.SuggestionOption? = nil,
            abTest: Algolia.Suggested.Actions.SuggestionOption? = nil,
            provenance: Algolia.Suggested.Actions.Provenance? = nil,
            state: Algolia.Suggested.Actions.Suggestion.State? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            adoptionDetectedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dismissedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            withdrawnAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            payload: JSON? = nil,
            completion: Algolia.Suggested.Actions.Completion? = nil,
            metadata: JSON? = nil,
            creation: Algolia.Suggested.Actions.Creation? = nil
        ) {
            self.id = id
            self.type = type
            self.description = description
            self.title = title
            self.target = target
            self.directAdoption = directAdoption
            self.abTest = abTest
            self.provenance = provenance
            self.state = state
            self.createdAt = createdAt
            self.expiresAt = expiresAt
            self.adoptionDetectedAt = adoptionDetectedAt
            self.dismissedAt = dismissedAt
            self.withdrawnAt = withdrawnAt
            self.payload = payload
            self.completion = completion
            self.metadata = metadata
            self.creation = creation
        }
    }
}

extension Algolia.Suggested.Actions.Suggestion.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SUGGESTION_TYPE_UNSPECIFIED": .suggestionTypeUnspecified
            case "ACTIVATE_DYNAMIC_RE_RANKING": .activateDynamicReRanking
            case "ACTIVATE_PERSONALIZATION": .activatePersonalization
            case "ACTIVATE_NEURAL_SEARCH": .activateNeuralSearch
            case "ACTIVATE_ADVANCED_PERSONALIZATION": .activateAdvancedPersonalization
            case "UPDATE_INDEX_SETTINGS": .updateIndexSettings
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .suggestionTypeUnspecified: "SUGGESTION_TYPE_UNSPECIFIED"
        case .activateDynamicReRanking: "ACTIVATE_DYNAMIC_RE_RANKING"
        case .activatePersonalization: "ACTIVATE_PERSONALIZATION"
        case .activateNeuralSearch: "ACTIVATE_NEURAL_SEARCH"
        case .activateAdvancedPersonalization: "ACTIVATE_ADVANCED_PERSONALIZATION"
        case .updateIndexSettings: "UPDATE_INDEX_SETTINGS"
        case .other(let value): value
        }
    }
}

extension Algolia.Suggested.Actions.Suggestion.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SUGGESTION_STATE_UNSPECIFIED": .suggestionStateUnspecified
            case "ACTIVE": .active
            case "EXPIRED": .expired
            case "WITHDRAWN": .withdrawn
            case "COMPLETED": .completed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .suggestionStateUnspecified: "SUGGESTION_STATE_UNSPECIFIED"
        case .active: "ACTIVE"
        case .expired: "EXPIRED"
        case .withdrawn: "WITHDRAWN"
        case .completed: "COMPLETED"
        case .other(let value): value
        }
    }
}

extension Algolia.Suggested.Actions.Suggestion {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case suggestionTypeUnspecified
        case activateDynamicReRanking
        case activatePersonalization
        case activateNeuralSearch
        case activateAdvancedPersonalization
        case updateIndexSettings
        case other(String)
    }
}

extension Algolia.Suggested.Actions.Suggestion {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case suggestionStateUnspecified
        case active
        case expired
        case withdrawn
        case completed
        case other(String)
    }
}
