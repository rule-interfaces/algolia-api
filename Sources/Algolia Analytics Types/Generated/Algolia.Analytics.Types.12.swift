import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Analytics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ABTestV2: Hashable, Sendable, JSON.Coded {
        @Named("abTestID")
        public var abTestId: Int64
        @Named("updatedAt")
        public var updatedAt: String
        @Named("createdAt")
        public var createdAt: String
        @Named("endAt")
        public var endAt: String
        public var name: String
        public var status: Algolia.Analytics.ABTestV2.Status
        public var variants: [Algolia.Analytics.VariantV2]
        @Named("clickSignificance")
        public var clickSignificance: Double?
        @Named("conversionSignificance")
        public var conversionSignificance: Double?
        @Named("addToCartSignificance")
        public var addToCartSignificance: Double?
        @Named("purchaseSignificance")
        public var purchaseSignificance: Double?
        @Named("revenueSignificance")
        public var revenueSignificance: [String: Double]?
        @Named("stoppedAt")
        public var stoppedAt: String?
        public var configuration: Algolia.Analytics.ABTestConfigurationV2?

        public init(
            abTestId: Int64,
            updatedAt: String,
            createdAt: String,
            endAt: String,
            name: String,
            status: Algolia.Analytics.ABTestV2.Status,
            variants: [Algolia.Analytics.VariantV2],
            clickSignificance: Double? = nil,
            conversionSignificance: Double? = nil,
            addToCartSignificance: Double? = nil,
            purchaseSignificance: Double? = nil,
            revenueSignificance: [String: Double]? = nil,
            stoppedAt: String? = nil,
            configuration: Algolia.Analytics.ABTestConfigurationV2? = nil
        ) {
            self.abTestId = abTestId
            self.updatedAt = updatedAt
            self.createdAt = createdAt
            self.endAt = endAt
            self.name = name
            self.status = status
            self.variants = variants
            self.clickSignificance = clickSignificance
            self.conversionSignificance = conversionSignificance
            self.addToCartSignificance = addToCartSignificance
            self.purchaseSignificance = purchaseSignificance
            self.revenueSignificance = revenueSignificance
            self.stoppedAt = stoppedAt
            self.configuration = configuration
        }
    }
}

extension Algolia.Analytics.ABTestV2.Status {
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

extension Algolia.Analytics.ABTestV2 {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case stopped
        case expired
        case failed
        case other(String)
    }
}
