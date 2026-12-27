public import Algolia_Crawler

extension Algolia.Crawler.API {
    public enum Laws {}
}

extension Algolia.Crawler.API.Laws {
    public static func reads(_ call: Algolia.Crawler.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Algolia.Crawler.API.router)
    }
}
