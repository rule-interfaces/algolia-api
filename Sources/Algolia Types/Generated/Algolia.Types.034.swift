import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetApiKeyResponse: Hashable, Sendable, JSON.Coded {
        public var value: String
        @Named("createdAt")
        public var createdAt: Int64
        public var acl: [Algolia.GetApiKeyResponse.Acl]
        public var description: String?
        public var indexes: [String]?
        @Named("maxHitsPerQuery")
        public var maxHitsPerQuery: Int64?
        @Named("maxQueriesPerIPPerHour")
        public var maxQueriesPerIpPerHour: Int64?
        @Named("queryParameters")
        public var queryParameters: String?
        public var referers: [String]?
        public var validity: Int64?

        public init(
            value: String,
            createdAt: Int64,
            acl: [Algolia.GetApiKeyResponse.Acl],
            description: String? = nil,
            indexes: [String]? = nil,
            maxHitsPerQuery: Int64? = nil,
            maxQueriesPerIpPerHour: Int64? = nil,
            queryParameters: String? = nil,
            referers: [String]? = nil,
            validity: Int64? = nil
        ) {
            self.value = value
            self.createdAt = createdAt
            self.acl = acl
            self.description = description
            self.indexes = indexes
            self.maxHitsPerQuery = maxHitsPerQuery
            self.maxQueriesPerIpPerHour = maxQueriesPerIpPerHour
            self.queryParameters = queryParameters
            self.referers = referers
            self.validity = validity
        }
    }
}

extension Algolia.GetApiKeyResponse.Acl {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "addObject": .addObject
            case "analytics": .analytics
            case "browse": .browse
            case "deleteObject": .deleteObject
            case "deleteIndex": .deleteIndex
            case "editSettings": .editSettings
            case "inference": .inference
            case "listIndexes": .listIndexes
            case "logs": .logs
            case "personalization": .personalization
            case "recommendation": .recommendation
            case "search": .search
            case "seeUnretrievableAttributes": .seeUnretrievableAttributes
            case "settings": .settings
            case "usage": .usage
            case "nluWriteProject": .nluWriteProject
            case "nluReadProject": .nluReadProject
            case "nluWriteEntity": .nluWriteEntity
            case "nluReadEntity": .nluReadEntity
            case "nluWriteIntent": .nluWriteIntent
            case "nluReadIntent": .nluReadIntent
            case "nluPrediction": .nluPrediction
            case "nluReadAnswers": .nluReadAnswers
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .addObject: "addObject"
        case .analytics: "analytics"
        case .browse: "browse"
        case .deleteObject: "deleteObject"
        case .deleteIndex: "deleteIndex"
        case .editSettings: "editSettings"
        case .inference: "inference"
        case .listIndexes: "listIndexes"
        case .logs: "logs"
        case .personalization: "personalization"
        case .recommendation: "recommendation"
        case .search: "search"
        case .seeUnretrievableAttributes: "seeUnretrievableAttributes"
        case .settings: "settings"
        case .usage: "usage"
        case .nluWriteProject: "nluWriteProject"
        case .nluReadProject: "nluReadProject"
        case .nluWriteEntity: "nluWriteEntity"
        case .nluReadEntity: "nluReadEntity"
        case .nluWriteIntent: "nluWriteIntent"
        case .nluReadIntent: "nluReadIntent"
        case .nluPrediction: "nluPrediction"
        case .nluReadAnswers: "nluReadAnswers"
        case .other(let value): value
        }
    }
}

extension Algolia.GetApiKeyResponse {
    public enum Acl: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case addObject
        case analytics
        case browse
        case deleteObject
        case deleteIndex
        case editSettings
        case inference
        case listIndexes
        case logs
        case personalization
        case recommendation
        case search
        case seeUnretrievableAttributes
        case settings
        case usage
        case nluWriteProject
        case nluReadProject
        case nluWriteEntity
        case nluReadEntity
        case nluWriteIntent
        case nluReadIntent
        case nluPrediction
        case nluReadAnswers
        case other(String)
    }
}
