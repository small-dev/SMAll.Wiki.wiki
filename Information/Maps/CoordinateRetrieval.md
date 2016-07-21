---
Deprecated. The service is provided by the [Geocoder](https://platform.smartcommunitylab.it/openservice/services/1) service 

---

The Maps service collect all the APIs that work directly on the Map Type. Most of the APIs invoke OpenStreetMap services.

## Restful Interfaces

<table>
  <tr>
    <td>Request Coordinates from Address</td>
    <td>GET <code>/getCoordinates?{address}</code></td>
  </tr>
  <tr>
    <td>Request</td>
    <td><pre>{address}::=
      city={string}
      &street={string}
      &house_number={string}</pre></td>
  </tr>
  <tr>
    <td>Response</td>
    <td><pre>{
  [
    { "coordinate" : {
        "latitude" : float,
        "longitude" : float
        }
    }
  ]
}</td>
  </tr>
</table>

## Jolie Interface

```Ruby
interface MapAddressInterface {
  RequestResponse: getCoordinates( Address )( Coordinate )
}
```

Common Types
- [```Address```](https://github.com/small-dev/SMAll.Wiki/wiki/Types_Address)
- [```Coordinate```](https://github.com/small-dev/SMAll.Wiki/wiki/Types_Coordinate)