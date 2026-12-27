import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Source: Hashable, Sendable, JSON.Coded {
        @Named("sourceID")
        public var sourceId: String
        public var type: Algolia.Ingestion.Source.TypeValue
        public var name: String
        @Named("createdAt")
        public var createdAt: String
        @Named("updatedAt")
        public var updatedAt: String
        public var owner: String?
        public var input: Algolia.Ingestion.SourceInput?
        @Named("authenticationID")
        public var authenticationId: String?

        public init(
            sourceId: String,
            type: Algolia.Ingestion.Source.TypeValue,
            name: String,
            createdAt: String,
            updatedAt: String,
            owner: String? = nil,
            input: Algolia.Ingestion.SourceInput? = nil,
            authenticationId: String? = nil
        ) {
            self.sourceId = sourceId
            self.type = type
            self.name = name
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.owner = owner
            self.input = input
            self.authenticationId = authenticationId
        }
    }
}

extension Algolia.Ingestion.Source.TypeValue {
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

extension Algolia.Ingestion.Source {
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
