public import Algolia_Agent_Studio

extension Algolia.Agent.Studio.API {
    public enum Laws {}
}

extension Algolia.Agent.Studio.API.Laws {
    public static func reads(_ call: Algolia.Agent.Studio.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Algolia.Agent.Studio.API.router)
    }
}
