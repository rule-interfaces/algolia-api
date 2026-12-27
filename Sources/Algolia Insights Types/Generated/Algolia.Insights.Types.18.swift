public import JSON
public import JSON_Macros

extension Algolia.Insights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectData: Hashable, Sendable, JSON.Coded {
        public var price: Algolia.Insights.Price?
        public var quantity: Int32?
        public var discount: Algolia.Insights.Discount?

        public init(price: Algolia.Insights.Price? = nil, quantity: Int32? = nil, discount: Algolia.Insights.Discount? = nil) {
            self.price = price
            self.quantity = quantity
            self.discount = discount
        }
    }
}
