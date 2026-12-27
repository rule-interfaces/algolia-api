public import JSON
public import JSON_Macros

extension Algolia.Suggested.Actions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenDashboardPageAction: Hashable, Sendable, JSON.Coded {
        public var url: String?

        public init(url: String? = nil) {
            self.url = url
        }
    }
}
