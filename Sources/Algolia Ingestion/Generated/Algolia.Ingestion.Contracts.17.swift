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
import JSON

extension AlgoliaIngestionContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Runs: Runs.Interface, Sendable {
        public protocol Interface {
            var events: AlgoliaIngestionContracts.API.V1.Runs.Events { get }
            func list(_ query: AlgoliaIngestionContracts.API.V1.Runs.Request.ListQuery) async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.RunListResponse
            func get(runId: String) async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.Run
        }
    }
}

extension AlgoliaIngestionContracts.API.V1.Runs: HTTP.Interface {}

extension AlgoliaIngestionContracts.API.V1.Runs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "1/runs"
        HTTP.Query.form(AlgoliaIngestionContracts.API.V1.Runs.Request.ListQuery.self)
    }
}

extension AlgoliaIngestionContracts.API.V1.Runs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "1/runs"
        \.runId
    }
}

extension AlgoliaIngestionContracts.API.V1.Runs {
    public enum Request {}
}

extension AlgoliaIngestionContracts.API.V1.Runs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("itemsPerPage")
        public var itemsPerPage: Int64?
        public var page: Int64?
        public var status: [AlgoliaIngestionContracts.API.V1.Runs.Request.ListQuery.Status]?
        public var type: [AlgoliaIngestionContracts.API.V1.Runs.Request.ListQuery.TypeValue]?
        @Named("taskID")
        public var taskId: String?
        public var sort: AlgoliaIngestionContracts.API.V1.Runs.Request.ListQuery.Sort?
        public var order: AlgoliaIngestionContracts.API.V1.Runs.Request.ListQuery.Order?
        @Named("startDate")
        public var startDate: String?
        @Named("endDate")
        public var endDate: String?

        public init(
            itemsPerPage: Int64? = nil,
            page: Int64? = nil,
            status: [AlgoliaIngestionContracts.API.V1.Runs.Request.ListQuery.Status]? = nil,
            type: [AlgoliaIngestionContracts.API.V1.Runs.Request.ListQuery.TypeValue]? = nil,
            taskId: String? = nil,
            sort: AlgoliaIngestionContracts.API.V1.Runs.Request.ListQuery.Sort? = nil,
            order: AlgoliaIngestionContracts.API.V1.Runs.Request.ListQuery.Order? = nil,
            startDate: String? = nil,
            endDate: String? = nil
        ) {
            self.itemsPerPage = itemsPerPage
            self.page = page
            self.status = status
            self.type = type
            self.taskId = taskId
            self.sort = sort
            self.order = order
            self.startDate = startDate
            self.endDate = endDate
        }
    }
}

extension AlgoliaIngestionContracts.API.V1.Runs.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension AlgoliaIngestionContracts.API.V1.Runs.Request.ListQuery.TypeValue {
    public var description: String { rawValue }
}

extension AlgoliaIngestionContracts.API.V1.Runs.Request.ListQuery.Sort {
    public var description: String { rawValue }
}

extension AlgoliaIngestionContracts.API.V1.Runs.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension AlgoliaIngestionContracts.API.V1.Runs.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case created
        case started
        case finished
        case skipped
    }
}

extension AlgoliaIngestionContracts.API.V1.Runs.Request.ListQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case reindex
        case update
        case discover
        case validate
        case push
    }
}

extension AlgoliaIngestionContracts.API.V1.Runs.Request.ListQuery {
    public enum Sort: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case status
        case updatedAt
        case createdAt
    }
}

extension AlgoliaIngestionContracts.API.V1.Runs.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}
