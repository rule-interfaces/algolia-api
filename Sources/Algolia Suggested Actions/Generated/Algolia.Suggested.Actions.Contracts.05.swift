public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AlgoliaSuggestedActionsContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var v2: AlgoliaSuggestedActionsContracts.API.V2 { get }
        }
    }
}

extension AlgoliaSuggestedActionsContracts.API: HTTP.Interface {}
