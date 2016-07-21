The Router service is inspired by the work in [Process-aware web programming with Jolie](https://arxiv.org/pdf/1410.3712v3.pdf).

## Mapping REST requests to Service operations

The main purpose of the router is matching external REST requests coming to the SMAll platform to the proper services.

The most interesting part of the router is the exposition of an uniform interface to clients. Then, each request is mapped and delegated to the proper service that offer a custom interface defined by the programmer. 

The router is configured at runtime via operations `config`. It define how invocations for its uniform interface should be matched with the user-defined operations.

User-defined services are not restricted to communicate with the router using REST and they can use anything supported by Jolie.

As an example, the code below 

```ruby
  config[0] << {
    .outputPort="GTFSCore",
    .method="get",
    .template="/GTFSCore/all_routes/",
    .operation="getRoutes"
  };
  config[1] << {
    .outputPort="GTFSCore",
    .method="get",
    .template="/GTFSCore/all_stops/{route_id}/{direction_id}",
    .operation="getAllStopsInARoute"
  };

  config@Router( config )()
}
```

defines the mapping for the APIs `all_routes` and `all_stops` provided by GTFSCore. In particular, the first assignment `<<` sets (in order) the connection that the router should use to forward the request to service GTFSCore, the HTTP method used to receive the request, the template of the URI of the resource and the operation of the service that shall handle the request.

The second assignment `<<` illustrates how templates can be used to link parameters of the URI to the values passed to the operations, namely `route_id` and `direction_id`.