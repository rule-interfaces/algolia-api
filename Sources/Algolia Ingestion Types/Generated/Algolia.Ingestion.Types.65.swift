public import JSON

extension Algolia.Ingestion {
    public enum Trigger: Hashable, Sendable, JSON.Coded {
        indirect case onDemandTrigger(Algolia.Ingestion.OnDemandTrigger)
        indirect case scheduleTrigger(Algolia.Ingestion.ScheduleTrigger)
        indirect case subscriptionTrigger(Algolia.Ingestion.SubscriptionTrigger)
        indirect case streamingTrigger(Algolia.Ingestion.StreamingTrigger)
        case other(JSON)
    }
}

extension Algolia.Ingestion.Trigger {
    public static var coder: Algolia.Ingestion.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("schedule") { return .scheduleTrigger(try Algolia.Ingestion.ScheduleTrigger.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("onDemand") { return .onDemandTrigger(try Algolia.Ingestion.OnDemandTrigger.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("subscription") { return .subscriptionTrigger(try Algolia.Ingestion.SubscriptionTrigger.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("streaming") { return .streamingTrigger(try Algolia.Ingestion.StreamingTrigger.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .onDemandTrigger(let value): try Algolia.Ingestion.OnDemandTrigger.coder.json(value)
                case .scheduleTrigger(let value): try Algolia.Ingestion.ScheduleTrigger.coder.json(value)
                case .subscriptionTrigger(let value): try Algolia.Ingestion.SubscriptionTrigger.coder.json(value)
                case .streamingTrigger(let value): try Algolia.Ingestion.StreamingTrigger.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
