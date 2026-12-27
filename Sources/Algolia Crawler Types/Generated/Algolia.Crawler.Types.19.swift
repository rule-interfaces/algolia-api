import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Crawler {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SemanticSearch: Hashable, Sendable, JSON.Coded {
        @Named("eventSources")
        public var eventSources: [String]?

        public init(eventSources: [String]? = nil) {
            self.eventSources = eventSources
        }
    }
}
