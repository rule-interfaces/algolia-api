import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Crawler {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Widgets: Hashable, Sendable, JSON.Coded {
        public var banners: [Algolia.Crawler.Banner]?
        @Named("resultCard")
        public var resultCard: Algolia.Crawler.ResultCard?

        public init(banners: [Algolia.Crawler.Banner]? = nil, resultCard: Algolia.Crawler.ResultCard? = nil) {
            self.banners = banners
            self.resultCard = resultCard
        }
    }
}
