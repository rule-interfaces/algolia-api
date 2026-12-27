import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Crawler {
    public enum RenderJavaScript: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case list([String])
        indirect case headlessBrowserConfig(Algolia.Crawler.RenderJavaScript.HeadlessBrowserConfig)
        case other(JSON)
    }
}

extension Algolia.Crawler.RenderJavaScript {
    public static var coder: Algolia.Crawler.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Algolia.Crawler.has(json, ["enabled", "patterns"]) {
                    return .headlessBrowserConfig(try Algolia.Crawler.RenderJavaScript.HeadlessBrowserConfig.coder.parse(json: json))
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flag(let value): try Bool.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .headlessBrowserConfig(let value): try Algolia.Crawler.RenderJavaScript.HeadlessBrowserConfig.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Algolia.Crawler.RenderJavaScript {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HeadlessBrowserConfig: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var patterns: [String]
        @Named("adBlock")
        public var adBlock: Bool?
        @Named("waitTime")
        public var waitTime: Algolia.Crawler.WaitTime?

        public init(enabled: Bool, patterns: [String], adBlock: Bool? = nil, waitTime: Algolia.Crawler.WaitTime? = nil) {
            self.enabled = enabled
            self.patterns = patterns
            self.adBlock = adBlock
            self.waitTime = waitTime
        }
    }
}
