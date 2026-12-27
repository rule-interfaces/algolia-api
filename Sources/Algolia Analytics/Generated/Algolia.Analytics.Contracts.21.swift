public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AlgoliaAnalyticsContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Conversions: Conversions.Interface, Sendable {
        public protocol Interface {
            var conversionRate: AlgoliaAnalyticsContracts.API.V2.Conversions.ConversionRate { get }
            var addToCartRate: AlgoliaAnalyticsContracts.API.V2.Conversions.AddToCartRate { get }
            var purchaseRate: AlgoliaAnalyticsContracts.API.V2.Conversions.PurchaseRate { get }
            var revenue: AlgoliaAnalyticsContracts.API.V2.Conversions.Revenue { get }
        }
    }
}

extension AlgoliaAnalyticsContracts.API.V2.Conversions: HTTP.Interface {}
