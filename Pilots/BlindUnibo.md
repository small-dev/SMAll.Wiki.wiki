BLIND UNIBO PILOT

## Restful Interface

<table>
  <tr>
    <td>Request</td>
    <td>GET <code> Address -> Coordinates </code></td>
  </tr>
  <tr>
    <td>Response</td>
    <td><pre>{
  [
TO DO
  ]
}</pre></td>
  </tr>
</table>


<table>
  <tr>
    <td>Request</td>
    <td>GET <code> Coordinates -> Address </code></td>
  </tr>
  <tr>
    <td>Response</td>
    <td><pre>{
  [
TO DO
  ]
}</pre></td>
  </tr>
</table>

<span> TO DO! OSM DEPLOYMENT </span>


<table>
  <h1> BUS STOPS 1</h1>
  <tr>
    <td>Request</td>
    <td>GET <code> coords/lat,long/radius/int/agency/agency_id/BusStopPerLine </code></td>
  </tr>
  <tr>
    <td>Response</td>
    <td><pre>{
  [
    { "stopline" : {
        "id_fermata" : int,
        "nome_fermata" : string,
        "address" : string,
        "id_linea" : int,
        "linea" : string,
        "capolinea" : string
        }
    }
  ]
}</pre></td>
  </tr>
</table>

<table>
  <h1> BUS STOPS 2</h1>
  <tr>
    <td>Request</td>
    <td>GET <code> address/...(OSM).../radius/int/agency/agency_id/BusStopPerLine </code></td>
  </tr>
  <tr>
    <td>Response</td>
    <td><pre>{
  [
    { "stopline" : {
        "id_fermata" : int,
        "nome_fermata" : string,
        "address" : string,
        "id_linea" : int,
        "linea" : string,
        "capolinea" : string
        }
    }
  ]
}</pre></td>
  </tr>
</table>

<table>
  <h1> GET ETA</h1>
  <tr>
    <td>Request</td>
    <td>GET <code> agency/agency_id/busStop/stop_id/line/line_id/getETA </code></td>
  </tr>
  <tr>
    <td>Response</td>
    <td><pre>{
  [
    { "delay" : string TO DO!
    }
  ]
}</pre></td>
  </tr>
</table>

<table>
  <h1> NEXT STOPS</h1>
  <tr>
    <td>Request</td>
    <td>GET <code> agency/agency_id/busStop/stop_id/line/line_id/nextstops </code></td>
  </tr>
  <tr>
    <td>Response</td>
    <td><pre>{
  [
<a href="https://github.com/small-dev/SMAll.Wiki/wiki/BusStopRetrieval"> BusStopResponse </a>
  ]
}</pre></td>
  </tr>
</table>


