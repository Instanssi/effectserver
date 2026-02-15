# Examples

This folder contains example clients that communicate with `effectserver`.

## Prerequisites

From the project root:

    npm ci
    npm start

By default examples target:

- UDP host `127.0.0.1`
- UDP port `9909`
- WebSocket port `9910`

You can override UDP destination with environment variables:

    export EFFECTSERVER_HOST=127.0.0.1
    export EFFECTSERVER_UDP_PORT=9909

## CoffeeScript examples

Run from the project root with Node.js + CoffeeScript register hook:

    node -r coffeescript/register examples/raw.coffee
    node -r coffeescript/register examples/client.coffee
    node -r coffeescript/register examples/keyboard.coffee
    node -r coffeescript/register examples/cli-dashboard.coffee

`cli-dashboard.coffee` also accepts optional positional arguments:

    node -r coffeescript/register examples/cli-dashboard.coffee <host> <udp-port>

## Python examples

Python 3 is required.

    python3 examples/python.py
    python3 examples/instanssi.py

`instanssi.py` runs an infinite loop until interrupted:

    Ctrl+C

## WebSocket browser example

1. Start server (`npm start`).
2. Open `examples/websocket.html` in a browser.
3. Optional query params:

       examples/websocket.html?host=127.0.0.1&port=9910
