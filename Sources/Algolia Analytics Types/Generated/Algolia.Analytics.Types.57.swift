public import JSON
public import JSON_Macros

extension Algolia.Analytics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatalogEntry: Hashable, Sendable, JSON.Coded {
        public var kind: String
        public var description: String
        public var roots: [String]
        public var requires: [String]

        public init(kind: String, description: String, roots: [String], requires: [String]) {
            self.kind = kind
            self.description = description
            self.roots = roots
            self.requires = requires
        }
    }
}
