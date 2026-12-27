import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnDemandTrigger: Hashable, Sendable, JSON.Coded {
        public let type: Algolia.Ingestion.OnDemandTrigger.TypeValue
        @Named("lastRun")
        public var lastRun: String?

        public init(lastRun: String? = nil) {
            self.lastRun = lastRun
            self.type = .onDemand
        }

        private init(type: Algolia.Ingestion.OnDemandTrigger.TypeValue, lastRun: String?) {
            self.type = type
            self.lastRun = lastRun
        }
    }
}

extension Algolia.Ingestion.OnDemandTrigger.TypeValue {
    public var description: String { rawValue }
}

extension Algolia.Ingestion.OnDemandTrigger {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case onDemand
    }
}
