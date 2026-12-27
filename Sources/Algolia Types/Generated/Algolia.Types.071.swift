public import JSON

extension Algolia {
    public enum Promote: Hashable, Sendable, JSON.Coded {
        indirect case promoteObjectIds(Algolia.PromoteObjectIDs)
        indirect case promoteObjectId(Algolia.PromoteObjectID)
        case other(JSON)
    }
}

extension Algolia.Promote {
    public static var coder: Algolia.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Algolia.has(json, ["position", "objectIDs"]) { return .promoteObjectIds(try Algolia.PromoteObjectIDs.coder.parse(json: json)) }
                if json.isObject && Algolia.has(json, ["position", "objectID"]) { return .promoteObjectId(try Algolia.PromoteObjectID.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .promoteObjectIds(let value): try Algolia.PromoteObjectIDs.coder.json(value)
                case .promoteObjectId(let value): try Algolia.PromoteObjectID.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
