public import Algolia_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AlgoliaContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Indexes: Indexes.Interface, Sendable {
        public protocol Interface {
            var all: AlgoliaContracts.API.V1.Indexes.All { get }
            var facets: AlgoliaContracts.API.V1.Indexes.Facets { get }
            var settings: AlgoliaContracts.API.V1.Indexes.Settings { get }
            var synonyms: AlgoliaContracts.API.V1.Indexes.Synonyms { get }
            var rules: AlgoliaContracts.API.V1.Indexes.Rules { get }
            var task: AlgoliaContracts.API.V1.Indexes.Task { get }
            var recommend: AlgoliaContracts.API.V1.Indexes.Recommend { get }
            func query(
                indexName: String,
                _ request: Algolia.SearchParams
            ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Indexes.Reply.QueryHeaders, Algolia.SearchResponse>
            func browse(
                indexName: String,
                _ request: Algolia.BrowseParams
            ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Indexes.Reply.BrowseHeaders, Algolia.BrowseResponse>
            func create(
                indexName: String,
                _ request: JSON
            ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Indexes.Reply.CreateHeaders, AlgoliaContracts.API.V1.Indexes.Reply.Create>
            func delete(
                indexName: String
            ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Indexes.Reply.DeleteIndexNameHeaders, AlgoliaContracts.API.V1.Indexes.Reply.DeleteIndexName>
            func get(
                indexName: String,
                objectId: String,
                _ query: AlgoliaContracts.API.V1.Indexes.Request.GetQuery
            ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Indexes.Reply.GetHeaders, JSON>
            func replace(
                indexName: String,
                objectId: String,
                _ request: JSON
            ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Indexes.Reply.ReplaceHeaders, AlgoliaContracts.API.V1.Indexes.Reply.Replace>
            func delete(
                indexName: String,
                objectId: String
            ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Indexes.Reply.DeleteIndexNameObjectIdHeaders, AlgoliaContracts.API.V1.Indexes.Reply.DeleteIndexNameObjectId>
            func deleteByQuery(
                indexName: String,
                _ request: AlgoliaContracts.API.V1.Indexes.Request.DeleteByQuery
            ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Indexes.Reply.DeleteByQueryHeaders, Algolia.UpdatedAtResponse>
            func clear(indexName: String) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Indexes.Reply.ClearHeaders, Algolia.UpdatedAtResponse>
            func partial(
                indexName: String,
                objectId: String,
                _ query: AlgoliaContracts.API.V1.Indexes.Request.PartialQuery,
                _ request: JSON
            ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Indexes.Reply.PartialHeaders, AlgoliaContracts.API.V1.Indexes.Reply.Partial>
            func batch(
                indexName: String,
                _ request: AlgoliaContracts.API.V1.Indexes.Request.Batch
            ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Indexes.Reply.BatchHeaders, Algolia.BatchResponse>
            func operation(
                indexName: String,
                _ request: AlgoliaContracts.API.V1.Indexes.Request.Operation
            ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Indexes.Reply.OperationHeaders, Algolia.UpdatedAtResponse>
            func list(
                _ query: AlgoliaContracts.API.V1.Indexes.Request.ListQuery
            ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Indexes.Reply.ListHeaders, Algolia.ListIndicesResponse>
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes: HTTP.Interface {}

extension AlgoliaContracts.API.V1.Indexes.Query: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "1/indexes"
        \.indexName
        "query"
        HTTP.Body.json(Algolia.SearchParams.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AlgoliaContracts.API.V1.Indexes.Reply.QueryHeaders>, HTTP.Reply.JSON<Algolia.SearchResponse.Codec>>,
            Algolia.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(AlgoliaContracts.API.V1.Indexes.Reply.QueryHeaders.self), HTTP.Reply.JSON(Algolia.SearchResponse.coder)), or: Algolia.Failure.refusal)
    }
}

extension AlgoliaContracts.API.V1.Indexes.Browse: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "1/indexes"
        \.indexName
        "browse"
        HTTP.Body.json(Algolia.BrowseParams.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AlgoliaContracts.API.V1.Indexes.Reply.BrowseHeaders>, HTTP.Reply.JSON<Algolia.BrowseResponse.Codec>>,
            Algolia.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(AlgoliaContracts.API.V1.Indexes.Reply.BrowseHeaders.self), HTTP.Reply.JSON(Algolia.BrowseResponse.coder)), or: Algolia.Failure.refusal)
    }
}

extension AlgoliaContracts.API.V1.Indexes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "1/indexes"
        \.indexName
        HTTP.Body.json(JSON.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AlgoliaContracts.API.V1.Indexes.Reply.CreateHeaders>, HTTP.Reply.JSON<AlgoliaContracts.API.V1.Indexes.Reply.Create.Codec>>,
            Algolia.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AlgoliaContracts.API.V1.Indexes.Reply.CreateHeaders.self), HTTP.Reply.JSON(AlgoliaContracts.API.V1.Indexes.Reply.Create.coder)),
            or: Algolia.Failure.refusal
        )
    }
}

extension AlgoliaContracts.API.V1.Indexes.DeleteIndexName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "1/indexes"
        \.indexName
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AlgoliaContracts.API.V1.Indexes.Reply.DeleteIndexNameHeaders>,
                HTTP.Reply.JSON<AlgoliaContracts.API.V1.Indexes.Reply.DeleteIndexName.Codec>
            >,
            Algolia.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AlgoliaContracts.API.V1.Indexes.Reply.DeleteIndexNameHeaders.self), HTTP.Reply.JSON(AlgoliaContracts.API.V1.Indexes.Reply.DeleteIndexName.coder)),
            or: Algolia.Failure.refusal
        )
    }
}

extension AlgoliaContracts.API.V1.Indexes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("1/indexes/{}/settings")
        "1/indexes"
        \.indexName
        \.objectId
        HTTP.Query.form(AlgoliaContracts.API.V1.Indexes.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AlgoliaContracts.API.V1.Indexes.Reply.GetHeaders>, HTTP.Reply.JSON<JSON.Codec>>, Algolia.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(AlgoliaContracts.API.V1.Indexes.Reply.GetHeaders.self), HTTP.Reply.JSON(JSON.coder)), or: Algolia.Failure.refusal)
    }
}

extension AlgoliaContracts.API.V1.Indexes.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("1/indexes/{}/settings")
        "1/indexes"
        \.indexName
        \.objectId
        HTTP.Body.json(JSON.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AlgoliaContracts.API.V1.Indexes.Reply.ReplaceHeaders>, HTTP.Reply.JSON<AlgoliaContracts.API.V1.Indexes.Reply.Replace.Codec>>,
            Algolia.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AlgoliaContracts.API.V1.Indexes.Reply.ReplaceHeaders.self), HTTP.Reply.JSON(AlgoliaContracts.API.V1.Indexes.Reply.Replace.coder)),
            or: Algolia.Failure.refusal
        )
    }
}

extension AlgoliaContracts.API.V1.Indexes.DeleteIndexNameObjectId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "1/indexes"
        \.indexName
        \.objectId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AlgoliaContracts.API.V1.Indexes.Reply.DeleteIndexNameObjectIdHeaders>,
                HTTP.Reply.JSON<AlgoliaContracts.API.V1.Indexes.Reply.DeleteIndexNameObjectId.Codec>
            >,
            Algolia.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AlgoliaContracts.API.V1.Indexes.Reply.DeleteIndexNameObjectIdHeaders.self),
                HTTP.Reply.JSON(AlgoliaContracts.API.V1.Indexes.Reply.DeleteIndexNameObjectId.coder)
            ),
            or: Algolia.Failure.refusal
        )
    }
}

extension AlgoliaContracts.API.V1.Indexes.DeleteByQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "1/indexes"
        \.indexName
        "deleteByQuery"
        HTTP.Body.json(AlgoliaContracts.API.V1.Indexes.Request.DeleteByQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AlgoliaContracts.API.V1.Indexes.Reply.DeleteByQueryHeaders>, HTTP.Reply.JSON<Algolia.UpdatedAtResponse.Codec>>,
            Algolia.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(AlgoliaContracts.API.V1.Indexes.Reply.DeleteByQueryHeaders.self), HTTP.Reply.JSON(Algolia.UpdatedAtResponse.coder)), or: Algolia.Failure.refusal)
    }
}

extension AlgoliaContracts.API.V1.Indexes.Clear: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "1/indexes"
        \.indexName
        "clear"
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AlgoliaContracts.API.V1.Indexes.Reply.ClearHeaders>, HTTP.Reply.JSON<Algolia.UpdatedAtResponse.Codec>>,
            Algolia.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(AlgoliaContracts.API.V1.Indexes.Reply.ClearHeaders.self), HTTP.Reply.JSON(Algolia.UpdatedAtResponse.coder)), or: Algolia.Failure.refusal)
    }
}

extension AlgoliaContracts.API.V1.Indexes.Partial: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "1/indexes"
        \.indexName
        \.objectId
        "partial"
        HTTP.Query.form(AlgoliaContracts.API.V1.Indexes.Request.PartialQuery.self)
        HTTP.Body.json(JSON.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AlgoliaContracts.API.V1.Indexes.Reply.PartialHeaders>, HTTP.Reply.JSON<AlgoliaContracts.API.V1.Indexes.Reply.Partial.Codec>>,
            Algolia.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AlgoliaContracts.API.V1.Indexes.Reply.PartialHeaders.self), HTTP.Reply.JSON(AlgoliaContracts.API.V1.Indexes.Reply.Partial.coder)),
            or: Algolia.Failure.refusal
        )
    }
}

extension AlgoliaContracts.API.V1.Indexes.Batch: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("1/indexes/*/batch")
        "1/indexes"
        \.indexName
        "batch"
        HTTP.Body.json(AlgoliaContracts.API.V1.Indexes.Request.Batch.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AlgoliaContracts.API.V1.Indexes.Reply.BatchHeaders>, HTTP.Reply.JSON<Algolia.BatchResponse.Codec>>,
            Algolia.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(AlgoliaContracts.API.V1.Indexes.Reply.BatchHeaders.self), HTTP.Reply.JSON(Algolia.BatchResponse.coder)), or: Algolia.Failure.refusal)
    }
}

extension AlgoliaContracts.API.V1.Indexes.Operation: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "1/indexes"
        \.indexName
        "operation"
        HTTP.Body.json(AlgoliaContracts.API.V1.Indexes.Request.Operation.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AlgoliaContracts.API.V1.Indexes.Reply.OperationHeaders>, HTTP.Reply.JSON<Algolia.UpdatedAtResponse.Codec>>,
            Algolia.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(AlgoliaContracts.API.V1.Indexes.Reply.OperationHeaders.self), HTTP.Reply.JSON(Algolia.UpdatedAtResponse.coder)), or: Algolia.Failure.refusal)
    }
}

extension AlgoliaContracts.API.V1.Indexes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "1/indexes"
        HTTP.Query.form(AlgoliaContracts.API.V1.Indexes.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AlgoliaContracts.API.V1.Indexes.Reply.ListHeaders>, HTTP.Reply.JSON<Algolia.ListIndicesResponse.Codec>>,
            Algolia.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(AlgoliaContracts.API.V1.Indexes.Reply.ListHeaders.self), HTTP.Reply.JSON(Algolia.ListIndicesResponse.coder)), or: Algolia.Failure.refusal)
    }
}

extension AlgoliaContracts.API.V1.Indexes {
    public enum Request {}
}

extension AlgoliaContracts.API.V1.Indexes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("attributesToRetrieve")
        public var attributesToRetrieve: [String]?

        public init(attributesToRetrieve: [String]? = nil) {
            self.attributesToRetrieve = attributesToRetrieve
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteByQuery: Hashable, Sendable, JSON.Coded {
        @Named("facetFilters")
        public var facetFilters: Algolia.FacetFilters?
        public var filters: String?
        @Named("numericFilters")
        public var numericFilters: Algolia.NumericFilters?
        @Named("tagFilters")
        public var tagFilters: Algolia.TagFilters?
        @Named("aroundLatLng")
        public var aroundLatLng: String?
        @Named("aroundRadius")
        public var aroundRadius: Algolia.AroundRadius?
        @Named("insideBoundingBox")
        public var insideBoundingBox: Algolia.InsideBoundingBox?
        @Named("insidePolygon")
        public var insidePolygon: [[Double]]?

        public init(
            facetFilters: Algolia.FacetFilters? = nil,
            filters: String? = nil,
            numericFilters: Algolia.NumericFilters? = nil,
            tagFilters: Algolia.TagFilters? = nil,
            aroundLatLng: String? = nil,
            aroundRadius: Algolia.AroundRadius? = nil,
            insideBoundingBox: Algolia.InsideBoundingBox? = nil,
            insidePolygon: [[Double]]? = nil
        ) {
            self.facetFilters = facetFilters
            self.filters = filters
            self.numericFilters = numericFilters
            self.tagFilters = tagFilters
            self.aroundLatLng = aroundLatLng
            self.aroundRadius = aroundRadius
            self.insideBoundingBox = insideBoundingBox
            self.insidePolygon = insidePolygon
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PartialQuery: Hashable, Sendable, Form.Coded {
        @Named("createIfNotExists")
        public var createIfNotExists: Bool?

        public init(createIfNotExists: Bool? = nil) {
            self.createIfNotExists = createIfNotExists
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Batch: Hashable, Sendable, JSON.Coded {
        public var requests: [AlgoliaContracts.API.V1.Indexes.Request.Batch.Requests]

        public init(requests: [AlgoliaContracts.API.V1.Indexes.Request.Batch.Requests]) {
            self.requests = requests
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Operation: Hashable, Sendable, JSON.Coded {
        public var operation: AlgoliaContracts.API.V1.Indexes.Request.Operation.OperationValue
        public var destination: String
        public var scope: [AlgoliaContracts.API.V1.Indexes.Request.Operation.Scope]?

        public init(operation: AlgoliaContracts.API.V1.Indexes.Request.Operation.OperationValue, destination: String, scope: [AlgoliaContracts.API.V1.Indexes.Request.Operation.Scope]? = nil) {
            self.operation = operation
            self.destination = destination
            self.scope = scope
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        @Named("hitsPerPage")
        public var hitsPerPage: Int64?

        public init(page: Int64? = nil, hitsPerPage: Int64? = nil) {
            self.page = page
            self.hitsPerPage = hitsPerPage
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes {
    public enum Reply {}
}

extension AlgoliaContracts.API.V1.Indexes.Reply {
    public struct QueryHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Reply {
    public struct BrowseHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: String
        @Named("taskID")
        public var taskId: Int64
        @Named("objectID")
        public var objectId: String?

        public init(createdAt: String, taskId: Int64, objectId: String? = nil) {
            self.createdAt = createdAt
            self.taskId = taskId
            self.objectId = objectId
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Reply {
    public struct DeleteIndexNameHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteIndexName: Hashable, Sendable, JSON.Coded {
        @Named("taskID")
        public var taskId: Int64
        @Named("deletedAt")
        public var deletedAt: String

        public init(taskId: Int64, deletedAt: String) {
            self.taskId = taskId
            self.deletedAt = deletedAt
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Reply {
    public struct ReplaceHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("taskID")
        public var taskId: Int64?
        @Named("updatedAt")
        public var updatedAt: String?
        @Named("objectID")
        public var objectId: String?

        public init(taskId: Int64? = nil, updatedAt: String? = nil, objectId: String? = nil) {
            self.taskId = taskId
            self.updatedAt = updatedAt
            self.objectId = objectId
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Reply {
    public struct DeleteIndexNameObjectIdHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteIndexNameObjectId: Hashable, Sendable, JSON.Coded {
        @Named("taskID")
        public var taskId: Int64
        @Named("deletedAt")
        public var deletedAt: String

        public init(taskId: Int64, deletedAt: String) {
            self.taskId = taskId
            self.deletedAt = deletedAt
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Reply {
    public struct DeleteByQueryHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Reply {
    public struct ClearHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Reply {
    public struct PartialHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Partial: Hashable, Sendable, JSON.Coded {
        @Named("taskID")
        public var taskId: Int64?
        @Named("updatedAt")
        public var updatedAt: String?
        @Named("objectID")
        public var objectId: String?

        public init(taskId: Int64? = nil, updatedAt: String? = nil, objectId: String? = nil) {
            self.taskId = taskId
            self.updatedAt = updatedAt
            self.objectId = objectId
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Reply {
    public struct BatchHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Reply {
    public struct OperationHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Reply.QueryHeaders {
    public static var names: [String] { ["Correlation-ID"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(correlationId: values.correlationId)
    }

    public var values: Values { .init(correlationId: correlationId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaContracts.API.V1.Indexes.Reply.QueryHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Correlation-ID")
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Reply.BrowseHeaders {
    public static var names: [String] { ["Correlation-ID"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(correlationId: values.correlationId)
    }

    public var values: Values { .init(correlationId: correlationId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaContracts.API.V1.Indexes.Reply.BrowseHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Correlation-ID")
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Reply.CreateHeaders {
    public static var names: [String] { ["Correlation-ID"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(correlationId: values.correlationId)
    }

    public var values: Values { .init(correlationId: correlationId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaContracts.API.V1.Indexes.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Correlation-ID")
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Reply.DeleteIndexNameHeaders {
    public static var names: [String] { ["Correlation-ID"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(correlationId: values.correlationId)
    }

    public var values: Values { .init(correlationId: correlationId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaContracts.API.V1.Indexes.Reply.DeleteIndexNameHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Correlation-ID")
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Reply.GetHeaders {
    public static var names: [String] { ["Correlation-ID"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(correlationId: values.correlationId)
    }

    public var values: Values { .init(correlationId: correlationId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaContracts.API.V1.Indexes.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Correlation-ID")
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Reply.ReplaceHeaders {
    public static var names: [String] { ["Correlation-ID"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(correlationId: values.correlationId)
    }

    public var values: Values { .init(correlationId: correlationId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaContracts.API.V1.Indexes.Reply.ReplaceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Correlation-ID")
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Reply.DeleteIndexNameObjectIdHeaders {
    public static var names: [String] { ["Correlation-ID"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(correlationId: values.correlationId)
    }

    public var values: Values { .init(correlationId: correlationId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaContracts.API.V1.Indexes.Reply.DeleteIndexNameObjectIdHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Correlation-ID")
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Reply.DeleteByQueryHeaders {
    public static var names: [String] { ["Correlation-ID"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(correlationId: values.correlationId)
    }

    public var values: Values { .init(correlationId: correlationId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaContracts.API.V1.Indexes.Reply.DeleteByQueryHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Correlation-ID")
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Reply.ClearHeaders {
    public static var names: [String] { ["Correlation-ID"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(correlationId: values.correlationId)
    }

    public var values: Values { .init(correlationId: correlationId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaContracts.API.V1.Indexes.Reply.ClearHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Correlation-ID")
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Reply.PartialHeaders {
    public static var names: [String] { ["Correlation-ID"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(correlationId: values.correlationId)
    }

    public var values: Values { .init(correlationId: correlationId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaContracts.API.V1.Indexes.Reply.PartialHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Correlation-ID")
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Request.Batch.Requests.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "addObject": .addObject
            case "updateObject": .updateObject
            case "partialUpdateObject": .partialUpdateObject
            case "partialUpdateObjectNoCreate": .partialUpdateObjectNoCreate
            case "deleteObject": .deleteObject
            case "delete": .delete
            case "clear": .clear
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .addObject: "addObject"
        case .updateObject: "updateObject"
        case .partialUpdateObject: "partialUpdateObject"
        case .partialUpdateObjectNoCreate: "partialUpdateObjectNoCreate"
        case .deleteObject: "deleteObject"
        case .delete: "delete"
        case .clear: "clear"
        case .other(let value): value
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Request.Batch.Requests {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case addObject
        case updateObject
        case partialUpdateObject
        case partialUpdateObjectNoCreate
        case deleteObject
        case delete
        case clear
        case other(String)
    }
}

extension AlgoliaContracts.API.V1.Indexes.Request.Batch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Requests: Hashable, Sendable, JSON.Coded {
        public var action: AlgoliaContracts.API.V1.Indexes.Request.Batch.Requests.Action
        public var body: JSON

        public init(action: AlgoliaContracts.API.V1.Indexes.Request.Batch.Requests.Action, body: JSON) {
            self.action = action
            self.body = body
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Reply.BatchHeaders {
    public static var names: [String] { ["Correlation-ID"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(correlationId: values.correlationId)
    }

    public var values: Values { .init(correlationId: correlationId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaContracts.API.V1.Indexes.Reply.BatchHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Correlation-ID")
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Request.Operation.OperationValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "move": .move
            case "copy": .copy
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .move: "move"
        case .copy: "copy"
        case .other(let value): value
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Request.Operation.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "settings": .settings
            case "synonyms": .synonyms
            case "rules": .rules
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .settings: "settings"
        case .synonyms: "synonyms"
        case .rules: "rules"
        case .other(let value): value
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Request.Operation {
    public enum OperationValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case move
        case copy
        case other(String)
    }
}

extension AlgoliaContracts.API.V1.Indexes.Request.Operation {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case settings
        case synonyms
        case rules
        case other(String)
    }
}

extension AlgoliaContracts.API.V1.Indexes.Reply.OperationHeaders {
    public static var names: [String] { ["Correlation-ID"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(correlationId: values.correlationId)
    }

    public var values: Values { .init(correlationId: correlationId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaContracts.API.V1.Indexes.Reply.OperationHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Correlation-ID")
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Reply.ListHeaders {
    public static var names: [String] { ["Correlation-ID"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(correlationId: values.correlationId)
    }

    public var values: Values { .init(correlationId: correlationId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaContracts.API.V1.Indexes.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Correlation-ID")
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}
