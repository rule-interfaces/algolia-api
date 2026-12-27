import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Crawler {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RenderingContent: Hashable, Sendable, JSON.Coded {
        @Named("facetOrdering")
        public var facetOrdering: Algolia.Crawler.FacetOrdering?
        public var redirect: Algolia.Crawler.RedirectURL?
        public var widgets: Algolia.Crawler.Widgets?

        public init(facetOrdering: Algolia.Crawler.FacetOrdering? = nil, redirect: Algolia.Crawler.RedirectURL? = nil, widgets: Algolia.Crawler.Widgets? = nil) {
            self.facetOrdering = facetOrdering
            self.redirect = redirect
            self.widgets = widgets
        }
    }
}
