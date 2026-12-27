import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromoteObjectIDs: Hashable, Sendable, JSON.Coded {
        @Named("objectIDs")
        public var objectIds: [String]
        public var position: Int64

        public init(objectIds: [String], position: Int64) {
            self.objectIds = objectIds
            self.position = position
        }
    }
}
