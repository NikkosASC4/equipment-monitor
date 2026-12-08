**SUMMARY**

REST API for tracking equipment and associated sneors. Takes in 'sensor' readings from across equipment, stores and allows querying of that data. Configurable to send alarms when crossing threshholds.
A project to rebuild my hands-on skills.

**STACK**
- C# on .NET 10, ASP.NET Core minimal API
- Entity Framework Core
- SQL Server in Docker
- xUnit
- GitHub Actions

**WHAT IT DOES**

12/7/26 - Create equipment and list it back

_Example_

curl -X POST http://localhost:5291/equipment -H "Content-Type: application/json" -d '{"name":"Pump 1","location":"Building A"}'

_Result_

{"id":1,"name":"Pump 1","location":"Building A","sensors":[]}

_Example_

curl http://localhost:5291/equipment

_Result_

[{"id":1,"name":"Pump 1","location":"Building A","sensors":[]}]

**RUN IT**

Requires  .NET 10 SDK and Docker

1. Install the EF tool: ```dotnet tool install --global dotnet-ef --version "10.0.*```
2. Create your env file : ```cp .env.example .env```
3. Run docker compose up -d
4. Store the connection string outside the repo:
   ```dotnet user-secrets set "ConnectionStrings:MonitorDb" 'Server=localhost,1433;Database=MonitorDb;User Id=sa;Password=Dev_Passw0rd!2026;TrustServerCertificate=True' --project src/Monitor.api```
5. Run ```dotnet restore```
6. Create the tables from the models: ```dotnet ef database update --project src/Monitor.api```
7. Start the API: ```dotnet run --project src/Monitor.api```

You should see `Now listening on: http://localhost:5291`.
Check on another terminal: `curl http://localhost:5291/health` returns `{"status":"healthy"}`.

**ENDPOINTS**

METHOD| PATH | DESCRIPTION

GET| /health | Health Check

GET| /equipment | List all equipment

POST| /equipment | Create equipment


**TESTS AND CI**

'dotnet test' runs xUnit tests (currently only /health)
Github actions builds and tests on every push to main and pull request

**WHATS NEXT**

- Sensor Endpoints
- Tests for equipment endpoints
- input validation
