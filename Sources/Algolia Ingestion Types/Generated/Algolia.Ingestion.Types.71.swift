public import JSON
public import JSON_Macros

extension Algolia.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DockerStreamsInput: Hashable, Sendable, JSON.Coded {
        public var streams: [Algolia.Ingestion.DockerStreams]

        public init(streams: [Algolia.Ingestion.DockerStreams]) {
            self.streams = streams
        }
    }
}
