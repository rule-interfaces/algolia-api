public import JSON
public import JSON_Macros

extension Algolia.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MappingInput: Hashable, Sendable, JSON.Coded {
        public let format: Algolia.Ingestion.MappingInput.Format
        public var actions: [Algolia.Ingestion.MappingKitAction]

        public init(actions: [Algolia.Ingestion.MappingKitAction]) {
            self.actions = actions
            self.format = .mappingkitV1
        }

        private init(format: Algolia.Ingestion.MappingInput.Format, actions: [Algolia.Ingestion.MappingKitAction]) {
            self.format = format
            self.actions = actions
        }
    }
}

extension Algolia.Ingestion.MappingInput.Format {
    public var description: String { rawValue }
}

extension Algolia.Ingestion.MappingInput {
    public enum Format: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mappingkitV1 = "mappingkit/v1"
    }
}
