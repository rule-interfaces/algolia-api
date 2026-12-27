import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Analytics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeatureFilters: Hashable, Sendable, JSON.Coded {
        @Named("dynamicReRanking")
        public var dynamicReRanking: Bool?
        @Named("aiPerso")
        public var aiPerso: Bool?
        @Named("multiSignalRanking")
        public var multiSignalRanking: Bool?

        public init(dynamicReRanking: Bool? = nil, aiPerso: Bool? = nil, multiSignalRanking: Bool? = nil) {
            self.dynamicReRanking = dynamicReRanking
            self.aiPerso = aiPerso
            self.multiSignalRanking = multiSignalRanking
        }
    }
}
