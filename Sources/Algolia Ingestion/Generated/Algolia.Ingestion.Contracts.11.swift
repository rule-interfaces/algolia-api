public import Algolia_Ingestion_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension AlgoliaIngestionContracts.API.V1.Tasks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Disable: Disable.Interface, Sendable {
        public protocol Interface {
            func replace(taskId: String) async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.TaskUpdateResponse
        }
    }
}

extension AlgoliaIngestionContracts.API.V1.Tasks.Disable: HTTP.Interface {}

extension AlgoliaIngestionContracts.API.V1.Tasks.Disable.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "1/tasks"
        \.taskId
        "disable"
    }
}
