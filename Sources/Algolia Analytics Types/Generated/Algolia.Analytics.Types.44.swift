public import JSON
public import JSON_Macros

extension Algolia.Analytics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ParameterReference: Hashable, Sendable, JSON.Coded {
        public var kind: String
        public var domain: String?

        public init(kind: String, domain: String? = nil) {
            self.kind = kind
            self.domain = domain
        }
    }
}
