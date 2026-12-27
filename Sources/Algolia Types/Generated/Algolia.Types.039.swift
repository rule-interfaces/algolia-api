import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserId: Hashable, Sendable, JSON.Coded {
        @Named("userID")
        public var userId: String
        @Named("clusterName")
        public var clusterName: String
        @Named("nbRecords")
        public var nbRecords: Int64
        @Named("dataSize")
        public var dataSize: Int64

        public init(userId: String, clusterName: String, nbRecords: Int64, dataSize: Int64) {
            self.userId = userId
            self.clusterName = clusterName
            self.nbRecords = nbRecords
            self.dataSize = dataSize
        }
    }
}
