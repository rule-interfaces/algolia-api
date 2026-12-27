public import JSON

extension Algolia {
    public enum BatchCompositionAction: Hashable, Sendable, JSON.Coded {
        indirect case composition(Algolia.Composition)
        indirect case deleteCompositionAction(Algolia.DeleteCompositionAction)
        case other(JSON)
    }
}

extension Algolia.BatchCompositionAction {
    public static var coder: Algolia.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Algolia.has(json, ["objectID", "behavior", "name"]) { return .composition(try Algolia.Composition.coder.parse(json: json)) }
                if json.isObject && Algolia.has(json, ["objectID"]) { return .deleteCompositionAction(try Algolia.DeleteCompositionAction.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .composition(let value): try Algolia.Composition.coder.json(value)
                case .deleteCompositionAction(let value): try Algolia.DeleteCompositionAction.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
