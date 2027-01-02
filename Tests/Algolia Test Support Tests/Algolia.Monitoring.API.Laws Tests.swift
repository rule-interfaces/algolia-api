import Algolia_Monitoring
import Algolia_Test_Support
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import Testing

@Suite struct `Algolia.Monitoring.API.Laws Tests` {}

extension `Algolia.Monitoring.API.Laws Tests` {
    @Test
    func `the router reads a call back as it printed it`() throws {
        let call: Algolia.Monitoring.API.Call = .v1(.status(.get(.init())))

        #expect(try Algolia.Monitoring.API.Laws.reads(call))
    }
}
