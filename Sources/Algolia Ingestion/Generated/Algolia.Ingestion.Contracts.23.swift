public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AlgoliaIngestionContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V2: V2.Interface, Sendable {
        public protocol Interface {
            var tasks: AlgoliaIngestionContracts.API.V2.Tasks { get }
        }
    }
}

extension AlgoliaIngestionContracts.API.V2: HTTP.Interface {}
