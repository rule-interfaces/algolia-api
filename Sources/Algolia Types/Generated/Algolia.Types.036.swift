import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Languages: Hashable, Sendable, JSON.Coded {
        public var plurals: Algolia.Languages.Plurals?
        public var stopwords: Algolia.Languages.Stopwords?
        public var compounds: Algolia.Languages.Compounds?

        public init(plurals: Algolia.Languages.Plurals? = nil, stopwords: Algolia.Languages.Stopwords? = nil, compounds: Algolia.Languages.Compounds? = nil) {
            self.plurals = plurals
            self.stopwords = stopwords
            self.compounds = compounds
        }
    }
}

extension Algolia.Languages {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Plurals: Hashable, Sendable, JSON.Coded {
        @Named("nbCustomEntries")
        public var nbCustomEntries: Int64?

        public init(nbCustomEntries: Int64? = nil) {
            self.nbCustomEntries = nbCustomEntries
        }
    }
}

extension Algolia.Languages {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Stopwords: Hashable, Sendable, JSON.Coded {
        @Named("nbCustomEntries")
        public var nbCustomEntries: Int64?

        public init(nbCustomEntries: Int64? = nil) {
            self.nbCustomEntries = nbCustomEntries
        }
    }
}

extension Algolia.Languages {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Compounds: Hashable, Sendable, JSON.Coded {
        @Named("nbCustomEntries")
        public var nbCustomEntries: Int64?

        public init(nbCustomEntries: Int64? = nil) {
            self.nbCustomEntries = nbCustomEntries
        }
    }
}
