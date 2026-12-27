public import JSON
public import JSON_Macros

extension Algolia.Analytics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilterDefinition: Hashable, Sendable, JSON.Coded {
        public var kind: String
        public var domain: String?
        public var `operator`: String?
        public var parameter: Algolia.Analytics.ParameterReference?

        public init(kind: String, domain: String? = nil, operator: String? = nil, parameter: Algolia.Analytics.ParameterReference? = nil) {
            self.kind = kind
            self.domain = domain
            self.`operator` = `operator`
            self.parameter = parameter
        }
    }
}
