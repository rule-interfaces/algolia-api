public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextParam: Hashable, Sendable, JSON.Coded {
        public var exposed: Bool
        public var `default`: String?

        public init(exposed: Bool, default: String? = nil) {
            self.exposed = exposed
            self.`default` = `default`
        }
    }
}
