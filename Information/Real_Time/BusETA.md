The BusEta service returns the Estimated Time of Arrival of the next bus correspondent to an `agency`, a `line`, and a `stop` on that line.

## Restful Interface

<table>
  <tr>
    <td>Request</td>
    <td>GET <code>/busETA/{agency}/{line}/{stop}</code></td>
  </tr>
  <tr>
  <td>Request</td>
  <td><pre>agency={string}
  line={string}
  stop={string}
  </pre></td>
  </tr>
  <tr>
    <td>Response</td>
    <td><pre>string</pre></td>
  </tr>
</table>

## Jolie Interface

```Ruby
type TimeTableRequest: void {
  .agency: string
  .line: string
  .stop: string
}

interface BusETAInterface {
  RequestResponse: busETA( TimeTableRequest )( string )
}
```