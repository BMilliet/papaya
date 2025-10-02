import Vapor

func routes(_ app: Application) async throws {
    let mockController = Controller()
    await mockController.boot(routes: app.routes)
}
