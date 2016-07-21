The BusEta service returns the Estimated Time of Arrival of the next bus correspondent to an `agency`, a `line`, and a `stop` on that line.

## Restful Interface

<table>
  <tr>
    <td>Request</td>
    <td>GET <code>/busETA/{agency}/{line}/{stop}</code></td>
  </tr>
  <tr>
  <td>Request</td>
  <td><pre>
{
  "agency": "string",
  "line": "string",
  "stop": "string"
}
  </pre></td>
  </tr>
  <tr>
    <td>Response</td>
    <td><pre>
{
  "route": "string",
  "eta": "string",
  "serial": "string"
}

</pre></td>
  </tr>
</table>

## Jolie Interface

```Ruby
type busEtaRequest: void {
  .agency: string
  .stop: string
  .route: string
}

type busEtaResponse: void {
  .route: string
  .eta: string
  .serial: string
}

type MissingRealtimeDataResponse: void {
  .missingRealtimeData: bool
}

type ETAResponseType: ETAResponse | MissingRealtimeDataResponse

interface BusETA {
  RequestResponse: getBusEta( ETARequest )( ETAResponseType ) throws MissingRealtimeData
}
```