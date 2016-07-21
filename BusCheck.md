## BusCheck

BusCheck tracks and logs the delays of buses.

## Restful Interface

<table>
  <tr>
    <td>Request</td>
    <td>GET <code>/tripMonitor?trip_id={int}</code></td>
  </tr>
  <tr>
    <td>Response</td>
    <td><pre>{
    "token": string
    "bus": string
}</pre></td>
  </tr>
</table>


<table>
  <tr>
    <td>Request</td>
    <td>GET <code>/getMonitorInfo?token={string}</code></td>
  </tr>
  <tr>
    <td>Response</td>
    <td><pre>{
  "monitor": [ {} ]
}</pre></td>
  </tr>
</table>

## Jolie Interfaces 

```ruby
type GetMonitorInfoRequest: void {
    .token: string
}

type GetMonitorInfoResponse: void {
    .monitor*: undefined
}


type TripMonitorResponse: void {
    .token: string
    .bus: string
}

type TripMonitorRequest: void {
    .trip_id: string
}

interface BusCheckInterface {
  RequestResponse:
    getMonitorInfo( GetMonitorInfoRequest )( GetMonitorInfoResponse ), 
    tripMonitor( TripMonitorRequest )( TripMonitorResponse ) throws BusNotFound
}
```