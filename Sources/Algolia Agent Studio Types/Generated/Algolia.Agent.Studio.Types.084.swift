import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchParametersOverrides: Hashable, Sendable, JSON.Coded {
        public var filters: String?
        @Named("attributesToRetrieve")
        public var attributesToRetrieve: [String]?
        @Named("restrictSearchableAttributes")
        public var restrictSearchableAttributes: [String]?
        public var distinct: Algolia.Agent.Studio.DistinctUnion?
        @Named("userToken")
        public var userToken: String?
        @Named("enablePersonalization")
        public var enablePersonalization: Bool?
        @Named("personalizationImpact")
        public var personalizationImpact: Int64?
        @Named("optionalFilters")
        public var optionalFilters: Algolia.Agent.Studio.OptionalFiltersUnion?
        @Named("facetFilters")
        public var facetFilters: Algolia.Agent.Studio.FacetFiltersUnionSearchParametersOverrides?
        @Named("aroundLatLng")
        public var aroundLatLng: String?
        @Named("aroundRadius")
        public var aroundRadius: Algolia.Agent.Studio.AroundRadiusUnion?
        @Named("aroundPrecision")
        public var aroundPrecision: Algolia.Agent.Studio.AroundPrecisionUnion?
        @Named("minimumAroundRadius")
        public var minimumAroundRadius: Int64?
        @Named("insideBoundingBox")
        public var insideBoundingBox: Algolia.Agent.Studio.InsideBoundingBoxUnion?
        @Named("insidePolygon")
        public var insidePolygon: Algolia.Agent.Studio.InsidePolygonUnion?

        public init(
            filters: String? = nil,
            attributesToRetrieve: [String]? = nil,
            restrictSearchableAttributes: [String]? = nil,
            distinct: Algolia.Agent.Studio.DistinctUnion? = nil,
            userToken: String? = nil,
            enablePersonalization: Bool? = nil,
            personalizationImpact: Int64? = nil,
            optionalFilters: Algolia.Agent.Studio.OptionalFiltersUnion? = nil,
            facetFilters: Algolia.Agent.Studio.FacetFiltersUnionSearchParametersOverrides? = nil,
            aroundLatLng: String? = nil,
            aroundRadius: Algolia.Agent.Studio.AroundRadiusUnion? = nil,
            aroundPrecision: Algolia.Agent.Studio.AroundPrecisionUnion? = nil,
            minimumAroundRadius: Int64? = nil,
            insideBoundingBox: Algolia.Agent.Studio.InsideBoundingBoxUnion? = nil,
            insidePolygon: Algolia.Agent.Studio.InsidePolygonUnion? = nil
        ) {
            self.filters = filters
            self.attributesToRetrieve = attributesToRetrieve
            self.restrictSearchableAttributes = restrictSearchableAttributes
            self.distinct = distinct
            self.userToken = userToken
            self.enablePersonalization = enablePersonalization
            self.personalizationImpact = personalizationImpact
            self.optionalFilters = optionalFilters
            self.facetFilters = facetFilters
            self.aroundLatLng = aroundLatLng
            self.aroundRadius = aroundRadius
            self.aroundPrecision = aroundPrecision
            self.minimumAroundRadius = minimumAroundRadius
            self.insideBoundingBox = insideBoundingBox
            self.insidePolygon = insidePolygon
        }
    }
}
