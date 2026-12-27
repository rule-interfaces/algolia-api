import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MappingFieldDirective: Hashable, Sendable, JSON.Coded {
        @Named("fieldKey")
        public var fieldKey: String
        public var value: JSON

        public init(fieldKey: String, value: JSON) {
            self.fieldKey = fieldKey
            self.value = value
        }
    }
}
