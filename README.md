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

