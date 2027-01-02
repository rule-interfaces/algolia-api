import Algolia_Personalization
import Algolia_Test_Support
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import Testing

@Suite struct `Algolia.Personalization.API.Laws Tests` {}

extension `Algolia.Personalization.API.Laws Tests` {
    @Test
    func `the router reads a call back as it printed it`() throws {
        let call: Algolia.Personalization.API.Call = .v1(.strategies(.personalization(.get(.init()))))

        #expect(try Algolia.Personalization.API.Laws.reads(call))
    }
}
