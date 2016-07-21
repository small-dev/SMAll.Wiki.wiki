The `getStopTimes` service returns the timetable correspondent to an `agency`, a `line`, and a `stop` for a given time.

## Restful Interface

<table>
  <tr>
    <td>Request</td>
    <td>POST <code>/getstoptimes/{agency}/{line}/{stop}</code></td>

 </tr>

  <tr>
    <td>Request</td>

 <td><pre>
{
  "date": {
    "month": 0,
    "year": 0,
    "day": 0
  },
  "direction_id": 0,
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
type TimeTableRequest: void {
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
}
```

Link to the [Jolie Interface](interfaces/timetables.iol).