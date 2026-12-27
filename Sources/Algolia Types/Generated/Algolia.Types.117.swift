import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Multifeed: Hashable, Sendable, JSON.Coded {
        public var feeds: [String: Algolia.InnerFeedID]
        @Named("feedsOrder")
        public var feedsOrder: [String]?

        public init(feeds: [String: Algolia.InnerFeedID], feedsOrder: [String]? = nil) {
            self.feeds = feeds
            self.feedsOrder = feedsOrder
        }
    }
}
