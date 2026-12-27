import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Crawler {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Action: Hashable, Sendable, JSON.Coded {
        @Named("indexName")
        public var indexName: String
        @Named("recordExtractor")
        public var recordExtractor: Algolia.Crawler.Action.RecordExtractor
        @Named("autoGenerateObjectIDs")
        public var autoGenerateObjectIds: Bool?
        public var cache: Algolia.Crawler.Cache?
        @Named("discoveryPatterns")
        public var discoveryPatterns: [String]?
        @Named("fileTypesToMatch")
        public var fileTypesToMatch: [Algolia.Crawler.Action.FileTypesToMatch]?
        @Named("hostnameAliases")
        public var hostnameAliases: [String: String]?
        public var name: String?
        @Named("pathAliases")
        public var pathAliases: [String: [String: String]]?
        @Named("pathsToMatch")
        public var pathsToMatch: [String]?
        public var schedule: String?
        @Named("selectorsToMatch")
        public var selectorsToMatch: [String]?

        public init(
            indexName: String,
            recordExtractor: Algolia.Crawler.Action.RecordExtractor,
            autoGenerateObjectIds: Bool? = nil,
            cache: Algolia.Crawler.Cache? = nil,
            discoveryPatterns: [String]? = nil,
            fileTypesToMatch: [Algolia.Crawler.Action.FileTypesToMatch]? = nil,
            hostnameAliases: [String: String]? = nil,
            name: String? = nil,
            pathAliases: [String: [String: String]]? = nil,
            pathsToMatch: [String]? = nil,
            schedule: String? = nil,
            selectorsToMatch: [String]? = nil
        ) {
            self.indexName = indexName
            self.recordExtractor = recordExtractor
            self.autoGenerateObjectIds = autoGenerateObjectIds
            self.cache = cache
            self.discoveryPatterns = discoveryPatterns
            self.fileTypesToMatch = fileTypesToMatch
            self.hostnameAliases = hostnameAliases
            self.name = name
            self.pathAliases = pathAliases
            self.pathsToMatch = pathsToMatch
            self.schedule = schedule
            self.selectorsToMatch = selectorsToMatch
        }
    }
}

extension Algolia.Crawler.Action.FileTypesToMatch {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "doc": .doc
            case "email": .email
            case "html": .html
            case "odp": .odp
            case "ods": .ods
            case "odt": .odt
            case "pdf": .pdf
            case "ppt": .ppt
            case "xls": .xls
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .doc: "doc"
        case .email: "email"
        case .html: "html"
        case .odp: "odp"
        case .ods: "ods"
        case .odt: "odt"
        case .pdf: "pdf"
        case .ppt: "ppt"
        case .xls: "xls"
        case .other(let value): value
        }
    }
}

extension Algolia.Crawler.Action {
    public enum FileTypesToMatch: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case doc
        case email
        case html
        case odp
        case ods
        case odt
        case pdf
        case ppt
        case xls
        case other(String)
    }
}

extension Algolia.Crawler.Action {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecordExtractor: Hashable, Sendable, JSON.Coded {
        @Named("__type")
        public var type: String?
        public var source: String?

        public init(type: String? = nil, source: String? = nil) {
            self.type = type
            self.source = source
        }
    }
}
