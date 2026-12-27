public import JSON
public import JSON_Macros

extension Algolia.Crawler {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RequestOptions: Hashable, Sendable, JSON.Coded {
        public var proxy: String?
        public var timeout: Int64?
        public var retries: Int64?
        public var headers: Algolia.Crawler.Headers?

        public init(proxy: String? = nil, timeout: Int64? = nil, retries: Int64? = nil, headers: Algolia.Crawler.Headers? = nil) {
            self.proxy = proxy
            self.timeout = timeout
            self.retries = retries
            self.headers = headers
        }
    }
}
