import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CategoryPrediction: Hashable, Sendable, JSON.Coded {
        public var bin: Algolia.CategoryPrediction.Bin?
        @Named("hierarchyPath")
        public var hierarchyPath: [Algolia.HierarchyPathEntry]?

        public init(bin: Algolia.CategoryPrediction.Bin? = nil, hierarchyPath: [Algolia.HierarchyPathEntry]? = nil) {
            self.bin = bin
            self.hierarchyPath = hierarchyPath
        }
    }
}

extension Algolia.CategoryPrediction.Bin {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "certain": .certain
            case "very high": .veryHigh
            case "high": .high
            case "low": .low
            case "very low": .veryLow
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .certain: "certain"
        case .veryHigh: "very high"
        case .high: "high"
        case .low: "low"
        case .veryLow: "very low"
        case .other(let value): value
        }
    }
}

extension Algolia.CategoryPrediction {
    public enum Bin: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case certain
        case veryHigh
        case high
        case low
        case veryLow
        case other(String)
    }
}
