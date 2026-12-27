import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompositionRenderingContent: Hashable, Sendable, JSON.Coded {
        @Named("facetOrdering")
        public var facetOrdering: Algolia.CompositionFacetOrdering?
        public var redirect: Algolia.RedirectURL?
        public var widgets: Algolia.Widgets?

        public init(facetOrdering: Algolia.CompositionFacetOrdering? = nil, redirect: Algolia.RedirectURL? = nil, widgets: Algolia.Widgets? = nil) {
            self.facetOrdering = facetOrdering
            self.redirect = redirect
            self.widgets = widgets
        }
    }
}
