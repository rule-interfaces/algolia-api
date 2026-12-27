public import Algolia_Ingestion

extension Algolia.Ingestion.API {
    public enum Laws {}
}

extension Algolia.Ingestion.API.Laws {
    public static func reads(_ call: Algolia.Ingestion.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Algolia.Ingestion.API.router)
    }
}
