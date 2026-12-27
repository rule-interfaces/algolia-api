public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AlgoliaAgentStudioContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var v1: AlgoliaAgentStudioContracts.API.V1 { get }
        }
    }
}

extension AlgoliaAgentStudioContracts.API: HTTP.Interface {}
