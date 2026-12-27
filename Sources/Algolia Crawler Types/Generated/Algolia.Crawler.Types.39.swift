public import JSON
public import JSON_Macros

extension Algolia.Crawler {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Banner: Hashable, Sendable, JSON.Coded {
        public var image: Algolia.Crawler.BannerImage?
        public var link: Algolia.Crawler.BannerLink?

        public init(image: Algolia.Crawler.BannerImage? = nil, link: Algolia.Crawler.BannerLink? = nil) {
            self.image = image
            self.link = link
        }
    }
}
