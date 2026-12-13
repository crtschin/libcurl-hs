# Revision history for libcurl-settings

## 0.1.0.0 -- unreleased

* The settings modules of libcurl-hs, such as `Curl.HTTP` and `Curl.TLS`,
  moved to this new package.
* `Transfer` describes how to read a response body: into memory, as a fold,
  or into a file. Combine transfers with `<*>`.
* `OnChunk` describes what each step of a fold reads from a chunk.
* `chunks` uploads a lazy list of `ByteString`s. HTTP/1.1 sends this upload
  with chunked encoding.
