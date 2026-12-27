public import Algolia_Ingestion_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AlgoliaIngestionContracts.API.V1.Transformations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Try: Try.Interface, Sendable {
        public protocol Interface {
            func create(_ request: AlgoliaIngestionContracts.API.V1.Transformations.Try.Request.Create) async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.TransformationTryResponse
        }
    }
}

extension AlgoliaIngestionContracts.API.V1.Transformations.Try: HTTP.Interface {}

extension AlgoliaIngestionContracts.API.V1.Transformations.Try.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "1/transformations/try"
        HTTP.Body.json(AlgoliaIngestionContracts.API.V1.Transformations.Try.Request.Create.self)
    }
}

extension AlgoliaIngestionContracts.API.V1.Transformations.Try {
    public enum Request {}
}

extension AlgoliaIngestionContracts.API.V1.Transformations.Try.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("sampleRecord")
        public var sampleRecord: JSON
        public var code: String?
        public var type: AlgoliaIngestionContracts.API.V1.Transformations.Try.Request.Create.TypeValue?
        public var input: Algolia.Ingestion.TransformationInput?
        public var authentications: [Algolia.Ingestion.AuthenticationCreate]?

        public init(
            sampleRecord: JSON,
            code: String? = nil,
            type: AlgoliaIngestionContracts.API.V1.Transformations.Try.Request.Create.TypeValue? = nil,
            input: Algolia.Ingestion.TransformationInput? = nil,
            authentications: [Algolia.Ingestion.AuthenticationCreate]? = nil
        ) {
            self.sampleRecord = sampleRecord
            self.code = code
            self.type = type
            self.input = input
            self.authentications = authentications
        }
    }
}

extension AlgoliaIngestionContracts.API.V1.Transformations.Try.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "code": .code
            case "noCode": .noCode
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .code: "code"
        case .noCode: "noCode"
        case .other(let value): value
        }
    }
}

extension AlgoliaIngestionContracts.API.V1.Transformations.Try.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case code
        case noCode
        case other(String)
    }
}
