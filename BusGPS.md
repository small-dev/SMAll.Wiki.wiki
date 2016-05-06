The BusGPS service returns the GPS position of a specific Bus expressed with a serial number.

## Restful Interface

<table>
  <tr>
    <td>Request</td>
    <td><code>GET /busGPS/{agency}/{serial}</code></td>
  </tr>
  <tr>
    <td>Response</td>
    <td><pre></pre></td>
  </tr>
</table>

## Jolie Interface

<pre>type BusGPSRequest: void {
  .agency: string
  .serial: integer
}

interface BusGPSInterface {
  RequestResponse: BusGPS( BusGPSRequest )(  )
}</pre>