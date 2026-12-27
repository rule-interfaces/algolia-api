public import JSON
public import JSON_Macros

extension Algolia.Personalization.Advanced {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Features: Hashable, Sendable, JSON.Coded {
        public var realtime: Algolia.Personalization.Advanced.Realtime?

        public init(realtime: Algolia.Personalization.Advanced.Realtime? = nil) {
            self.realtime = realtime
        }
    }
}
