#if (os(macOS) || os(Linux)) && !DEBUG
    import Algolia_Analytics_Types
    import Benchmark
    import Form
    import Testing

    extension Allocations {
        @Test
        func `Shape of a joined field`() {
            Self.record("Algolia.Analytics.Joined.Fields.shape", expected: 6) { Benchmark.consume(Algolia.Analytics.Joined<String>.fields.shape) }
        }
    }
#endif
