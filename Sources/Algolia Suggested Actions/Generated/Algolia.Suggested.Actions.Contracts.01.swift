public import Algolia_Suggested_Actions_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AlgoliaSuggestedActionsContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SuggestedActions: SuggestedActions.Interface, Sendable {
        public protocol Interface {
            func dismiss(suggestionId: String, _ request: AlgoliaSuggestedActionsContracts.API.V2.SuggestedActions.Request.Dismiss) async throws(Algolia.Suggested.Actions.Failure) -> JSON
            func undoDismiss(suggestionId: String, _ request: AlgoliaSuggestedActionsContracts.API.V2.SuggestedActions.Request.UndoDismiss) async throws(Algolia.Suggested.Actions.Failure) -> JSON
            func list(
                _ query: AlgoliaSuggestedActionsContracts.API.V2.SuggestedActions.Request.ListQuery
            ) async throws(Algolia.Suggested.Actions.Failure) -> Algolia.Suggested.Actions.ListSuggestionsResponse
            func create(_ request: AlgoliaSuggestedActionsContracts.API.V2.SuggestedActions.Request.Create) async throws(Algolia.Suggested.Actions.Failure) -> Algolia.Suggested.Actions.Suggestion
            func get(suggestionId: String) async throws(Algolia.Suggested.Actions.Failure) -> Algolia.Suggested.Actions.Suggestion
        }
    }
}

extension AlgoliaSuggestedActionsContracts.API.V2.SuggestedActions: HTTP.Interface {}

extension AlgoliaSuggestedActionsContracts.API.V2.SuggestedActions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/suggested-actions"
        HTTP.Query.form(AlgoliaSuggestedActionsContracts.API.V2.SuggestedActions.Request.ListQuery.self)
    }
}

extension AlgoliaSuggestedActionsContracts.API.V2.SuggestedActions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/suggested-actions"
        HTTP.Body.json(AlgoliaSuggestedActionsContracts.API.V2.SuggestedActions.Request.Create.self)
    }
}

extension AlgoliaSuggestedActionsContracts.API.V2.SuggestedActions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/suggested-actions"
        \.suggestionId
    }
}

extension AlgoliaSuggestedActionsContracts.API.V2.SuggestedActions.Dismiss: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/suggested-actions"
        HTTP.Segment.Value<String>(ending: ":dismiss")
        HTTP.Body.json(AlgoliaSuggestedActionsContracts.API.V2.SuggestedActions.Request.Dismiss.self)
    }
}

extension AlgoliaSuggestedActionsContracts.API.V2.SuggestedActions.UndoDismiss: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/suggested-actions"
        HTTP.Segment.Value<String>(ending: ":undoDismiss")
        HTTP.Body.json(AlgoliaSuggestedActionsContracts.API.V2.SuggestedActions.Request.UndoDismiss.self)
    }
}

extension AlgoliaSuggestedActionsContracts.API.V2.SuggestedActions {
    public enum Request {}
}

extension AlgoliaSuggestedActionsContracts.API.V2.SuggestedActions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("target.appId")
        public var targetAppId: String
        @Named("target.index")
        public var targetIndex: String?
        @Named("userId")
        public var userId: String?
        @Named("excludeDismissed")
        public var excludeDismissed: Bool?

        public init(targetAppId: String, targetIndex: String? = nil, userId: String? = nil, excludeDismissed: Bool? = nil) {
            self.targetAppId = targetAppId
            self.targetIndex = targetIndex
            self.userId = userId
            self.excludeDismissed = excludeDismissed
        }
    }
}

extension AlgoliaSuggestedActionsContracts.API.V2.SuggestedActions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var type: AlgoliaSuggestedActionsContracts.API.V2.SuggestedActions.Request.Create.TypeValue
        public var target: Algolia.Suggested.Actions.Target
        public var provenance: Algolia.Suggested.Actions.Provenance?
        @Named("validFor")
        public var validFor: String?
        public var title: String?
        public var description: String?
        public var payload: JSON?
        public var completion: Algolia.Suggested.Actions.Completion?
        public var metadata: JSON?
        public var creation: Algolia.Suggested.Actions.Creation?

        public init(
            type: AlgoliaSuggestedActionsContracts.API.V2.SuggestedActions.Request.Create.TypeValue,
            target: Algolia.Suggested.Actions.Target,
            provenance: Algolia.Suggested.Actions.Provenance? = nil,
            validFor: String? = nil,
            title: String? = nil,
            description: String? = nil,
            payload: JSON? = nil,
            completion: Algolia.Suggested.Actions.Completion? = nil,
            metadata: JSON? = nil,
            creation: Algolia.Suggested.Actions.Creation? = nil
        ) {
            self.type = type
            self.target = target
            self.provenance = provenance
            self.validFor = validFor
            self.title = title
            self.description = description
            self.payload = payload
            self.completion = completion
            self.metadata = metadata
            self.creation = creation
        }
    }
}

extension AlgoliaSuggestedActionsContracts.API.V2.SuggestedActions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Dismiss: Hashable, Sendable, JSON.Coded {
        @Named("userId")
        public var userId: String

        public init(userId: String) {
            self.userId = userId
        }
    }
}

extension AlgoliaSuggestedActionsContracts.API.V2.SuggestedActions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UndoDismiss: Hashable, Sendable, JSON.Coded {
        @Named("userId")
        public var userId: String

        public init(userId: String) {
            self.userId = userId
        }
    }
}

extension AlgoliaSuggestedActionsContracts.API.V2.SuggestedActions.Request.Create.TypeValue {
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

extension AlgoliaSuggestedActionsContracts.API.V2.SuggestedActions.Request.Create {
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
