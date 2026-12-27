import Algolia
import Algolia_Monitoring
import Algolia_Test_Support
import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import JSON
import Testing

@Suite struct `Algolia.API Tests` {}

extension `Algolia.API Tests` {
    static func json(_ text: Swift.String) throws -> JSON {
        let bytes = text.utf8.map(Byte.init(bitPattern:))
        return try JSON.coder.parse(bytes.span)
    }

    static func sorted(_ text: Swift.String) throws -> Swift.String {
        try JSON.parse(text).serialize(keys: .sorted)
    }

    static func answering(_ status: IETF.RFC.`9110`.Status, _ body: Swift.String) -> Algolia.Path {
        Algolia.Path(
            Algolia.API(sending: { _ in
                HTTP.Router.Response(status: status, headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
            })
        )
    }

    @Test
    func `the example of a search is read and written`() throws {
        let example = #"{"query":"myQuery","facetFilters":["tags:algolia"]}"#
        let parameters = try Algolia.SearchParams.coder.parse(json: Self.json(example))

        guard case .searchParamsObject = parameters else {
            Issue.record("read as \(parameters)")
            return
        }
        #expect(try Algolia.SearchParams.coder.json(parameters).serialize(keys: .sorted) == Self.sorted(example))
    }

    @Test
    func `the example of search parameters as a query string is read as one`() throws {
        let parameters = try Algolia.SearchParams.coder.parse(json: Self.json(#"{"params":"hitsPerPage=2&getRankingInfo=1"}"#))

        guard case .searchParamsString(let string) = parameters else {
            Issue.record("read as \(parameters)")
            return
        }
        #expect(string.params == "hitsPerPage=2&getRankingInfo=1")
    }

    @Test
    func `the example of the latency of a cluster is read through a call`() async throws {
        let body = #"{"metrics":{"latency":{"c16-de":[{"t":1688056200000,"v":64},{"t":1688056800000,"v":59}]}}}"#
        let monitoring = Algolia.Monitoring.Path(
            Algolia.Monitoring.API(sending: { _ in
                HTTP.Router.Response(status: .ok, headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
            })
        )

        let reply = try await monitoring.v1.latency("c16-de").get()

        #expect(reply.metrics?.latency?["c16-de"]?.map(\.v) == [64, 59])
    }

    @Test(
        arguments: [
            (#"{"message":"Invalid Application-Id or API key","status":403}"#, nil, "Invalid Application-Id or API key"),
            (#"{"error":{"code":"not_found","message":"Unknown crawler"}}"#, "not_found", "Unknown crawler"),
            ("Bad Gateway", nil, nil),
        ] as [(Swift.String, Swift.String?, Swift.String?)]
    )
    func `a refusal gives Algolia's code and words`(body: Swift.String, code: Swift.String?, reason: Swift.String?) async {
        let algolia = Self.answering(.badRequest, body)

        await #expect(throws: Algolia.Failure.refused(.badRequest, code: code, reason: reason)) {
            _ = try await algolia.v1.indexes.list()
        }
    }

    @Test
    func `a refusal is written as it is read`() throws {
        let failure = Algolia.Failure.refused(.badRequest, code: "not_found", reason: "no index")
        var response = HTTP.Router.Response(status: .ok)
        try Algolia.Failure.refusal.serialize(failure, into: &response)

        #expect(try Algolia.Failure.refusal.parse(&response) == failure)
    }
}
