public import Form

extension Algolia.Ingestion {
    public indirect enum PlatformWithNoneForm: Hashable, Sendable, Form.Coded {
        case any(Algolia.Ingestion.PlatformWithNoneForm.`Any`)
        case none(String)
    }
}

extension Algolia.Ingestion.PlatformWithNoneForm.`Any` {
    public var description: String { rawValue }
}

extension Algolia.Ingestion.PlatformWithNoneForm {
    public static var fields: Algolia.Ingestion.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Algolia.Ingestion.read(Algolia.Ingestion.PlatformWithNoneForm.`Any`.fields, node) { return .any(value) }
                if let value = Algolia.Ingestion.read(String.fields, node) { return .none(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .any(let value): try Algolia.Ingestion.PlatformWithNoneForm.`Any`.fields.serialize(value, into: &node)
                case .none(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension Algolia.Ingestion.PlatformWithNoneForm {
    public enum `Any`: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case bigcommerce
        case commercetools
        case shopify
    }
}
