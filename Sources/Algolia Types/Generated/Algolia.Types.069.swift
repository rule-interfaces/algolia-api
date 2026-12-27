import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Widgets: Hashable, Sendable, JSON.Coded {
        public var banners: [Algolia.Banner]?
        @Named("resultCard")
        public var resultCard: Algolia.ResultCard?

        public init(banners: [Algolia.Banner]? = nil, resultCard: Algolia.ResultCard? = nil) {
            self.banners = banners
            self.resultCard = resultCard
        }
    }
}
