import Vapor

struct RequestDTO {
    let statusCode: HTTPResponseStatus
    let jsonResponse: String
    let delay: Int
    
    init(statusCode: HTTPResponseStatus, jsonResponse: String, delay: Int = 0) {
        self.statusCode = statusCode
        self.jsonResponse = jsonResponse
        self.delay = delay
    }
    
    func toResponse() async -> Response {
        if delay > 0 {
            try? await Task.sleep(nanoseconds: UInt64(delay) * 1_000_000)
        }
        return Response(
            status: statusCode,
            body: .init(string: jsonResponse)
        )
    }
}
