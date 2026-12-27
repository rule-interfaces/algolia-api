public import JSON
public import JSON_Macros

extension Algolia.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Notifications: Hashable, Sendable, JSON.Coded {
        public var email: Algolia.Ingestion.Notifications.Email

        public init(email: Algolia.Ingestion.Notifications.Email) {
            self.email = email
        }
    }
}

extension Algolia.Ingestion.Notifications {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Email: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}
