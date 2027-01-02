import Algolia_Personalization_Advanced
import Algolia_Test_Support
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import Testing

@Suite struct `Algolia.Personalization.Advanced.API.Laws Tests` {}

extension `Algolia.Personalization.Advanced.API.Laws Tests` {
    @Test
    func `the router reads a call back as it printed it`() throws {
        let call: Algolia.Personalization.Advanced.API.Call = .v2(.config(.get(.init())))

        #expect(try Algolia.Personalization.Advanced.API.Laws.reads(call))
    }
}
