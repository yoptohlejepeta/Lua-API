package = "lua-api"
version = "dev-1"
source = {
  url = "https://github.com/yoptohlejepeta/Lua-API"
}
description = {
  homepage = "*** please enter a project homepage ***",
  license = "*** please specify a license ***"
}
dependencies = {
  "lua >= 5.1",
  "cqueues",
  "http",
  "cqueues",
  "lapis",
  -- "luasql-mysql",
  "pgmoon",
}
build = {
  type = "builtin",
  modules = {
    main = "main.lua"
  }
}
