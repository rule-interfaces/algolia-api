import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Analytics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricsFilter: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public var name: String
        @Named("trackEffects")
        public var trackEffects: Bool?
        public var includes: Bool?
        public var parameters: Algolia.Analytics.MetricsFilterParameters?

        public init(domain: String, name: String, trackEffects: Bool? = nil, includes: Bool? = nil, parameters: Algolia.Analytics.MetricsFilterParameters? = nil) {
            self.domain = domain
            self.name = name
            self.trackEffects = trackEffects
            self.includes = includes
            self.parameters = parameters
        }
    }
}
