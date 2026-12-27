import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Insights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClickedObjectIDsAfterSearch: Hashable, Sendable, JSON.Coded {
        @Named("eventName")
        public var eventName: String
        @Named("eventType")
        public let eventType: Algolia.Insights.ClickedObjectIDsAfterSearch.EventType
        public var index: String
        @Named("objectIDs")
        public var objectIds: [String]
        public var positions: [Int64]
        @Named("queryID")
        public var queryId: String
        @Named("userToken")
        public var userToken: String
        @Named("authenticatedUserToken")
        public var authenticatedUserToken: String?
        public var timestamp: Int64?

        public init(eventName: String, index: String, objectIds: [String], positions: [Int64], queryId: String, userToken: String, authenticatedUserToken: String? = nil, timestamp: Int64? = nil) {
            self.eventName = eventName
            self.index = index
            self.objectIds = objectIds
            self.positions = positions
            self.queryId = queryId
            self.userToken = userToken
            self.authenticatedUserToken = authenticatedUserToken
            self.timestamp = timestamp
            self.eventType = .click
        }

        private init(
            eventName: String,
            eventType: Algolia.Insights.ClickedObjectIDsAfterSearch.EventType,
            index: String,
            objectIds: [String],
            positions: [Int64],
            queryId: String,
            userToken: String,
            authenticatedUserToken: String?,
            timestamp: Int64?
        ) {
            self.eventName = eventName
            self.eventType = eventType
            self.index = index
            self.objectIds = objectIds
            self.positions = positions
            self.queryId = queryId
            self.userToken = userToken
            self.authenticatedUserToken = authenticatedUserToken
            self.timestamp = timestamp
        }
    }
}

extension Algolia.Insights.ClickedObjectIDsAfterSearch.EventType {
    public var description: String { rawValue }
}

extension Algolia.Insights.ClickedObjectIDsAfterSearch {
    public enum EventType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case click
    }
}
