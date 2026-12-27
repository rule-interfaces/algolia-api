public import JSON
public import JSON_Macros

extension Algolia.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceDocker: Hashable, Sendable, JSON.Coded {
        public var image: String
        public var configuration: JSON

        public init(image: String, configuration: JSON) {
            self.image = image
            self.configuration = configuration
        }
    }
}
