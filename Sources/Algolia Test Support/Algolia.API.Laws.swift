public import Algolia

extension Algolia.API {
    public enum Laws {}
}

extension Algolia.API.Laws {
    public static func reads(_ call: Algolia.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Algolia.API.router)
    }
}
