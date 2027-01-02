import Algolia_Insights
import Algolia_Test_Support
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import Testing

@Suite struct `Algolia.Insights.API.Laws Tests` {}

extension `Algolia.Insights.API.Laws Tests` {
    @Test
    func `the router reads a call back as it printed it`() throws {
        let call: Algolia.Insights.API.Call = .v1(.events(.create(.init(.init(events: [])))))

        #expect(try Algolia.Insights.API.Laws.reads(call))
    }
}
