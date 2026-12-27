public import Algolia_Suggested_Actions_Types
public import Coder
import Coder_Macros
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension AlgoliaSuggestedActionsContracts.API.V2.Goals {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Suggestions: Suggestions.Interface, Sendable {
        public protocol Interface {
            func list(goalId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Algolia.Suggested.Actions.Failure) -> Algolia.Suggested.Actions.ListSuggestionsResponse
            func replace(
                goalId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: AlgoliaSuggestedActionsContracts.API.V2.Goals.Suggestions.Request.Replace
            ) async throws(Algolia.Suggested.Actions.Failure) -> Algolia.Suggested.Actions.ReplaceGoalSuggestionsResponse
        }
    }
}

extension AlgoliaSuggestedActionsContracts.API.V2.Goals.Suggestions: HTTP.Interface {}

extension AlgoliaSuggestedActionsContracts.API.V2.Goals.Suggestions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/goals"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "suggestions"
    }
}

extension AlgoliaSuggestedActionsContracts.API.V2.Goals.Suggestions.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2/goals"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "suggestions"
        HTTP.Body.json(AlgoliaSuggestedActionsContracts.API.V2.Goals.Suggestions.Request.Replace.self)
    }
}

extension AlgoliaSuggestedActionsContracts.API.V2.Goals.Suggestions {
    public enum Request {}
}

extension AlgoliaSuggestedActionsContracts.API.V2.Goals.Suggestions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("suggestionIds")
        public var suggestionIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?

        public init(suggestionIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil) {
            self.suggestionIds = suggestionIds
        }
    }
}
