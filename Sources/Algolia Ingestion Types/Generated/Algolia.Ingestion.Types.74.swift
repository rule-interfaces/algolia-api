public import JSON
public import JSON_Macros

extension Algolia.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransformationNoCode: Hashable, Sendable, JSON.Coded {
        public var steps: [JSON]

        public init(steps: [JSON]) {
            self.steps = steps
        }
    }
}
