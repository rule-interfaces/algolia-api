import Algolia_Crawler
import Algolia_Test_Support
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import Testing

@Suite struct `Algolia.Crawler.API.Laws Tests` {}

extension `Algolia.Crawler.API.Laws Tests` {
    @Test
    func `the router reads a call back as it printed it`() throws {
        let call: Algolia.Crawler.API.Call = .v1(.crawlers(.list(.init(.init()))))

        #expect(try Algolia.Crawler.API.Laws.reads(call))
    }
}
