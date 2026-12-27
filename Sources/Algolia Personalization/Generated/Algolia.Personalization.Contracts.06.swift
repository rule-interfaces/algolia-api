public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AlgoliaPersonalizationContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var v1: AlgoliaPersonalizationContracts.API.V1 { get }
        }
    }
}

extension AlgoliaPersonalizationContracts.API: HTTP.Interface {}
