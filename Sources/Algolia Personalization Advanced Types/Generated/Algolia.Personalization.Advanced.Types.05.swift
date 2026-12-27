import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Personalization.Advanced {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        @Named("userID")
        public var userId: String
        public var type: Algolia.Personalization.Advanced.User.TypeValue
        public var affinities: [Algolia.Personalization.Advanced.User.Affinities]
        @Named("lastUpdatedAt")
        public var lastUpdatedAt: String

        public init(userId: String, type: Algolia.Personalization.Advanced.User.TypeValue, affinities: [Algolia.Personalization.Advanced.User.Affinities], lastUpdatedAt: String) {
            self.userId = userId
            self.type = type
            self.affinities = affinities
            self.lastUpdatedAt = lastUpdatedAt
        }
    }
}

extension Algolia.Personalization.Advanced.User.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "basic": .basic
            case "predictive": .predictive
            case "realtime": .realtime
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .basic: "basic"
        case .predictive: "predictive"
        case .realtime: "realtime"
        case .other(let value): value
        }
    }
}

extension Algolia.Personalization.Advanced.User {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case basic
        case predictive
        case realtime
        case other(String)
    }
}

extension Algolia.Personalization.Advanced.User {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Affinities: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var indices: [String]
        public var value: String
        public var score: Double
        @Named("lastUpdatedAt")
        public var lastUpdatedAt: String

        public init(name: String, indices: [String], value: String, score: Double, lastUpdatedAt: String) {
            self.name = name
            self.indices = indices
            self.value = value
            self.score = score
            self.lastUpdatedAt = lastUpdatedAt
        }
    }
}
