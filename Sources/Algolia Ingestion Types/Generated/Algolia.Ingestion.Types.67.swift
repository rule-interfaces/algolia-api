public import JSON
public import JSON_Macros

extension Algolia.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduleTriggerInput: Hashable, Sendable, JSON.Coded {
        public let type: Algolia.Ingestion.ScheduleTriggerInput.TypeValue
        public var cron: String

        public init(cron: String) {
            self.cron = cron
            self.type = .schedule
        }

        private init(type: Algolia.Ingestion.ScheduleTriggerInput.TypeValue, cron: String) {
            self.type = type
            self.cron = cron
        }
    }
}

extension Algolia.Ingestion.ScheduleTriggerInput.TypeValue {
    public var description: String { rawValue }
}

extension Algolia.Ingestion.ScheduleTriggerInput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case schedule
    }
}
