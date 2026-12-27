import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthAlgoliaInsights: Hashable, Sendable, JSON.Coded {
        @Named("appID")
        public var appId: String
        @Named("apiKey")
        public var apiKey: String

        public init(appId: String, apiKey: String) {
            self.appId = appId
            self.apiKey = apiKey
        }
    }
}
