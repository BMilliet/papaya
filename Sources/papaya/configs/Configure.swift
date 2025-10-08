import Vapor

public func configure(_ app: Application) async throws {
    let routes = app.routes

    let getController = GenericGetController()
    let postController = GenericPostController()
    let putController = GenericPutController()
    let deleteController = GenericDeleteController()

    routes.on(.GET, ["**"], use: getController.handle)
    routes.on(.POST, ["**"], use: postController.handle)
    routes.on(.PUT, ["**"], use: putController.handle)
    routes.on(.DELETE, ["**"], use: deleteController.handle)
}
