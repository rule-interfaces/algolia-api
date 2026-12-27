public import JSON
public import JSON_Macros

extension Algolia.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceUpdateDocker: Hashable, Sendable, JSON.Coded {
        public var configuration: JSON

        public init(configuration: JSON) {
            self.configuration = configuration
        }
    }
}
