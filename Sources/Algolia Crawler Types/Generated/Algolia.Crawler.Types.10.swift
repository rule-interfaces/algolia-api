import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Crawler {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SafetyChecks: Hashable, Sendable, JSON.Coded {
        @Named("beforeIndexPublishing")
        public var beforeIndexPublishing: Algolia.Crawler.BeforeIndexPublishing?

        public init(beforeIndexPublishing: Algolia.Crawler.BeforeIndexPublishing? = nil) {
            self.beforeIndexPublishing = beforeIndexPublishing
        }
    }
}
