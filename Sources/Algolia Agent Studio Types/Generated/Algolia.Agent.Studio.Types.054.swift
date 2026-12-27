import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageEvent: Hashable, Sendable, JSON.Coded {
        @Named("eventType")
        public var eventType: String
        @Named("eventName")
        public var eventName: String
        @Named("objectId")
        public var objectId: String?

        public init(eventType: String, eventName: String, objectId: String? = nil) {
            self.eventType = eventType
            self.eventName = eventName
            self.objectId = objectId
        }
    }
}
