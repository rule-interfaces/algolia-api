public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AlgoliaAgentStudioContracts.API.V1.Unstable {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Context: Context.Interface, Sendable {
        public protocol Interface {
            var compact: AlgoliaAgentStudioContracts.API.V1.Unstable.Context.Compact { get }
            var trim: AlgoliaAgentStudioContracts.API.V1.Unstable.Context.Trim { get }
        }
    }
}

extension AlgoliaAgentStudioContracts.API.V1.Unstable.Context: HTTP.Interface {}
