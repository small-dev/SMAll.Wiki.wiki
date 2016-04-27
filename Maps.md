The Maps service collect all the APIs that work directly on the Map Type. Most of the APIs invoke OpenStreetMap services.

## Restful Interfaces

<table>
  <tr>
    <td>Request Choords from address</td>
    <td><code>GET /osm/{address}/{radius}</code></td>
  </tr>
  <tr>
    <td>Response</td>
    <td><pre>{
  [
    { "coords" : {
        "latitude" : float,
        "longitude" : float
        }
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