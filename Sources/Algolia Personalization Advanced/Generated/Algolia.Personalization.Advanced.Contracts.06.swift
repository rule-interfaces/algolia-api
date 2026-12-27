public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AlgoliaPersonalizationAdvancedContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var v2: AlgoliaPersonalizationAdvancedContracts.API.V2 { get }
        }
    }
}

extension AlgoliaPersonalizationAdvancedContracts.API: HTTP.Interface {}
