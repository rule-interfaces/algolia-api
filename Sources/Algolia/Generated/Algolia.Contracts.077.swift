public import Algolia_Types
public import HTTP
public import HTTP_Router_Reply
public import JSON

extension Algolia.Path.V1 {
    public struct Index: Sendable {
        package let contract: AlgoliaContracts.API
        package let indexName: String
    }
}

extension Algolia.Path.V1 {
    public func index(_ indexName: String) -> Algolia.Path.V1.Index { .init(contract: contract, indexName: indexName) }
}

extension Algolia.Path.V1.Index {
    public func query(_ request: Algolia.SearchParams) async throws(Algolia.Failure) -> Algolia.SearchResponse { try await self.contract.v1.indexes.query(indexName: self.indexName, request).body }

    public func browse(_ request: Algolia.BrowseParams) async throws(Algolia.Failure) -> Algolia.BrowseResponse { try await self.contract.v1.indexes.browse(indexName: self.indexName, request).body }

    public func create(_ request: JSON) async throws(Algolia.Failure) -> AlgoliaContracts.API.V1.Indexes.Reply.Create {
        try await self.contract.v1.indexes.create(indexName: self.indexName, request).body
    }

    public func delete() async throws(Algolia.Failure) -> AlgoliaContracts.API.V1.Indexes.Reply.DeleteIndexName { try await self.contract.v1.indexes.delete(indexName: self.indexName).body }

    public func deleteByQuery(
        facetFilters: Algolia.FacetFilters? = nil,
        filters: String? = nil,
        numericFilters: Algolia.NumericFilters? = nil,
        tagFilters: Algolia.TagFilters? = nil,
        aroundLatLng: String? = nil,
        aroundRadius: Algolia.AroundRadius? = nil,
        insideBoundingBox: Algolia.InsideBoundingBox? = nil,
        insidePolygon: [[Double]]? = nil
    ) async throws(Algolia.Failure) -> Algolia.UpdatedAtResponse {
        try await self.contract.v1.indexes.deleteByQuery(
            indexName: self.indexName,
            AlgoliaContracts.API.V1.Indexes.Request.DeleteByQuery(
                facetFilters: facetFilters,
                filters: filters,
                numericFilters: numericFilters,
                tagFilters: tagFilters,
                aroundLatLng: aroundLatLng,
                aroundRadius: aroundRadius,
                insideBoundingBox: insideBoundingBox,
                insidePolygon: insidePolygon
            )
        ).body
    }

    public func clear() async throws(Algolia.Failure) -> Algolia.UpdatedAtResponse { try await self.contract.v1.indexes.clear(indexName: self.indexName).body }

    public func batch(requests: [AlgoliaContracts.API.V1.Indexes.Request.Batch.Requests]) async throws(Algolia.Failure) -> Algolia.BatchResponse {
        try await self.contract.v1.indexes.batch(indexName: self.indexName, AlgoliaContracts.API.V1.Indexes.Request.Batch(requests: requests)).body
    }

    public func operation(
        operation: AlgoliaContracts.API.V1.Indexes.Request.Operation.OperationValue,
        destination: String,
        scope: [AlgoliaContracts.API.V1.Indexes.Request.Operation.Scope]? = nil
    ) async throws(Algolia.Failure) -> Algolia.UpdatedAtResponse {
        try await self.contract.v1.indexes.operation(indexName: self.indexName, AlgoliaContracts.API.V1.Indexes.Request.Operation(operation: operation, destination: destination, scope: scope)).body
    }

    public func queryReply(_ request: Algolia.SearchParams) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Indexes.Reply.QueryHeaders, Algolia.SearchResponse> {
        try await self.contract.v1.indexes.query(indexName: self.indexName, request)
    }

    public func browseReply(_ request: Algolia.BrowseParams) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Indexes.Reply.BrowseHeaders, Algolia.BrowseResponse> {
        try await self.contract.v1.indexes.browse(indexName: self.indexName, request)
    }

    public func createReply(_ request: JSON) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Indexes.Reply.CreateHeaders, AlgoliaContracts.API.V1.Indexes.Reply.Create> {
        try await self.contract.v1.indexes.create(indexName: self.indexName, request)
    }

    public func deleteReply() async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Indexes.Reply.DeleteIndexNameHeaders, AlgoliaContracts.API.V1.Indexes.Reply.DeleteIndexName> {
        try await self.contract.v1.indexes.delete(indexName: self.indexName)
    }

    public func deleteByQueryReply(
        facetFilters: Algolia.FacetFilters? = nil,
        filters: String? = nil,
        numericFilters: Algolia.NumericFilters? = nil,
        tagFilters: Algolia.TagFilters? = nil,
        aroundLatLng: String? = nil,
        aroundRadius: Algolia.AroundRadius? = nil,
        insideBoundingBox: Algolia.InsideBoundingBox? = nil,
        insidePolygon: [[Double]]? = nil
    ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Indexes.Reply.DeleteByQueryHeaders, Algolia.UpdatedAtResponse> {
        try await self.contract.v1.indexes.deleteByQuery(
            indexName: self.indexName,
            AlgoliaContracts.API.V1.Indexes.Request.DeleteByQuery(
                facetFilters: facetFilters,
                filters: filters,
                numericFilters: numericFilters,
                tagFilters: tagFilters,
                aroundLatLng: aroundLatLng,
                aroundRadius: aroundRadius,
                insideBoundingBox: insideBoundingBox,
                insidePolygon: insidePolygon
            )
        )
    }

    public func clearReply() async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Indexes.Reply.ClearHeaders, Algolia.UpdatedAtResponse> {
        try await self.contract.v1.indexes.clear(indexName: self.indexName)
    }

    public func batchReply(
        requests: [AlgoliaContracts.API.V1.Indexes.Request.Batch.Requests]
    ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Indexes.Reply.BatchHeaders, Algolia.BatchResponse> {
        try await self.contract.v1.indexes.batch(indexName: self.indexName, AlgoliaContracts.API.V1.Indexes.Request.Batch(requests: requests))
    }

    public func operationReply(
        operation: AlgoliaContracts.API.V1.Indexes.Request.Operation.OperationValue,
        destination: String,
        scope: [AlgoliaContracts.API.V1.Indexes.Request.Operation.Scope]? = nil
    ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Indexes.Reply.OperationHeaders, Algolia.UpdatedAtResponse> {
        try await self.contract.v1.indexes.operation(indexName: self.indexName, AlgoliaContracts.API.V1.Indexes.Request.Operation(operation: operation, destination: destination, scope: scope))
    }
}
