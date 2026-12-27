public import Algolia_Monitoring

extension Algolia.Monitoring.API {
    public enum Laws {}
}

extension Algolia.Monitoring.API.Laws {
    public static func reads(_ call: Algolia.Monitoring.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Algolia.Monitoring.API.router)
    }
}
