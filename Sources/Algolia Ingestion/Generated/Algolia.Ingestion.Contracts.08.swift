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
    public struct Sources: Sources.Interface, Sendable {
        public protocol Interface {
            var validate: AlgoliaIngestionContracts.API.V1.Sources.Validate { get }
            var search: AlgoliaIngestionContracts.API.V1.Sources.Search { get }
            func list(_ query: AlgoliaIngestionContracts.API.V1.Sources.Request.ListQuery) async throws(Algolia.Ingestion.Failure) -> AlgoliaIngestionContracts.API.V1.Sources.Reply.List
            func create(_ request: AlgoliaIngestionContracts.API.V1.Sources.Request.Create) async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.SourceCreateResponse
            func get(sourceId: String) async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.Source
            func update(sourceId: String, _ request: AlgoliaIngestionContracts.API.V1.Sources.Request.Update) async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.SourceUpdateResponse
            func delete(sourceId: String) async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.DeleteResponse
            func validateSourceID(
                sourceId: String,
                _ request: AlgoliaIngestionContracts.API.V1.Sources.Request.ValidateSourceID
            ) async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.WatchResponse
            func discover(sourceId: String) async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.WatchResponse
            func run(sourceId: String, _ request: AlgoliaIngestionContracts.API.V1.Sources.Request.Run) async throws(Algolia.Ingestion.Failure) -> AlgoliaIngestionContracts.API.V1.Sources.Reply.Run
        }
    }
}

extension AlgoliaIngestionContracts.API.V1.Sources: HTTP.Interface {}

extension AlgoliaIngestionContracts.API.V1.Sources.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "1/sources"
        HTTP.Query.form(AlgoliaIngestionContracts.API.V1.Sources.Request.ListQuery.self)
    }
}

extension AlgoliaIngestionContracts.API.V1.Sources.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "1/sources"
        HTTP.Body.json(AlgoliaIngestionContracts.API.V1.Sources.Request.Create.self)
    }
}

extension AlgoliaIngestionContracts.API.V1.Sources.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "1/sources"
        \.sourceId
    }
}

extension AlgoliaIngestionContracts.API.V1.Sources.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "1/sources"
        \.sourceId
        HTTP.Body.json(AlgoliaIngestionContracts.API.V1.Sources.Request.Update.self)
    }
}

extension AlgoliaIngestionContracts.API.V1.Sources.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "1/sources"
        \.sourceId
    }
}

extension AlgoliaIngestionContracts.API.V1.Sources.ValidateSourceID: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "1/sources"
        \.sourceId
        "validate"
        HTTP.Body.json(AlgoliaIngestionContracts.API.V1.Sources.Request.ValidateSourceID.self)
    }
}

extension AlgoliaIngestionContracts.API.V1.Sources.Discover: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "1/sources"
        \.sourceId
        "discover"
    }
}

extension AlgoliaIngestionContracts.API.V1.Sources.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "1/sources"
        \.sourceId
        "run"
        HTTP.Body.json(AlgoliaIngestionContracts.API.V1.Sources.Request.Run.self)
    }
}

extension AlgoliaIngestionContracts.API.V1.Sources {
    public enum Request {}
}

extension AlgoliaIngestionContracts.API.V1.Sources.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("itemsPerPage")
        public var itemsPerPage: Int64?
        public var page: Int64?
        public var type: Algolia.Ingestion.Joined<AlgoliaIngestionContracts.API.V1.Sources.Request.ListQuery.TypeValue>?
        @Named("authenticationID")
        public var authenticationId: Algolia.Ingestion.Joined<String>?
        public var sort: AlgoliaIngestionContracts.API.V1.Sources.Request.ListQuery.Sort?
        public var order: AlgoliaIngestionContracts.API.V1.Sources.Request.ListQuery.Order?

        public init(
            itemsPerPage: Int64? = nil,
            page: Int64? = nil,
            type: Algolia.Ingestion.Joined<AlgoliaIngestionContracts.API.V1.Sources.Request.ListQuery.TypeValue>? = nil,
            authenticationId: Algolia.Ingestion.Joined<String>? = nil,
            sort: AlgoliaIngestionContracts.API.V1.Sources.Request.ListQuery.Sort? = nil,
            order: AlgoliaIngestionContracts.API.V1.Sources.Request.ListQuery.Order? = nil
        ) {
            self.itemsPerPage = itemsPerPage
            self.page = page
            self.type = type
            self.authenticationId = authenticationId
            self.sort = sort
            self.order = order
        }
    }
}

extension AlgoliaIngestionContracts.API.V1.Sources.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var type: AlgoliaIngestionContracts.API.V1.Sources.Request.Create.TypeValue
        public var name: String
        public var input: Algolia.Ingestion.SourceInput?
        @Named("authenticationID")
        public var authenticationId: String?

        public init(type: AlgoliaIngestionContracts.API.V1.Sources.Request.Create.TypeValue, name: String, input: Algolia.Ingestion.SourceInput? = nil, authenticationId: String? = nil) {
            self.type = type
            self.name = name
            self.input = input
            self.authenticationId = authenticationId
        }
    }
}

extension AlgoliaIngestionContracts.API.V1.Sources.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var input: Algolia.Ingestion.SourceUpdateInput?
        @Named("authenticationID")
        public var authenticationId: String?

        public init(name: String? = nil, input: Algolia.Ingestion.SourceUpdateInput? = nil, authenticationId: String? = nil) {
            self.name = name
            self.input = input
            self.authenticationId = authenticationId
        }
    }
}

extension AlgoliaIngestionContracts.API.V1.Sources.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ValidateSourceID: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var input: Algolia.Ingestion.SourceUpdateInput?
        @Named("authenticationID")
        public var authenticationId: String?

        public init(name: String? = nil, input: Algolia.Ingestion.SourceUpdateInput? = nil, authenticationId: String? = nil) {
            self.name = name
            self.input = input
            self.authenticationId = authenticationId
        }
    }
}

extension AlgoliaIngestionContracts.API.V1.Sources.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Run: Hashable, Sendable, JSON.Coded {
        @Named("indexToInclude")
        public var indexToInclude: [String]?
        @Named("indexToExclude")
        public var indexToExclude: [String]?
        @Named("entityIDs")
        public var entityIds: [String]?
        @Named("entityType")
        public var entityType: AlgoliaIngestionContracts.API.V1.Sources.Request.Run.EntityType?
        @Named("runMetadata")
        public var runMetadata: JSON?

        public init(
            indexToInclude: [String]? = nil,
            indexToExclude: [String]? = nil,
            entityIds: [String]? = nil,
            entityType: AlgoliaIngestionContracts.API.V1.Sources.Request.Run.EntityType? = nil,
            runMetadata: JSON? = nil
        ) {
            self.indexToInclude = indexToInclude
            self.indexToExclude = indexToExclude
            self.entityIds = entityIds
            self.entityType = entityType
            self.runMetadata = runMetadata
        }
    }
}

extension AlgoliaIngestionContracts.API.V1.Sources {
    public enum Reply {}
}

extension AlgoliaIngestionContracts.API.V1.Sources.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var sources: [Algolia.Ingestion.Source]
        public var pagination: Algolia.Ingestion.Pagination

        public init(sources: [Algolia.Ingestion.Source], pagination: Algolia.Ingestion.Pagination) {
            self.sources = sources
            self.pagination = pagination
        }
    }
}

extension AlgoliaIngestionContracts.API.V1.Sources.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Run: Hashable, Sendable, JSON.Coded {
        @Named("taskWithRunID")
        public var taskWithRunId: [String: String]
        @Named("createdAt")
        public var createdAt: String

        public init(taskWithRunId: [String: String], createdAt: String) {
            self.taskWithRunId = taskWithRunId
            self.createdAt = createdAt
        }
    }
}

extension AlgoliaIngestionContracts.API.V1.Sources.Request.ListQuery.TypeValue {
    public var description: String { rawValue }
}

extension AlgoliaIngestionContracts.API.V1.Sources.Request.ListQuery.Sort {
    public var description: String { rawValue }
}

extension AlgoliaIngestionContracts.API.V1.Sources.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension AlgoliaIngestionContracts.API.V1.Sources.Request.ListQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case algoliaIndex
        case bigcommerce
        case bigquery
        case commercetools
        case csv
        case docker
        case ga4BigqueryExport
        case json
        case shopify
        case push
    }
}

extension AlgoliaIngestionContracts.API.V1.Sources.Request.ListQuery {
    public enum Sort: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case name
        case type
        case updatedAt
        case createdAt
    }
}

extension AlgoliaIngestionContracts.API.V1.Sources.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension AlgoliaIngestionContracts.API.V1.Sources.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "algoliaIndex": .algoliaIndex
            case "bigcommerce": .bigcommerce
            case "bigquery": .bigquery
            case "commercetools": .commercetools
            case "csv": .csv
            case "docker": .docker
            case "ga4BigqueryExport": .ga4BigqueryExport
            case "json": .json
            case "shopify": .shopify
            case "push": .push
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .algoliaIndex: "algoliaIndex"
        case .bigcommerce: "bigcommerce"
        case .bigquery: "bigquery"
        case .commercetools: "commercetools"
        case .csv: "csv"
        case .docker: "docker"
        case .ga4BigqueryExport: "ga4BigqueryExport"
        case .json: "json"
        case .shopify: "shopify"
        case .push: "push"
        case .other(let value): value
        }
    }
}

extension AlgoliaIngestionContracts.API.V1.Sources.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case algoliaIndex
        case bigcommerce
        case bigquery
        case commercetools
        case csv
        case docker
        case ga4BigqueryExport
        case json
        case shopify
        case push
        case other(String)
    }
}

extension AlgoliaIngestionContracts.API.V1.Sources.Request.Run.EntityType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "product": .product
            case "collection": .collection
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .product: "product"
        case .collection: "collection"
        case .other(let value): value
        }
    }
}

extension AlgoliaIngestionContracts.API.V1.Sources.Request.Run {
    public enum EntityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case product
        case collection
        case other(String)
    }
}
