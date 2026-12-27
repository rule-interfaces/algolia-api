import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Suggested.Actions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuidedAction: Hashable, Sendable, JSON.Coded {
        public var description: String?
        @Named("openDashboardPage")
        public var openDashboardPage: Algolia.Suggested.Actions.OpenDashboardPageAction?

        public init(description: String? = nil, openDashboardPage: Algolia.Suggested.Actions.OpenDashboardPageAction? = nil) {
            self.description = description
            self.openDashboardPage = openDashboardPage
        }
    }
}
