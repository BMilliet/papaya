import Vapor

public func configure(_ app: Application) async throws {
    let routes = app.routes
    
    let getController = GenericGetController()
    let postController = GenericPostController()
    let putController = GenericPutController()
    let deleteController = GenericDeleteController()

    routes.on(.GET, .anything, use: getController.handle)
    routes.on(.POST, .anything, use: postController.handle)
    routes.on(.PUT, .anything, use: putController.handle)
    routes.on(.DELETE, .anything, use: deleteController.handle)
}
