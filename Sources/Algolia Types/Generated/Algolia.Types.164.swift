public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InjectedItemRecommendSource: Hashable, Sendable, JSON.Coded {
        public var recommend: Algolia.InjectedItemRecommend

        @inline(never)
        public init(recommend: Algolia.InjectedItemRecommend) {
            self.recommend = recommend
        }
    }
}
