#if (os(macOS) || os(Linux)) && !DEBUG
    import Algolia_Ingestion_Types
    import Benchmark
    import Form
    import Testing

    extension Allocations {
        @Test
        func `A joined field`() {
            Self.record("Algolia.Ingestion.Joined.Fields.shape", expected: 2) { Benchmark.consume(Algolia.Ingestion.Joined<String>.fields.shape) }
            Self.record("Algolia.Ingestion.Joined.Fields.serialize(_:into:)", expected: 1) {
                var node = Form.Node.empty
                do throws(Form.Error) {
                    try Algolia.Ingestion.Joined<String>.fields.serialize([], into: &node)
                } catch {}
                Benchmark.consume(node)
            }
        }
    }
#endif
