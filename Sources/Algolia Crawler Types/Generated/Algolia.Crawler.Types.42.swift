public import JSON
public import JSON_Macros

extension Algolia.Crawler {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BannerImage: Hashable, Sendable, JSON.Coded {
        public var urls: [Algolia.Crawler.BannerImageUrl]?
        public var title: String?

        public init(urls: [Algolia.Crawler.BannerImageUrl]? = nil, title: String? = nil) {
            self.urls = urls
            self.title = title
        }
    }
}
