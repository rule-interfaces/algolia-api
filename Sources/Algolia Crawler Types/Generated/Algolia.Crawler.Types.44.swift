public import JSON
public import JSON_Macros

extension Algolia.Crawler {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BannerImageUrl: Hashable, Sendable, JSON.Coded {
        public var url: String?

        public init(url: String? = nil) {
            self.url = url
        }
    }
}
