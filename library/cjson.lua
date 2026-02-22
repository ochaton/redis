---@meta cjson

--- The `cjson` library is bundled with the Redis Lua interpreter for
--- JSON encoding and decoding.
---
--- [Redis Lua API — cjson](https://redis.io/docs/latest/develop/programmability/lua-api/#cjson-library)
--- [lua-cjson documentation](https://www.kyne.com.au/~mark/software/lua-cjson-manual.html)
---@class cjson
cjson = {}

--- Encode a Lua value to a JSON string.
---
--- ```lua
--- local json = cjson.encode({foo = 'bar', n = 42})
--- -- '{"foo":"bar","n":42}'
--- ```
---@param value any
---@return string json
function cjson.encode(value) end

--- Decode a JSON string to a Lua value.
---
--- ```lua
--- local obj = cjson.decode('{"foo":"bar"}')
--- print(obj.foo)  -- "bar"
--- ```
---@param json string
---@return any value
function cjson.decode(json) end

--- Create an independent cjson module instance with its own configuration.
---@return cjson
function cjson.new() end

--- Configure or query the maximum nesting depth for encoding/decoding.
---@param depth? integer Maximum depth (default 1000). Pass 0 to query.
---@return integer depth Current depth setting.
function cjson.encode_max_depth(depth) end

--- Configure or query the maximum nesting depth for decoding.
---@param depth? integer Maximum depth (default 1000). Pass 0 to query.
---@return integer depth Current depth setting.
function cjson.decode_max_depth(depth) end

--- Configure encoding of Lua tables that have both array and hash parts.
--- - `"keep"`: encode as JSON object
--- - `"convert"`: encode as JSON array, hash keys become indices
--- - `"error"`: raise an error
---@param action? '"keep"'|'"convert"'|'"error"'
---@return string action Current setting.
function cjson.encode_keep_buffer(action) end

--- Configure the handling of invalid numbers (NaN, Inf, -Inf) during encoding.
---@param setting? boolean|'"null"' `true` to allow, `false` to error, `"null"` to encode as null.
---@return boolean|string setting Current setting.
function cjson.encode_invalid_numbers(setting) end

--- Configure the handling of invalid numbers during decoding.
---@param setting? boolean `true` to allow, `false` to error.
---@return boolean setting Current setting.
function cjson.decode_invalid_numbers(setting) end

--- A sentinel value that encodes to JSON `null`.
---@type userdata
cjson.null = nil
