The BusStopRetrieval service returns a list of Bus Stops based on the given position and time, the position is given in coordinates format and the list of bus stop is retrieved parsing the bus stop list.

## Restful Interface

<table>
  <tr>
    <td>Request</td>
    <td>GET<code>/busStops?{BusStopRequest}</code></td>
  </tr>
  <tr>
  <td>Request</td>
  <td><pre>{BusStopRequest}::=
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
        "coords" : {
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
