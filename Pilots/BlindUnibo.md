## BLIND UNIBO PILOT

## Restful Interfaces
<table>

  <tr>
    <td>Request</td>
    <td>GET <code> /stops?address={address}&radius={radius}&max_items={max_items}</code></td>
  </tr>
  <tr>
    <td>Response</td>
    <td><pre>{
  "stops": [
    {
      "routes": [
        {
          "direction_id": int,
          "id": string
        }
      ],
      "info": {
        "wheelchair_boarding": [
          int
        ],
        "stop_code": string,
        "stop_url": [
          string
        ],
        "stop_desc": [
          string
        ],
        "stop_name": string,
        "location_type": [
          int
        ],
        "parent_station": [
          int
        ],
        "zone_id": [
          string
        ],
        "stop_lon": float,
        "stop_id": string,
        "stop_lat": float,
        "stop_timezone": [
          string
        ]
      }
    }
  ]
}</pre></td>
  </tr>
</table>

<table>
  <h3> getBusStopsInRadiusByCoordinates</h3>
  <tr>
    <td>Request</td>
    <td>GET <code> /stops?stop_lat={stop_lat}&stop_lon={stop_lon}&radius={radius}&max_items={max_items}</code></td>
  </tr>
  <tr>
    <td>Response</td>
    <td><pre>
{
  "stops": [
    {
      "routes": [
        {
          "direction_id": int,
          "id": string
        }
      ],
      "info": {
        "wheelchair_boarding": [
          int
        ],
        "stop_code": string,
        "stop_url": [
          string
        ],
        "stop_desc": [
          string
        ],
        "stop_name": string,
        "location_type": [
          int
        ],
        "parent_station": [
          int
        ],
        "zone_id": [
          string
        ],
        "stop_lon": int,
        "stop_id": string,
        "stop_lat": int,
        "stop_timezone": [
          string
        ]
      }
    }
  ]
}</pre></td>
  </tr>
</table>

<table>
  <h3>busEta</h3>
  <tr>
    <td>Request</td>
    <td>GET <code>/busETA?line={line}%stop={stop}</code></td>
  </tr>
  <tr>
    <td>Response</td>
    <td><pre>
{
  "route": string,
  "eta": int,
  "serial": string
}

</pre></td>
  </tr>
</table>

<table>
  <h3>getNextTrip</h3>
  <tr>
  <td>Request</td>
  <td>GET <code> agency/agency_id/busStop/stop_id/line/line_id/getETA </code></td>
  </tr>
  <tr>
  <td>Body Request</td>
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
  "start_stop_id": string, 
  "max_trips": int,       
  "end_stop_id": "string" 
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

## Jolie Interfaces 

```ruby
type GetBusStopsInRadiusByAddressRequest: void {
   .address: string
   .radius: double
   .max_items: int
}

type getBusStopsInRadiusByCoordinatesRequest: void {
   .stop_lon: double
   .stop_lat: double
   .radius: double
   .max_items: int
}

type GetBusStopsInRadiusResponse: void {
  .stops*: void {
    .info: GTFS_Stops
    .routes*: void {
      .id: string
      .direction_id: int
    }
  }
}

type GetNextTripStopsRequest: void {
    .route_id: string
    .direction_id: int
    .start_stop_id: string
    .end_stop_id: string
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

type GetNextTripStopsResponse: void {
    .stops*: void {
        .stop_id: string
        .stop_name: string
        .stop_lon: double
        .stop_lat: double
        .departure_time: string
    }
}

type ETARequest: void {
  .stop: string
  .route: string
}

type ETAResponse: void {
  .result?: void {
      .route: string
      .eta: string
      .serial: string
  }
  .missingRealtimeData?: bool
}

type ETAResponseType: ETAResponse

interface BlindUniboInterface {
  RequestResponse:
    /**! @Rest: method=get;  */
    getBusStopsInRadiusByAddress( GetBusStopsInRadiusByAddressRequest )( GetBusStopsInRadiusResponse ),

    /**! @Rest: method=get;  */
    getBusStopsInRadiusByCoordinates( getBusStopsInRadiusByCoordinatesRequest )( GetBusStopsInRadiusResponse ),

    /**! @Rest:  method=post; */
    getNextTripStops( GetNextTripStopsRequest )( GetNextTripStopsResponse )
}

interface BusETAInterface {
  RequestResponse: getBusEta( ETARequest )( ETAResponseType ) throws MissingRealtimeData
}

```
