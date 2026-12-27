import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DestinationInput: Hashable, Sendable, JSON.Coded {
        @Named("indexName")
        public var indexName: String
        @Named("recordType")
        public var recordType: Algolia.Ingestion.DestinationInput.RecordType?
        @Named("attributesToExclude")
        public var attributesToExclude: [String]?

        public init(indexName: String, recordType: Algolia.Ingestion.DestinationInput.RecordType? = nil, attributesToExclude: [String]? = nil) {
            self.indexName = indexName
            self.recordType = recordType
            self.attributesToExclude = attributesToExclude
        }
    }
}

extension Algolia.Ingestion.DestinationInput.RecordType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "product": .product
            case "variant": .variant
            case "collection": .collection
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .product: "product"
        case .variant: "variant"
        case .collection: "collection"
        case .other(let value): value
        }
    }
}

extension Algolia.Ingestion.DestinationInput {
    public enum RecordType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case product
        case variant
        case collection
        case other(String)
    }
}
