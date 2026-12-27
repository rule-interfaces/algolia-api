import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Insights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConvertedObjectIDs: Hashable, Sendable, JSON.Coded {
        @Named("eventName")
        public var eventName: String
        @Named("eventType")
        public let eventType: Algolia.Insights.ConvertedObjectIDs.EventType
        public var index: String
        @Named("objectIDs")
        public var objectIds: [String]
        @Named("userToken")
        public var userToken: String
        @Named("authenticatedUserToken")
        public var authenticatedUserToken: String?
        public var timestamp: Int64?

        public init(eventName: String, index: String, objectIds: [String], userToken: String, authenticatedUserToken: String? = nil, timestamp: Int64? = nil) {
            self.eventName = eventName
            self.index = index
            self.objectIds = objectIds
            self.userToken = userToken
            self.authenticatedUserToken = authenticatedUserToken
            self.timestamp = timestamp
            self.eventType = .conversion
        }

        private init(
            eventName: String,
            eventType: Algolia.Insights.ConvertedObjectIDs.EventType,
            index: String,
            objectIds: [String],
            userToken: String,
            authenticatedUserToken: String?,
            timestamp: Int64?
        ) {
            self.eventName = eventName
            self.eventType = eventType
            self.index = index
            self.objectIds = objectIds
            self.userToken = userToken
            self.authenticatedUserToken = authenticatedUserToken
            self.timestamp = timestamp
        }
    }
}

extension Algolia.Insights.ConvertedObjectIDs.EventType {
    public var description: String { rawValue }
}

extension Algolia.Insights.ConvertedObjectIDs {
    public enum EventType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case conversion
    }
}
