---@meta struct

--- The `struct` library is bundled with the Redis Lua interpreter for
--- packing and unpacking C-like structures from/to binary strings.
---
--- [Redis Lua API — struct](https://redis.io/docs/latest/develop/programmability/lua-api/#struct-library)
--- [Lua struct library](http://www.inf.puc-rio.br/~roberto/struct/)
---
--- ## Format codes
---
--- | Code | Description |
--- |------|-------------|
--- | `>` | Big-endian (network byte order) |
--- | `<` | Little-endian |
--- | `!n` | Alignment to `n` bytes |
--- | `x` | Padding byte |
--- | `b` / `B` | Signed/unsigned byte |
--- | `h` / `H` | Signed/unsigned short (native size) |
--- | `l` / `L` | Signed/unsigned long (native size) |
--- | `in` / `In` | Signed/unsigned int with `n` bytes |
--- | `f` | Float |
--- | `d` | Double |
--- | `cn` | Fixed-size char array of `n` bytes |
--- | `s` | NUL-terminated string |
---@class struct
struct = {}

--- Pack values into a binary string according to the format.
---
--- ```lua
--- local bin = struct.pack('>HH', 0xDEAD, 0xBEEF)
--- ```
---@param format string Format string
---@param ... any Values to pack
---@return string packed Binary string
function struct.pack(format, ...) end

--- Unpack values from a binary string according to the format.
--- Returns the unpacked values followed by the index of the next unread byte.
---
--- ```lua
--- local a, b, pos = struct.unpack('>HH', bin)
--- ```
---@param format string Format string
---@param data string Binary string to unpack
---@param offset? integer Starting position (default 1)
---@return any ... Unpacked values, followed by the next read position
function struct.unpack(format, data, offset) end

--- Returns the size (in bytes) that `struct.pack` would produce for the
--- given format (with no variable-length strings).
---@param format string Format string
---@return integer size
function struct.size(format) end
