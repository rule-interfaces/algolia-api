public import JSON
public import JSON_Macros

extension Algolia.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionTrigger: Hashable, Sendable, JSON.Coded {
        public let type: Algolia.Ingestion.SubscriptionTrigger.TypeValue

        public init() {
            self.type = .subscription
        }

        private init(type: Algolia.Ingestion.SubscriptionTrigger.TypeValue) {
            self.type = type
        }
    }
}

extension Algolia.Ingestion.SubscriptionTrigger.TypeValue {
    public var description: String { rawValue }
}

extension Algolia.Ingestion.SubscriptionTrigger {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case subscription
    }
}
