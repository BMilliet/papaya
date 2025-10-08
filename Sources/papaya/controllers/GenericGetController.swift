import Vapor

final class GenericGetController: Sendable {
    private let logger = Logger(label: "GenericGetController")
	private let register = RequestRegister()

    func handle(_ req: Request) async -> Response {
		let path = "/" + req.parameters.getCatchall().joined(separator: "/")
		let getRequests = register.get()
		return await getRequests[path]?.toResponse() ?? notFound(logger, path: path)
	}
}
