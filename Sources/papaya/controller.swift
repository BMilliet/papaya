import Vapor

final class Controller {
    
    func boot(routes: any RoutesBuilder) async {
        let getRequests     = RequestRegister.getRequests
        let postRequests    = RequestRegister.postRequests
        let putRequests     = RequestRegister.putRequests
        let deleteRequests  = RequestRegister.deleteRequests
        
        let methods: [HTTPMethod] = [.GET, .POST, .PUT, .DELETE]
        
        for method in methods {
            routes.on(method, ["**"], use: { @Sendable (req: Request) -> Response in
                let path = "/" + req.parameters.getCatchall().joined(separator: "/")
                
                switch req.method {
                case .GET:    return await getRequests[path]?.toResponse() ?? notFound()
                case .POST:   return await postRequests[path]?.toResponse() ?? notFound()
                case .PUT:    return await putRequests[path]?.toResponse() ?? notFound()
                case .DELETE: return await deleteRequests[path]?.toResponse() ?? notFound()
                default:      return notFound()
                }
            })
        }
        
        @Sendable func notFound() -> Response {
            Response(status: .notFound, body: .init(string: #"{"error":"Mock not found"}"#))
        }
    }
}
