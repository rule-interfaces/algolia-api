import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Authentication: Hashable, Sendable, JSON.Coded {
        @Named("authenticationID")
        public var authenticationId: String
        public var type: Algolia.Ingestion.Authentication.TypeValue
        public var name: String
        public var input: Algolia.Ingestion.AuthInputPartial
        @Named("createdAt")
        public var createdAt: String
        @Named("updatedAt")
        public var updatedAt: String
        public var platform: Algolia.Ingestion.Authentication.Platform?
        public var owner: String?

        public init(
            authenticationId: String,
            type: Algolia.Ingestion.Authentication.TypeValue,
            name: String,
            input: Algolia.Ingestion.AuthInputPartial,
            createdAt: String,
            updatedAt: String,
            platform: Algolia.Ingestion.Authentication.Platform? = nil,
            owner: String? = nil
        ) {
            self.authenticationId = authenticationId
            self.type = type
            self.name = name
            self.input = input
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.platform = platform
            self.owner = owner
        }
    }
}

extension Algolia.Ingestion.Authentication.TypeValue {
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

extension Algolia.Ingestion.Authentication.Platform {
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

extension Algolia.Ingestion.Authentication {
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

extension Algolia.Ingestion.Authentication {
    public enum Platform: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bigcommerce
        case commercetools
        case shopify
        case other(String)
    }
}
