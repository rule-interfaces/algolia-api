public import JSON

extension Algolia {
    public enum RulesBatchCompositionAction: Hashable, Sendable, JSON.Coded {
        indirect case compositionRule(Algolia.CompositionRule)
        indirect case deleteCompositionRuleAction(Algolia.DeleteCompositionRuleAction)
        case other(JSON)
    }
}

extension Algolia.RulesBatchCompositionAction {
    public static var coder: Algolia.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Algolia.has(json, ["objectID", "consequence"]) { return .compositionRule(try Algolia.CompositionRule.coder.parse(json: json)) }
                if json.isObject && Algolia.has(json, ["objectID"]) { return .deleteCompositionRuleAction(try Algolia.DeleteCompositionRuleAction.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .compositionRule(let value): try Algolia.CompositionRule.coder.json(value)
                case .deleteCompositionRuleAction(let value): try Algolia.DeleteCompositionRuleAction.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
