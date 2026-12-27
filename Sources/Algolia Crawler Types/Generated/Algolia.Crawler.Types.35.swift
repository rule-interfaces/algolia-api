public import JSON
public import JSON_Macros

extension Algolia.Crawler {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoginRequestOptions: Hashable, Sendable, JSON.Coded {
        public var method: String?
        public var headers: Algolia.Crawler.Headers?
        public var body: String?
        public var timeout: Int64?

        public init(method: String? = nil, headers: Algolia.Crawler.Headers? = nil, body: String? = nil, timeout: Int64? = nil) {
            self.method = method
            self.headers = headers
            self.body = body
            self.timeout = timeout
        }
    }
}
