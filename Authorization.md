The Authorization service has two interfaces: one to manage (allow/revoke) the access to other users, the other to confirm/deny access to a resource, which in the context of SMAll is a couple service-operation.

## Restful Interface

<table>
  <tr>
    <td>Request</td>
    <td>
      <code>POST /allowAccess</code>
      <pre>
{
  [ "service": string, {
    "operation": [ string ]
  } ],
  .mngToken: raw
  .usrToken: raw
} 
      </pre>
    </td>
  </tr>
  <tr>
    <td>Response</td>
    <td><pre>string</pre></td>
  </tr>
</table>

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
      .reqToken: raw
      .serviceID: string
    }

    interface AuthorizationInteface {
      RequestResponse: checkAuthorization( AuthorizationRequest )( raw ) throws
      PermissionDeniedException( void )
    }