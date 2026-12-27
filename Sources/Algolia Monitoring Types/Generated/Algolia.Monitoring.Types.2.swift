public import JSON
public import JSON_Macros

extension Algolia.Monitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Server: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var region: Algolia.Monitoring.Server.Region?
        public var isSlave: Bool?
        public var isReplica: Bool?
        public var cluster: String?
        public var status: String?
        public var type: String?

        public init(
            name: String? = nil,
            region: Algolia.Monitoring.Server.Region? = nil,
            isSlave: Bool? = nil,
            isReplica: Bool? = nil,
            cluster: String? = nil,
            status: String? = nil,
            type: String? = nil
        ) {
            self.name = name
            self.region = region
            self.isSlave = isSlave
            self.isReplica = isReplica
            self.cluster = cluster
            self.status = status
            self.type = type
        }
    }
}

extension Algolia.Monitoring.Server.Region {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "au": .au
            case "br": .br
            case "ca": .ca
            case "de": .de
            case "eu": .eu
            case "hk": .hk
            case "in": .`in`
            case "jp": .jp
            case "sg": .sg
            case "uae": .uae
            case "uk": .uk
            case "usc": .usc
            case "use": .use
            case "usw": .usw
            case "za": .za
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .au: "au"
        case .br: "br"
        case .ca: "ca"
        case .de: "de"
        case .eu: "eu"
        case .hk: "hk"
        case .`in`: "in"
        case .jp: "jp"
        case .sg: "sg"
        case .uae: "uae"
        case .uk: "uk"
        case .usc: "usc"
        case .use: "use"
        case .usw: "usw"
        case .za: "za"
        case .other(let value): value
        }
    }
}

extension Algolia.Monitoring.Server {
    public enum Region: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case au
        case br
        case ca
        case de
        case eu
        case hk
        case `in`
        case jp
        case sg
        case uae
        case uk
        case usc
        case use
        case usw
        case za
        case other(String)
    }
}
