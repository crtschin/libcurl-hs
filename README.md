# libcurl Haskell library

This repository contains Haskell libraries over curl's libcurl C API, from the
generated bindings up to a high-level client:

- `libcurl-bindings` holds bindings generated using hs-bindgen from libcurl.
- `libcurl-low` wraps them in checked, typed calls, and binds the variadic
  functions that they leave out.
- `libcurl-hs` is the high-level client.

## `libcurl-bindings`

The bindings come from hs-bindgen plus some custom codegen, run against the
headers of `curl@8.19.0`. As they're generated from that version, a libcurl from
another release may not match them exactly.

Run `just generate` to regenerate them.

## `libcurl-hs`

High-level package for calling libcurl in a somewhat ergonomic fashion.
Supports composing libcurl settings into requests and transfer policies. Also
supports lightweight concurrent downloads using green threads over curl's multi
interface. A minimal program looks like the following:

```haskell
{-# LANGUAGE OverloadedRecordDot #-}
{-# LANGUAGE OverloadedStrings #-}

import Curl
import Curl.HTTP qualified as HTTP
import Curl.Session qualified as Session
import Curl.URL qualified as URL

main :: IO ()
main = Session.with Session.defaultConfig $ \s -> do
  u <- URL.parse "https://example.com"
  r <- fetch s (HTTP.get u <> timeout 10)
  print (r.code, r.body)
```

`libcurl-examples/cookbook/library.lhs` has a recipe for each common task,
from JSON and forms to TLS, WebSockets, FTP and mail.
