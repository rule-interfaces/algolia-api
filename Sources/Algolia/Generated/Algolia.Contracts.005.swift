public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AlgoliaContracts.API.V1.Indexes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct All: All.Interface, Sendable {
        public protocol Interface {
            var queries: AlgoliaContracts.API.V1.Indexes.All.Queries { get }
            var batch: AlgoliaContracts.API.V1.Indexes.All.Batch { get }
            var objects: AlgoliaContracts.API.V1.Indexes.All.Objects { get }
            var recommendations: AlgoliaContracts.API.V1.Indexes.All.Recommendations { get }
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.All: HTTP.Interface {}
