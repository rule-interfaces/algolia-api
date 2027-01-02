import Algolia
import Testing

@Suite struct `Algolia.Application Tests` {}

extension `Algolia.Application Tests` {
    @Test
    func `an application read from its description is the same application`() {
        let text: Swift::String = "APP"

        #expect(Algolia.Application(text) == Algolia.Application(rawValue: text))
        #expect(Algolia.Application(text).description == text)
    }
}
