import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Insights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddedToCartObjectIDs: Hashable, Sendable, JSON.Coded {
        @Named("eventName")
        public var eventName: String
        @Named("eventType")
        public let eventType: Algolia.Insights.AddedToCartObjectIDs.EventType
        @Named("eventSubtype")
        public let eventSubtype: Algolia.Insights.AddedToCartObjectIDs.EventSubtype
        public var index: String
        @Named("objectIDs")
        public var objectIds: [String]
        @Named("userToken")
        public var userToken: String
        @Named("authenticatedUserToken")
        public var authenticatedUserToken: String?
        public var currency: String?
        @Named("objectData")
        public var objectData: [Algolia.Insights.ObjectData]?
        public var timestamp: Int64?
        public var value: Algolia.Insights.Value?

        public init(
            eventName: String,
            index: String,
            objectIds: [String],
            userToken: String,
            authenticatedUserToken: String? = nil,
            currency: String? = nil,
            objectData: [Algolia.Insights.ObjectData]? = nil,
            timestamp: Int64? = nil,
            value: Algolia.Insights.Value? = nil
        ) {
            self.eventName = eventName
            self.index = index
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
            eventType: Algolia.Insights.AddedToCartObjectIDs.EventType,
            eventSubtype: Algolia.Insights.AddedToCartObjectIDs.EventSubtype,
            index: String,
            objectIds: [String],
            userToken: String,
            authenticatedUserToken: String?,
            currency: String?,
            objectData: [Algolia.Insights.ObjectData]?,
            timestamp: Int64?,
            value: Algolia.Insights.Value?
        ) {
            self.eventName = eventName
            self.eventType = eventType
            self.eventSubtype = eventSubtype
            self.index = index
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

extension Algolia.Insights.AddedToCartObjectIDs.EventType {
    public var description: String { rawValue }
}

extension Algolia.Insights.AddedToCartObjectIDs.EventSubtype {
    public var description: String { rawValue }
}

extension Algolia.Insights.AddedToCartObjectIDs {
    public enum EventType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case conversion
    }
}

extension Algolia.Insights.AddedToCartObjectIDs {
    public enum EventSubtype: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case addToCart
    }
}
