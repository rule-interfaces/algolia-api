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

extension AlgoliaIngestionContracts.API.V1.Runs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            func list(
                runId: String,
                _ query: AlgoliaIngestionContracts.API.V1.Runs.Events.Request.ListQuery
            ) async throws(Algolia.Ingestion.Failure) -> AlgoliaIngestionContracts.API.V1.Runs.Events.Reply.List
            func get(runId: String, eventId: String) async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.Event
        }
    }
}

extension AlgoliaIngestionContracts.API.V1.Runs.Events: HTTP.Interface {}

extension AlgoliaIngestionContracts.API.V1.Runs.Events.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "1/runs"
        \.runId
        "events"
        HTTP.Query.form(AlgoliaIngestionContracts.API.V1.Runs.Events.Request.ListQuery.self)
    }
}

extension AlgoliaIngestionContracts.API.V1.Runs.Events.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "1/runs"
        \.runId
        "events"
        \.eventId
    }
}

extension AlgoliaIngestionContracts.API.V1.Runs.Events {
    public enum Request {}
}

extension AlgoliaIngestionContracts.API.V1.Runs.Events.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("itemsPerPage")
        public var itemsPerPage: Int64?
        public var page: Int64?
        public var status: [AlgoliaIngestionContracts.API.V1.Runs.Events.Request.ListQuery.Status]?
        public var type: [AlgoliaIngestionContracts.API.V1.Runs.Events.Request.ListQuery.TypeValue]?
        public var sort: AlgoliaIngestionContracts.API.V1.Runs.Events.Request.ListQuery.Sort?
        public var order: AlgoliaIngestionContracts.API.V1.Runs.Events.Request.ListQuery.Order?
        @Named("startDate")
        public var startDate: String?
        @Named("endDate")
        public var endDate: String?

        public init(
            itemsPerPage: Int64? = nil,
            page: Int64? = nil,
            status: [AlgoliaIngestionContracts.API.V1.Runs.Events.Request.ListQuery.Status]? = nil,
            type: [AlgoliaIngestionContracts.API.V1.Runs.Events.Request.ListQuery.TypeValue]? = nil,
            sort: AlgoliaIngestionContracts.API.V1.Runs.Events.Request.ListQuery.Sort? = nil,
            order: AlgoliaIngestionContracts.API.V1.Runs.Events.Request.ListQuery.Order? = nil,
            startDate: String? = nil,
            endDate: String? = nil
        ) {
            self.itemsPerPage = itemsPerPage
            self.page = page
            self.status = status
            self.type = type
            self.sort = sort
            self.order = order
            self.startDate = startDate
            self.endDate = endDate
        }
    }
}

extension AlgoliaIngestionContracts.API.V1.Runs.Events {
    public enum Reply {}
}

extension AlgoliaIngestionContracts.API.V1.Runs.Events.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var events: [Algolia.Ingestion.Event]
        public var pagination: Algolia.Ingestion.Pagination
        public var window: Algolia.Ingestion.Window

        public init(events: [Algolia.Ingestion.Event], pagination: Algolia.Ingestion.Pagination, window: Algolia.Ingestion.Window) {
            self.events = events
            self.pagination = pagination
            self.window = window
        }
    }
}

extension AlgoliaIngestionContracts.API.V1.Runs.Events.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension AlgoliaIngestionContracts.API.V1.Runs.Events.Request.ListQuery.TypeValue {
    public var description: String { rawValue }
}

extension AlgoliaIngestionContracts.API.V1.Runs.Events.Request.ListQuery.Sort {
    public var description: String { rawValue }
}

extension AlgoliaIngestionContracts.API.V1.Runs.Events.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension AlgoliaIngestionContracts.API.V1.Runs.Events.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case created
        case started
        case retried
        case failed
        case succeeded
        case critical
    }
}

extension AlgoliaIngestionContracts.API.V1.Runs.Events.Request.ListQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fetch
        case record
        case log
        case transform
    }
}

extension AlgoliaIngestionContracts.API.V1.Runs.Events.Request.ListQuery {
    public enum Sort: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case status
        case type
        case publishedAt
    }
}

extension AlgoliaIngestionContracts.API.V1.Runs.Events.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}
