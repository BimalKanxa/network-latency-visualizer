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
