public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AlgoliaPersonalizationContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var profiles: AlgoliaPersonalizationContracts.API.V1.Profiles { get }
            var strategies: AlgoliaPersonalizationContracts.API.V1.Strategies { get }
        }
    }
}

extension AlgoliaPersonalizationContracts.API.V1: HTTP.Interface {}
