import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Analytics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ABTest: Hashable, Sendable, JSON.Coded {
        @Named("abTestID")
        public var abTestId: Int64
        @Named("updatedAt")
        public var updatedAt: String
        @Named("createdAt")
        public var createdAt: String
        @Named("endAt")
        public var endAt: String
        public var name: String
        public var hypothesis: String
        public var status: Algolia.Analytics.ABTest.Status
        public var variants: [Algolia.Analytics.Variant]
        @Named("stoppedAt")
        public var stoppedAt: String?
        public var configuration: Algolia.Analytics.ABTestConfiguration?
        public var decision: Algolia.Analytics.Decision?

        public init(
            abTestId: Int64,
            updatedAt: String,
            createdAt: String,
            endAt: String,
            name: String,
            hypothesis: String,
            status: Algolia.Analytics.ABTest.Status,
            variants: [Algolia.Analytics.Variant],
            stoppedAt: String? = nil,
            configuration: Algolia.Analytics.ABTestConfiguration? = nil,
            decision: Algolia.Analytics.Decision? = nil
        ) {
            self.abTestId = abTestId
            self.updatedAt = updatedAt
            self.createdAt = createdAt
            self.endAt = endAt
            self.name = name
            self.hypothesis = hypothesis
            self.status = status
            self.variants = variants
            self.stoppedAt = stoppedAt
            self.configuration = configuration
            self.decision = decision
        }
    }
}

extension Algolia.Analytics.ABTest.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "stopped": .stopped
            case "expired": .expired
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .stopped: "stopped"
        case .expired: "expired"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Algolia.Analytics.ABTest {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case stopped
        case expired
        case failed
        case other(String)
    }
}
