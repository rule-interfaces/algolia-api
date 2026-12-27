#if HTTPClient
    import Algolia
    import Algolia_Crawler
    import Algolia_HTTP_Client
    import Byte
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Synchronization
    import Testing

    @Suite struct `Algolia Tests` {}

    extension `Algolia Tests` {
        private static func sent() async throws -> HTTP.Router.Request {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .forbidden)
            }
            let client = try Algolia.client(at: Algolia.origin(of: .application("APP")), application: "APP", key: "key", over: network)
            let algolia = Algolia.Path(Algolia.API(over: client))
            await #expect(throws: Algolia.Failure.self) {
                _ = try await algolia.v1.index("movies").query(.searchParamsObject(.init(query: "myQuery")))
            }
            return try #require(asked.withLock { $0.first })
        }

        @Test
        func `the client sends a whole request to the application's host, with the application and the key`() async throws {
            let request = try await Self.sent()

            #expect(request.method == .post)
            #expect(request.target.reference == "https://APP.algolia.net/1/indexes/movies/query")
            #expect(request.headers[Algolia.Application.field].map(\.text) == ["APP"])
            #expect(request.headers[Algolia.Key.field].map(\.text) == ["key"])
            #expect(request.headers[.contentType].map(\.text) == ["application/json"])
            #expect(Swift::String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self) == #"{"query":"myQuery"}"#)
        }

        @Test
        func `the client of the Crawler sends the user and the key as Basic credentials`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .forbidden)
            }
            let client = try Algolia.client(at: Algolia.origin(of: .crawler), crawler: "user", key: "key", over: network)
            let crawler = Algolia.Crawler.Path(Algolia.Crawler.API(over: client))
            await #expect(throws: Algolia.Failure.self) {
                _ = try await crawler.v1.crawlers.list()
            }

            let request = try #require(asked.withLock { $0.first })
            #expect(request.target.reference == "https://crawler.algolia.com/api/1/crawlers")
            #expect(request.headers[.authorization].map(\.text) == ["Basic dXNlcjprZXk="])
        }
    }
#endif
