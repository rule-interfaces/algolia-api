import Algolia_Ingestion
import Algolia_Test_Support
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import Testing

@Suite struct `Algolia.Ingestion.API.Laws Tests` {}

extension `Algolia.Ingestion.API.Laws Tests` {
    @Test
    func `the router reads a call back as it printed it`() throws {
        let call: Algolia.Ingestion.API.Call = .v1(.authentications(.get(.init(authenticationId: "authentication"))))

        #expect(try Algolia.Ingestion.API.Laws.reads(call))
    }
}
