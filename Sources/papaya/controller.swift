import Vapor

final class Controller {
    
    private let register = RequestRegister()
    
    func boot(routes: any RoutesBuilder) async {
        let getRequests    = register.get()
        let postRequests   = register.post()
        let putRequests    = register.put()
        let deleteRequests = register.delete()
        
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
