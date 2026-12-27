public import Algolia_Insights

extension Algolia.Insights.API {
    public enum Laws {}
}

extension Algolia.Insights.API.Laws {
    public static func reads(_ call: Algolia.Insights.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Algolia.Insights.API.router)
    }
}
