---@meta _

--- Pre-populated table of key name arguments passed to the script via
--- `EVAL`/`EVALSHA`. Not available inside `FUNCTION LOAD`.
---
--- ```lua
--- -- EVAL "return redis.call('GET', KEYS[1])" 1 mykey
--- local val = redis.call('GET', KEYS[1])
--- ```
---
--- [Reference](https://redis.io/docs/latest/develop/programmability/lua-api/#the-keys-global-variable)
---@type string[]
KEYS = {}

--- Pre-populated table of additional (non-key) arguments passed to the
--- script via `EVAL`/`EVALSHA`. Not available inside `FUNCTION LOAD`.
---
--- ```lua
--- -- EVAL "return redis.call('SET', KEYS[1], ARGV[1])" 1 mykey myvalue
--- redis.call('SET', KEYS[1], ARGV[1])
--- ```
---
--- [Reference](https://redis.io/docs/latest/develop/programmability/lua-api/#the-argv-global-variable)
---@type string[]
ARGV = {}
