The Maps service collect all the APIs that work directly on the Map Type. Most of the APIs invoke OpenStreetMap services.

## Restful Interfaces

<table>
  <tr>
    <td>Request Coords from Address</td>
    <td><code>GET /osm_coords/{address}</code></td>
  </tr>
  <tr>
    <td>Response</td>
    <td><pre>{
  [
    { "coords" : {
        "latitude" : float,
        "longitude" : float
        }
    }
  ]
}</td>
  </tr>
</table>

## Jolie Interface

<pre>

type Address: void {
  .Address : void {
    .city: string
    .street: string
    .house_number: string
  }
}

type Coords: void {
  .coords : void {
    .latituide: float
    .longitude: float
  }
}

type MapAddressRequest: void {
  .coords: string
}


type MapAddressResponse: void {
  ._* : Address
}

interface MapAddressInterface {
  RequestResponse: osm( MapAddressRequest )( MapAddressRequest )
}</pre>

Link to the [Jolie Interface](interfaces/maps.iol).