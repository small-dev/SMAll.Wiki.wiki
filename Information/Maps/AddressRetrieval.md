
---
Deprecated. The service is provided by the [Geocoder](https://platform.smartcommunitylab.it/openservice/services/1) service 

---

The Maps service collect all the APIs that work directly on the Map Type. Most of the APIs invoke OpenStreetMap services.

## Restful Interfaces

<table>
  <tr>
    <td>Request Address from Coordinates</td>
    <td>
      GET<code>/getAddress?{coordinates}</code>
      </td>
  </tr>
  <tr>
  <tr>
  <td>Request</td>
  <td><pre>{coordinates}::=
    latitude={float}
    &longitude={float}</pre></td>
  </tr>
    <td>Response</td>
    <td><pre>{
  [
    { "address" : {
        "city" : string,
        "street" : string,
        "house number" : string
        }
    }
  ]
}</td>
  </tr>
</table>

## Jolie Interface

```Ruby
interface MapAddressInterface {
  RequestResponse: getAddress( Coordinate )( Address )
}
```

Common Types

- [```Coordinate```](https://github.com/small-dev/SMAll.Wiki/wiki/Types_Coordinate)
- [```Address```](https://github.com/small-dev/SMAll.Wiki/wiki/Types_Address)