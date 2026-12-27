public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Banner: Hashable, Sendable, JSON.Coded {
        public var image: Algolia.BannerImage?
        public var link: Algolia.BannerLink?

        public init(image: Algolia.BannerImage? = nil, link: Algolia.BannerLink? = nil) {
            self.image = image
            self.link = link
        }
    }
}
