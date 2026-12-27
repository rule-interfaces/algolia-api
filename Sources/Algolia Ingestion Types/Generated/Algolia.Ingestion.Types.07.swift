public import JSON

extension Algolia.Ingestion {
    public enum AuthInputPartial: Hashable, Sendable, JSON.Coded {
        indirect case authGoogleServiceAccountPartial(Algolia.Ingestion.AuthGoogleServiceAccountPartial)
        indirect case authBasicPartial(Algolia.Ingestion.AuthBasicPartial)
        indirect case authApiKeyPartial(Algolia.Ingestion.AuthAPIKeyPartial)
        indirect case authOAuthPartial(Algolia.Ingestion.AuthOAuthPartial)
        indirect case authAlgoliaPartial(Algolia.Ingestion.AuthAlgoliaPartial)
        indirect case authAlgoliaInsightsPartial(Algolia.Ingestion.AuthAlgoliaInsightsPartial)
        indirect case authSecrets([String: String])
        case other(JSON)
    }
}

extension Algolia.Ingestion.AuthInputPartial {
    public static var coder: Algolia.Ingestion.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .authGoogleServiceAccountPartial(try Algolia.Ingestion.AuthGoogleServiceAccountPartial.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .authBasicPartial(try Algolia.Ingestion.AuthBasicPartial.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .authApiKeyPartial(try Algolia.Ingestion.AuthAPIKeyPartial.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .authOAuthPartial(try Algolia.Ingestion.AuthOAuthPartial.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .authAlgoliaPartial(try Algolia.Ingestion.AuthAlgoliaPartial.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .authAlgoliaInsightsPartial(try Algolia.Ingestion.AuthAlgoliaInsightsPartial.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .authSecrets(try JSON.Dictionary(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .authGoogleServiceAccountPartial(let value): try Algolia.Ingestion.AuthGoogleServiceAccountPartial.coder.json(value)
                case .authBasicPartial(let value): try Algolia.Ingestion.AuthBasicPartial.coder.json(value)
                case .authApiKeyPartial(let value): try Algolia.Ingestion.AuthAPIKeyPartial.coder.json(value)
                case .authOAuthPartial(let value): try Algolia.Ingestion.AuthOAuthPartial.coder.json(value)
                case .authAlgoliaPartial(let value): try Algolia.Ingestion.AuthAlgoliaPartial.coder.json(value)
                case .authAlgoliaInsightsPartial(let value): try Algolia.Ingestion.AuthAlgoliaInsightsPartial.coder.json(value)
                case .authSecrets(let value): try JSON.Dictionary(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}
