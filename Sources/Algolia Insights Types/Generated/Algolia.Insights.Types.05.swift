import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Insights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PurchasedObjectIDsAfterSearch: Hashable, Sendable, JSON.Coded {
        @Named("eventName")
        public var eventName: String
        @Named("eventType")
        public let eventType: Algolia.Insights.PurchasedObjectIDsAfterSearch.EventType
        @Named("eventSubtype")
        public let eventSubtype: Algolia.Insights.PurchasedObjectIDsAfterSearch.EventSubtype
        public var index: String
        @Named("objectIDs")
        public var objectIds: [String]
        @Named("userToken")
        public var userToken: String
        @Named("objectData")
        public var objectData: [Algolia.Insights.ObjectDataAfterSearch]
        @Named("authenticatedUserToken")
        public var authenticatedUserToken: String?
        public var currency: String?
        public var timestamp: Int64?
        public var value: Algolia.Insights.Value?

        public init(
            eventName: String,
            index: String,
            objectIds: [String],
            userToken: String,
            objectData: [Algolia.Insights.ObjectDataAfterSearch],
            authenticatedUserToken: String? = nil,
            currency: String? = nil,
            timestamp: Int64? = nil,
            value: Algolia.Insights.Value? = nil
        ) {
            self.eventName = eventName
            self.index = index
            self.objectIds = objectIds
            self.userToken = userToken
            self.objectData = objectData
            self.authenticatedUserToken = authenticatedUserToken
            self.currency = currency
            self.timestamp = timestamp
            self.value = value
            self.eventType = .conversion
            self.eventSubtype = .purchase
        }

        private init(
            eventName: String,
            eventType: Algolia.Insights.PurchasedObjectIDsAfterSearch.EventType,
            eventSubtype: Algolia.Insights.PurchasedObjectIDsAfterSearch.EventSubtype,
            index: String,
            objectIds: [String],
            userToken: String,
            objectData: [Algolia.Insights.ObjectDataAfterSearch],
            authenticatedUserToken: String?,
            currency: String?,
            timestamp: Int64?,
            value: Algolia.Insights.Value?
        ) {
            self.eventName = eventName
            self.eventType = eventType
            self.eventSubtype = eventSubtype
            self.index = index
            self.objectIds = objectIds
            self.userToken = userToken
            self.objectData = objectData
            self.authenticatedUserToken = authenticatedUserToken
            self.currency = currency
            self.timestamp = timestamp
            self.value = value
        }
    }
}

extension Algolia.Insights.PurchasedObjectIDsAfterSearch.EventType {
    public var description: String { rawValue }
}

extension Algolia.Insights.PurchasedObjectIDsAfterSearch.EventSubtype {
    public var description: String { rawValue }
}

extension Algolia.Insights.PurchasedObjectIDsAfterSearch {
    public enum EventType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case conversion
    }
}

extension Algolia.Insights.PurchasedObjectIDsAfterSearch {
    public enum EventSubtype: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case purchase
    }
}
