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
    public struct Destinations: Destinations.Interface, Sendable {
        public protocol Interface {
            var search: AlgoliaIngestionContracts.API.V1.Destinations.Search { get }
            func list(_ query: AlgoliaIngestionContracts.API.V1.Destinations.Request.ListQuery) async throws(Algolia.Ingestion.Failure) -> AlgoliaIngestionContracts.API.V1.Destinations.Reply.List
            func create(_ request: AlgoliaIngestionContracts.API.V1.Destinations.Request.Create) async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.DestinationCreateResponse
            func get(destinationId: String) async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.Destination
            func update(
                destinationId: String,
                _ request: AlgoliaIngestionContracts.API.V1.Destinations.Request.Update
            ) async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.DestinationUpdateResponse
            func delete(destinationId: String) async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.DeleteResponse
        }
    }
}

extension AlgoliaIngestionContracts.API.V1.Destinations: HTTP.Interface {}

extension AlgoliaIngestionContracts.API.V1.Destinations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "1/destinations"
        HTTP.Query.form(AlgoliaIngestionContracts.API.V1.Destinations.Request.ListQuery.self)
    }
}

extension AlgoliaIngestionContracts.API.V1.Destinations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "1/destinations"
        HTTP.Body.json(AlgoliaIngestionContracts.API.V1.Destinations.Request.Create.self)
    }
}

extension AlgoliaIngestionContracts.API.V1.Destinations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "1/destinations"
        \.destinationId
    }
}

extension AlgoliaIngestionContracts.API.V1.Destinations.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "1/destinations"
        \.destinationId
        HTTP.Body.json(AlgoliaIngestionContracts.API.V1.Destinations.Request.Update.self)
    }
}

extension AlgoliaIngestionContracts.API.V1.Destinations.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "1/destinations"
        \.destinationId
    }
}

extension AlgoliaIngestionContracts.API.V1.Destinations {
    public enum Request {}
}

extension AlgoliaIngestionContracts.API.V1.Destinations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("itemsPerPage")
        public var itemsPerPage: Int64?
        public var page: Int64?
        public var type: Algolia.Ingestion.Joined<AlgoliaIngestionContracts.API.V1.Destinations.Request.ListQuery.TypeValue>?
        @Named("authenticationID")
        public var authenticationId: Algolia.Ingestion.Joined<String>?
        @Named("transformationID")
        public var transformationId: String?
        public var sort: AlgoliaIngestionContracts.API.V1.Destinations.Request.ListQuery.Sort?
        public var order: AlgoliaIngestionContracts.API.V1.Destinations.Request.ListQuery.Order?

        public init(
            itemsPerPage: Int64? = nil,
            page: Int64? = nil,
            type: Algolia.Ingestion.Joined<AlgoliaIngestionContracts.API.V1.Destinations.Request.ListQuery.TypeValue>? = nil,
            authenticationId: Algolia.Ingestion.Joined<String>? = nil,
            transformationId: String? = nil,
            sort: AlgoliaIngestionContracts.API.V1.Destinations.Request.ListQuery.Sort? = nil,
            order: AlgoliaIngestionContracts.API.V1.Destinations.Request.ListQuery.Order? = nil
        ) {
            self.itemsPerPage = itemsPerPage
            self.page = page
            self.type = type
            self.authenticationId = authenticationId
            self.transformationId = transformationId
            self.sort = sort
            self.order = order
        }
    }
}

extension AlgoliaIngestionContracts.API.V1.Destinations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var type: AlgoliaIngestionContracts.API.V1.Destinations.Request.Create.TypeValue
        public var name: String
        public var input: Algolia.Ingestion.DestinationInput
        @Named("authenticationID")
        public var authenticationId: String?
        @Named("transformationIDs")
        public var transformationIds: [String]?

        public init(
            type: AlgoliaIngestionContracts.API.V1.Destinations.Request.Create.TypeValue,
            name: String,
            input: Algolia.Ingestion.DestinationInput,
            authenticationId: String? = nil,
            transformationIds: [String]? = nil
        ) {
            self.type = type
            self.name = name
            self.input = input
            self.authenticationId = authenticationId
            self.transformationIds = transformationIds
        }
    }
}

extension AlgoliaIngestionContracts.API.V1.Destinations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var input: Algolia.Ingestion.DestinationUpdateInput?
        @Named("authenticationID")
        public var authenticationId: String?
        @Named("transformationIDs")
        public var transformationIds: [String]?

        public init(name: String? = nil, input: Algolia.Ingestion.DestinationUpdateInput? = nil, authenticationId: String? = nil, transformationIds: [String]? = nil) {
            self.name = name
            self.input = input
            self.authenticationId = authenticationId
            self.transformationIds = transformationIds
        }
    }
}

extension AlgoliaIngestionContracts.API.V1.Destinations {
    public enum Reply {}
}

extension AlgoliaIngestionContracts.API.V1.Destinations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var destinations: [Algolia.Ingestion.Destination]
        public var pagination: Algolia.Ingestion.Pagination

        public init(destinations: [Algolia.Ingestion.Destination], pagination: Algolia.Ingestion.Pagination) {
            self.destinations = destinations
            self.pagination = pagination
        }
    }
}

extension AlgoliaIngestionContracts.API.V1.Destinations.Request.ListQuery.TypeValue {
    public var description: String { rawValue }
}

extension AlgoliaIngestionContracts.API.V1.Destinations.Request.ListQuery.Sort {
    public var description: String { rawValue }
}

extension AlgoliaIngestionContracts.API.V1.Destinations.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension AlgoliaIngestionContracts.API.V1.Destinations.Request.ListQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case search
        case insights
    }
}

extension AlgoliaIngestionContracts.API.V1.Destinations.Request.ListQuery {
    public enum Sort: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case name
        case type
        case updatedAt
        case createdAt
    }
}

extension AlgoliaIngestionContracts.API.V1.Destinations.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension AlgoliaIngestionContracts.API.V1.Destinations.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "search": .search
            case "insights": .insights
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .search: "search"
        case .insights: "insights"
        case .other(let value): value
        }
    }
}

extension AlgoliaIngestionContracts.API.V1.Destinations.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case search
        case insights
        case other(String)
    }
}
