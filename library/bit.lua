---@meta bit

--- The `bit` library is bundled with the Redis Lua interpreter for
--- bitwise operations on 32-bit integers (LuaJIT `bit` compatible API).
---
--- [Redis Lua API — bit](https://redis.io/docs/latest/develop/programmability/lua-api/#bit-library)
--- [LuaJIT BitOp](https://bitop.luajit.org/api.html)
---@class bit
bit = {}

--- Normalize a number to the numeric range for bit operations
--- and return it as a signed 32-bit integer.
---@param x number
---@return integer
function bit.tobit(x) end

--- Convert a number to a hex string. The number of hex digits is given by
--- `n` (default 8). Positive `n` gives lowercase, negative gives uppercase.
---
--- ```lua
--- bit.tohex(0xDEAD)       -- "0000dead"
--- bit.tohex(0xDEAD, 4)    -- "dead"
--- bit.tohex(0xDEAD, -4)   -- "DEAD"
--- ```
---@param x integer
---@param n? integer Number of hex digits (default 8)
---@return string
function bit.tohex(x, n) end

--- Bitwise NOT (one's complement).
---@param x integer
---@return integer
function bit.bnot(x) end

--- Bitwise OR of all arguments.
---@param x integer
---@param ... integer
---@return integer
function bit.bor(x, ...) end

--- Bitwise AND of all arguments.
---@param x integer
---@param ... integer
---@return integer
function bit.band(x, ...) end

--- Bitwise XOR of all arguments.
---@param x integer
---@param ... integer
---@return integer
function bit.bxor(x, ...) end

--- Bitwise logical left shift.
---@param x integer Value to shift
---@param n integer Number of bits (masked to [0..31])
---@return integer
function bit.lshift(x, n) end

--- Bitwise logical right shift.
---@param x integer Value to shift
---@param n integer Number of bits (masked to [0..31])
---@return integer
function bit.rshift(x, n) end

--- Bitwise arithmetic right shift (sign bit is extended).
---@param x integer Value to shift
---@param n integer Number of bits (masked to [0..31])
---@return integer
function bit.arshift(x, n) end

--- Bitwise left rotation.
---@param x integer Value to rotate
---@param n integer Number of bits (masked to [0..31])
---@return integer
function bit.rol(x, n) end

--- Bitwise right rotation.
---@param x integer Value to rotate
---@param n integer Number of bits (masked to [0..31])
---@return integer
function bit.ror(x, n) end

--- Swap bytes of a 32-bit integer (endian conversion).
---@param x integer
---@return integer
function bit.bswap(x) end
