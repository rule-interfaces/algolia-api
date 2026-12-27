public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AlgoliaAgentStudioContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var agents: AlgoliaAgentStudioContracts.API.V1.Agents { get }
            var configuration: AlgoliaAgentStudioContracts.API.V1.Configuration { get }
            var feedback: AlgoliaAgentStudioContracts.API.V1.Feedback { get }
            var providers: AlgoliaAgentStudioContracts.API.V1.Providers { get }
            var secretKeys: AlgoliaAgentStudioContracts.API.V1.SecretKeys { get }
            var unstable: AlgoliaAgentStudioContracts.API.V1.Unstable { get }
            var userData: AlgoliaAgentStudioContracts.API.V1.UserData { get }
        }
    }
}

extension AlgoliaAgentStudioContracts.API.V1: HTTP.Interface {}
