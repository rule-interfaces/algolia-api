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
    public struct Push: Push.Interface, Sendable {
        public protocol Interface {
            func create(
                indexName: String,
                _ query: AlgoliaIngestionContracts.API.V1.Push.Request.CreateQuery,
                _ request: AlgoliaIngestionContracts.API.V1.Push.Request.Create
            ) async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.WatchResponse
        }
    }
}

extension AlgoliaIngestionContracts.API.V1.Push: HTTP.Interface {}

extension AlgoliaIngestionContracts.API.V1.Push.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "1/push"
        \.indexName
        HTTP.Query.form(AlgoliaIngestionContracts.API.V1.Push.Request.CreateQuery.self)
        HTTP.Body.json(AlgoliaIngestionContracts.API.V1.Push.Request.Create.self)
    }
}

extension AlgoliaIngestionContracts.API.V1.Push {
    public enum Request {}
}

extension AlgoliaIngestionContracts.API.V1.Push.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var watch: Bool?
        @Named("referenceIndexName")
        public var referenceIndexName: String?

        public init(watch: Bool? = nil, referenceIndexName: String? = nil) {
            self.watch = watch
            self.referenceIndexName = referenceIndexName
        }
    }
}

extension AlgoliaIngestionContracts.API.V1.Push.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var action: AlgoliaIngestionContracts.API.V1.Push.Request.Create.Action
        public var records: [AlgoliaIngestionContracts.API.V1.Push.Request.Create.Records]

        public init(action: AlgoliaIngestionContracts.API.V1.Push.Request.Create.Action, records: [AlgoliaIngestionContracts.API.V1.Push.Request.Create.Records]) {
            self.action = action
            self.records = records
        }
    }
}

extension AlgoliaIngestionContracts.API.V1.Push.Request.Create.Action {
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

extension AlgoliaIngestionContracts.API.V1.Push.Request.Create {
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

extension AlgoliaIngestionContracts.API.V1.Push.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Records: Hashable, Sendable, JSON.Coded {
        @Named("objectID")
        public var objectId: String
        @Rest
        public var additional: [String: JSON]

        public init(objectId: String, additional: [String: JSON] = [:]) {
            self.objectId = objectId
            self.additional = additional
        }
    }
}
