public import JSON
public import JSON_Macros

extension Algolia.Query.Suggestions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BaseResponse: Hashable, Sendable, JSON.Coded {
        public var status: Int64?
        public var message: String?

        public init(status: Int64? = nil, message: String? = nil) {
            self.status = status
            self.message = message
        }
    }
}
