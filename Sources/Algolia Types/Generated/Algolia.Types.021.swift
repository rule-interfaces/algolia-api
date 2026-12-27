import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetTaskResponse: Hashable, Sendable, JSON.Coded {
        public var status: Algolia.GetTaskResponse.Status
        @Named("pendingTask")
        public var pendingTask: Bool?

        public init(status: Algolia.GetTaskResponse.Status, pendingTask: Bool? = nil) {
            self.status = status
            self.pendingTask = pendingTask
        }
    }
}

extension Algolia.GetTaskResponse.Status {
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

extension Algolia.GetTaskResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case published
        case notPublished
        case other(String)
    }
}
