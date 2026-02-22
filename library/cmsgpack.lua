---@meta cmsgpack

--- The `cmsgpack` library is bundled with the Redis Lua interpreter for
--- MessagePack encoding and decoding.
---
--- [Redis Lua API — cmsgpack](https://redis.io/docs/latest/develop/programmability/lua-api/#cmsgpack-library)
--- [lua-cmsgpack](https://github.com/antirez/lua-cmsgpack)
---@class cmsgpack
cmsgpack = {}

--- Encode a Lua value to a MessagePack binary string.
---
--- ```lua
--- local packed = cmsgpack.pack({'hello', 42, true})
--- ```
---@param value any
---@return string packed MessagePack binary data
function cmsgpack.pack(value) end

--- Decode a MessagePack binary string to a Lua value.
---
--- ```lua
--- local value = cmsgpack.unpack(packed)
--- ```
---@param data string MessagePack binary data
---@return any value
function cmsgpack.unpack(data) end
