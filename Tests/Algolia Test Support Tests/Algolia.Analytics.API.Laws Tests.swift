import Algolia_Analytics
import Algolia_Test_Support
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import Testing

@Suite struct `Algolia.Analytics.API.Laws Tests` {}

extension `Algolia.Analytics.API.Laws Tests` {
    @Test
    func `the router reads a call back as it printed it`() throws {
        let call: Algolia.Analytics.API.Call = .v2(.conversions(.revenue(.get(.init(.init(index: "movies"))))))

        #expect(try Algolia.Analytics.API.Laws.reads(call))
    }
}
