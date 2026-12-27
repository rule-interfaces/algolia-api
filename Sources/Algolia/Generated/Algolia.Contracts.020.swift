public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AlgoliaContracts.API.V1.Indexes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Recommend: Recommend.Interface, Sendable {
        public protocol Interface {
            var rules: AlgoliaContracts.API.V1.Indexes.Recommend.Rules { get }
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Recommend: HTTP.Interface {}
