import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MappingKitAction: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var trigger: String
        @Named("fieldDirectives")
        public var fieldDirectives: [Algolia.Ingestion.MappingFieldDirective]
        public var id: String?

        public init(enabled: Bool, trigger: String, fieldDirectives: [Algolia.Ingestion.MappingFieldDirective], id: String? = nil) {
            self.enabled = enabled
            self.trigger = trigger
            self.fieldDirectives = fieldDirectives
            self.id = id
        }
    }
}
