import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduleTrigger: Hashable, Sendable, JSON.Coded {
        public let type: Algolia.Ingestion.ScheduleTrigger.TypeValue
        public var cron: String
        @Named("nextRun")
        public var nextRun: String
        @Named("lastRun")
        public var lastRun: String?

        public init(cron: String, nextRun: String, lastRun: String? = nil) {
            self.cron = cron
            self.nextRun = nextRun
            self.lastRun = lastRun
            self.type = .schedule
        }

        private init(type: Algolia.Ingestion.ScheduleTrigger.TypeValue, cron: String, nextRun: String, lastRun: String?) {
            self.type = type
            self.cron = cron
            self.nextRun = nextRun
            self.lastRun = lastRun
        }
    }
}

extension Algolia.Ingestion.ScheduleTrigger.TypeValue {
    public var description: String { rawValue }
}

extension Algolia.Ingestion.ScheduleTrigger {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case schedule
    }
}
