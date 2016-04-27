Based on OAuth.
The Authentication service provide the Sign on for each SMAll compliant service.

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
      "time" : string
    }
  ]
}</pre></td>
  </tr>
</table>

