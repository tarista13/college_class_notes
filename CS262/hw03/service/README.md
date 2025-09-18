What are the (active) URLs for your data service?
- The active URLs for my data service
- 'GET /' - Hello Message
- 'GET /players' - Retrieve all players
- 'GET /players/:id' - Retrieve a specific player
- 'PUT /players/:id' - Update a specific player
- 'POST /players' - Create a new player
- 'DELETE /players/:id' - Delete a specific player
- 'GET /joinedData' - Retrieve data from a join query

Which of these endpoints implement actions that are idempotent? nullipotent?
- Idempotent:
- - 'GET /players'
  - 'GET /players/:id'
- Non-Idempotent:
- - 'PUT players/:id'
- Nullipotent:
- - 'GET /joinedData'
 
Is the service RESTful? If not, why not? If so, what key features make it RESTful.
- This service is RESTful because it follows some principles with URLs like /players and /joinedData, keeps things stateless, and uses standard CRUD operations like GET, PUT, POST, and DELETE.
  
Is there any evidence in your implementation of an impedance mismatch?
- It seems like there might be a bit of a mismatch going on in the setup. You see it with the use of direct SQL queries and how the database structure might not perfectly gel with the application objects, hinting at a gap between the database and how the application sees things.
