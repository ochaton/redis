# LuaCATS: Redis

Type definitions for the
[Redis Lua scripting API][redis-lua] —
used inside `EVAL`, `EVALSHA`, and `FUNCTION LOAD` commands.

Provides autocomplete, hover docs, and type checking for the
[Lua Language Server][lls] (sumneko).

[redis-lua]: https://redis.io/docs/latest/develop/programmability/lua-api/
[lls]: https://github.com/LuaLS/lua-language-server

## What's included

| Module         | Description                        |
| -------------- | ---------------------------------- |
| `redis`        | call, pcall, log, ACL, replication |
| `KEYS`/`ARGV`  | global tables for EVAL/EVALSHA     |
| `cjson`        | JSON encode/decode ([lua-cjson])   |
| `cmsgpack`     | MessagePack ([lua-cmsgpack])       |
| `struct`       | C struct packing ([lua-struct])    |
| `bit`          | bitwise ops ([LuaJIT BitOp])       |

[lua-cjson]: https://www.kyne.com.au/~mark/software/lua-cjson-manual.html
[lua-cmsgpack]: https://github.com/antirez/lua-cmsgpack
[lua-struct]: http://www.inf.puc-rio.br/~roberto/struct/
[LuaJIT BitOp]: https://bitop.luajit.org/api.html

## Install via Addon Manager

> Coming soon — pending registration in [LLS-Addons](https://github.com/LuaLS/LLS-Addons).

Once registered, the addon will be auto-suggested when the
language server detects `redis.call` in your Lua files.

## Manual install

Clone this repository and add it to your `.luarc.json`:

```json
{
  "workspace": {
    "userThirdParty": [
      "/path/to/parent/directory"
    ]
  }
}
```

Or reference the `library/` directory directly:

```json
{
  "workspace": {
    "library": [
      "/path/to/LuaCATS-redis/library"
    ]
  }
}
```

## Contributing

Contributions are welcome! If you notice missing functions,
incorrect signatures, or want to improve documentation,
please open an issue or PR.

## License

MIT
