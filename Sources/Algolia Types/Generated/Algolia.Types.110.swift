import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromoteConsequenceObject: Hashable, Sendable, JSON.Coded {
        @Named("objectID")
        public var objectId: String?
        public var position: Int64?

        public init(objectId: String? = nil, position: Int64? = nil) {
            self.objectId = objectId
            self.position = position
        }
    }
}
