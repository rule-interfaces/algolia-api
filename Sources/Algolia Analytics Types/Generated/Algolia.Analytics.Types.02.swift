public import JSON

extension Algolia.Analytics {
    public enum GetTopHitsResponse: Hashable, Sendable, JSON.Coded {
        indirect case topHitsResponse(Algolia.Analytics.TopHitsResponse)
        indirect case topHitsResponseWithAnalytics(Algolia.Analytics.TopHitsResponseWithAnalytics)
        indirect case topHitsResponseWithRevenueAnalytics(Algolia.Analytics.TopHitsResponseWithRevenueAnalytics)
        case other(JSON)
    }
}

extension Algolia.Analytics.GetTopHitsResponse {
    public static var coder: Algolia.Analytics.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Algolia.Analytics.has(json, ["hits"]) {
                    do throws(JSON.Error) {
                        return .topHitsResponse(try Algolia.Analytics.TopHitsResponse.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Algolia.Analytics.has(json, ["hits"]) {
                    do throws(JSON.Error) {
                        return .topHitsResponseWithAnalytics(try Algolia.Analytics.TopHitsResponseWithAnalytics.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Algolia.Analytics.has(json, ["hits"]) {
                    return .topHitsResponseWithRevenueAnalytics(try Algolia.Analytics.TopHitsResponseWithRevenueAnalytics.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .topHitsResponse(let value): try Algolia.Analytics.TopHitsResponse.coder.json(value)
                case .topHitsResponseWithAnalytics(let value): try Algolia.Analytics.TopHitsResponseWithAnalytics.coder.json(value)
                case .topHitsResponseWithRevenueAnalytics(let value): try Algolia.Analytics.TopHitsResponseWithRevenueAnalytics.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
