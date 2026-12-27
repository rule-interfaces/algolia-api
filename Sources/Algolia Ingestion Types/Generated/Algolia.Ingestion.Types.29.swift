public import JSON
public import JSON_Macros

extension Algolia.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransformationTryResponse: Hashable, Sendable, JSON.Coded {
        public var payloads: [String]
        public var error: Algolia.Ingestion.TransformationTryResponse.Error?

        public init(payloads: [String], error: Algolia.Ingestion.TransformationTryResponse.Error? = nil) {
            self.payloads = payloads
            self.error = error
        }
    }
}

extension Algolia.Ingestion.TransformationTryResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Error: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var message: String?

        public init(code: Int64? = nil, message: String? = nil) {
            self.code = code
            self.message = message
        }
    }
}
