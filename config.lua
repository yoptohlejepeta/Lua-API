local config = require("lapis.config")
local secrets = require("secrets")

config("development", {
  server = "cqueues",
  port = 8000,
  postgres = {
    host = secrets.postgresql.host,
    port = secrets.postgresql.port,
    user = secrets.postgresql.user,
    password = secrets.postgresql.password,
    database = secrets.postgresql.database
  }
})

config("production", {
  server = "cqueues",
  num_workers = 4,
})

