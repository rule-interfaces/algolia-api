import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RenderingContent: Hashable, Sendable, JSON.Coded {
        @Named("facetOrdering")
        public var facetOrdering: Algolia.FacetOrdering?
        public var redirect: Algolia.RedirectURL?
        public var widgets: Algolia.Widgets?

        public init(facetOrdering: Algolia.FacetOrdering? = nil, redirect: Algolia.RedirectURL? = nil, widgets: Algolia.Widgets? = nil) {
            self.facetOrdering = facetOrdering
            self.redirect = redirect
            self.widgets = widgets
        }
    }
}
