import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromoteObjectID: Hashable, Sendable, JSON.Coded {
        @Named("objectID")
        public var objectId: String
        public var position: Int64

        public init(objectId: String, position: Int64) {
            self.objectId = objectId
            self.position = position
        }
    }
}
