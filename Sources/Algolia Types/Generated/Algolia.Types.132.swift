public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MatchedGeoLocation: Hashable, Sendable, JSON.Coded {
        public var lat: Double?
        public var lng: Double?
        public var distance: Int64?

        public init(lat: Double? = nil, lng: Double? = nil, distance: Int64? = nil) {
            self.lat = lat
            self.lng = lng
            self.distance = distance
        }
    }
}
