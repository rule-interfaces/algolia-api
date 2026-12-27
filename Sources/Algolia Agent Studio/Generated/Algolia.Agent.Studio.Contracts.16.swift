public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AlgoliaAgentStudioContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Unstable: Unstable.Interface, Sendable {
        public protocol Interface {
            var context: AlgoliaAgentStudioContracts.API.V1.Unstable.Context { get }
        }
    }
}

extension AlgoliaAgentStudioContracts.API.V1.Unstable: HTTP.Interface {}
