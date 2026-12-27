import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HideConsequenceObject: Hashable, Sendable, JSON.Coded {
        @Named("objectID")
        public var objectId: String?

        public init(objectId: String? = nil) {
            self.objectId = objectId
        }
    }
}
