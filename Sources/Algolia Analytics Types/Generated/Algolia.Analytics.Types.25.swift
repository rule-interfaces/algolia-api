import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Analytics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Timeseries: Hashable, Sendable, JSON.Coded {
        @Named("abTestID")
        public var abTestId: Int64
        public var variants: [Algolia.Analytics.TimeseriesVariant]

        public init(abTestId: Int64, variants: [Algolia.Analytics.TimeseriesVariant]) {
            self.abTestId = abTestId
            self.variants = variants
        }
    }
}
