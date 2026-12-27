public import JSON

extension Algolia.Ingestion {
    public enum AuthInput: Hashable, Sendable, JSON.Coded {
        indirect case authGoogleServiceAccount(Algolia.Ingestion.AuthGoogleServiceAccount)
        indirect case authBasic(Algolia.Ingestion.AuthBasic)
        indirect case authApiKey(Algolia.Ingestion.AuthAPIKey)
        indirect case authOAuth(Algolia.Ingestion.AuthOAuth)
        indirect case authAlgolia(Algolia.Ingestion.AuthAlgolia)
        indirect case authAlgoliaInsights(Algolia.Ingestion.AuthAlgoliaInsights)
        indirect case authSecrets([String: String])
        case other(JSON)
    }
}

extension Algolia.Ingestion.AuthInput {
    public static var coder: Algolia.Ingestion.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Algolia.Ingestion.has(json, ["clientEmail", "privateKey"]) {
                    return .authGoogleServiceAccount(try Algolia.Ingestion.AuthGoogleServiceAccount.coder.parse(json: json))
                }
                if json.isObject && Algolia.Ingestion.has(json, ["username", "password"]) { return .authBasic(try Algolia.Ingestion.AuthBasic.coder.parse(json: json)) }
                if json.isObject && Algolia.Ingestion.has(json, ["appID", "apiKey"]) {
                    do throws(JSON.Error) {
                        return .authAlgolia(try Algolia.Ingestion.AuthAlgolia.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Algolia.Ingestion.has(json, ["appID", "apiKey"]) { return .authAlgoliaInsights(try Algolia.Ingestion.AuthAlgoliaInsights.coder.parse(json: json)) }
                if json.isObject && Algolia.Ingestion.has(json, ["key"]) { return .authApiKey(try Algolia.Ingestion.AuthAPIKey.coder.parse(json: json)) }
                if json.isObject && Algolia.Ingestion.has(json, ["url"]) { return .authOAuth(try Algolia.Ingestion.AuthOAuth.coder.parse(json: json)) }
                if json.isObject { return .authSecrets(try JSON.Dictionary(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .authGoogleServiceAccount(let value): try Algolia.Ingestion.AuthGoogleServiceAccount.coder.json(value)
                case .authBasic(let value): try Algolia.Ingestion.AuthBasic.coder.json(value)
                case .authApiKey(let value): try Algolia.Ingestion.AuthAPIKey.coder.json(value)
                case .authOAuth(let value): try Algolia.Ingestion.AuthOAuth.coder.json(value)
                case .authAlgolia(let value): try Algolia.Ingestion.AuthAlgolia.coder.json(value)
                case .authAlgoliaInsights(let value): try Algolia.Ingestion.AuthAlgoliaInsights.coder.json(value)
                case .authSecrets(let value): try JSON.Dictionary(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}
