public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InjectionMainRecommendSource: Hashable, Sendable, JSON.Coded {
        public var recommend: Algolia.InjectionMainRecommend

        @inline(never)
        public init(recommend: Algolia.InjectionMainRecommend) {
            self.recommend = recommend
        }
    }
}
