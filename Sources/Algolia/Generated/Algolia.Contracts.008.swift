public import Algolia_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
import JSON

extension AlgoliaContracts.API.V1.Indexes.Synonyms {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Batch: Batch.Interface, Sendable {
        public protocol Interface {
            func create(
                indexName: String,
                _ query: AlgoliaContracts.API.V1.Indexes.Synonyms.Batch.Request.CreateQuery,
                _ request: [Algolia.SynonymHit]
            ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Indexes.Synonyms.Batch.Reply.CreateHeaders, Algolia.UpdatedAtResponse>
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Synonyms.Batch: HTTP.Interface {}

extension AlgoliaContracts.API.V1.Indexes.Synonyms.Batch.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "1/indexes"
        \.indexName
        "synonyms/batch"
        HTTP.Query.form(AlgoliaContracts.API.V1.Indexes.Synonyms.Batch.Request.CreateQuery.self)
        HTTP.Body.json([Algolia.SynonymHit].self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AlgoliaContracts.API.V1.Indexes.Synonyms.Batch.Reply.CreateHeaders>, HTTP.Reply.JSON<Algolia.UpdatedAtResponse.Codec>>,
            Algolia.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AlgoliaContracts.API.V1.Indexes.Synonyms.Batch.Reply.CreateHeaders.self), HTTP.Reply.JSON(Algolia.UpdatedAtResponse.coder)),
            or: Algolia.Failure.refusal
        )
    }
}

extension AlgoliaContracts.API.V1.Indexes.Synonyms.Batch {
    public enum Request {}
}

extension AlgoliaContracts.API.V1.Indexes.Synonyms.Batch.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("forwardToReplicas")
        public var forwardToReplicas: Bool?
        @Named("replaceExistingSynonyms")
        public var replaceExistingSynonyms: Bool?

        public init(forwardToReplicas: Bool? = nil, replaceExistingSynonyms: Bool? = nil) {
            self.forwardToReplicas = forwardToReplicas
            self.replaceExistingSynonyms = replaceExistingSynonyms
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Synonyms.Batch {
    public enum Reply {}
}

extension AlgoliaContracts.API.V1.Indexes.Synonyms.Batch.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Synonyms.Batch.Reply.CreateHeaders {
    public static var names: [String] { ["Correlation-ID"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(correlationId: values.correlationId)
    }

    public var values: Values { .init(correlationId: correlationId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaContracts.API.V1.Indexes.Synonyms.Batch.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Correlation-ID")
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}
