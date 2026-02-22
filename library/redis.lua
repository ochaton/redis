---@meta redis

--- Error reply returned by `redis.error_reply()` or from a failed
--- `redis.pcall()`.
---@class redis.ErrorReply
---@field err string Error message

--- Status (OK) reply returned by `redis.status_reply()`.
---@class redis.StatusReply
---@field ok string Status message (e.g. `"OK"`)

--- Named-arguments table accepted by `redis.register_function{}`.
---
--- [Reference](https://redis.io/docs/latest/develop/programmability/lua-api/#redis.register_function)
---@class redis.RegisterFunctionOptions
---@field function_name string Function name used with `FCALL`
---@field callback fun(keys: string[], args: string[]): any
---@field flags? redis.FunctionFlag[]
---@field description? string Human-readable description

--- Valid function flags for `redis.register_function`.
---@alias redis.FunctionFlag
---| '"no-writes"'
---| '"allow-oom"'
---| '"allow-stale"'
---| '"no-cluster"'
---| '"allow-cross-slot-keys"'

--- The `redis` singleton is available in the Redis Lua scripting sandbox
--- (EVAL, EVALSHA, FUNCTION LOAD). Redis embeds a Lua 5.1 interpreter.
---
--- [Redis Lua API Reference](https://redis.io/docs/latest/develop/programmability/lua-api/)
---@class redis
redis = {}

--- Calls a Redis command. Raises a Lua runtime error on failure.
---
--- ```lua
--- local val = redis.call('GET', KEYS[1])
--- redis.call('SET', KEYS[1], ARGV[1], 'EX', 60)
--- ```
---
--- [Reference](https://redis.io/docs/latest/develop/programmability/lua-api/#redis.call)
---@param command string Redis command name (e.g. `"GET"`, `"SET"`, `"HGETALL"`)
---@param ... string|number Command arguments
---@return any
function redis.call(command, ...) end

--- Calls a Redis command in protected mode. Never raises; errors are
--- returned as a table with an `err` field.
---
--- ```lua
--- local reply = redis.pcall('SET', KEYS[1], ARGV[1])
--- if reply.err then
---   redis.log(redis.LOG_WARNING, reply.err)
--- end
--- ```
---
--- [Reference](https://redis.io/docs/latest/develop/programmability/lua-api/#redis.pcall)
---@param command string Redis command name
---@param ... string|number Command arguments
---@return any
function redis.pcall(command, ...) end

--- Creates an error reply table `{err = msg}`.
---
--- [Reference](https://redis.io/docs/latest/develop/programmability/lua-api/#redis.error_reply)
---@param msg string Error message
---@return redis.ErrorReply
function redis.error_reply(msg) end

--- Creates a status reply table `{ok = msg}`.
---
--- [Reference](https://redis.io/docs/latest/develop/programmability/lua-api/#redis.status_reply)
---@param msg string Status message (e.g. `"OK"`)
---@return redis.StatusReply
function redis.status_reply(msg) end

--- Returns the SHA-1 hex digest of a string.
---
--- [Reference](https://redis.io/docs/latest/develop/programmability/lua-api/#redis.sha1hex)
---@param x string
---@return string hex 40-character lowercase hex digest
function redis.sha1hex(x) end

--- Writes a message to the Redis server log.
---
--- ```lua
--- redis.log(redis.LOG_WARNING, 'Something is terribly wrong')
--- ```
---
--- [Reference](https://redis.io/docs/latest/develop/programmability/lua-api/#redis.log)
---@param level integer One of `redis.LOG_DEBUG`, `redis.LOG_VERBOSE`, `redis.LOG_NOTICE`, `redis.LOG_WARNING`
---@param message string
function redis.log(level, message) end

--- Switches the protocol version for command replies.
---
--- [Reference](https://redis.io/docs/latest/develop/programmability/lua-api/#redis.setresp)
---@param version 2|3 RESP protocol version
function redis.setresp(version) end

--- Controls how effects of subsequent write commands are replicated.
--- Only available in ephemeral scripts (EVAL/EVALSHA).
---
--- [Reference](https://redis.io/docs/latest/develop/programmability/lua-api/#redis.set_repl)
---@param mode integer One of `redis.REPL_ALL`, `redis.REPL_AOF`, `redis.REPL_REPLICA`, `redis.REPL_NONE`
function redis.set_repl(mode) end

--- Checks whether the current user has ACL permissions for a command.
--- Available since Redis 7.0.
---
--- [Reference](https://redis.io/docs/latest/develop/programmability/lua-api/#redis.acl_check_cmd)
---@param command string Redis command name
---@param ... string|number Command arguments
---@return boolean allowed
function redis.acl_check_cmd(command, ...) end

--- Triggers a breakpoint in the Redis Lua debugger (redis-cli --ldb).
---
--- [Reference](https://redis.io/docs/latest/develop/programmability/lua-api/#redis.breakpoint)
function redis.breakpoint() end

--- Prints a value to the Redis Lua debugger console.
---
--- [Reference](https://redis.io/docs/latest/develop/programmability/lua-api/#redis.debug)
---@param x any
function redis.debug(x) end

--- Switches to effects replication.
---
--- [Reference](https://redis.io/docs/latest/develop/programmability/lua-api/#redis.replicate_commands)
---@deprecated Default since Redis 7.0; no longer needed.
function redis.replicate_commands() end

--- Registers a function (only available inside FUNCTION LOAD, not EVAL).
---
--- Positional form:
--- ```lua
--- redis.register_function('myfunc', function(keys, args) return 'hello' end)
--- ```
---
--- Named-arguments form:
--- ```lua
--- redis.register_function{
---   function_name = 'myfunc',
---   callback = function(keys, args) return 'hello' end,
---   flags = {'no-writes'},
---   description = 'My function',
--- }
--- ```
---
--- [Reference](https://redis.io/docs/latest/develop/programmability/lua-api/#redis.register_function)
---@param name_or_opts string|redis.RegisterFunctionOptions
---@param callback? fun(keys: string[], args: string[]): any
function redis.register_function(name_or_opts, callback) end

-- Log level constants --------------------------------------------------------

---@type integer
redis.LOG_DEBUG = 0
---@type integer
redis.LOG_VERBOSE = 1
---@type integer
redis.LOG_NOTICE = 2
---@type integer
redis.LOG_WARNING = 3

-- Replication mode constants -------------------------------------------------

--- Replicate to both AOF and replicas (default).
---@type integer
redis.REPL_ALL = 0
--- Replicate to AOF only.
---@type integer
redis.REPL_AOF = 0
--- Replicate to replicas only.
---@type integer
redis.REPL_REPLICA = 0
--- Alias for `REPL_REPLICA`.
---@type integer
redis.REPL_SLAVE = 0
--- Do not replicate at all.
---@type integer
redis.REPL_NONE = 0

-- Version info ---------------------------------------------------------------

--- Current Redis server version string (e.g. `"7.2.4"`).
---@type string
redis.REDIS_VERSION = ""

--- Current Redis server version as a hex number `0x00MMmmPP`.
---@type integer
redis.REDIS_VERSION_NUM = 0
