public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataPartV5: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var data: JSON?

        public init(type: String, data: JSON? = nil) {
            self.type = type
            self.data = data
        }
    }
}
