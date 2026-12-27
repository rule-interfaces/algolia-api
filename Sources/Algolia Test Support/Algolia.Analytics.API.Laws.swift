public import Algolia_Analytics

extension Algolia.Analytics.API {
    public enum Laws {}
}

extension Algolia.Analytics.API.Laws {
    public static func reads(_ call: Algolia.Analytics.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Algolia.Analytics.API.router)
    }
}
