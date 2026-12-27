public import Algolia_Personalization_Advanced

extension Algolia.Personalization.Advanced.API {
    public enum Laws {}
}

extension Algolia.Personalization.Advanced.API.Laws {
    public static func reads(_ call: Algolia.Personalization.Advanced.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Algolia.Personalization.Advanced.API.router)
    }
}
