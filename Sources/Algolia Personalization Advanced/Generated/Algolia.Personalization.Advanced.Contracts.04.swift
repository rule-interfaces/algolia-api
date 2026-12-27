public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AlgoliaPersonalizationAdvancedContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Realtime: Realtime.Interface, Sendable {
        public protocol Interface {
            var users: AlgoliaPersonalizationAdvancedContracts.API.V2.Realtime.Users { get }
        }
    }
}

extension AlgoliaPersonalizationAdvancedContracts.API.V2.Realtime: HTTP.Interface {}
