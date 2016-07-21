The `getStopTimes` service returns the timetable correspondent to an `agency`, a `line`, and a `stop` for a given time.

## Restful Interface

<table>
  <tr>
    <td>Request</td>
    <td>POST <code>/getstoptimes</code></td>

 </tr>

  <tr>
    <td>Request</td>

 <td><pre>
{
  "date": {
    "month": int,
    "year": int,
    "day": int
  },
  "direction_id": int,
  "route_id": "string",
  "stop_id": "string"
}
</pre>
</td>
  </tr>
  <tr>
    <td>Response</td>
    <td><pre>{
{
  "departure_time": [
    "string"
  ]
}
}</pre></td>
  </tr>
</table>

## Jolie Interface

```Ruby
type GetStopTimesRequest: void {
  .route_id: string
  .stop_id: string
  .direction_id: int
  .date: void {
      .year: int
      .month: int
      .day: int
  }
}

type GetStopTimesResponse: void {
  .departure_time*: string
}

interface GTFSCoreInterfaceGetStopTimes {
  RequestResponse: getStopTimes( GetStopTimesRequest )( GetStopTimesResponse )
}
```

Link to the [Jolie Interface](interfaces/timetables.iol).