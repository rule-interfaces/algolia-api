#if (os(macOS) || os(Linux)) && !DEBUG
    import Algolia_Access
    import Algolia_HTTP_Client
    import Benchmark
    import HTTP
    import HTTP_Client
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Testing

    extension Allocations {
        @Test
        func `Origins`() {
            Self.record("Algolia.origin(of:)", expected: 3) {
                do throws(IETF.RFC.`3986`.Error) {
                    Benchmark.consume(try Algolia.origin(of: .crawler))
                } catch {}
            }
        }

        @Test
        func `Clients with a key`() {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .ok, headers: [], content: [])
            }
            let origin = IETF.RFC.`3986`.URI(unchecked: "https://crawler.algolia.com")
            let application: Algolia.Application = "application"
            let user: Algolia.User = "user"
            let key: Algolia.Key = "key"
            Self.record("Algolia.client(at:application:key:over:)", expected: 18) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try Algolia.client(at: origin, application: application, key: key, over: network))
                } catch {}
            }
            Self.record("Algolia.client(at:crawler:key:over:)", expected: 12) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try Algolia.client(at: origin, crawler: user, key: key, over: network))
                } catch {}
            }
        }
    }
#endif
