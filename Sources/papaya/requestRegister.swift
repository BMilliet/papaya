struct RequestRegister {
    
    func get() -> [String: RequestDTO] {
        createRequestsMap(getRequests)
    }
    
    func post() -> [String: RequestDTO] {
        createRequestsMap(postRequests)
    }
    
    func put() -> [String: RequestDTO] {
        createRequestsMap(putRequests)
    }
    
    func delete() -> [String: RequestDTO] {
        createRequestsMap(deleteRequests)
    }

    private func createRequestsMap(_ requests: [RequestDTO]) -> [String: RequestDTO] {
        Dictionary(uniqueKeysWithValues: requests.map { ($0.path, $0) })
    }
}
