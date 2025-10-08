import Vapor

func notFound(_ logger: Logger, path: String) -> Response {
    logger.critical("No response found for: \(path)")
    return Response(status: .notFound, body: .init(string: "{\"error\":\"Mock not found\"}"))
}
