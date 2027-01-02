import Algolia
import Testing

@Suite struct `Algolia.User Tests` {}

extension `Algolia.User Tests` {
    @Test
    func `a user read from its description is the same user`() {
        let text: Swift::String = "user"

        #expect(Algolia.User(text) == Algolia.User(rawValue: text))
        #expect(Algolia.User(text).description == text)
    }
}
