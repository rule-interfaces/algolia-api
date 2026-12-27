import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Insights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectDataAfterSearch: Hashable, Sendable, JSON.Coded {
        @Named("queryID")
        public var queryId: String?
        public var price: Algolia.Insights.Price?
        public var quantity: Int32?
        public var discount: Algolia.Insights.Discount?

        public init(queryId: String? = nil, price: Algolia.Insights.Price? = nil, quantity: Int32? = nil, discount: Algolia.Insights.Discount? = nil) {
            self.queryId = queryId
            self.price = price
            self.quantity = quantity
            self.discount = discount
        }
    }
}
