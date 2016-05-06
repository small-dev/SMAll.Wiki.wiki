# Tentative Dispatcher Service implementation

## Types and Interfaces

    type DispatchRequest: void {
      .service: string
      .operation: string
      .usrToken: raw
      .message: undefined
    }

    type DispatchResponse: void {
      .response: undefined
      .resToken: raw
    }

    interface DispatcherInterface {
      RequestResponse: dispatch( DispatchRequest )( DispatcherResponse )
    }

    type AuthorizationRequest: void {
      .usrToken: raw
      .service: string
      .operation: string
    }

    type ForwardRequestType: void {
      .operation: string
      .request: undefined
    }

    interface AuthorizationInteface {
      RequestResponse:  checkAuthorization( AuthorizationRequest )( raw ) 
                            throws PermissionDeniedException( void ),
                        checkDispatcherToken( raw )( void )
                            throws DispatchTokenException( void ),
    }

    interface RequestForwardInterface {
      RequestResponse: forwardRequest( ForwardRequestType )( DispatchResponse )
    }

    interface ServiceRegistryInterface {
      RequestResponse: getServiceLocation( string )( Binding )
    }

    outputPort Service {
      Interfaces: RequestForwardInterface
    }


## Dispatch Behaviour

    dispatch( request )( response ){
      smallReq << {
       .request = request.usrToken,
       .service = request.service,
       .operation = request.operation
      };
      checkAuthorization@AuthorizationManager( smallReq )( request.dispatchToken );
      checkQoS@QoSManager( smallReq )( ? ); // TBD
      getServiceLocation@ServiceRegistry( request.service )( Service );
      forwardRequest@Service( request )( response )
    }

## Example of compliant SMAll Service
     _______     ____________    __________________    ________
    |         ->              ->                    ->         |
    | Client  <-  Dispatcher  <-  RequestForwarder  <-  Server |
    |_______|   |____________|  |__________________|  |________|

{{{{{{ blue-modern
    Client->Dispatcher: Request
    Dispatcher->RequestForwarder: Forward
    RequestForwarder->Server: Request
}}}}}}

The `RequestForwarder` is put "in front" of normal services at deployment-time.

    forwardRequest( request )( response ){
      response.token = THIS_TOKEN;
      checkDispatcherToken@AuthorizationManager( request.dispatchToken )();
      if( request.operation == "op1" ){
        op1@Service( request.request )( response.response )
      } else if ( request.operation == "op2" ){
        ...
      } else {
        throw( OperationNotSupported )
      }
    }
