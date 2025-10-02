
enum RequestRegister {
    static let getRequests: [String: RequestDTO] = [
        "/api/profiles/my-profile": RequestDTO(
            statusCode: .ok,
            jsonResponse: #"{"status": "ok", "id": 123}"#,
            delay: 200
        ),
        "api/profiles/info": RequestDTO(
            statusCode: .ok,
            jsonResponse: #"{"hello": "welcome"}"#,
            delay: 500
        )
    ]
    
    static let postRequests: [String: RequestDTO] = [
        "/api/profiles/create": RequestDTO(
            statusCode: .ok,
            jsonResponse: #"{"status": "ok", "id": 123}"#,
            delay: 100
        )
    ]
    static let putRequests: [String: RequestDTO] = [:]
    static let deleteRequests: [String: RequestDTO] = [:]
}
