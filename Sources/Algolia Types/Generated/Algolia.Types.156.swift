import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HitRankingInfo: Hashable, Sendable, JSON.Coded {
        @Named("firstMatchedWord")
        public var firstMatchedWord: Int64
        @Named("geoDistance")
        public var geoDistance: Int64
        @Named("nbExactWords")
        public var nbExactWords: Int64
        @Named("nbTypos")
        public var nbTypos: Int64
        @Named("userScore")
        public var userScore: Int64
        public var filters: Int64?
        @Named("geoPrecision")
        public var geoPrecision: Int64?
        @Named("matchedGeoLocation")
        public var matchedGeoLocation: Algolia.MatchedGeoLocation?
        public var personalization: Algolia.PersonalizationScores?
        public var promoted: Bool?
        @Named("proximityDistance")
        public var proximityDistance: Int64?
        public var words: Int64?
        @Named("promotedByReRanking")
        public var promotedByReRanking: Bool?
        public var composed: [String: Algolia.HitRankingInfo.Composed]?

        public init(
            firstMatchedWord: Int64,
            geoDistance: Int64,
            nbExactWords: Int64,
            nbTypos: Int64,
            userScore: Int64,
            filters: Int64? = nil,
            geoPrecision: Int64? = nil,
            matchedGeoLocation: Algolia.MatchedGeoLocation? = nil,
            personalization: Algolia.PersonalizationScores? = nil,
            promoted: Bool? = nil,
            proximityDistance: Int64? = nil,
            words: Int64? = nil,
            promotedByReRanking: Bool? = nil,
            composed: [String: Algolia.HitRankingInfo.Composed]? = nil
        ) {
            self.firstMatchedWord = firstMatchedWord
            self.geoDistance = geoDistance
            self.nbExactWords = nbExactWords
            self.nbTypos = nbTypos
            self.userScore = userScore
            self.filters = filters
            self.geoPrecision = geoPrecision
            self.matchedGeoLocation = matchedGeoLocation
            self.personalization = personalization
            self.promoted = promoted
            self.proximityDistance = proximityDistance
            self.words = words
            self.promotedByReRanking = promotedByReRanking
            self.composed = composed
        }
    }
}

extension Algolia.HitRankingInfo {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Composed: Hashable, Sendable, JSON.Coded {
        public var index: String
        @Named("injectedItemKey")
        public var injectedItemKey: String

        public init(index: String, injectedItemKey: String) {
            self.index = index
            self.injectedItemKey = injectedItemKey
        }
    }
}
