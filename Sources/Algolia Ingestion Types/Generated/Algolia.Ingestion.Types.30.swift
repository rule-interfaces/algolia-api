import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Transformation: Hashable, Sendable, JSON.Coded {
        @Named("transformationID")
        public var transformationId: String
        public var code: String
        public var name: String
        @Named("createdAt")
        public var createdAt: String
        @Named("updatedAt")
        public var updatedAt: String
        @Named("authenticationIDs")
        public var authenticationIds: [String]?
        public var type: Algolia.Ingestion.Transformation.TypeValue?
        public var input: Algolia.Ingestion.TransformationInput?
        public var description: String?
        public var owner: String?

        public init(
            transformationId: String,
            code: String,
            name: String,
            createdAt: String,
            updatedAt: String,
            authenticationIds: [String]? = nil,
            type: Algolia.Ingestion.Transformation.TypeValue? = nil,
            input: Algolia.Ingestion.TransformationInput? = nil,
            description: String? = nil,
            owner: String? = nil
        ) {
            self.transformationId = transformationId
            self.code = code
            self.name = name
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.authenticationIds = authenticationIds
            self.type = type
            self.input = input
            self.description = description
            self.owner = owner
        }
    }
}

extension Algolia.Ingestion.Transformation.TypeValue {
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

extension Algolia.Ingestion.Transformation {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case code
        case noCode
        case other(String)
    }
}
