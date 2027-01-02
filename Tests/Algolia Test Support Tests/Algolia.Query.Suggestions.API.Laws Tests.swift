import Algolia_Query_Suggestions
import Algolia_Test_Support
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import Testing

@Suite struct `Algolia.Query.Suggestions.API.Laws Tests` {}

extension `Algolia.Query.Suggestions.API.Laws Tests` {
    @Test
    func `the router reads a call back as it printed it`() throws {
        let call: Algolia.Query.Suggestions.API.Call = .v1(.configs(.list(.init())))

        #expect(try Algolia.Query.Suggestions.API.Laws.reads(call))
    }
}
