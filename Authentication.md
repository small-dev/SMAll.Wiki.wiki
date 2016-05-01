Based on OAuth.
The Authentication service provide the Sign on for each SMAll compliant service.

## Restful Interface

<table>
  <tr>
    <td>Request</td>
    <td><code>GET </code></td>
  </tr>
  <tr>
    <td>Response</td>
    <td><pre>{
  [

  ]
}</pre></td>
  </tr>
</table>

---



The Authorization service has two interfaces: one to manage (allow/revoke) the access to users, the other to confirm/deny access to a resource, which in the context of SMAll is a couple service-operation.

## Restful Interface

<table>
  <tr>
    <td>Request</td>
    <td>
      <p><code>POST /allowAccess</code></p>
      <p><code>POST /revokeAccess</code></p>
      <pre>{
  [ "service": string, {
    "operation": [ string ]
  } ],
  .mngToken: raw
  .usrToken: raw
}</pre>
    </td>
  </tr>
  <tr>
    <td>Response</td>
    <td><pre>string</pre></td>
  </tr>
</table>

## Jolie Interface

### Management Interface

    type AuthorizationType: void {
      .service[1,*]: string {
        .operation[1,*]: string
      }
      .mngToken: raw
      .usrToken: raw
    }

    interface AuthorizationManagementInterface {
      RequestResponse:  allowAccess( AuthorizationType )( string ),
                        revokeAccess( AuthorizationType )( string )
    }


### Authorization Interface
  
    type AuthorizationRequest: void {
      .usrToken: raw
      .service: string
      .operation: string
    }

    interface AuthorizationInteface {
      RequestResponse:  checkAuthorization( AuthorizationRequest )( raw ) 
                            throws PermissionDeniedException( void ),
                        checkDispatcherToken( raw )( void )
                            throws DispatchTokenException( void )
    }
