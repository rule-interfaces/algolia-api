public import JSON
public import JSON_Macros

extension Algolia.Suggested.Actions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Provenance: Hashable, Sendable, JSON.Coded {
        public var sources: [Algolia.Suggested.Actions.EvidenceSource]

        public init(sources: [Algolia.Suggested.Actions.EvidenceSource]) {
            self.sources = sources
        }
    }
}
