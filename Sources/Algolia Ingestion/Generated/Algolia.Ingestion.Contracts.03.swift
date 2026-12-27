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
    public struct Authentications: Authentications.Interface, Sendable {
        public protocol Interface {
            var search: AlgoliaIngestionContracts.API.V1.Authentications.Search { get }
            func list(
                _ query: AlgoliaIngestionContracts.API.V1.Authentications.Request.ListQuery
            ) async throws(Algolia.Ingestion.Failure) -> AlgoliaIngestionContracts.API.V1.Authentications.Reply.List
            func create(_ request: AlgoliaIngestionContracts.API.V1.Authentications.Request.Create) async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.AuthenticationCreateResponse
            func get(authenticationId: String) async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.Authentication
            func update(
                authenticationId: String,
                _ request: AlgoliaIngestionContracts.API.V1.Authentications.Request.Update
            ) async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.AuthenticationUpdateResponse
            func delete(authenticationId: String) async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.DeleteResponse
        }
    }
}

extension AlgoliaIngestionContracts.API.V1.Authentications: HTTP.Interface {}

extension AlgoliaIngestionContracts.API.V1.Authentications.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "1/authentications"
        HTTP.Query.form(AlgoliaIngestionContracts.API.V1.Authentications.Request.ListQuery.self)
    }
}

extension AlgoliaIngestionContracts.API.V1.Authentications.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "1/authentications"
        HTTP.Body.json(AlgoliaIngestionContracts.API.V1.Authentications.Request.Create.self)
    }
}

extension AlgoliaIngestionContracts.API.V1.Authentications.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "1/authentications"
        \.authenticationId
    }
}

extension AlgoliaIngestionContracts.API.V1.Authentications.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "1/authentications"
        \.authenticationId
        HTTP.Body.json(AlgoliaIngestionContracts.API.V1.Authentications.Request.Update.self)
    }
}

extension AlgoliaIngestionContracts.API.V1.Authentications.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "1/authentications"
        \.authenticationId
    }
}

extension AlgoliaIngestionContracts.API.V1.Authentications {
    public enum Request {}
}

extension AlgoliaIngestionContracts.API.V1.Authentications.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("itemsPerPage")
        public var itemsPerPage: Int64?
        public var page: Int64?
        public var type: Algolia.Ingestion.Joined<AlgoliaIngestionContracts.API.V1.Authentications.Request.ListQuery.TypeValue>?
        public var platform: Algolia.Ingestion.Joined<Algolia.Ingestion.PlatformWithNoneForm>?
        public var sort: AlgoliaIngestionContracts.API.V1.Authentications.Request.ListQuery.Sort?
        public var order: AlgoliaIngestionContracts.API.V1.Authentications.Request.ListQuery.Order?

        public init(
            itemsPerPage: Int64? = nil,
            page: Int64? = nil,
            type: Algolia.Ingestion.Joined<AlgoliaIngestionContracts.API.V1.Authentications.Request.ListQuery.TypeValue>? = nil,
            platform: Algolia.Ingestion.Joined<Algolia.Ingestion.PlatformWithNoneForm>? = nil,
            sort: AlgoliaIngestionContracts.API.V1.Authentications.Request.ListQuery.Sort? = nil,
            order: AlgoliaIngestionContracts.API.V1.Authentications.Request.ListQuery.Order? = nil
        ) {
            self.itemsPerPage = itemsPerPage
            self.page = page
            self.type = type
            self.platform = platform
            self.sort = sort
            self.order = order
        }
    }
}

extension AlgoliaIngestionContracts.API.V1.Authentications.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var type: AlgoliaIngestionContracts.API.V1.Authentications.Request.Create.TypeValue
        public var name: String
        public var input: Algolia.Ingestion.AuthInput
        public var platform: AlgoliaIngestionContracts.API.V1.Authentications.Request.Create.Platform?

        public init(
            type: AlgoliaIngestionContracts.API.V1.Authentications.Request.Create.TypeValue,
            name: String,
            input: Algolia.Ingestion.AuthInput,
            platform: AlgoliaIngestionContracts.API.V1.Authentications.Request.Create.Platform? = nil
        ) {
            self.type = type
            self.name = name
            self.input = input
            self.platform = platform
        }
    }
}

extension AlgoliaIngestionContracts.API.V1.Authentications.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var input: Algolia.Ingestion.AuthInputPartial?

        public init(name: String? = nil, input: Algolia.Ingestion.AuthInputPartial? = nil) {
            self.name = name
            self.input = input
        }
    }
}

extension AlgoliaIngestionContracts.API.V1.Authentications {
    public enum Reply {}
}

extension AlgoliaIngestionContracts.API.V1.Authentications.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var authentications: [Algolia.Ingestion.Authentication]
        public var pagination: Algolia.Ingestion.Pagination

        public init(authentications: [Algolia.Ingestion.Authentication], pagination: Algolia.Ingestion.Pagination) {
            self.authentications = authentications
            self.pagination = pagination
        }
    }
}

extension AlgoliaIngestionContracts.API.V1.Authentications.Request.ListQuery.TypeValue {
    public var description: String { rawValue }
}

extension AlgoliaIngestionContracts.API.V1.Authentications.Request.ListQuery.Sort {
    public var description: String { rawValue }
}

extension AlgoliaIngestionContracts.API.V1.Authentications.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension AlgoliaIngestionContracts.API.V1.Authentications.Request.ListQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case googleServiceAccount
        case basic
        case apiKey
        case oauth
        case algolia
        case algoliaInsights
        case secrets
    }
}

extension AlgoliaIngestionContracts.API.V1.Authentications.Request.ListQuery {
    public enum Sort: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case name
        case type
        case platform
        case updatedAt
        case createdAt
    }
}

extension AlgoliaIngestionContracts.API.V1.Authentications.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension AlgoliaIngestionContracts.API.V1.Authentications.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "googleServiceAccount": .googleServiceAccount
            case "basic": .basic
            case "apiKey": .apiKey
            case "oauth": .oauth
            case "algolia": .algolia
            case "algoliaInsights": .algoliaInsights
            case "secrets": .secrets
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .googleServiceAccount: "googleServiceAccount"
        case .basic: "basic"
        case .apiKey: "apiKey"
        case .oauth: "oauth"
        case .algolia: "algolia"
        case .algoliaInsights: "algoliaInsights"
        case .secrets: "secrets"
        case .other(let value): value
        }
    }
}

extension AlgoliaIngestionContracts.API.V1.Authentications.Request.Create.Platform {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bigcommerce": .bigcommerce
            case "commercetools": .commercetools
            case "shopify": .shopify
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bigcommerce: "bigcommerce"
        case .commercetools: "commercetools"
        case .shopify: "shopify"
        case .other(let value): value
        }
    }
}

extension AlgoliaIngestionContracts.API.V1.Authentications.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case googleServiceAccount
        case basic
        case apiKey
        case oauth
        case algolia
        case algoliaInsights
        case secrets
        case other(String)
    }
}

extension AlgoliaIngestionContracts.API.V1.Authentications.Request.Create {
    public enum Platform: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bigcommerce
        case commercetools
        case shopify
        case other(String)
    }
}
