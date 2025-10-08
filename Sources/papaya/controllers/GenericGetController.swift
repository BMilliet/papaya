import Vapor

final class GenericGetController: Sendable {
	private let register = RequestRegister()

	func handle(_ req: Request) async -> Response {
		let path = "/" + req.parameters.getCatchall().joined(separator: "/")
		let getRequests = register.get()
		return await getRequests[path]?.toResponse() ?? notFound()
	}

	private func notFound() -> Response {
		Response(status: .notFound, body: .init(string: "{\"error\":\"Mock not found\"}"))
	}
}
