import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlgoliaGroupedResultsToolConfig: Hashable, Sendable, JSON.Coded {
        @Absent(Algolia.Agent.Studio.AlgoliaGroupedResultsToolConfig.Name.algoliaGroupedResults)
        public let name: Algolia.Agent.Studio.AlgoliaGroupedResultsToolConfig.Name
        public let type: Algolia.Agent.Studio.AlgoliaGroupedResultsToolConfig.TypeValue
        @Named("isTerminal")
        public var isTerminal: Bool?
        @Named("minGroups")
        public var minGroups: Int64?
        @Named("maxGroups")
        public var maxGroups: Int64?
        @Named("minResultsPerGroup")
        public var minResultsPerGroup: Int64?
        @Named("maxResultsPerGroup")
        public var maxResultsPerGroup: Int64?

        public init(isTerminal: Bool? = nil, minGroups: Int64? = nil, maxGroups: Int64? = nil, minResultsPerGroup: Int64? = nil, maxResultsPerGroup: Int64? = nil) {
            self.isTerminal = isTerminal
            self.minGroups = minGroups
            self.maxGroups = maxGroups
            self.minResultsPerGroup = minResultsPerGroup
            self.maxResultsPerGroup = maxResultsPerGroup
            self.name = .algoliaGroupedResults
            self.type = .algoliaGroupedResults
        }

        private init(
            name: Algolia.Agent.Studio.AlgoliaGroupedResultsToolConfig.Name,
            type: Algolia.Agent.Studio.AlgoliaGroupedResultsToolConfig.TypeValue,
            isTerminal: Bool?,
            minGroups: Int64?,
            maxGroups: Int64?,
            minResultsPerGroup: Int64?,
            maxResultsPerGroup: Int64?
        ) {
            self.name = name
            self.type = type
            self.isTerminal = isTerminal
            self.minGroups = minGroups
            self.maxGroups = maxGroups
            self.minResultsPerGroup = minResultsPerGroup
            self.maxResultsPerGroup = maxResultsPerGroup
        }
    }
}

extension Algolia.Agent.Studio.AlgoliaGroupedResultsToolConfig.Name {
    public var description: String { rawValue }
}

extension Algolia.Agent.Studio.AlgoliaGroupedResultsToolConfig.TypeValue {
    public var description: String { rawValue }
}

extension Algolia.Agent.Studio.AlgoliaGroupedResultsToolConfig {
    public enum Name: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case algoliaGroupedResults = "algolia_grouped_results"
    }
}

extension Algolia.Agent.Studio.AlgoliaGroupedResultsToolConfig {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case algoliaGroupedResults = "algolia_grouped_results"
    }
}
