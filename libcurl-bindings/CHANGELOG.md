# Revision history for libcurl-bindings

## 0.1.0.0 -- unreleased

* First release. Bindings to libcurl, generated from the curl 8.19.0 headers.
  The nix function `lib.withCurl` makes an overlay that generates them from
  the headers of a curl you pick, 8.18.0 or newer.
* `struct sockaddr` and `fd_set` are plain bytes, `Curl.Bindings.LibC.Sockaddr`
  and `Curl.Bindings.LibC.Fd_set`, so the bindings are the same on x86_64 and
  aarch64, Linux and macOS.
