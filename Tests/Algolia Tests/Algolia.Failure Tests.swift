import Algolia
import HTTP
import HTTP_Router
import Testing

@Suite struct `Algolia.Failure Tests` {}

extension `Algolia.Failure Tests` {
    @Test
    func `a request with no response is unreachable`() {
        #expect(Algolia.Failure.unreachable(HTTP.Router.Error.mismatch) == .unreachable)
    }

    @Test
    func `a response that cannot be read is unreadable`() {
        #expect(Algolia.Failure.unreadable(.mismatch) == .unreadable)
    }
}
