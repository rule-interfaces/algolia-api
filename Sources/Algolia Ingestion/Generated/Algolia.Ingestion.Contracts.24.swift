public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AlgoliaIngestionContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var v1: AlgoliaIngestionContracts.API.V1 { get }
            var v2: AlgoliaIngestionContracts.API.V2 { get }
        }
    }
}

extension AlgoliaIngestionContracts.API: HTTP.Interface {}
