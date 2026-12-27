import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Crawler {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrowserRequest: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var username: String
        public var password: String
        @Named("waitTime")
        public var waitTime: Algolia.Crawler.WaitTime?

        public init(url: String, username: String, password: String, waitTime: Algolia.Crawler.WaitTime? = nil) {
            self.url = url
            self.username = username
            self.password = password
            self.waitTime = waitTime
        }
    }
}
