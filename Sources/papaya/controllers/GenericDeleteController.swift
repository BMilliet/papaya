import Vapor

final class GenericDeleteController: Sendable {
	private let register = RequestRegister()

	func handle(_ req: Request) async -> Response {
		let path = "/" + req.parameters.getCatchall().joined(separator: "/")
		let deleteRequests = register.delete()
		return await deleteRequests[path]?.toResponse() ?? notFound()
	}

	private func notFound() -> Response {
		Response(status: .notFound, body: .init(string: "{\"error\":\"Mock not found\"}"))
	}
}
