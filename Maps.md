The Maps service collect all the APIs that work directly on the Map Type. Most of the APIs invoke OpenStreetMap services.

## Restful Interfaces

<table>
  <tr>
    <td>Request Coords from Address</td>
    <td><code>GET /osm/{address}</code></td>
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
}</pre></td>
  </tr>
</table>

<table>
  <tr>
    <td>Request Address from Coords</td>
    <td><code>GET /osm/{coords}</code></td>
  </tr>
  <tr>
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
}</pre></td>
  </tr>
</table>

Ci Vanno pure tutte le richieste sulle Mappe?
## Jolie Interface


# Ci sarà sicuro uno nativo in Jolie?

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

<pre>type MapCoordsRequest: void {
  .address: string
}

type MapCoordsResponse: void {
  ._* : Coords
}


<pre>type MapAddressRequest: void {
  .coords: string
}


type MapAddressResponse: void {
  ._* : Address
}

interface MapCoordsInterface {
  RequestResponse: osm( MapCoordsRequest )( MapCoordsResponse )
}

interface MapAddressInterface {
  RequestResponse: osm( MapAddressRequest )( MapAddressRequest )
}</pre>

Link to the [Jolie Interface](interfaces/maps.iol).