import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Insights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddedToCartObjectIDsAfterSearch: Hashable, Sendable, JSON.Coded {
        @Named("eventName")
        public var eventName: String
        @Named("eventType")
        public let eventType: Algolia.Insights.AddedToCartObjectIDsAfterSearch.EventType
        @Named("eventSubtype")
        public let eventSubtype: Algolia.Insights.AddedToCartObjectIDsAfterSearch.EventSubtype
        public var index: String
        @Named("queryID")
        public var queryId: String
        @Named("objectIDs")
        public var objectIds: [String]
        @Named("userToken")
        public var userToken: String
        @Named("authenticatedUserToken")
        public var authenticatedUserToken: String?
        public var currency: String?
        @Named("objectData")
        public var objectData: [Algolia.Insights.ObjectDataAfterSearch]?
        public var timestamp: Int64?
        public var value: Algolia.Insights.Value?

        public init(
            eventName: String,
            index: String,
            queryId: String,
            objectIds: [String],
            userToken: String,
            authenticatedUserToken: String? = nil,
            currency: String? = nil,
            objectData: [Algolia.Insights.ObjectDataAfterSearch]? = nil,
            timestamp: Int64? = nil,
            value: Algolia.Insights.Value? = nil
        ) {
            self.eventName = eventName
            self.index = index
            self.queryId = queryId
            self.objectIds = objectIds
            self.userToken = userToken
            self.authenticatedUserToken = authenticatedUserToken
            self.currency = currency
            self.objectData = objectData
            self.timestamp = timestamp
            self.value = value
            self.eventType = .conversion
            self.eventSubtype = .addToCart
        }

        private init(
            eventName: String,
            eventType: Algolia.Insights.AddedToCartObjectIDsAfterSearch.EventType,
            eventSubtype: Algolia.Insights.AddedToCartObjectIDsAfterSearch.EventSubtype,
            index: String,
            queryId: String,
            objectIds: [String],
            userToken: String,
            authenticatedUserToken: String?,
            currency: String?,
            objectData: [Algolia.Insights.ObjectDataAfterSearch]?,
            timestamp: Int64?,
            value: Algolia.Insights.Value?
        ) {
            self.eventName = eventName
            self.eventType = eventType
            self.eventSubtype = eventSubtype
            self.index = index
            self.queryId = queryId
            self.objectIds = objectIds
            self.userToken = userToken
            self.authenticatedUserToken = authenticatedUserToken
            self.currency = currency
            self.objectData = objectData
            self.timestamp = timestamp
            self.value = value
        }
    }
}

extension Algolia.Insights.AddedToCartObjectIDsAfterSearch.EventType {
    public var description: String { rawValue }
}

extension Algolia.Insights.AddedToCartObjectIDsAfterSearch.EventSubtype {
    public var description: String { rawValue }
}

extension Algolia.Insights.AddedToCartObjectIDsAfterSearch {
    public enum EventType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case conversion
    }
}

extension Algolia.Insights.AddedToCartObjectIDsAfterSearch {
    public enum EventSubtype: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case addToCart
    }
}
