public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AlgoliaCrawlerContracts.API.V1.Crawlers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stats: Stats.Interface, Sendable {
        public protocol Interface {
            var urls: AlgoliaCrawlerContracts.API.V1.Crawlers.Stats.Urls { get }
        }
    }
}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.Stats: HTTP.Interface {}
