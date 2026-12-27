public import JSON

extension Algolia.Ingestion {
    public enum TaskCreateTrigger: Hashable, Sendable, JSON.Coded {
        indirect case onDemandTriggerInput(Algolia.Ingestion.OnDemandTriggerInput)
        indirect case scheduleTriggerInput(Algolia.Ingestion.ScheduleTriggerInput)
        indirect case subscriptionTrigger(Algolia.Ingestion.SubscriptionTrigger)
        indirect case streamingTrigger(Algolia.Ingestion.StreamingTrigger)
        case other(JSON)
    }
}

extension Algolia.Ingestion.TaskCreateTrigger {
    public static var coder: Algolia.Ingestion.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("schedule") { return .scheduleTriggerInput(try Algolia.Ingestion.ScheduleTriggerInput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("onDemand") { return .onDemandTriggerInput(try Algolia.Ingestion.OnDemandTriggerInput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("subscription") { return .subscriptionTrigger(try Algolia.Ingestion.SubscriptionTrigger.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("streaming") { return .streamingTrigger(try Algolia.Ingestion.StreamingTrigger.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .onDemandTriggerInput(let value): try Algolia.Ingestion.OnDemandTriggerInput.coder.json(value)
                case .scheduleTriggerInput(let value): try Algolia.Ingestion.ScheduleTriggerInput.coder.json(value)
                case .subscriptionTrigger(let value): try Algolia.Ingestion.SubscriptionTrigger.coder.json(value)
                case .streamingTrigger(let value): try Algolia.Ingestion.StreamingTrigger.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
