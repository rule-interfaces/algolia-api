public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AlgoliaPersonalizationAdvancedContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V2: V2.Interface, Sendable {
        public protocol Interface {
            var config: AlgoliaPersonalizationAdvancedContracts.API.V2.Config { get }
            var users: AlgoliaPersonalizationAdvancedContracts.API.V2.Users { get }
            var realtime: AlgoliaPersonalizationAdvancedContracts.API.V2.Realtime { get }
        }
    }
}

extension AlgoliaPersonalizationAdvancedContracts.API.V2: HTTP.Interface {}
