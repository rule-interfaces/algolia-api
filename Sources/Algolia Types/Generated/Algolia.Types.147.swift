public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Edit: Hashable, Sendable, JSON.Coded {
        public var type: Algolia.Edit.TypeValue?
        public var delete: String?
        public var insert: String?

        public init(type: Algolia.Edit.TypeValue? = nil, delete: String? = nil, insert: String? = nil) {
            self.type = type
            self.delete = delete
            self.insert = insert
        }
    }
}

extension Algolia.Edit.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "remove": .remove
            case "replace": .replace
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .remove: "remove"
        case .replace: "replace"
        case .other(let value): value
        }
    }
}

extension Algolia.Edit {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case remove
        case replace
        case other(String)
    }
}
