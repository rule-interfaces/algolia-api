public import JSON
public import JSON_Macros

extension Algolia.Analytics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeatureSettings: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var settings: JSON

        public init(name: String, settings: JSON) {
            self.name = name
            self.settings = settings
        }
    }
}
