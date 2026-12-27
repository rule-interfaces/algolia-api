import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StepStartPartV4: Hashable, Sendable, JSON.Coded {
        @Absent(Algolia.Agent.Studio.StepStartPartV4.TypeValue.stepStart)
        public let type: Algolia.Agent.Studio.StepStartPartV4.TypeValue

        public init() {
            self.type = .stepStart
        }

        private init(type: Algolia.Agent.Studio.StepStartPartV4.TypeValue) {
            self.type = type
        }
    }
}

extension Algolia.Agent.Studio.StepStartPartV4.TypeValue {
    public var description: String { rawValue }
}

extension Algolia.Agent.Studio.StepStartPartV4 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case stepStart = "step-start"
    }
}
