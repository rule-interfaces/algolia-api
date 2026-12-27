public import JSON
public import JSON_Macros

extension Algolia.Insights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventsResponse: Hashable, Sendable, JSON.Coded {
        public var message: String?
        public var status: Int64?

        public init(message: String? = nil, status: Int64? = nil) {
            self.message = message
            self.status = status
        }
    }
}
