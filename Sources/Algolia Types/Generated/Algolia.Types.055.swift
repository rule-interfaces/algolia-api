import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompositionMetadata: Hashable, Sendable, JSON.Coded {
        @Named("nbInnerQueries")
        public var nbInnerQueries: Int64?

        public init(nbInnerQueries: Int64? = nil) {
            self.nbInnerQueries = nbInnerQueries
        }
    }
}
