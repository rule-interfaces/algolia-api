public import Algolia_Ingestion_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AlgoliaIngestionContracts.API.V1.Sources {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func create(_ request: AlgoliaIngestionContracts.API.V1.Sources.Search.Request.Create) async throws(Algolia.Ingestion.Failure) -> [Algolia.Ingestion.Source]
        }
    }
}

extension AlgoliaIngestionContracts.API.V1.Sources.Search: HTTP.Interface {}

extension AlgoliaIngestionContracts.API.V1.Sources.Search.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "1/sources/search"
        HTTP.Body.json(AlgoliaIngestionContracts.API.V1.Sources.Search.Request.Create.self)
    }
}

extension AlgoliaIngestionContracts.API.V1.Sources.Search {
    public enum Request {}
}

extension AlgoliaIngestionContracts.API.V1.Sources.Search.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("sourceIDs")
        public var sourceIds: [String]

        public init(sourceIds: [String]) {
            self.sourceIds = sourceIds
        }
    }
}
