import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Insights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Instantsearch: Hashable, Sendable, JSON.Coded {
        @Named("eventName")
        public var eventName: String
        @Named("eventType")
        public let eventType: Algolia.Insights.Instantsearch.EventType
        @Named("userToken")
        public var userToken: String
        @Named("authenticatedUserToken")
        public var authenticatedUserToken: String?
        public var timestamp: Int64?
        @Named("agentID")
        public var agentId: String?

        public init(eventName: String, userToken: String, authenticatedUserToken: String? = nil, timestamp: Int64? = nil, agentId: String? = nil) {
            self.eventName = eventName
            self.userToken = userToken
            self.authenticatedUserToken = authenticatedUserToken
            self.timestamp = timestamp
            self.agentId = agentId
            self.eventType = .instantsearch
        }

        private init(eventName: String, eventType: Algolia.Insights.Instantsearch.EventType, userToken: String, authenticatedUserToken: String?, timestamp: Int64?, agentId: String?) {
            self.eventName = eventName
            self.eventType = eventType
            self.userToken = userToken
            self.authenticatedUserToken = authenticatedUserToken
            self.timestamp = timestamp
            self.agentId = agentId
        }
    }
}

extension Algolia.Insights.Instantsearch.EventType {
    public var description: String { rawValue }
}

extension Algolia.Insights.Instantsearch {
    public enum EventType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case instantsearch
    }
}
