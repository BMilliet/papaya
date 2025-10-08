import Vapor

final class GenericPutController: Sendable {
    private let logger = Logger(label: "GenericPutController")
	private let register = RequestRegister()

	func handle(_ req: Request) async -> Response {
		let path = "/" + req.parameters.getCatchall().joined(separator: "/")
		let putRequests = register.put()
		return await putRequests[path]?.toResponse() ?? notFound(logger, path: path)
	}
}
