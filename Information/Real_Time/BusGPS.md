The BusGPS service returns the GPS position of a specific Bus expressed with a serial number.

## Restful Interface

<table>
  <tr>
    <td>Request</td>
    <td>GET <code>/busGPS/{agency}/{serial}</code></td>
  </tr>
  <tr>
  <td>Request</td>  
  <td><pre>
  agency={string}
  serial={string}
  </pre></td>  
  </tr>
  <tr>
    <td>Response</td>
    <td><pre>BusGPSResponse</pre></td>
  </tr>
</table>

## Jolie Interface

```Ruby
type BusGPSRequest: void {
  .agency: string
  .serial: integer
}

interface BusGPSInterface {
  RequestResponse: BusGPS( BusGPSRequest )( Coordinate )
}
```

Common Types
- [```Coordinate```](https://github.com/small-dev/SMAll.Wiki/wiki/Types_Coordinate)