Welcome to the SMAll wiki!

<a href="https://github.com/small-dev/SMAll.Wiki/wiki"><img width="50%" src="https://raw.githubusercontent.com/small-dev/SMAll.Wiki/master/small_logo.png" align="center" ></a>

This wiki contains the documentation for the architecture of the SMAll Platform

## Overview

### Categories of services

The core of the SMAll platform is a category of services for building a marketplace of services:

**<a href="https://github.com/small-dev/SMAll.Wiki/wiki/Control">Control</a>**

Control contains services for managing the cloud of services (deployment, etc) and for setting and retrieving metering and monitoring data on deployed services.

The SMAll platform also defines a set of categories of services for mobility:

<table class="overview">
 <tr>
  <td><a href="https://github.com/small-dev/SMAll.Wiki/wiki/Information/Information">Information</a></td>
  <td><a href="https://github.com/small-dev/SMAll.Wiki/wiki/Planning/Planning">Planning</a></td>
  <td><a href="https://github.com/small-dev/SMAll.Wiki/wiki/User-Management">User Management</a></td>
  <td><a href="https://github.com/small-dev/SMAll.Wiki/wiki//Business-Intelligence">Business Intelligence</a></td>
  <td><a href="https://github.com/small-dev/SMAll.Wiki/wiki/Travelling">Travelling</a></td>
 </tr>
 <tr>
  <td><a href="https://github.com/small-dev/SMAll.Wiki/wiki/Booking">Booking</a></td>
  <td><a href="https://github.com/small-dev/SMAll.Wiki/wiki/Payment">Payment</a></td>
  <td><a href="https://github.com/small-dev/SMAll.Wiki/wiki/Ticketing">Ticketing</a></td>
  <td><a href="https://github.com/small-dev/SMAll.Wiki/wiki/Roaming">Roaming</a></td>
  <td><a href="https://github.com/small-dev/SMAll.Wiki/wiki/Clearing">Clearing</a></td>
 </tr>
</table>

### Method of development

<table>
  <tr>
    <th>Component</th>
    <th>Standards and Tools</th>
  </tr>
  <tr>    
    <td align="center">
      <div>Interface</div>
      <div>(<em>documentation</em>)</div>
    </td>
    <td>
      <ul>
        <li>
          Jolie Interfaces - <a href="http://docs.jolie-lang.org/#!documentation/basics/communication_ports.html#interfaces">Documentation</a> | Wiki-style, TBD
        </li>
        <li>REST - <a href="http://swagger.io/">swagger.io</a> | Collection of interfaces </li>
      </ul>
    </td>
  </tr>
  <tr>    
    <td align="center">
      <div>Data structure</div>
      <div>(<em>documentation</em>)</div>
    </td>
    <td> 
      <ul>
        <li>Jolie data types - <a href="http://docs.jolie-lang.org/#!documentation/basics/communication_ports.html#data-types">Documentation</a></li>
        <li>JSON data types - <a href="http://www.json.org/">Documentation</a></li>
        <li>Fixed for real-time</li> 
          <ul>
          <li>GTFS-realtime exchange - <a href="https://developers.google.com/transit/gtfs-realtime/#data-format">gtfs-realtime</a> | <a href="https://developers.google.com/protocol-buffers/">ProtoBuf</a></li>
          <li>SIRI/JSON - <a href="http://user47094.vs.easily.co.uk/siri/schema/1.4/examples/index.htm">SIRI</a></li>
        </ul>
      </ul>
    </td>
  </tr>
  <tr>    
    <td align="center"> 
     <div>Data serialisation</div>
     <div>(<em>implementation</em>)</div>
    <td>
        <ul>
           <li>
            Real-time (<a href="https://eng.uber.com/trip-data-squeeze/">uber study</a>)
            | better use compressed/binary formats for speed
              <ul>
                <li>
                  SODEP - <a href="http://docs.jolie-lang.org/#!documentation/protocols/sodep.html">Documentation</a> | do we need a sodep library in JS?
                </li>
                <li>
                  SIRI/JSON/MQTT? - <a href="http://mqtt.org/">documentation</a>
                </li>
                <li>JSON REAL-TIME GTFS - <a href="https://developers.google.com/transit/gtfs-realtime/code-samples#javascript_nodejs">documentation</a></li>
              </ul>
              <li>
                Generic
                <ul>
                  <li>JSON</li>
                </ul>
              </li>
           </li>
         </ul> 
    </td>
  </tr>
</table>

<a rel="license" href="http://creativecommons.org/licenses/by/4.0/"><img alt="Creative Commons License" style="border-width:0" src="https://i.creativecommons.org/l/by/4.0/88x31.png" /></a><br />This SMAll documentation is licensed under a <a rel="license" href="http://creativecommons.org/licenses/by/4.0/">Creative Commons Attribution 4.0 International License</a>.