local schema = require("lapis.db.schema")
local types = schema.types

return {
  [1] = function()
    schema.create_table("users", {
      { "id",       types.serial },
      { "username", types.varchar },
      { "email",    types.varchar },
      { "password", types.varchar },

      "PRIMARY KEY (id)",
      "UNIQUE (username)",
      "UNIQUE (email)"
    })
  end
}
