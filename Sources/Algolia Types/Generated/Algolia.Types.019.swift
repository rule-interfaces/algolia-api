import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Consequence: Hashable, Sendable, JSON.Coded {
        public var params: Algolia.ConsequenceParams?
        public var promote: [Algolia.Promote]?
        @Named("filterPromotes")
        public var filterPromotes: Bool?
        public var hide: [Algolia.Consequence.Hide]?
        public var redirect: Algolia.Consequence.Redirect?
        @Named("userData")
        public var userData: JSON?

        @inline(never)
        public init(
            params: Algolia.ConsequenceParams? = nil,
            promote: [Algolia.Promote]? = nil,
            filterPromotes: Bool? = nil,
            hide: [Algolia.Consequence.Hide]? = nil,
            redirect: Algolia.Consequence.Redirect? = nil,
            userData: JSON? = nil
        ) {
            self.params = params
            self.promote = promote
            self.filterPromotes = filterPromotes
            self.hide = hide
            self.redirect = redirect
            self.userData = userData
        }
    }
}

extension Algolia.Consequence {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Hide: Hashable, Sendable, JSON.Coded {
        @Named("objectID")
        public var objectId: String

        public init(objectId: String) {
            self.objectId = objectId
        }
    }
}

extension Algolia.Consequence {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Redirect: Hashable, Sendable, JSON.Coded {
        @Named("indexName")
        public var indexName: String

        public init(indexName: String) {
            self.indexName = indexName
        }
    }
}
