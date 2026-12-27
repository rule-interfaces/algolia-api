import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Failure {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Explanation: JSON.Coded, Hashable, Sendable {
        public var error: JSON?
        public var code: String?
        public var message: String?

        public init(error: JSON? = nil, code: String? = nil, message: String? = nil) {
            self.error = error
            self.code = code
            self.message = message
        }
    }
}

extension Algolia.Failure.Explanation {
    public var name: String? { member("code") ?? code }

    public var reason: String? { member("message") ?? message ?? error.flatMap(Self.text) }

    private func member(_ key: String) -> String? {
        error?.object?.first { $0.key == key }.flatMap { Self.text($0.value) }
    }

    private static func text(_ value: JSON) -> String? {
        do throws(JSON.Error) {
            return try String.coder.parse(json: value)
        } catch {
            return nil
        }
    }
}
