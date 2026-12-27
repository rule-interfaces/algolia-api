import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Insights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConvertedFilters: Hashable, Sendable, JSON.Coded {
        @Named("eventName")
        public var eventName: String
        @Named("eventType")
        public let eventType: Algolia.Insights.ConvertedFilters.EventType
        public var index: String
        public var filters: [String]
        @Named("userToken")
        public var userToken: String
        @Named("authenticatedUserToken")
        public var authenticatedUserToken: String?
        public var timestamp: Int64?

        public init(eventName: String, index: String, filters: [String], userToken: String, authenticatedUserToken: String? = nil, timestamp: Int64? = nil) {
            self.eventName = eventName
            self.index = index
            self.filters = filters
            self.userToken = userToken
            self.authenticatedUserToken = authenticatedUserToken
            self.timestamp = timestamp
            self.eventType = .conversion
        }

        private init(
            eventName: String,
            eventType: Algolia.Insights.ConvertedFilters.EventType,
            index: String,
            filters: [String],
            userToken: String,
            authenticatedUserToken: String?,
            timestamp: Int64?
        ) {
            self.eventName = eventName
            self.eventType = eventType
            self.index = index
            self.filters = filters
            self.userToken = userToken
            self.authenticatedUserToken = authenticatedUserToken
            self.timestamp = timestamp
        }
    }
}

extension Algolia.Insights.ConvertedFilters.EventType {
    public var description: String { rawValue }
}

extension Algolia.Insights.ConvertedFilters {
    public enum EventType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case conversion
    }
}
