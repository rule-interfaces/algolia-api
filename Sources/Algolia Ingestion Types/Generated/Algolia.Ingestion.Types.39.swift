import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Policies: Hashable, Sendable, JSON.Coded {
        @Named("criticalThreshold")
        public var criticalThreshold: Int64?

        public init(criticalThreshold: Int64? = nil) {
            self.criticalThreshold = criticalThreshold
        }
    }
}
