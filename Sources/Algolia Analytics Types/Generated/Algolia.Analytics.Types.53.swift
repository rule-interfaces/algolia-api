import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Analytics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Decision: Hashable, Sendable, JSON.Coded {
        @Named("winnerVariantId")
        public var winnerVariantId: Int64
        @Named("declaredAt")
        public var declaredAt: String

        public init(winnerVariantId: Int64, declaredAt: String) {
            self.winnerVariantId = winnerVariantId
            self.declaredAt = declaredAt
        }
    }
}
