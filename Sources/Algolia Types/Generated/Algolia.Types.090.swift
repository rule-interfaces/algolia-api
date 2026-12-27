public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompositionsSearchResponse: Hashable, Sendable, JSON.Coded {
        public var run: [Algolia.CompositionRunSearchResponse]
        @Rest
        public var additional: [String: JSON]

        public init(run: [Algolia.CompositionRunSearchResponse], additional: [String: JSON] = [:]) {
            self.run = run
            self.additional = additional
        }
    }
}
