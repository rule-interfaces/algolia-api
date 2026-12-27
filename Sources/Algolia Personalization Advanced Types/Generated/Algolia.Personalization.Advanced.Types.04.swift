public import JSON
public import JSON_Macros

extension Algolia.Personalization.Advanced {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Issue: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var index: String
        public var message: String

        public init(code: String, index: String, message: String) {
            self.code = code
            self.index = index
            self.message = message
        }
    }
}
