import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Analytics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ABTestSettingsResponse: Hashable, Sendable, JSON.Coded {
        @Named("abtestSettings")
        public var abtestSettings: [Algolia.Analytics.VariantSettings]
        @Named("controlIndexInUse")
        public var controlIndexInUse: Bool

        public init(abtestSettings: [Algolia.Analytics.VariantSettings], controlIndexInUse: Bool) {
            self.abtestSettings = abtestSettings
            self.controlIndexInUse = controlIndexInUse
        }
    }
}
