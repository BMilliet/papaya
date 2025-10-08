import Vapor

final class GenericPostController: Sendable {
	private let register = RequestRegister()

	func handle(_ req: Request) async -> Response {
		let path = "/" + req.parameters.getCatchall().joined(separator: "/")
		let postRequests = register.post()
		return await postRequests[path]?.toResponse() ?? notFound()
	}

	private func notFound() -> Response {
		Response(status: .notFound, body: .init(string: "{\"error\":\"Mock not found\"}"))
	}
}
