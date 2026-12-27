public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AlgoliaContracts.API.V1.Dictionaries {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct All: All.Interface, Sendable {
        public protocol Interface {
            var settings: AlgoliaContracts.API.V1.Dictionaries.All.Settings { get }
            var languages: AlgoliaContracts.API.V1.Dictionaries.All.Languages { get }
        }
    }
}

extension AlgoliaContracts.API.V1.Dictionaries.All: HTTP.Interface {}
