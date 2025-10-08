import Vapor

final class GenericDeleteController: Sendable {
    private let logger = Logger(label: "GenericDeleteController")
	private let register = RequestRegister()

	func handle(_ req: Request) async -> Response {
		let path = "/" + req.parameters.getCatchall().joined(separator: "/")
		let deleteRequests = register.delete()
		return await deleteRequests[path]?.toResponse() ?? notFound(logger, path: path)
	}
}
