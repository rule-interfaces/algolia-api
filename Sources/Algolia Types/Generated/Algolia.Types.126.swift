public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConsequenceQueryObject: Hashable, Sendable, JSON.Coded {
        public var remove: [String]?
        public var edits: [Algolia.Edit]?

        public init(remove: [String]? = nil, edits: [Algolia.Edit]? = nil) {
            self.remove = remove
            self.edits = edits
        }
    }
}
