#if HTTPClient
    public import Algolia_Access
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_3986
    import IETF_RFC_7617
    public import IETF_RFC_9110

    extension Algolia {
        public static func origin(of service: Algolia.Service) throws(IETF.RFC.`3986`.Error) -> IETF.RFC.`3986`.URI {
            try IETF.RFC.`3986`.URI("https://\(authority(of: service))")
        }

        private static func authority(of service: Algolia.Service) -> String {
            switch service {
            case .application(let application): "\(application).algolia.net"
            case .analytics(let region): "analytics.\(region.rawValue).algolia.com"
            case .insights(let region): "insights.\(region.rawValue).algolia.io"
            case .ingestion(let region): "data.\(region.rawValue).algolia.com"
            case .personalization(let region): "personalization.\(region.rawValue).algolia.com"
            case .advancedPersonalization(let region): "ai-personalization.\(region.rawValue).algolia.com"
            case .querySuggestions(let region): "query-suggestions.\(region.rawValue).algolia.com"
            case .suggestedActions(let region): "sact.\(region.rawValue).algolia.com"
            case .monitoring: "status.algolia.com"
            case .crawler: "crawler.algolia.com"
            }
        }

        public static func client(
            at origin: IETF.RFC.`3986`.URI,
            application: Algolia.Application,
            key: Algolia.Key,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            client.origin(origin)
                .header(IETF.RFC.`9110`.Field(name: Algolia.Application.field, value: try .init(application.description)))
                .header(IETF.RFC.`9110`.Field(name: Algolia.Key.field, value: try .init(key.description)))
        }

        public static func client(
            at origin: IETF.RFC.`3986`.URI,
            crawler user: Algolia.User,
            key: Algolia.Key,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            let credentials: IETF.RFC.`7617`.Basic
            do throws(IETF.RFC.`7617`.Basic.Error) {
                credentials = try IETF.RFC.`7617`.Basic(userID: user.description, password: key.description)
            } catch {
                throw .invalidFieldValue(value: "", reason: "\(error)")
            }
            return try client.origin(origin).basic(credentials)
        }
    }
#endif
