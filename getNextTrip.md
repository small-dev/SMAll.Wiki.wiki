The getNextTrip operation, provided by GTFSCore service, returns the sequence of Bus Stops ordered from the start to the end of the route.

## Restful Interface

<table>
  <tr>
    <td>Request</td>
    <td>POST <code>/getNextTrip</code></td>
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
  "time": {
    "hour": int,
    "minute": int,
    "second": int
  },
  "direction_id": int,
  "route_id": string,
  "start_stop_id": string, // used to exclude trips in routes that do not contain the start stop_id
  "max_trips": int,        // the max number of trips in the response
  "end_stop_id": "string" // used to exclude rides in routes that do not contain the end stop_id
}
}</pre></td>
  </tr>
  <tr>
    <td>Response</td>
    <td><pre>{
"trips": [
  {
     "trip_id": string,
     "service_id": string,
      "stops": [
        {
          "stop_lon": float,
          "stop_id": string,
          "stop_lat": float,
          "departure_time": string,
          "stop_name": string
        }
      ]
    }
  ]
}</pre></td>
  </tr>
</table>

## Jolie Interface

```Ruby
type GetNextTripsRequest: void {
    .route_id: string
    .direction_id: int
    .start_stop_id: string
    .end_stop_id: string
    .max_trips: int
    .date: void {
      .year: int
      .month: int
      .day: int
    }
    .time: void {
      .hour: int
      .minute: int
      .second: int
    }
}

type GetNextTripsResponse: void {
    .trips*: void {
        .trip_id: string
        .service_id: string
        .stops*: void {
            .stop_id: string
            .stop_name: string
            .stop_lon: double
            .stop_lat: double
            .departure_time: string
        }
    }
}

interface NextBusInterface {
  RequestResponse: getNextTrips( GetNextTripsRequest )( GetNextTripsResponse ),
}
```