extension Algolia {
    @frozen public enum Service: Hashable, Sendable {
        case application(Algolia.Application)
        case analytics(Algolia.Region.Analytics)
        case insights(Algolia.Region.Analytics)
        case ingestion(Algolia.Region)
        case personalization(Algolia.Region)
        case advancedPersonalization(Algolia.Region)
        case querySuggestions(Algolia.Region)
        case suggestedActions(Algolia.Region)
        case monitoring
        case crawler
    }
}
