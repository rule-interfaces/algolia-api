public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FiltersParam: Hashable, Sendable, JSON.Coded {
        public var merge: Bool?

        public init(merge: Bool? = nil) {
            self.merge = merge
        }
    }
}
