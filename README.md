# Effect Server for Instanssi Party

UDP and WebSocket packet abstraction for multiple DMX controllers.

## Installing

Use Node.js 24 LTS and npm.

With nvm:

    nvm install 24
    nvm use 24

Fetch the server's dependencies using npm.

    npm ci

## Configuring

`config.cson` contains the last config from Instanssi 2012. If you want to
test your light effects without an actual Enttec device, leave the host path
unconfigured.

## Running

    npm start

## Development

    npm run dev

## Client examples

Light client examples and run instructions are in [examples/README.md](examples/README.md).

## Docker

Build server image:

    docker build --target server -t effectserver:server .

Run server container:

    docker run --rm --read-only --security-opt no-new-privileges --cap-drop ALL -p 8080:8080 -p 9910:9910 -p 9909:9909/udp effectserver:server

Build and run test target:

    docker build --target test -t effectserver:test .
    docker run --rm effectserver:test

