public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StartStepPart: Hashable, Sendable, JSON.Coded {
        public let type: Algolia.Agent.Studio.StartStepPart.TypeValue

        public init() {
            self.type = .startStep
        }

        private init(type: Algolia.Agent.Studio.StartStepPart.TypeValue) {
            self.type = type
        }
    }
}

extension Algolia.Agent.Studio.StartStepPart.TypeValue {
    public var description: String { rawValue }
}

extension Algolia.Agent.Studio.StartStepPart {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case startStep = "start-step"
    }
}
