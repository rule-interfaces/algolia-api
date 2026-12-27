public import JSON
public import JSON_Macros

extension Algolia.Analytics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TableResponse: Hashable, Sendable, JSON.Coded {
        public var rows: [JSON]

        public init(rows: [JSON]) {
            self.rows = rows
        }
    }
}
