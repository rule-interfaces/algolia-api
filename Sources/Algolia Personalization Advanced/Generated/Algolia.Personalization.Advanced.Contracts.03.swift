public import Algolia_Personalization_Advanced_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AlgoliaPersonalizationAdvancedContracts.API.V2.Realtime {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            func get(userToken: String) async throws(Algolia.Personalization.Advanced.Failure) -> Algolia.Personalization.Advanced.RealtimeUser
            func compute(userToken: String) async throws(Algolia.Personalization.Advanced.Failure) -> AlgoliaPersonalizationAdvancedContracts.API.V2.Realtime.Users.Reply.Compute
        }
    }
}

extension AlgoliaPersonalizationAdvancedContracts.API.V2.Realtime.Users: HTTP.Interface {}

extension AlgoliaPersonalizationAdvancedContracts.API.V2.Realtime.Users.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/realtime/users"
        \.userToken
    }
}

extension AlgoliaPersonalizationAdvancedContracts.API.V2.Realtime.Users.Compute: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/realtime/users"
        \.userToken
        "compute"
    }
}

extension AlgoliaPersonalizationAdvancedContracts.API.V2.Realtime.Users {
    public enum Reply {}
}

extension AlgoliaPersonalizationAdvancedContracts.API.V2.Realtime.Users.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Compute: Hashable, Sendable, JSON.Coded {
        public var status: Int64
        public var message: String

        public init(status: Int64, message: String) {
            self.status = status
            self.message = message
        }
    }
}
