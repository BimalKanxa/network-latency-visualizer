cmd/

Every executable starts here.

internal/

This is where our application logic lives.

internal/

Anything inside internal cannot be imported by another project, which is a Go convention for keeping implementation details private.

Everything important will go here.

pkg/

Reusable packages that could be imported by other projects.

configs/

Configuration files.

docs/

API docs.

Architecture.

Diagrams.

api/

Everything related to HTTP.

api/

    handlers/

    routes/

    response/


config/

Loads

.env

yaml

json

models/

Application models.

services/

Business logic.

repository/

If we later add a database.

websocket/

Everything related to WebSockets.

ping/

This is the heart of our application.

We'll build:

icmp.go

service.go

statistics.go

worker.go

middleware/

Examples:

Logger

Recovery

CORS

Authentication

utils/

Helper functions.

validator.go

time.go

response.go


FRONTEND:_

core/

Things used everywhere.

core/

    constants/

    services, widgets/

features/

Each feature owns its UI, state, and models.

Dashboard Feature
dashboard/

    presentation/

        screens/

        widgets/

    controller/

    models/

    services/

shared/

Reusable widgets.


Why cmd/server/main.go?

Many beginners put main.go directly inside the project root.

Example:

backend/

main.go
handlers/
models/

This works for small projects but becomes messy.

Suppose later we build:

HTTP Server
CLI Tool
Background Worker

Where do we put their main.go files?

Instead:

cmd/

    server/
        main.go

    cli/
        main.go

    worker/
        main.go

Each executable has its own entry point.

This is the standard Go project layout.

fmt stands for format.

It is part of Go's standard library.

It provides:

Println
Print
Printf
Sprint
Errorf

Let's Add Gin

Instead of using Go's built-in HTTP server, we'll use the Gin framework because it offers:

Fast routing
Middleware support
JSON handling
Cleaner APIs
Production-ready features

Why go mod tidy?

It:

Downloads missing dependencies.
Removes unused ones.
Updates go.sum.

It's good practice to run it after changing dependencies.

Our backend's job is to:

Listen for incoming requests.
Decide which code should run.
Return a response.

Why Are We Using Gin?
Gin provides:

Cleaner routing
Middleware
JSON helpers
Better error handling
Faster development


Instead of putting all server code in main.go, let's separate responsibilities.

Create:

backend/
├── internal/
│   └── server/
│       └── server.go

Notice we added a new package:

internal/server

Why?

main.go should only start the application.

It shouldn't contain routing, configuration, logging, middleware, or business logic.
A good main.go is usually under 30 lines.


What Does gin.Default() Do?

It creates a router and automatically adds two useful middlewares:

Logger

Every request is logged.

Example:

GET /health 200 1.2ms
Recovery

If your code panics (crashes), Gin catches it and returns a 500 Internal Server Error instead of terminating the server.

Why gin.H?
gin.H

is just shorthand for:

map[string]interface{}

So these are equivalent:

gin.H{
    "status": "success",
}

and

map[string]interface{}{
    "status": "success",
}

Why does the router call the handler instead of containing the response logic itself?
What information is stored inside *gin.Context?
Why do we register routes in a separate package?
Why is gin.H convenient compared to map[string]interface{}?
Why is http.StatusOK preferable to writing 200 directly?

POST /ping
       │
       ▼
 Handler
       │
       ▼
 Ping Service
       │
       ▼
 ICMP Package
       │
       ▼
 Statistics
       │
       ▼
 Response

 Go Rule

Uppercase = Exported (Public)

Lowercase = Private

For example, Flutter will send:

POST /api/v1/ping
Content-Type: application/json

Body:

{
  "host": "google.com",
  "count": 5,
  "interval": 1000
}

Our backend needs to:

Receive the request.
Read the JSON body.
Convert it into a Go struct.
Validate it.
Return a response.

A Go Concept: Zero Values

Earlier you saw:

var request models.PingRequest

Without assigning anything, Go automatically initializes it.

Host     ""
Count    0
Interval 0

These are called zero values.

Every Go type has one:

Type	Zero Value
string	""
int	0
bool	false
pointer	nil
slice	nil
map	nil

Unlike Java, Go always initializes variables to their zero values.

Can you answer these in your own words?

Why don't we need an implements keyword in Go?
What is an interface actually describing?
Why are we creating an Engine interface instead of calling LibraryEngine directly from the service?
Why does Ping() return (Result, error) instead of just Result?

goroutines communicated with each other using channel, think of it like a pipe
Channels

Think of a channel like a pipe.

Goroutine A

↓

Channel

↓

Goroutine B

One goroutine writes.

Another reads.

Handler

↓

Service

↓

Engine

↓

Goroutine

↓

Channel

↓

WebSocket

New Concepts
sync.WaitGroup

This is a synchronization primitive from Go's standard library.

It helps one goroutine wait for others.

Why Am I Teaching WaitGroup Before Channels?

Because channels solve communication.

WaitGroups solve waiting.

They are different problems.

Many beginners confuse them.

For example:

When learning channels, we'll create a real PingStream() in internal/ping.
When learning tickers, we'll use them to send periodic ping requests.
When learning context cancellation, we'll use it to stop an ongoing ping session from Flutter.
When learning WebSockets, we'll stream those channel results directly to the Flutter app.
                Flutter
                   ▲
                   │
            Live Ping Result
                   │
             WebSocket
                   ▲
                   │
            Ping Channel
                   ▲
                   │
             Goroutine
                   ▲
                   │
             Ping Engine
                   ▲
                   │
             Ping Service

             You Just Learned One of Go's Hardest Concepts

Most beginners struggle with:

goroutines
channels
deadlocks
channel closing

You answered correctly on your first try.

That's a very good sign.

//wednesday


You now have a Go backend that:

✅ REST API
✅ Layered architecture
✅ Interfaces
✅ Services
✅ Goroutines
✅ Channels
✅ Context cancellation
✅ WebSocket server
✅ Real ICMP ping
✅ Real-time streaming

This is already better than many beginner Go portfolio projects.