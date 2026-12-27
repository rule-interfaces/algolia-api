import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StepStartPartV5: Hashable, Sendable, JSON.Coded {
        @Absent(Algolia.Agent.Studio.StepStartPartV5.TypeValue.stepStart)
        public let type: Algolia.Agent.Studio.StepStartPartV5.TypeValue

        public init() {
            self.type = .stepStart
        }

        private init(type: Algolia.Agent.Studio.StepStartPartV5.TypeValue) {
            self.type = type
        }
    }
}

extension Algolia.Agent.Studio.StepStartPartV5.TypeValue {
    public var description: String { rawValue }
}

extension Algolia.Agent.Studio.StepStartPartV5 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case stepStart = "step-start"
    }
}
