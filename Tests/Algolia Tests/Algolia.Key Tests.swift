import Algolia
import Testing

@Suite struct `Algolia.Key Tests` {}

extension `Algolia.Key Tests` {
    @Test
    func `a key read from its description is the same key`() {
        let text: Swift::String = "key"

        #expect(Algolia.Key(text) == Algolia.Key(rawValue: text))
        #expect(Algolia.Key(text).description == text)
    }
}
