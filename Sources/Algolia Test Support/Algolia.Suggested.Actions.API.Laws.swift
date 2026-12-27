public import Algolia_Suggested_Actions

extension Algolia.Suggested.Actions.API {
    public enum Laws {}
}

extension Algolia.Suggested.Actions.API.Laws {
    public static func reads(_ call: Algolia.Suggested.Actions.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Algolia.Suggested.Actions.API.router)
    }
}
