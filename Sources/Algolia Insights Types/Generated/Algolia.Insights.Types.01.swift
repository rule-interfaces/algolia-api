public import JSON

extension Algolia.Insights {
    public enum EventsItems: Hashable, Sendable, JSON.Coded {
        indirect case clickedObjectIdsAfterSearch(Algolia.Insights.ClickedObjectIDsAfterSearch)
        indirect case addedToCartObjectIdsAfterSearch(Algolia.Insights.AddedToCartObjectIDsAfterSearch)
        indirect case purchasedObjectIdsAfterSearch(Algolia.Insights.PurchasedObjectIDsAfterSearch)
        indirect case convertedObjectIdsAfterSearch(Algolia.Insights.ConvertedObjectIDsAfterSearch)
        indirect case clickedObjectIds(Algolia.Insights.ClickedObjectIDs)
        indirect case purchasedObjectIds(Algolia.Insights.PurchasedObjectIDs)
        indirect case addedToCartObjectIds(Algolia.Insights.AddedToCartObjectIDs)
        indirect case convertedObjectIds(Algolia.Insights.ConvertedObjectIDs)
        indirect case clickedFilters(Algolia.Insights.ClickedFilters)
        indirect case convertedFilters(Algolia.Insights.ConvertedFilters)
        indirect case viewedObjectIds(Algolia.Insights.ViewedObjectIDs)
        indirect case viewedFilters(Algolia.Insights.ViewedFilters)
        indirect case instantsearch(Algolia.Insights.Instantsearch)
        case other(JSON)
    }
}

extension Algolia.Insights.EventsItems {
    public static var coder: Algolia.Insights.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["eventType"] == .string("conversion") && json["eventSubtype"] == .string("addToCart") {
                    do throws(JSON.Error) {
                        return .addedToCartObjectIdsAfterSearch(try Algolia.Insights.AddedToCartObjectIDsAfterSearch.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["eventType"] == .string("conversion") && json["eventSubtype"] == .string("purchase") {
                    do throws(JSON.Error) {
                        return .purchasedObjectIdsAfterSearch(try Algolia.Insights.PurchasedObjectIDsAfterSearch.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["eventType"] == .string("conversion") && json["eventSubtype"] == .string("purchase") {
                    return .purchasedObjectIds(try Algolia.Insights.PurchasedObjectIDs.coder.parse(json: json))
                }
                if json.isObject && json["eventType"] == .string("conversion") && json["eventSubtype"] == .string("addToCart") {
                    return .addedToCartObjectIds(try Algolia.Insights.AddedToCartObjectIDs.coder.parse(json: json))
                }
                if json.isObject && json["eventType"] == .string("click") {
                    do throws(JSON.Error) {
                        return .clickedObjectIdsAfterSearch(try Algolia.Insights.ClickedObjectIDsAfterSearch.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["eventType"] == .string("conversion") {
                    do throws(JSON.Error) {
                        return .convertedObjectIdsAfterSearch(try Algolia.Insights.ConvertedObjectIDsAfterSearch.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["eventType"] == .string("click") {
                    do throws(JSON.Error) {
                        return .clickedObjectIds(try Algolia.Insights.ClickedObjectIDs.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["eventType"] == .string("conversion") {
                    do throws(JSON.Error) {
                        return .convertedObjectIds(try Algolia.Insights.ConvertedObjectIDs.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["eventType"] == .string("click") { return .clickedFilters(try Algolia.Insights.ClickedFilters.coder.parse(json: json)) }
                if json.isObject && json["eventType"] == .string("conversion") { return .convertedFilters(try Algolia.Insights.ConvertedFilters.coder.parse(json: json)) }
                if json.isObject && json["eventType"] == .string("view") {
                    do throws(JSON.Error) {
                        return .viewedObjectIds(try Algolia.Insights.ViewedObjectIDs.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["eventType"] == .string("view") { return .viewedFilters(try Algolia.Insights.ViewedFilters.coder.parse(json: json)) }
                if json.isObject && json["eventType"] == .string("instantsearch") { return .instantsearch(try Algolia.Insights.Instantsearch.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .clickedObjectIdsAfterSearch(let value): try Algolia.Insights.ClickedObjectIDsAfterSearch.coder.json(value)
                case .addedToCartObjectIdsAfterSearch(let value): try Algolia.Insights.AddedToCartObjectIDsAfterSearch.coder.json(value)
                case .purchasedObjectIdsAfterSearch(let value): try Algolia.Insights.PurchasedObjectIDsAfterSearch.coder.json(value)
                case .convertedObjectIdsAfterSearch(let value): try Algolia.Insights.ConvertedObjectIDsAfterSearch.coder.json(value)
                case .clickedObjectIds(let value): try Algolia.Insights.ClickedObjectIDs.coder.json(value)
                case .purchasedObjectIds(let value): try Algolia.Insights.PurchasedObjectIDs.coder.json(value)
                case .addedToCartObjectIds(let value): try Algolia.Insights.AddedToCartObjectIDs.coder.json(value)
                case .convertedObjectIds(let value): try Algolia.Insights.ConvertedObjectIDs.coder.json(value)
                case .clickedFilters(let value): try Algolia.Insights.ClickedFilters.coder.json(value)
                case .convertedFilters(let value): try Algolia.Insights.ConvertedFilters.coder.json(value)
                case .viewedObjectIds(let value): try Algolia.Insights.ViewedObjectIDs.coder.json(value)
                case .viewedFilters(let value): try Algolia.Insights.ViewedFilters.coder.json(value)
                case .instantsearch(let value): try Algolia.Insights.Instantsearch.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
