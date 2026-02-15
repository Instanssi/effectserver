fs = require "fs"
http = require "http"
path = require "path"

express = require "express"
hbs = require "hbs"
CoffeeScript = require "coffeescript"
stylus = require "stylus"
{Server} = require "socket.io"

app = express()
server = http.createServer app

io = new Server server

rootDir = __dirname
clientDir = path.join rootDir, "client"
clientTmplDir = path.join rootDir, "views", "client"

templateCache = {}
if process.env.NODE_ENV is "production"
  console.log "Production mode detected!"
  for filename in fs.readdirSync clientTmplDir
    templateCache[filename] = fs.readFileSync(path.join(clientTmplDir, filename)).toString()

console.log "Production mode detected!"


# We want use same templating engine for the client and the server. We have
# to workarount bit so that we can get uncompiled Handlebars templates
# through Handlebars
hbs.registerHelper "clientTemplate", (name) ->
  source = templateCache[name + ".hbs"]
  if not source
    # Synchronous file reading is bad, but it doesn't really matter here since
    # we can cache it in production
    source = fs.readFileSync(path.join(rootDir, "views", "client", "#{ name }.hbs"), "utf8")

  "<script type='text/x-template-handlebars' id='#{ name }Template' >#{ source }</script>\n"

app.set "views", path.join(rootDir, "views")
app.set "view engine", "hbs"

app.use "/client/vendor", express.static(path.join(clientDir, "vendor"))


app.get "/client/:script.js", (req, res, next) ->
  sourcePath = path.join clientDir, "#{ req.params.script }.coffee"
  fs.readFile sourcePath, "utf8", (err, source) ->
    if err
      return next() if err.code is "ENOENT"
      return next err

    try
      compiled = CoffeeScript.compile source,
        bare: true
      res.type "application/javascript"
      res.send compiled
    catch compileErr
      next compileErr

app.get "/client/style.css", (req, res, next) ->
  sourcePath = path.join clientDir, "style.styl"
  fs.readFile sourcePath, "utf8", (err, source) ->
    if err
      return next err

    stylus.render source, { filename: sourcePath }, (renderErr, css) ->
      return next renderErr if renderErr
      res.type "text/css"
      res.send css

app.get "/", (req, res) ->
  res.render "index", app.config.servers


webserver = app
webserver.listen = (port, cb) ->
  server.listen port, cb

exports.webserver = webserver
exports.websocket = io
