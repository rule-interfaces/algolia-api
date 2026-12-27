public import JSON
public import JSON_Macros

extension Algolia.Analytics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ParameterDefinition: Hashable, Sendable, JSON.Coded {
        public var kind: String
        public var value: Algolia.Analytics.ParameterValue
        public var domain: String?

        public init(kind: String, value: Algolia.Analytics.ParameterValue, domain: String? = nil) {
            self.kind = kind
            self.value = value
            self.domain = domain
        }
    }
}
