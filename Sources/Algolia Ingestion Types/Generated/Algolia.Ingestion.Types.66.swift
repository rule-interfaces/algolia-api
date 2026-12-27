public import JSON
public import JSON_Macros

extension Algolia.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnDemandTriggerInput: Hashable, Sendable, JSON.Coded {
        public let type: Algolia.Ingestion.OnDemandTriggerInput.TypeValue

        public init() {
            self.type = .onDemand
        }

        private init(type: Algolia.Ingestion.OnDemandTriggerInput.TypeValue) {
            self.type = type
        }
    }
}

extension Algolia.Ingestion.OnDemandTriggerInput.TypeValue {
    public var description: String { rawValue }
}

extension Algolia.Ingestion.OnDemandTriggerInput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case onDemand
    }
}
