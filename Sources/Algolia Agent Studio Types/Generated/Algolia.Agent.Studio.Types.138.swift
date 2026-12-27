import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolApprovalAGUI: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("needsApproval")
        public var needsApproval: Bool
        public var approved: Bool?

        public init(id: String, needsApproval: Bool, approved: Bool? = nil) {
            self.id = id
            self.needsApproval = needsApproval
            self.approved = approved
        }
    }
}
