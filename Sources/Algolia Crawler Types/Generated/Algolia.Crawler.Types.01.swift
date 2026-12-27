public import JSON
public import JSON_Macros

extension Algolia.Crawler {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UrlsCrawledGroup: Hashable, Sendable, JSON.Coded {
        public var status: Algolia.Crawler.UrlsCrawledGroup.Status?
        public var reason: String?
        public var category: Algolia.Crawler.UrlsCrawledGroup.Category?
        public var count: Int64?
        public var readable: String?

        public init(
            status: Algolia.Crawler.UrlsCrawledGroup.Status? = nil,
            reason: String? = nil,
            category: Algolia.Crawler.UrlsCrawledGroup.Category? = nil,
            count: Int64? = nil,
            readable: String? = nil
        ) {
            self.status = status
            self.reason = reason
            self.category = category
            self.count = count
            self.readable = readable
        }
    }
}

extension Algolia.Crawler.UrlsCrawledGroup.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DONE": .done
            case "SKIPPED": .skipped
            case "FAILED": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .done: "DONE"
        case .skipped: "SKIPPED"
        case .failed: "FAILED"
        case .other(let value): value
        }
    }
}

extension Algolia.Crawler.UrlsCrawledGroup.Category {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fetch": .fetch
            case "extraction": .extraction
            case "indexing": .indexing
            case "success": .success
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fetch: "fetch"
        case .extraction: "extraction"
        case .indexing: "indexing"
        case .success: "success"
        case .other(let value): value
        }
    }
}

extension Algolia.Crawler.UrlsCrawledGroup {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case done
        case skipped
        case failed
        case other(String)
    }
}

extension Algolia.Crawler.UrlsCrawledGroup {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fetch
        case extraction
        case indexing
        case success
        case other(String)
    }
}
