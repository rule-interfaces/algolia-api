import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Suggested.Actions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Target: Hashable, Sendable, JSON.Coded {
        @Named("appId")
        public var appId: String
        public var index: String?

        public init(appId: String, index: String? = nil) {
            self.appId = appId
            self.index = index
        }
    }
}
