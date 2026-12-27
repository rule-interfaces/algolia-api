public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AlgoliaContracts.API.V1.Compositions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct All: All.Interface, Sendable {
        public protocol Interface {
            var batch: AlgoliaContracts.API.V1.Compositions.All.Batch { get }
        }
    }
}

extension AlgoliaContracts.API.V1.Compositions.All: HTTP.Interface {}
