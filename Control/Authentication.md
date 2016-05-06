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



The Authentication service has two interfaces: one to manage (allow/revoke) the profile verification and the other to confirm/deny the identification process, which in the context of SMAll is a couple service-operation.

## Restful Interface

<table>
  <tr>
    <td>Request</td>
    <td>
      <p><code>POST /askIdentification</code></p>
      <p><code>POST /refuseIndentification</code></p>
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

    type AuthenticationType: void {
      .service[1,*]: string {
        .operation[1,*]: string
      }
      .mngToken: raw
      .usrToken: raw
    }

    interface AuthenticationManagementInterface {
      RequestResponse:  askIdentification( AuthenticationType )( string ),
                        refuseIndentification( AuthenticationionType )( string )
    }


### Authentication Interface
  
    type AuthenticationRequest: void {
      .usrToken: raw
      .service: string
      .operation: string
    }

    interface AuthenticationRequest {
      RequestResponse:  checkAuthentication( AuthenticationRequest )( raw ) 
                            throws IdentificationRefusedException( void ),
                        checkDispatcherToken( raw )( void )
                            throws DispatchTokenException( void )
    }
