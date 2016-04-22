# Tentative Dispatcher Service implementation

## Types and Interfaces

    type ServiceRequestType: void {
      .operation: string
      .request: undefined
     .dispatchToken: string
    }

    type DispatchRequest: void {
      .username: string
      .serviceID: string
      .request: ServiceRequestType
      .reqToken: raw
    }

    type DispatchResponse: void {
      .response: undefined
      .resToken: raw
    }

    interface DispatcherInterface {
      RequestResponse: dispatch( DispatchRequest )( DispatcherResponse )
    }

    type AuthorizationRequest: void {
      .reqToken: raw
      .serviceID: string
    }

    interface AuthorizationManagerInterface {
      RequestResponse: checkAuthorization( AuthorizationRequest )( raw ) throws PermissionDeniedException( void )
    }

    interface RequestForwardInterface {
      RequestResponse: forwardRequest( ServiceRequestType )( DispatchResponse )
    }

    interface ServiceRegistryInterface {
      RequestResponse: getServiceLocation( string )( Binding )
    }

    outputPort Service {
      Interfaces: RequestForwardInterface
    }


## Dispatch Behaviour

    dispatch( request )( response ){
      authRequest << { .request << request.token, .serviceID << request.serviceID };
      checkAuthorization@AuthorizationManager( authRequest )( request.dispatchToken );
      checkQoS@QoSManager( { request.username, request.serviceID } )( ? ); // TBD
      getServiceLocation@ServiceRegistry( request.serviceID )( Service );
      forwardRequest@Service( request )( response )
    }

## Example of compliant SMAll Service
     _______     ____________    __________________    ________
    |         ->              ->                    ->         |
    | Client  <-  Dispatcher  <-  RequestForwarder  <-  Server |
    |_______|   |____________|  |__________________|  |________|

The `RequestForwarder` is put "in front" of normal services at deployment-time.

    forwardRequest( request )( response ){
      checkToken@AuthorizationManager( request.dispatchToken );
      if( request.operation == "op1" ){
        op1@Service( request.request )( response.response );
        getResponseToken@AuthorizationManager( serviceID )( response.token );
      } else if ( request.operation == "op2" ){
        ...
      } else {
        throw( OperationNotSupported )
      }
    }
