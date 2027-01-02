import Algolia
import JSON
import Testing

@Suite struct `Algolia.Failure.Explanation Tests` {}

extension `Algolia.Failure.Explanation Tests` {
    @Test
    func `the reason is the error's own text where no message is given`() {
        #expect(Algolia.Failure.Explanation(error: "Index does not exist").reason == "Index does not exist")
    }

    @Test
    func `an explanation that says nothing has no reason`() {
        #expect(Algolia.Failure.Explanation().reason == nil)
    }
}
