import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataGuardrailViolationPartV5: Hashable, Sendable, JSON.Coded {
        @Absent(Algolia.Agent.Studio.DataGuardrailViolationPartV5.TypeValue.dataGuardrailViolation)
        public let type: Algolia.Agent.Studio.DataGuardrailViolationPartV5.TypeValue
        public var data: Algolia.Agent.Studio.GuardrailViolationDataV5

        public init(data: Algolia.Agent.Studio.GuardrailViolationDataV5) {
            self.data = data
            self.type = .dataGuardrailViolation
        }

        private init(type: Algolia.Agent.Studio.DataGuardrailViolationPartV5.TypeValue, data: Algolia.Agent.Studio.GuardrailViolationDataV5) {
            self.type = type
            self.data = data
        }
    }
}

extension Algolia.Agent.Studio.DataGuardrailViolationPartV5.TypeValue {
    public var description: String { rawValue }
}

extension Algolia.Agent.Studio.DataGuardrailViolationPartV5 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dataGuardrailViolation = "data-guardrail-violation"
    }
}
