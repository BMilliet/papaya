let MyProfile = RequestDTO(
    path: "/api/profiles/my-profile",
    statusCode: .ok,
    jsonResponse: #"{"status": "ok", "id": 123}"#,
    delay: 200
)

let Info = RequestDTO(
    path: "api/profiles/info",
    statusCode: .ok,
    jsonResponse: #"{"hello": "welcome"}"#,
    delay: 500
)

let getRequests = [
    MyProfile,
    Info
]
