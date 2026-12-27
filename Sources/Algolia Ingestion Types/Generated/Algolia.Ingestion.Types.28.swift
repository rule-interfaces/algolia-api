public import JSON
public import JSON_Macros

extension Algolia.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticationCreate: Hashable, Sendable, JSON.Coded {
        public var type: Algolia.Ingestion.AuthenticationCreate.TypeValue
        public var name: String
        public var input: Algolia.Ingestion.AuthInput
        public var platform: Algolia.Ingestion.AuthenticationCreate.Platform?

        public init(type: Algolia.Ingestion.AuthenticationCreate.TypeValue, name: String, input: Algolia.Ingestion.AuthInput, platform: Algolia.Ingestion.AuthenticationCreate.Platform? = nil) {
            self.type = type
            self.name = name
            self.input = input
            self.platform = platform
        }
    }
}

extension Algolia.Ingestion.AuthenticationCreate.TypeValue {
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

extension Algolia.Ingestion.AuthenticationCreate.Platform {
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

extension Algolia.Ingestion.AuthenticationCreate {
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

extension Algolia.Ingestion.AuthenticationCreate {
    public enum Platform: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bigcommerce
        case commercetools
        case shopify
        case other(String)
    }
}
