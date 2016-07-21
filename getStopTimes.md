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
type getStopTimeRequest: void {
  .date : void {
    .month: int,
    .year: int,
    .day: int
  },
  .direction_id: int,
  .route_id: string,
  .stop_id: string
}

type getStopTimeResponse: void {

  .departure_time*:{ 
    
  }
}

interface TimeTableInterface {
  RequestResponse: timetable( TimeTableRequest )( TimeTableResponse )
}
```

Link to the [Jolie Interface](interfaces/timetables.iol).