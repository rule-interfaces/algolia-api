public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AlgoliaSuggestedActionsContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V2: V2.Interface, Sendable {
        public protocol Interface {
            var suggestedActions: AlgoliaSuggestedActionsContracts.API.V2.SuggestedActions { get }
            var goals: AlgoliaSuggestedActionsContracts.API.V2.Goals { get }
        }
    }
}

extension AlgoliaSuggestedActionsContracts.API.V2: HTTP.Interface {}
