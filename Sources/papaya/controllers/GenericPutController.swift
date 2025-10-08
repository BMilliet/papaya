import Vapor

final class GenericPutController: Sendable {
	private let register = RequestRegister()

	func handle(_ req: Request) async -> Response {
		let path = "/" + req.parameters.getCatchall().joined(separator: "/")
		let putRequests = register.put()
		return await putRequests[path]?.toResponse() ?? notFound()
	}

	private func notFound() -> Response {
		Response(status: .notFound, body: .init(string: "{\"error\":\"Mock not found\"}"))
	}
}
