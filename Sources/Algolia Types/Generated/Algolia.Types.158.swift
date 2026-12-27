import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResultsInjectedItemInfoResponse: Hashable, Sendable, JSON.Coded {
        public var key: String
        @Named("appliedRules")
        public var appliedRules: [Algolia.ResultsInjectedItemAppliedRulesInfoResponse]?
        @Rest
        public var additional: [String: JSON]

        public init(key: String, appliedRules: [Algolia.ResultsInjectedItemAppliedRulesInfoResponse]? = nil, additional: [String: JSON] = [:]) {
            self.key = key
            self.appliedRules = appliedRules
            self.additional = additional
        }
    }
}
