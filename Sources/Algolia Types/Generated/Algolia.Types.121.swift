import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PassthroughResult: Hashable, Sendable, JSON.Coded {
        public var payload: JSON
        @Named("feedID")
        public var feedId: String?

        public init(payload: JSON, feedId: String? = nil) {
            self.payload = payload
            self.feedId = feedId
        }
    }
}
