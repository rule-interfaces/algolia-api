public import Algolia_Query_Suggestions

extension Algolia.Query.Suggestions.API {
    public enum Laws {}
}

extension Algolia.Query.Suggestions.API.Laws {
    public static func reads(_ call: Algolia.Query.Suggestions.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Algolia.Query.Suggestions.API.router)
    }
}
