public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FetchedIndexAbTest: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var variants: [Algolia.FetchedIndexAbTestVariant]
        public var version: Int64?
        public var type: String?
        public var target: Algolia.FetchedIndexAbTestTarget?

        public init(id: Int64, variants: [Algolia.FetchedIndexAbTestVariant], version: Int64? = nil, type: String? = nil, target: Algolia.FetchedIndexAbTestTarget? = nil) {
            self.id = id
            self.variants = variants
            self.version = version
            self.type = type
            self.target = target
        }
    }
}
