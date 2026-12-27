public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Algolia.Suggested.Actions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvidenceSource: Hashable, Sendable, JSON.Coded {
        public var kind: Algolia.Suggested.Actions.EvidenceSource.Kind
        public var id: String
        public var evidence: JSON
        public var version: String?
        @Named("observedAt")
        public var observedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(kind: Algolia.Suggested.Actions.EvidenceSource.Kind, id: String, evidence: JSON, version: String? = nil, observedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.kind = kind
            self.id = id
            self.evidence = evidence
            self.version = version
            self.observedAt = observedAt
        }
    }
}

extension Algolia.Suggested.Actions.EvidenceSource.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EVIDENCE_SOURCE_KIND_UNSPECIFIED": .evidenceSourceKindUnspecified
            case "FEATURE_QUALIFIER": .featureQualifier
            case "FEATURE_FIT": .featureFit
            case "OFFLINE_EVALUATION": .offlineEvaluation
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .evidenceSourceKindUnspecified: "EVIDENCE_SOURCE_KIND_UNSPECIFIED"
        case .featureQualifier: "FEATURE_QUALIFIER"
        case .featureFit: "FEATURE_FIT"
        case .offlineEvaluation: "OFFLINE_EVALUATION"
        case .other(let value): value
        }
    }
}

extension Algolia.Suggested.Actions.EvidenceSource {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case evidenceSourceKindUnspecified
        case featureQualifier
        case featureFit
        case offlineEvaluation
        case other(String)
    }
}
