let CreateProfile = RequestDTO(
    path: "/api/profiles/create",
    statusCode: .ok,
    jsonResponse: #"{"status": "ok", "id": 123}"#,
    delay: 100
)

let postRequests = [
    CreateProfile
]
