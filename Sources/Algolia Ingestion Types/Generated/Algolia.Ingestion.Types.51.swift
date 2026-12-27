import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthAlgoliaInsightsPartial: Hashable, Sendable, JSON.Coded {
        @Named("appID")
        public var appId: String?
        @Named("apiKey")
        public var apiKey: String?

        public init(appId: String? = nil, apiKey: String? = nil) {
            self.appId = appId
            self.apiKey = apiKey
        }
    }
}
