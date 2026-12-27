public import JSON

extension Algolia.Agent.Studio {
    public enum MessagesUnion: Hashable, Sendable, JSON.Coded {
        indirect case messageV4List([Algolia.Agent.Studio.MessageV4])
        indirect case messageV5List([Algolia.Agent.Studio.MessageV5])
        case other(JSON)
    }
}

extension Algolia.Agent.Studio.MessagesUnion {
    public static var coder: Algolia.Agent.Studio.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray {
                    do throws(JSON.Error) {
                        return .messageV4List(try JSON.Array(Algolia.Agent.Studio.MessageV4.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray { return .messageV5List(try JSON.Array(Algolia.Agent.Studio.MessageV5.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .messageV4List(let value): try JSON.Array(Algolia.Agent.Studio.MessageV4.coder).json(value)
                case .messageV5List(let value): try JSON.Array(Algolia.Agent.Studio.MessageV5.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}
