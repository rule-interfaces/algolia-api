public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchParamsString: Hashable, Sendable, JSON.Coded {
        public var params: String

        public init(params: String) {
            self.params = params
        }
    }
}
