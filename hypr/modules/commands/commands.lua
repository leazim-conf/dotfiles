local io = require("io")

function command(command, callback)
  return callback(io.popen(command):read("*a"))
end
