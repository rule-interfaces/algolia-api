public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompositionGetTaskResponse: Hashable, Sendable, JSON.Coded {
        public var status: Algolia.CompositionGetTaskResponse.Status

        public init(status: Algolia.CompositionGetTaskResponse.Status) {
            self.status = status
        }
    }
}

extension Algolia.CompositionGetTaskResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "published": .published
            case "notPublished": .notPublished
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .published: "published"
        case .notPublished: "notPublished"
        case .other(let value): value
        }
    }
}

extension Algolia.CompositionGetTaskResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case published
        case notPublished
        case other(String)
    }
}
