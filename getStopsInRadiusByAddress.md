The getStopsByAddress operation, provided by the BusStopRetriever service, returns a list of Bus Stops based on the given address.

## Restful Interface

<table>
  <tr>
    <td>Request</td>
    <td>GET <code>/stops?address={string}&radius={float}&max_items={int}</code></td>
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
        "stop_lon": int,
        "stop_id": string,
        "stop_lat": int,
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
type GetBusStopsInRadiusByAddressRequest: void {
   .address: string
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

interface getBusStopByAddressInterface {
  getBusStopsInRadiusByAddress( GetBusStopsInRadiusByAddressRequest )( GetBusStopsInRadiusResponse )
}
```
