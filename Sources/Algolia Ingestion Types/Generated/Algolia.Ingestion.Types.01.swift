import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatchResponse: Hashable, Sendable, JSON.Coded {
        @Named("runID")
        public var runId: String
        @Named("eventID")
        public var eventId: String?
        public var data: [JSON]?
        public var events: [Algolia.Ingestion.Event]?
        public var message: String?
        @Named("createdAt")
        public var createdAt: String?

        public init(runId: String, eventId: String? = nil, data: [JSON]? = nil, events: [Algolia.Ingestion.Event]? = nil, message: String? = nil, createdAt: String? = nil) {
            self.runId = runId
            self.eventId = eventId
            self.data = data
            self.events = events
            self.message = message
            self.createdAt = createdAt
        }
    }
}
