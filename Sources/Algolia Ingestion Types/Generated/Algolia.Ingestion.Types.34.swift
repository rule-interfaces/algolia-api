import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Window: Hashable, Sendable, JSON.Coded {
        @Named("startDate")
        public var startDate: String
        @Named("endDate")
        public var endDate: String

        public init(startDate: String, endDate: String) {
            self.startDate = startDate
            self.endDate = endDate
        }
    }
}
