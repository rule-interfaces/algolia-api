public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AlgoliaIngestionContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var push: AlgoliaIngestionContracts.API.V1.Push { get }
            var authentications: AlgoliaIngestionContracts.API.V1.Authentications { get }
            var destinations: AlgoliaIngestionContracts.API.V1.Destinations { get }
            var sources: AlgoliaIngestionContracts.API.V1.Sources { get }
            var tasks: AlgoliaIngestionContracts.API.V1.Tasks { get }
            var transformations: AlgoliaIngestionContracts.API.V1.Transformations { get }
            var runs: AlgoliaIngestionContracts.API.V1.Runs { get }
        }
    }
}

extension AlgoliaIngestionContracts.API.V1: HTTP.Interface {}
