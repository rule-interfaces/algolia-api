import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedirectRuleIndexMetadata: Hashable, Sendable, JSON.Coded {
        public var source: String
        public var dest: String
        public var reason: String
        public var succeed: Bool
        public var data: Algolia.RedirectRuleIndexMetadata.Data

        public init(source: String, dest: String, reason: String, succeed: Bool, data: Algolia.RedirectRuleIndexMetadata.Data) {
            self.source = source
            self.dest = dest
            self.reason = reason
            self.succeed = succeed
            self.data = data
        }
    }
}

extension Algolia.RedirectRuleIndexMetadata {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        @Named("ruleObjectID")
        public var ruleObjectId: String

        public init(ruleObjectId: String) {
            self.ruleObjectId = ruleObjectId
        }
    }
}
