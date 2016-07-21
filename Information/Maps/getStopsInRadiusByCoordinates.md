The getStopsByCoordinates operation, provided by the BusStopRetriever service, returns a list of Bus Stops based on the given coordinates.

## Restful Interface

<table>
  <tr>
    <td>Request</td>
    <td>GET <code>/getBusStopByCoordiante?stop_lat={float}&stop_lon={float}&radius={float}&max_items={int}</code></td>
  </tr>
  <tr>
    <td>Response</td>
    <td><pre>{
  "stops": [
    {
      "routes": [
        {
          "direction_id": int,
          "id": string
        }
      ],
      "info": {
        "wheelchair_boarding": [
          int
        ],
        "stop_code": string,
        "stop_url": [
          string
        ],
        "stop_desc": [
          string
        ],
        "stop_name": string,
        "location_type": [
          int
        ],
        "parent_station": [
          int
        ],
        "zone_id": [
          string
        ],
        "stop_lon": float,
        "stop_id": string,
        "stop_lat": float,
        "stop_timezone": [
          string
        ]
      }
    }
  ]
}</pre></td>
  </tr>
</table>

## Jolie Interface

```Ruby
type getBusStopsInRadiusByCoordinatesRequest: void {
   .stop_lon: double
   .stop_lat: double
   .radius: double
   .max_items: int
}
type GetBusStopsInRadiusResponse: void {
  .stops*: void {
    .info: GTFS_Stops
    .routes*: void {
      .id: string
      .direction_id: int
    }
  }
}

interface getBusStopByCoordinatesInterface {
  getBusStopsInRadiusByCoordinates( getBusStopsInRadiusByCoordinatesRequest )( GetBusStopsInRadiusResponse )
}
```
