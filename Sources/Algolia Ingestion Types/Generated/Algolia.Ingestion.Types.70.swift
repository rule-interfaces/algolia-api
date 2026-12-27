public import JSON
public import JSON_Macros

extension Algolia.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamingInput: Hashable, Sendable, JSON.Coded {
        public var mapping: Algolia.Ingestion.MappingInput

        public init(mapping: Algolia.Ingestion.MappingInput) {
            self.mapping = mapping
        }
    }
}
