public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AlgoliaContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Security: Security.Interface, Sendable {
        public protocol Interface {
            var sources: AlgoliaContracts.API.V1.Security.Sources { get }
        }
    }
}

extension AlgoliaContracts.API.V1.Security: HTTP.Interface {}
