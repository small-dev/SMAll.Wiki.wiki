The **Profile Service** is a component that allow to create, store and retrieve custom profile information related to a specific user.

Every profile is defined as a common set of information (like id, name, description, tags and so on), and a specific content part stored as a generic `map <key, object>`.

The component exposes the API for CRUD (create, read, update, delete) operation on that data. The API access is mediated throw an OAuth2 authorization system, using specific scopes.

The service exposes two set of API:
* **/extprofile/me/*** are used to access the profiles of a specific user. These API required an "Application User" authorization, so with the explicit user approval, and use the actual logged user id.
* **/extprofile/app/*** are used to access the profiles of every user. These API are designed for institutional subjects of the platform that need to access the data of all user, without a specific authorization, for statistics, maintenance task and so on.  The API required an “Application” authorization.

A complete description of data structures, API signature and a test environment can be found here:

[https://dev.smartcommunitylab.it/profileservice/swagger-ui.html](https://dev.smartcommunitylab.it/profileservice/swagger-ui.html)
 
From the authorization point of view, different scope are associated to every API. Furthermore the scopes are generated for every specific profile id; in this way we can perform a granular access control. In particular:
* scope like `personal.{profileId}.[read|write]` are needed to access /extprofile/me/* API
* scope like `app.{profileId}.[read|write]` are needed to access /extprofile/me/* API

So a new application or service must register itself to the authorization component and ask for scope like `personal.mobility.read`, in order to read the profile of type “mobility” for a specific user. 

In order to manage the OAuth authorization cycle, like application subscription, token and scopes management,  user registration and so one, the Profile Service use a specific **Authorization and Authentication Control** component. More documentation about this component can be found here:

[http://wiki.smartcommunitylab.it/wikidev/doku.php?id=aac](http://wiki.smartcommunitylab.it/wikidev/doku.php?id=aac)
