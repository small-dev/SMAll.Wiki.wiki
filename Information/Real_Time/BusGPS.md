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
  serial={string}</pre></td>  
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
  .serial: string
}

type VehiclePositionType: void {
  .coordinate: Coordinate
  .bearing?: string
  .odometer?: string
  .speed?: int
}

interface BusGPSInterface {
  RequestResponse: BusGPS( BusGPSRequest )( Coordinate )
}
```

Common Types
- [```Coordinate```](https://github.com/small-dev/SMAll.Wiki/wiki/Types_Coordinate)

Type ```VehiclePositionType``` mirrors the definition of vehicle position
from the [Real-time GTFS protocol](https://developers.google.com/transit/gtfs-realtime/vehicle-positions#position).