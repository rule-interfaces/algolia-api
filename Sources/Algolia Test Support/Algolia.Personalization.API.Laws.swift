public import Algolia_Personalization

extension Algolia.Personalization.API {
    public enum Laws {}
}

extension Algolia.Personalization.API.Laws {
    public static func reads(_ call: Algolia.Personalization.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Algolia.Personalization.API.router)
    }
}
