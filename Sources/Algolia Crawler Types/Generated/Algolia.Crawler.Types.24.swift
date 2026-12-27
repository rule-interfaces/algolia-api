import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Crawler {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FetchRequest: Hashable, Sendable, JSON.Coded {
        public var url: String
        @Named("requestOptions")
        public var requestOptions: Algolia.Crawler.LoginRequestOptions?

        public init(url: String, requestOptions: Algolia.Crawler.LoginRequestOptions? = nil) {
            self.url = url
            self.requestOptions = requestOptions
        }
    }
}
