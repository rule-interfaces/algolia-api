public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Algolia.Suggested.Actions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Goal: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("appId")
        public var appId: String?
        public var index: String?
        public var kind: Algolia.Suggested.Actions.Goal.Kind?
        public var status: Algolia.Suggested.Actions.Goal.Status?
        @Named("originalGoal")
        public var originalGoal: String?
        @Named("refinedGoal")
        public var refinedGoal: String?
        public var metric: String?
        public var target: String?
        public var timeframe: String?
        @Named("createdBy")
        public var createdBy: String?
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("deletedAt")
        public var deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("suggestionsGeneratedAt")
        public var suggestionsGeneratedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("suggestionsGenerationStatus")
        public var suggestionsGenerationStatus: Algolia.Suggested.Actions.Goal.SuggestionsGenerationStatus?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            appId: String? = nil,
            index: String? = nil,
            kind: Algolia.Suggested.Actions.Goal.Kind? = nil,
            status: Algolia.Suggested.Actions.Goal.Status? = nil,
            originalGoal: String? = nil,
            refinedGoal: String? = nil,
            metric: String? = nil,
            target: String? = nil,
            timeframe: String? = nil,
            createdBy: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            suggestionsGeneratedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            suggestionsGenerationStatus: Algolia.Suggested.Actions.Goal.SuggestionsGenerationStatus? = nil
        ) {
            self.id = id
            self.appId = appId
            self.index = index
            self.kind = kind
            self.status = status
            self.originalGoal = originalGoal
            self.refinedGoal = refinedGoal
            self.metric = metric
            self.target = target
            self.timeframe = timeframe
            self.createdBy = createdBy
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.deletedAt = deletedAt
            self.suggestionsGeneratedAt = suggestionsGeneratedAt
            self.suggestionsGenerationStatus = suggestionsGenerationStatus
        }
    }
}

extension Algolia.Suggested.Actions.Goal.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GOAL_KIND_USER": .goalKindUser
            case "GOAL_KIND_INCREASE_CVR": .goalKindIncreaseCvr
            case "GOAL_KIND_REDUCE_NO_RESULTS_RATE": .goalKindReduceNoResultsRate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .goalKindUser: "GOAL_KIND_USER"
        case .goalKindIncreaseCvr: "GOAL_KIND_INCREASE_CVR"
        case .goalKindReduceNoResultsRate: "GOAL_KIND_REDUCE_NO_RESULTS_RATE"
        case .other(let value): value
        }
    }
}

extension Algolia.Suggested.Actions.Goal.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GOAL_STATUS_ACTIVE": .goalStatusActive
            case "GOAL_STATUS_DELETED": .goalStatusDeleted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .goalStatusActive: "GOAL_STATUS_ACTIVE"
        case .goalStatusDeleted: "GOAL_STATUS_DELETED"
        case .other(let value): value
        }
    }
}

extension Algolia.Suggested.Actions.Goal.SuggestionsGenerationStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GENERATION_STATUS_PENDING": .generationStatusPending
            case "GENERATION_STATUS_SUCCEEDED": .generationStatusSucceeded
            case "GENERATION_STATUS_FAILED": .generationStatusFailed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .generationStatusPending: "GENERATION_STATUS_PENDING"
        case .generationStatusSucceeded: "GENERATION_STATUS_SUCCEEDED"
        case .generationStatusFailed: "GENERATION_STATUS_FAILED"
        case .other(let value): value
        }
    }
}

extension Algolia.Suggested.Actions.Goal {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case goalKindUser
        case goalKindIncreaseCvr
        case goalKindReduceNoResultsRate
        case other(String)
    }
}

extension Algolia.Suggested.Actions.Goal {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case goalStatusActive
        case goalStatusDeleted
        case other(String)
    }
}

extension Algolia.Suggested.Actions.Goal {
    public enum SuggestionsGenerationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case generationStatusPending
        case generationStatusSucceeded
        case generationStatusFailed
        case other(String)
    }
}
