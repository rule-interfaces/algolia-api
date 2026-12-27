#if (os(macOS) || os(Linux)) && !DEBUG
    import Algolia_Personalization_Advanced_Types
    import Benchmark
    import Form
    import Testing

    extension Allocations {
        @Test
        func `Shape of a joined field`() {
            Self.record("Algolia.Personalization.Advanced.Joined.Fields.shape", expected: 6) { Benchmark.consume(Algolia.Personalization.Advanced.Joined<String>.fields.shape) }
        }
    }
#endif
