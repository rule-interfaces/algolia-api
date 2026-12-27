public import Algolia_Ingestion_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AlgoliaIngestionContracts.API.V1.Authentications {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func create(_ request: AlgoliaIngestionContracts.API.V1.Authentications.Search.Request.Create) async throws(Algolia.Ingestion.Failure) -> [Algolia.Ingestion.Authentication]
        }
    }
}

extension AlgoliaIngestionContracts.API.V1.Authentications.Search: HTTP.Interface {}

extension AlgoliaIngestionContracts.API.V1.Authentications.Search.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "1/authentications/search"
        HTTP.Body.json(AlgoliaIngestionContracts.API.V1.Authentications.Search.Request.Create.self)
    }
}

extension AlgoliaIngestionContracts.API.V1.Authentications.Search {
    public enum Request {}
}

extension AlgoliaIngestionContracts.API.V1.Authentications.Search.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("authenticationIDs")
        public var authenticationIds: [String]

        public init(authenticationIds: [String]) {
            self.authenticationIds = authenticationIds
        }
    }
}
