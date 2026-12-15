# Revision history for libcurl-hs

## 0.1.0.0 -- unreleased

* A high-level client over libcurl, with requests as plain values and
  concurrent sessions.
* A URL with a scheme that curl does not support fails with
  `CURLE_UNSUPPORTED_PROTOCOL`. Other unparseable URLs still fail with
  `CURLE_URL_MALFORMAT`.
* HTTP requests keep no cookies by default, even across the redirects of
  one request. To keep them, add `Cookie.jar mempty` to a request or to a
  runner's defaults.
* The settings modules, such as `Curl.HTTP`, `Curl.TLS` and `Curl.Auth`,
  now come from the new libcurl-settings package. Imports need no change.
* `fetchWith` folds the body as it arrives with a `Transfer`, such as
  `foldChunks`, `foldWith`, `toStrictUpTo` or `toFile`. Combine several
  with `<*>`. A fold can stop the transfer early.
* `chunks` uploads a lazy list of `ByteString`s, chunked over HTTP/1.1. An
  exception while forcing the list fails the fetch with that exception.
