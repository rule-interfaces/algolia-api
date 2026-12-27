public import JSON

extension Algolia.Analytics {
    public enum GetTopSearchesResponse: Hashable, Sendable, JSON.Coded {
        indirect case topSearchesResponse(Algolia.Analytics.TopSearchesResponse)
        indirect case topSearchesResponseWithAnalytics(Algolia.Analytics.TopSearchesResponseWithAnalytics)
        indirect case topSearchesResponseWithRevenueAnalytics(Algolia.Analytics.TopSearchesResponseWithRevenueAnalytics)
        case other(JSON)
    }
}

extension Algolia.Analytics.GetTopSearchesResponse {
    public static var coder: Algolia.Analytics.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Algolia.Analytics.has(json, ["searches"]) {
                    do throws(JSON.Error) {
                        return .topSearchesResponse(try Algolia.Analytics.TopSearchesResponse.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Algolia.Analytics.has(json, ["searches"]) {
                    do throws(JSON.Error) {
                        return .topSearchesResponseWithAnalytics(try Algolia.Analytics.TopSearchesResponseWithAnalytics.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Algolia.Analytics.has(json, ["searches"]) {
                    return .topSearchesResponseWithRevenueAnalytics(try Algolia.Analytics.TopSearchesResponseWithRevenueAnalytics.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .topSearchesResponse(let value): try Algolia.Analytics.TopSearchesResponse.coder.json(value)
                case .topSearchesResponseWithAnalytics(let value): try Algolia.Analytics.TopSearchesResponseWithAnalytics.coder.json(value)
                case .topSearchesResponseWithRevenueAnalytics(let value): try Algolia.Analytics.TopSearchesResponseWithRevenueAnalytics.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
