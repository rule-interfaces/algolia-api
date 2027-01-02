import Algolia_Suggested_Actions
import Algolia_Test_Support
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import Testing

@Suite struct `Algolia.Suggested.Actions.API.Laws Tests` {}

extension `Algolia.Suggested.Actions.API.Laws Tests` {
    @Test
    func `the router reads a call back as it printed it`() throws {
        let call: Algolia.Suggested.Actions.API.Call = .v2(.goals(.list(.init(.init(appId: "app", index: "movies")))))

        #expect(try Algolia.Suggested.Actions.API.Laws.reads(call))
    }
}
