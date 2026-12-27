public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AlgoliaPersonalizationContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Strategies: Strategies.Interface, Sendable {
        public protocol Interface {
            var personalization: AlgoliaPersonalizationContracts.API.V1.Strategies.Personalization { get }
        }
    }
}

extension AlgoliaPersonalizationContracts.API.V1.Strategies: HTTP.Interface {}
