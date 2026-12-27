public import Algolia_Insights_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AlgoliaInsightsContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            func create(_ request: AlgoliaInsightsContracts.API.V1.Events.Request.Create) async throws(Algolia.Insights.Failure) -> Algolia.Insights.EventsResponse
        }
    }
}

extension AlgoliaInsightsContracts.API.V1.Events: HTTP.Interface {}

extension AlgoliaInsightsContracts.API.V1.Events.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "1/events"
        HTTP.Body.json(AlgoliaInsightsContracts.API.V1.Events.Request.Create.self)
    }
}

extension AlgoliaInsightsContracts.API.V1.Events {
    public enum Request {}
}

extension AlgoliaInsightsContracts.API.V1.Events.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var events: [Algolia.Insights.EventsItems]

        public init(events: [Algolia.Insights.EventsItems]) {
            self.events = events
        }
    }
}
