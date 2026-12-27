public import JSON
public import JSON_Macros

extension Algolia.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TriggerUpdateInput: Hashable, Sendable, JSON.Coded {
        public var cron: String

        public init(cron: String) {
            self.cron = cron
        }
    }
}
