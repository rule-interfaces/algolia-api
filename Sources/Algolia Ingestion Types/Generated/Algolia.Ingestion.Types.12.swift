import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DestinationCreateResponse: Hashable, Sendable, JSON.Coded {
        @Named("destinationID")
        public var destinationId: String
        public var name: String
        @Named("createdAt")
        public var createdAt: String

        public init(destinationId: String, name: String, createdAt: String) {
            self.destinationId = destinationId
            self.name = name
            self.createdAt = createdAt
        }
    }
}
