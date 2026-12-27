public import JSON
public import JSON_Macros

extension Algolia.Personalization.Advanced {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchFilter: Hashable, Sendable, JSON.Coded {
        public var session: [String]?

        public init(session: [String]? = nil) {
            self.session = session
        }
    }
}
