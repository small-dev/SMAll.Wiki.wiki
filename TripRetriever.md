The TripRetriever service returns a list of the next Bus Stops of specified Bus Stop and Line.

## Restful Interface

<table>
  <tr>
    <td>Request</td>
    <td>GET<code>/nextstops/{stop}/{line}</code></td>
  </tr>
  <tr>
  <td>Request</td>
  <td><pre>stop={string}
line={string}</pre></td>
  </tr>
  <tr>
    <td>Response</td>
    <td><pre>{
  [
     NextBusResponse
  ]
}</pre></td>
  </tr>
</table>

## Jolie Interface

type Coords: void {
  .coords : void {
    .latituide: float,
    .longitude: float
  }
}

type Stop: void {
  .coords : Coords,
  .name: string

}

type NextBusRequest: void {
  .stop: integer
  .line: string
}

type NextBusResponse: void {
Stop*
}


interface NextBusInterface {
  RequestResponse: nextstops( NextBusRequest )( NextBusResponse )
}


