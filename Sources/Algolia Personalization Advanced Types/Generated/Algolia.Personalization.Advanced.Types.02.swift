import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Personalization.Advanced {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Events: Hashable, Sendable, JSON.Coded {
        @Named("viewDetails")
        public var viewDetails: [Algolia.Personalization.Advanced.Event]
        @Named("viewListing")
        public var viewListing: [Algolia.Personalization.Advanced.Event]
        @Named("addToCart")
        public var addToCart: [Algolia.Personalization.Advanced.Event]
        public var purchase: [Algolia.Personalization.Advanced.Event]

        public init(
            viewDetails: [Algolia.Personalization.Advanced.Event],
            viewListing: [Algolia.Personalization.Advanced.Event],
            addToCart: [Algolia.Personalization.Advanced.Event],
            purchase: [Algolia.Personalization.Advanced.Event]
        ) {
            self.viewDetails = viewDetails
            self.viewListing = viewListing
            self.addToCart = addToCart
            self.purchase = purchase
        }
    }
}
