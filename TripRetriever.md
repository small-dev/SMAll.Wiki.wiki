The TripRetriever service returns a list of the next Bus Stops of specified Bus Stop and Line.

## Restful Interface

<table>
  <tr>
    <td>Request</td>
    <td>GET<code>/nextStops/{stopID}/{line}</code></td>
  </tr>
  <tr>
  <td>Request</td>
  <td><pre>
    stopID={string}
    line={string}
}</pre></td>
  </tr>
  <tr>
    <td>Response</td>
    <td><pre>{
  [
    "longitude" : float,
    "latitude" : float,
    "ID" : string,
    "name" : string,
  ]
}</pre></td>
  </tr>
</table>

## Jolie Interface

```Ruby
type NextBusRequest: void {
  .ID: string
  .line: string
}

type NextBusResponse: void {
  .busStop*: BusStop
}

interface NextBusInterface {
  RequestResponse: nextStops( NextBusRequest )( NextBusResponse )
}
```

Common Types

- [```BusStop```](https://github.com/small-dev/SMAll.Wiki/wiki/Types_BusStop)