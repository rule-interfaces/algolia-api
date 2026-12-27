import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromptShortcutResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("promptText")
        public var promptText: String
        @Named("filledPrompt")
        public var filledPrompt: String

        public init(id: String, promptText: String, filledPrompt: String) {
            self.id = id
            self.promptText = promptText
            self.filledPrompt = filledPrompt
        }
    }
}
