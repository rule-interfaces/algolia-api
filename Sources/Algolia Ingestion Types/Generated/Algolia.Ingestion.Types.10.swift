import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Destination: Hashable, Sendable, JSON.Coded {
        @Named("destinationID")
        public var destinationId: String
        public var type: Algolia.Ingestion.Destination.TypeValue
        public var name: String
        public var input: Algolia.Ingestion.DestinationInput
        @Named("createdAt")
        public var createdAt: String
        @Named("updatedAt")
        public var updatedAt: String
        public var owner: String?
        @Named("authenticationID")
        public var authenticationId: String?
        @Named("transformationIDs")
        public var transformationIds: [String]?

        public init(
            destinationId: String,
            type: Algolia.Ingestion.Destination.TypeValue,
            name: String,
            input: Algolia.Ingestion.DestinationInput,
            createdAt: String,
            updatedAt: String,
            owner: String? = nil,
            authenticationId: String? = nil,
            transformationIds: [String]? = nil
        ) {
            self.destinationId = destinationId
            self.type = type
            self.name = name
            self.input = input
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.owner = owner
            self.authenticationId = authenticationId
            self.transformationIds = transformationIds
        }
    }
}

extension Algolia.Ingestion.Destination.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "search": .search
            case "insights": .insights
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .search: "search"
        case .insights: "insights"
        case .other(let value): value
        }
    }
}

extension Algolia.Ingestion.Destination {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case search
        case insights
        case other(String)
    }
}
