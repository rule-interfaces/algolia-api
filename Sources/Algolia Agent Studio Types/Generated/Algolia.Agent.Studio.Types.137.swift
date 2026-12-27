import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuardrailViolationDataV5: Hashable, Sendable, JSON.Coded {
        public var category: String
        @Named("guardrailType")
        public var guardrailType: String?
        @Named("fallbackResponse")
        public var fallbackResponse: String?
        @Rest
        public var additional: [String: JSON]

        public init(category: String, guardrailType: String? = nil, fallbackResponse: String? = nil, additional: [String: JSON] = [:]) {
            self.category = category
            self.guardrailType = guardrailType
            self.fallbackResponse = fallbackResponse
            self.additional = additional
        }
    }
}
