import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FacetsParam: Hashable, Sendable, JSON.Coded {
        @Absent(Algolia.Agent.Studio.FacetsParam.Exposed.`false`)
        public let exposed: Algolia.Agent.Studio.FacetsParam.Exposed
        public var `default`: [String]?

        public init(default: [String]? = nil) {
            self.`default` = `default`
            self.exposed = .`false`
        }

        private init(exposed: Algolia.Agent.Studio.FacetsParam.Exposed, default: [String]?) {
            self.exposed = exposed
            self.`default` = `default`
        }
    }
}

extension Algolia.Agent.Studio.FacetsParam.Exposed {
    public static var coder: Algolia.Agent.Studio.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(false) else { throw .typeMismatch(expected: "false", got: "another value") }
                return .`false`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(false) }
        )
    }
}

extension Algolia.Agent.Studio.FacetsParam {
    public enum Exposed: Hashable, Sendable, JSON.Coded {
        case `false`
    }
}
