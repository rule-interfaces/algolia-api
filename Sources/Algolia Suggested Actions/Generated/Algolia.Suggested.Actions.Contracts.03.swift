public import Algolia_Suggested_Actions_Types
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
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

extension AlgoliaSuggestedActionsContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Goals: Goals.Interface, Sendable {
        public protocol Interface {
            var suggestions: AlgoliaSuggestedActionsContracts.API.V2.Goals.Suggestions { get }
            func list(_ query: AlgoliaSuggestedActionsContracts.API.V2.Goals.Request.ListQuery) async throws(Algolia.Suggested.Actions.Failure) -> Algolia.Suggested.Actions.ListGoalsResponse
            func create(_ request: AlgoliaSuggestedActionsContracts.API.V2.Goals.Request.Create) async throws(Algolia.Suggested.Actions.Failure) -> Algolia.Suggested.Actions.Goal
            func get(goalId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Algolia.Suggested.Actions.Failure) -> Algolia.Suggested.Actions.Goal
            func update(
                goalId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: AlgoliaSuggestedActionsContracts.API.V2.Goals.Request.Update
            ) async throws(Algolia.Suggested.Actions.Failure) -> Algolia.Suggested.Actions.Goal
            func delete(goalId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Algolia.Suggested.Actions.Failure) -> Algolia.Suggested.Actions.Goal
        }
    }
}

extension AlgoliaSuggestedActionsContracts.API.V2.Goals: HTTP.Interface {}

extension AlgoliaSuggestedActionsContracts.API.V2.Goals.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/goals"
        HTTP.Query.form(AlgoliaSuggestedActionsContracts.API.V2.Goals.Request.ListQuery.self)
    }
}

extension AlgoliaSuggestedActionsContracts.API.V2.Goals.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/goals"
        HTTP.Body.json(AlgoliaSuggestedActionsContracts.API.V2.Goals.Request.Create.self)
    }
}

extension AlgoliaSuggestedActionsContracts.API.V2.Goals.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/goals"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension AlgoliaSuggestedActionsContracts.API.V2.Goals.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "2/goals"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(AlgoliaSuggestedActionsContracts.API.V2.Goals.Request.Update.self)
    }
}

extension AlgoliaSuggestedActionsContracts.API.V2.Goals.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2/goals"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension AlgoliaSuggestedActionsContracts.API.V2.Goals {
    public enum Request {}
}

extension AlgoliaSuggestedActionsContracts.API.V2.Goals.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("appId")
        public var appId: String
        public var index: String

        public init(appId: String, index: String) {
            self.appId = appId
            self.index = index
        }
    }
}

extension AlgoliaSuggestedActionsContracts.API.V2.Goals.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("appId")
        public var appId: String
        public var index: String
        @Named("originalGoal")
        public var originalGoal: String
        @Named("refinedGoal")
        public var refinedGoal: String
        @Named("createdBy")
        public var createdBy: String
        public var metric: String?
        public var target: String?
        public var timeframe: String?

        public init(appId: String, index: String, originalGoal: String, refinedGoal: String, createdBy: String, metric: String? = nil, target: String? = nil, timeframe: String? = nil) {
            self.appId = appId
            self.index = index
            self.originalGoal = originalGoal
            self.refinedGoal = refinedGoal
            self.createdBy = createdBy
            self.metric = metric
            self.target = target
            self.timeframe = timeframe
        }
    }
}

extension AlgoliaSuggestedActionsContracts.API.V2.Goals.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("originalGoal")
        public var originalGoal: String?
        @Named("refinedGoal")
        public var refinedGoal: String?
        public var metric: String?
        public var target: String?
        public var timeframe: String?

        public init(originalGoal: String? = nil, refinedGoal: String? = nil, metric: String? = nil, target: String? = nil, timeframe: String? = nil) {
            self.originalGoal = originalGoal
            self.refinedGoal = refinedGoal
            self.metric = metric
            self.target = target
            self.timeframe = timeframe
        }
    }
}
