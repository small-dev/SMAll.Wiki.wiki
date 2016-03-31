The `timetable` service returns the timetable correspondent to an `agency`, a `line`, and a `stop` on that line.

## Restful Interface

<table>
  <tr>
    <td>Request</td>
    <td><code>GET /timetable/{agency}/{line}/{stop}</code></td>
  </tr>
  <tr>
    <td>Response</td>
    <td><pre>{
  [
    { "trip" : {
        "agency" : string,
        "id" : string
        },
      "time" : string,
    }
  ]
}</pre></td>
  </tr>
</table>

## Jolie Interface

<pre>type TimeTableRequest: void {
  .agency: string
  .line: string
  .stop: string
}

type TripType: void {
  .trip : void {
    .agency: string
    .id: string
  }
  .time: string
}

type TimeTableResponse: void {
  ._* : TripType
}

interface TimeTableInterface {
  RequestResponse: timetable( TimeTableRequest )( TimeTableResponse )
}</pre>

Link to the [Jolie Interface](interfaces/timetables.iol).