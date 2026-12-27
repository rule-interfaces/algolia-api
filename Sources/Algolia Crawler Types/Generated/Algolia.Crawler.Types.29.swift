import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Crawler {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BeforeIndexPublishing: Hashable, Sendable, JSON.Coded {
        @Named("maxLostRecordsPercentage")
        public var maxLostRecordsPercentage: Int64?
        @Named("maxFailedUrls")
        public var maxFailedUrls: Int64?

        public init(maxLostRecordsPercentage: Int64? = nil, maxFailedUrls: Int64? = nil) {
            self.maxLostRecordsPercentage = maxLostRecordsPercentage
            self.maxFailedUrls = maxFailedUrls
        }
    }
}
