import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Personalization {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersonalizationStrategyParams: Hashable, Sendable, JSON.Coded {
        @Named("eventsScoring")
        public var eventsScoring: [Algolia.Personalization.EventsScoring]
        @Named("facetsScoring")
        public var facetsScoring: [Algolia.Personalization.FacetsScoring]
        @Named("personalizationImpact")
        public var personalizationImpact: Int64

        public init(eventsScoring: [Algolia.Personalization.EventsScoring], facetsScoring: [Algolia.Personalization.FacetsScoring], personalizationImpact: Int64) {
            self.eventsScoring = eventsScoring
            self.facetsScoring = facetsScoring
            self.personalizationImpact = personalizationImpact
        }
    }
}
