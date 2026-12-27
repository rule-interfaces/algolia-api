public import Algolia_Crawler_Types

extension Algolia.Crawler.Path.V1.Crawlers.Item {
    public struct Config: Sendable {
        package let contract: AlgoliaCrawlerContracts.API
        package let id: String
    }
}

extension Algolia.Crawler.Path.V1.Crawlers.Item {
    public var config: Algolia.Crawler.Path.V1.Crawlers.Item.Config { .init(contract: contract, id: id) }
}

extension Algolia.Crawler.Path.V1.Crawlers.Item.Config {
    public func update(
        actions: [Algolia.Crawler.Action],
        appId: String,
        rateLimit: Int64,
        apiKey: String? = nil,
        exclusionPatterns: [String]? = nil,
        externalData: [String]? = nil,
        extraUrls: [String]? = nil,
        ignoreCanonicalTo: Algolia.Crawler.IgnoreCanonicalTo? = nil,
        ignoreNoFollowTo: Bool? = nil,
        ignoreNoIndex: Bool? = nil,
        ignorePaginationAttributes: Bool? = nil,
        ignoreQueryParams: [String]? = nil,
        ignoreRobotsTxtRules: Bool? = nil,
        indexPrefix: String? = nil,
        initialIndexSettings: [String: Algolia.Crawler.IndexSettings]? = nil,
        linkExtractor: AlgoliaCrawlerContracts.API.V1.Crawlers.Config.Request.Update.LinkExtractor? = nil,
        login: Algolia.Crawler.Login? = nil,
        maxDepth: Int64? = nil,
        maxUrls: Int64? = nil,
        renderJavaScript: Algolia.Crawler.RenderJavaScript? = nil,
        requestOptions: Algolia.Crawler.RequestOptions? = nil,
        safetyChecks: Algolia.Crawler.SafetyChecks? = nil,
        saveBackup: Bool? = nil,
        schedule: String? = nil,
        sitemaps: [String]? = nil,
        startUrls: [String]? = nil
    ) async throws(Algolia.Crawler.Failure) -> AlgoliaCrawlerContracts.API.V1.Crawlers.Config.Reply.Update {
        try await self.contract.v1.crawlers.config.update(
            id: self.id,
            AlgoliaCrawlerContracts.API.V1.Crawlers.Config.Request.Update(
                actions: actions,
                appId: appId,
                rateLimit: rateLimit,
                apiKey: apiKey,
                exclusionPatterns: exclusionPatterns,
                externalData: externalData,
                extraUrls: extraUrls,
                ignoreCanonicalTo: ignoreCanonicalTo,
                ignoreNoFollowTo: ignoreNoFollowTo,
                ignoreNoIndex: ignoreNoIndex,
                ignorePaginationAttributes: ignorePaginationAttributes,
                ignoreQueryParams: ignoreQueryParams,
                ignoreRobotsTxtRules: ignoreRobotsTxtRules,
                indexPrefix: indexPrefix,
                initialIndexSettings: initialIndexSettings,
                linkExtractor: linkExtractor,
                login: login,
                maxDepth: maxDepth,
                maxUrls: maxUrls,
                renderJavaScript: renderJavaScript,
                requestOptions: requestOptions,
                safetyChecks: safetyChecks,
                saveBackup: saveBackup,
                schedule: schedule,
                sitemaps: sitemaps,
                startUrls: startUrls
            )
        )
    }
}
