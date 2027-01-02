import Algolia_Agent_Studio
import Algolia_Test_Support
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import Testing

@Suite struct `Algolia.Agent.Studio.API.Laws Tests` {}

extension `Algolia.Agent.Studio.API.Laws Tests` {
    @Test
    func `the router reads a call back as it printed it`() throws {
        let call: Algolia.Agent.Studio.API.Call = .v1(.configuration(.conversationUsage(.get(.init()))))

        #expect(try Algolia.Agent.Studio.API.Laws.reads(call))
    }
}
