public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AlgoliaCrawlerContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var v1: AlgoliaCrawlerContracts.API.V1 { get }
        }
    }
}

extension AlgoliaCrawlerContracts.API: HTTP.Interface {}
