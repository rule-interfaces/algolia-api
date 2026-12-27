public import Algolia_Personalization_Advanced_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AlgoliaPersonalizationAdvancedContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: AlgoliaPersonalizationAdvancedContracts.API.V2.Users.Request.ListQuery
            ) async throws(Algolia.Personalization.Advanced.Failure) -> AlgoliaPersonalizationAdvancedContracts.API.V2.Users.Reply.List
            func get(userId: String) async throws(Algolia.Personalization.Advanced.Failure) -> Algolia.Personalization.Advanced.User
            func delete(userId: String) async throws(Algolia.Personalization.Advanced.Failure) -> AlgoliaPersonalizationAdvancedContracts.API.V2.Users.Reply.Delete
        }
    }
}

extension AlgoliaPersonalizationAdvancedContracts.API.V2.Users: HTTP.Interface {}

extension AlgoliaPersonalizationAdvancedContracts.API.V2.Users.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/users"
        HTTP.Query.form(AlgoliaPersonalizationAdvancedContracts.API.V2.Users.Request.ListQuery.self)
    }
}

extension AlgoliaPersonalizationAdvancedContracts.API.V2.Users.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/users"
        \.userId
    }
}

extension AlgoliaPersonalizationAdvancedContracts.API.V2.Users.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2/users"
        \.userId
    }
}

extension AlgoliaPersonalizationAdvancedContracts.API.V2.Users {
    public enum Request {}
}

extension AlgoliaPersonalizationAdvancedContracts.API.V2.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("startDate")
        public var startDate: String?
        @Named("endDate")
        public var endDate: String?
        public var indices: Algolia.Personalization.Advanced.Joined<String>?
        public var affinity: [String]?
        public var limit: Int64?
        @Named("nextPageToken")
        public var nextPageToken: String?
        @Named("previousPageToken")
        public var previousPageToken: String?

        public init(
            startDate: String? = nil,
            endDate: String? = nil,
            indices: Algolia.Personalization.Advanced.Joined<String>? = nil,
            affinity: [String]? = nil,
            limit: Int64? = nil,
            nextPageToken: String? = nil,
            previousPageToken: String? = nil
        ) {
            self.startDate = startDate
            self.endDate = endDate
            self.indices = indices
            self.affinity = affinity
            self.limit = limit
            self.nextPageToken = nextPageToken
            self.previousPageToken = previousPageToken
        }
    }
}

extension AlgoliaPersonalizationAdvancedContracts.API.V2.Users {
    public enum Reply {}
}

extension AlgoliaPersonalizationAdvancedContracts.API.V2.Users.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var users: [Algolia.Personalization.Advanced.User]
        @Named("previousPageToken")
        public var previousPageToken: String?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(users: [Algolia.Personalization.Advanced.User], previousPageToken: String? = nil, nextPageToken: String? = nil) {
            self.users = users
            self.previousPageToken = previousPageToken
            self.nextPageToken = nextPageToken
        }
    }
}

extension AlgoliaPersonalizationAdvancedContracts.API.V2.Users.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var message: String?
        public var status: Int64?
        @Named("userID")
        public var userId: String?
        @Named("deletedUntil")
        public var deletedUntil: String?
        @Named("deletedAt")
        public var deletedAt: String?

        public init(message: String? = nil, status: Int64? = nil, userId: String? = nil, deletedUntil: String? = nil, deletedAt: String? = nil) {
            self.message = message
            self.status = status
            self.userId = userId
            self.deletedUntil = deletedUntil
            self.deletedAt = deletedAt
        }
    }
}
