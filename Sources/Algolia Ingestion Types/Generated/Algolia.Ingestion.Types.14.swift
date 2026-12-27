import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DestinationUpdateResponse: Hashable, Sendable, JSON.Coded {
        @Named("destinationID")
        public var destinationId: String
        public var name: String
        @Named("updatedAt")
        public var updatedAt: String

        public init(destinationId: String, name: String, updatedAt: String) {
            self.destinationId = destinationId
            self.name = name
            self.updatedAt = updatedAt
        }
    }
}
