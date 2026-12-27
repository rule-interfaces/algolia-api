import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuardrailOutcome: Hashable, Sendable, JSON.Coded {
        public var blocked: Bool
        public var category: String
        @Named("guardrailType")
        public var guardrailType: Algolia.Agent.Studio.GuardrailOutcome.GuardrailType?

        public init(blocked: Bool, category: String, guardrailType: Algolia.Agent.Studio.GuardrailOutcome.GuardrailType? = nil) {
            self.blocked = blocked
            self.category = category
            self.guardrailType = guardrailType
        }
    }
}

extension Algolia.Agent.Studio.GuardrailOutcome.GuardrailType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "input": .input
            case "output": .output
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .input: "input"
        case .output: "output"
        case .other(let value): value
        }
    }
}

extension Algolia.Agent.Studio.GuardrailOutcome {
    public enum GuardrailType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case input
        case output
        case other(String)
    }
}
