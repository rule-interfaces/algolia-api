public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AlgoliaCrawlerContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var crawlers: AlgoliaCrawlerContracts.API.V1.Crawlers { get }
            var domains: AlgoliaCrawlerContracts.API.V1.Domains { get }
        }
    }
}

extension AlgoliaCrawlerContracts.API.V1: HTTP.Interface {}
