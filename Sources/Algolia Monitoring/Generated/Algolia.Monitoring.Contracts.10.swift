public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AlgoliaMonitoringContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Infrastructure: Infrastructure.Interface, Sendable {
        public protocol Interface {
            var period: AlgoliaMonitoringContracts.API.V1.Infrastructure.Period { get }
        }
    }
}

extension AlgoliaMonitoringContracts.API.V1.Infrastructure: HTTP.Interface {}
