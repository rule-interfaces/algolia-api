public import Algolia_Ingestion_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AlgoliaIngestionContracts.API.V1.Sources {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Validate: Validate.Interface, Sendable {
        public protocol Interface {
            func create(_ request: AlgoliaIngestionContracts.API.V1.Sources.Validate.Request.Create) async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.WatchResponse
        }
    }
}

extension AlgoliaIngestionContracts.API.V1.Sources.Validate: HTTP.Interface {}

extension AlgoliaIngestionContracts.API.V1.Sources.Validate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "1/sources/validate"
        HTTP.Body.json(AlgoliaIngestionContracts.API.V1.Sources.Validate.Request.Create.self)
    }
}

extension AlgoliaIngestionContracts.API.V1.Sources.Validate {
    public enum Request {}
}

extension AlgoliaIngestionContracts.API.V1.Sources.Validate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var type: AlgoliaIngestionContracts.API.V1.Sources.Validate.Request.Create.TypeValue
        public var name: String
        public var input: Algolia.Ingestion.SourceInput?
        @Named("authenticationID")
        public var authenticationId: String?

        public init(type: AlgoliaIngestionContracts.API.V1.Sources.Validate.Request.Create.TypeValue, name: String, input: Algolia.Ingestion.SourceInput? = nil, authenticationId: String? = nil) {
            self.type = type
            self.name = name
            self.input = input
            self.authenticationId = authenticationId
        }
    }
}

extension AlgoliaIngestionContracts.API.V1.Sources.Validate.Request.Create.TypeValue {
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

extension AlgoliaIngestionContracts.API.V1.Sources.Validate.Request.Create {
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
