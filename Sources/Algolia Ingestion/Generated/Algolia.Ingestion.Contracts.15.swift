public import Algolia_Ingestion_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AlgoliaIngestionContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Transformations: Transformations.Interface, Sendable {
        public protocol Interface {
            var `try`: AlgoliaIngestionContracts.API.V1.Transformations.Try { get }
            var search: AlgoliaIngestionContracts.API.V1.Transformations.Search { get }
            func list(
                _ query: AlgoliaIngestionContracts.API.V1.Transformations.Request.ListQuery
            ) async throws(Algolia.Ingestion.Failure) -> AlgoliaIngestionContracts.API.V1.Transformations.Reply.List
            func create(_ request: AlgoliaIngestionContracts.API.V1.Transformations.Request.Create) async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.TransformationCreateResponse
            func get(transformationId: String) async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.Transformation
            func replace(
                transformationId: String,
                _ request: AlgoliaIngestionContracts.API.V1.Transformations.Request.Replace
            ) async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.TransformationUpdateResponse
            func delete(transformationId: String) async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.DeleteResponse
            func tryTransformationID(
                transformationId: String,
                _ request: AlgoliaIngestionContracts.API.V1.Transformations.Request.TryTransformationID
            ) async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.TransformationTryResponse
        }
    }
}

extension AlgoliaIngestionContracts.API.V1.Transformations: HTTP.Interface {}

extension AlgoliaIngestionContracts.API.V1.Transformations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "1/transformations"
        HTTP.Query.form(AlgoliaIngestionContracts.API.V1.Transformations.Request.ListQuery.self)
    }
}

extension AlgoliaIngestionContracts.API.V1.Transformations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "1/transformations"
        HTTP.Body.json(AlgoliaIngestionContracts.API.V1.Transformations.Request.Create.self)
    }
}

extension AlgoliaIngestionContracts.API.V1.Transformations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "1/transformations"
        \.transformationId
    }
}

extension AlgoliaIngestionContracts.API.V1.Transformations.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "1/transformations"
        \.transformationId
        HTTP.Body.json(AlgoliaIngestionContracts.API.V1.Transformations.Request.Replace.self)
    }
}

extension AlgoliaIngestionContracts.API.V1.Transformations.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "1/transformations"
        \.transformationId
    }
}

extension AlgoliaIngestionContracts.API.V1.Transformations.TryTransformationID: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "1/transformations"
        \.transformationId
        "try"
        HTTP.Body.json(AlgoliaIngestionContracts.API.V1.Transformations.Request.TryTransformationID.self)
    }
}

extension AlgoliaIngestionContracts.API.V1.Transformations {
    public enum Request {}
}

extension AlgoliaIngestionContracts.API.V1.Transformations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("itemsPerPage")
        public var itemsPerPage: Int64?
        public var page: Int64?
        public var sort: AlgoliaIngestionContracts.API.V1.Transformations.Request.ListQuery.Sort?
        public var order: AlgoliaIngestionContracts.API.V1.Transformations.Request.ListQuery.Order?
        public var type: AlgoliaIngestionContracts.API.V1.Transformations.Request.ListQuery.TypeValue?

        public init(
            itemsPerPage: Int64? = nil,
            page: Int64? = nil,
            sort: AlgoliaIngestionContracts.API.V1.Transformations.Request.ListQuery.Sort? = nil,
            order: AlgoliaIngestionContracts.API.V1.Transformations.Request.ListQuery.Order? = nil,
            type: AlgoliaIngestionContracts.API.V1.Transformations.Request.ListQuery.TypeValue? = nil
        ) {
            self.itemsPerPage = itemsPerPage
            self.page = page
            self.sort = sort
            self.order = order
            self.type = type
        }
    }
}

extension AlgoliaIngestionContracts.API.V1.Transformations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var code: String?
        public var type: AlgoliaIngestionContracts.API.V1.Transformations.Request.Create.TypeValue?
        public var input: Algolia.Ingestion.TransformationInput?
        public var description: String?
        @Named("authenticationIDs")
        public var authenticationIds: [String]?

        public init(
            name: String,
            code: String? = nil,
            type: AlgoliaIngestionContracts.API.V1.Transformations.Request.Create.TypeValue? = nil,
            input: Algolia.Ingestion.TransformationInput? = nil,
            description: String? = nil,
            authenticationIds: [String]? = nil
        ) {
            self.name = name
            self.code = code
            self.type = type
            self.input = input
            self.description = description
            self.authenticationIds = authenticationIds
        }
    }
}

extension AlgoliaIngestionContracts.API.V1.Transformations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var code: String?
        public var type: AlgoliaIngestionContracts.API.V1.Transformations.Request.Replace.TypeValue?
        public var input: Algolia.Ingestion.TransformationInput?
        public var description: String?
        @Named("authenticationIDs")
        public var authenticationIds: [String]?

        public init(
            name: String,
            code: String? = nil,
            type: AlgoliaIngestionContracts.API.V1.Transformations.Request.Replace.TypeValue? = nil,
            input: Algolia.Ingestion.TransformationInput? = nil,
            description: String? = nil,
            authenticationIds: [String]? = nil
        ) {
            self.name = name
            self.code = code
            self.type = type
            self.input = input
            self.description = description
            self.authenticationIds = authenticationIds
        }
    }
}

extension AlgoliaIngestionContracts.API.V1.Transformations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TryTransformationID: Hashable, Sendable, JSON.Coded {
        @Named("sampleRecord")
        public var sampleRecord: JSON
        public var code: String?
        public var type: AlgoliaIngestionContracts.API.V1.Transformations.Request.TryTransformationID.TypeValue?
        public var input: Algolia.Ingestion.TransformationInput?
        public var authentications: [Algolia.Ingestion.AuthenticationCreate]?

        public init(
            sampleRecord: JSON,
            code: String? = nil,
            type: AlgoliaIngestionContracts.API.V1.Transformations.Request.TryTransformationID.TypeValue? = nil,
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

extension AlgoliaIngestionContracts.API.V1.Transformations {
    public enum Reply {}
}

extension AlgoliaIngestionContracts.API.V1.Transformations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var transformations: [Algolia.Ingestion.Transformation]
        public var pagination: Algolia.Ingestion.Pagination

        public init(transformations: [Algolia.Ingestion.Transformation], pagination: Algolia.Ingestion.Pagination) {
            self.transformations = transformations
            self.pagination = pagination
        }
    }
}

extension AlgoliaIngestionContracts.API.V1.Transformations.Request.ListQuery.Sort {
    public var description: String { rawValue }
}

extension AlgoliaIngestionContracts.API.V1.Transformations.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension AlgoliaIngestionContracts.API.V1.Transformations.Request.ListQuery.TypeValue {
    public var description: String { rawValue }
}

extension AlgoliaIngestionContracts.API.V1.Transformations.Request.ListQuery {
    public enum Sort: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case name
        case updatedAt
        case createdAt
    }
}

extension AlgoliaIngestionContracts.API.V1.Transformations.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension AlgoliaIngestionContracts.API.V1.Transformations.Request.ListQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case code
        case noCode
    }
}

extension AlgoliaIngestionContracts.API.V1.Transformations.Request.Create.TypeValue {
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

extension AlgoliaIngestionContracts.API.V1.Transformations.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case code
        case noCode
        case other(String)
    }
}

extension AlgoliaIngestionContracts.API.V1.Transformations.Request.Replace.TypeValue {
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

extension AlgoliaIngestionContracts.API.V1.Transformations.Request.Replace {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case code
        case noCode
        case other(String)
    }
}

extension AlgoliaIngestionContracts.API.V1.Transformations.Request.TryTransformationID.TypeValue {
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

extension AlgoliaIngestionContracts.API.V1.Transformations.Request.TryTransformationID {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case code
        case noCode
        case other(String)
    }
}
