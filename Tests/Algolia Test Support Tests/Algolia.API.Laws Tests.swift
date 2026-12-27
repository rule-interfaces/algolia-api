import Algolia
import Algolia_Test_Support
import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import Testing

@Suite struct `Algolia.API.Laws Tests` {}

extension `Algolia.API.Laws Tests` {
    @Test
    func `a user names a call type and makes the call through the public import`() async throws {
        let call: Algolia.API.Call = .v1(.indexes(.clear(.init(indexName: "movies"))))
        let api = Algolia.API(sending: { request in
            guard request.target.reference == "/1/indexes/movies/clear" else { return HTTP.Router.Response(status: .notFound) }
            return HTTP.Router.Response(status: .ok, headers: [], content: #"{"updatedAt":"2023-06-27T14:42:38.831Z","taskID":1514562690001}"#.utf8.map(Byte.init(bitPattern:)))
        })

        #expect(try Algolia.API.router.request(for: call).target.reference == "/1/indexes/movies/clear")
        #expect(try Algolia.API.Laws.reads(call))
        _ = try await Algolia.Path(api).v1.index("movies").clear()
    }
}
