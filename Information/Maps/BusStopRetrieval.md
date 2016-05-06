The BusStopRetrieval service returns a list of Bus Stops based on the given position and time, the position is given in coordinates format and the list of bus stop is retrieved parsing the bus stop list.

## Restful Interface

<table>
  <tr>
    <td>Request</td>
    <td>GET<code>/busStopsInRadius?{RadiusRequest}</code></td>
  </tr>
  <tr>
  <td>Request</td>
  <td><pre>{RadiusRequest}::=
    latitude={float}
    &longitude={float}
    &radius={int}</pre>
    </td>
  </tr>
  <tr>
    <td>Response</td>
    <td><pre>{
  [
    { "stop" : {
        "coordinates" : {
                   "latitude": float,
                   "longitude": float
                   },
        "line" : string
        },
      "time" : string
    }
  ]
}</pre></td>
  </tr>
</table>

## Jolie Interface

```Ruby
type RadiusRequest: void {
  .centre: Coordinate,
  .radius: int
}

type BusStopItem: void {
  .busStop: BusStop
  .line: string
}

type BusStopResponse: void {
  .busStopItem*: BusStopItem
}

busStopsInRadius( RadiusRequest )( BusStopResponse )
```

Common Types
- [```Coordinate```](https://github.com/small-dev/SMAll.Wiki/wiki/Types_Coordinate)
- [```BusStop```](https://github.com/small-dev/SMAll.Wiki/wiki/Types_BusStop)
