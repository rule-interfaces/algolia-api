public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AlgoliaCrawlerContracts.API.V1.Crawlers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Urls: Urls.Interface, Sendable {
        public protocol Interface {
            var crawl: AlgoliaCrawlerContracts.API.V1.Crawlers.Urls.Crawl { get }
        }
    }
}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.Urls: HTTP.Interface {}
