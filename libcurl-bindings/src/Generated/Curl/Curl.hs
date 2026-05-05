{-# LANGUAGE CApiFFI #-}
{-# LANGUAGE DataKinds #-}
{-# LANGUAGE DeriveGeneric #-}
{-# LANGUAGE DerivingStrategies #-}
{-# LANGUAGE DerivingVia #-}
{-# LANGUAGE EmptyDataDecls #-}
{-# LANGUAGE ExplicitForAll #-}
{-# LANGUAGE FlexibleContexts #-}
{-# LANGUAGE FlexibleInstances #-}
{-# LANGUAGE GeneralizedNewtypeDeriving #-}
{-# LANGUAGE MagicHash #-}
{-# LANGUAGE MultiParamTypeClasses #-}
{-# LANGUAGE PatternSynonyms #-}
{-# LANGUAGE StandaloneDeriving #-}
{-# LANGUAGE TypeApplications #-}
{-# LANGUAGE TypeFamilies #-}
{-# LANGUAGE TypeOperators #-}
{-# LANGUAGE UnboxedTuples #-}
{-# LANGUAGE UndecidableInstances #-}

module Generated.Curl.Curl
    ( Generated.Curl.Curl.Sa_family_t(..)
    , Generated.Curl.Curl.Sockaddr(..)
    , Generated.Curl.Curl.CURL_TYPEOF_CURL_OFF_T(..)
    , Generated.Curl.Curl.Curl_off_t(..)
    , Generated.Curl.Curl.CURLcode(..)
    , pattern Generated.Curl.Curl.CURLE_OK
    , pattern Generated.Curl.Curl.CURLE_UNSUPPORTED_PROTOCOL
    , pattern Generated.Curl.Curl.CURLE_FAILED_INIT
    , pattern Generated.Curl.Curl.CURLE_URL_MALFORMAT
    , pattern Generated.Curl.Curl.CURLE_NOT_BUILT_IN
    , pattern Generated.Curl.Curl.CURLE_COULDNT_RESOLVE_PROXY
    , pattern Generated.Curl.Curl.CURLE_COULDNT_RESOLVE_HOST
    , pattern Generated.Curl.Curl.CURLE_COULDNT_CONNECT
    , pattern Generated.Curl.Curl.CURLE_WEIRD_SERVER_REPLY
    , pattern Generated.Curl.Curl.CURLE_REMOTE_ACCESS_DENIED
    , pattern Generated.Curl.Curl.CURLE_FTP_ACCEPT_FAILED
    , pattern Generated.Curl.Curl.CURLE_FTP_WEIRD_PASS_REPLY
    , pattern Generated.Curl.Curl.CURLE_FTP_ACCEPT_TIMEOUT
    , pattern Generated.Curl.Curl.CURLE_FTP_WEIRD_PASV_REPLY
    , pattern Generated.Curl.Curl.CURLE_FTP_WEIRD_227_FORMAT
    , pattern Generated.Curl.Curl.CURLE_FTP_CANT_GET_HOST
    , pattern Generated.Curl.Curl.CURLE_HTTP2
    , pattern Generated.Curl.Curl.CURLE_FTP_COULDNT_SET_TYPE
    , pattern Generated.Curl.Curl.CURLE_PARTIAL_FILE
    , pattern Generated.Curl.Curl.CURLE_FTP_COULDNT_RETR_FILE
    , pattern Generated.Curl.Curl.CURLE_OBSOLETE20
    , pattern Generated.Curl.Curl.CURLE_QUOTE_ERROR
    , pattern Generated.Curl.Curl.CURLE_HTTP_RETURNED_ERROR
    , pattern Generated.Curl.Curl.CURLE_WRITE_ERROR
    , pattern Generated.Curl.Curl.CURLE_OBSOLETE24
    , pattern Generated.Curl.Curl.CURLE_UPLOAD_FAILED
    , pattern Generated.Curl.Curl.CURLE_READ_ERROR
    , pattern Generated.Curl.Curl.CURLE_OUT_OF_MEMORY
    , pattern Generated.Curl.Curl.CURLE_OPERATION_TIMEDOUT
    , pattern Generated.Curl.Curl.CURLE_OBSOLETE29
    , pattern Generated.Curl.Curl.CURLE_FTP_PORT_FAILED
    , pattern Generated.Curl.Curl.CURLE_FTP_COULDNT_USE_REST
    , pattern Generated.Curl.Curl.CURLE_OBSOLETE32
    , pattern Generated.Curl.Curl.CURLE_RANGE_ERROR
    , pattern Generated.Curl.Curl.CURLE_OBSOLETE34
    , pattern Generated.Curl.Curl.CURLE_SSL_CONNECT_ERROR
    , pattern Generated.Curl.Curl.CURLE_BAD_DOWNLOAD_RESUME
    , pattern Generated.Curl.Curl.CURLE_FILE_COULDNT_READ_FILE
    , pattern Generated.Curl.Curl.CURLE_LDAP_CANNOT_BIND
    , pattern Generated.Curl.Curl.CURLE_LDAP_SEARCH_FAILED
    , pattern Generated.Curl.Curl.CURLE_OBSOLETE40
    , pattern Generated.Curl.Curl.CURLE_OBSOLETE41
    , pattern Generated.Curl.Curl.CURLE_ABORTED_BY_CALLBACK
    , pattern Generated.Curl.Curl.CURLE_BAD_FUNCTION_ARGUMENT
    , pattern Generated.Curl.Curl.CURLE_OBSOLETE44
    , pattern Generated.Curl.Curl.CURLE_INTERFACE_FAILED
    , pattern Generated.Curl.Curl.CURLE_OBSOLETE46
    , pattern Generated.Curl.Curl.CURLE_TOO_MANY_REDIRECTS
    , pattern Generated.Curl.Curl.CURLE_UNKNOWN_OPTION
    , pattern Generated.Curl.Curl.CURLE_SETOPT_OPTION_SYNTAX
    , pattern Generated.Curl.Curl.CURLE_OBSOLETE50
    , pattern Generated.Curl.Curl.CURLE_OBSOLETE51
    , pattern Generated.Curl.Curl.CURLE_GOT_NOTHING
    , pattern Generated.Curl.Curl.CURLE_SSL_ENGINE_NOTFOUND
    , pattern Generated.Curl.Curl.CURLE_SSL_ENGINE_SETFAILED
    , pattern Generated.Curl.Curl.CURLE_SEND_ERROR
    , pattern Generated.Curl.Curl.CURLE_RECV_ERROR
    , pattern Generated.Curl.Curl.CURLE_OBSOLETE57
    , pattern Generated.Curl.Curl.CURLE_SSL_CERTPROBLEM
    , pattern Generated.Curl.Curl.CURLE_SSL_CIPHER
    , pattern Generated.Curl.Curl.CURLE_PEER_FAILED_VERIFICATION
    , pattern Generated.Curl.Curl.CURLE_BAD_CONTENT_ENCODING
    , pattern Generated.Curl.Curl.CURLE_OBSOLETE62
    , pattern Generated.Curl.Curl.CURLE_FILESIZE_EXCEEDED
    , pattern Generated.Curl.Curl.CURLE_USE_SSL_FAILED
    , pattern Generated.Curl.Curl.CURLE_SEND_FAIL_REWIND
    , pattern Generated.Curl.Curl.CURLE_SSL_ENGINE_INITFAILED
    , pattern Generated.Curl.Curl.CURLE_LOGIN_DENIED
    , pattern Generated.Curl.Curl.CURLE_TFTP_NOTFOUND
    , pattern Generated.Curl.Curl.CURLE_TFTP_PERM
    , pattern Generated.Curl.Curl.CURLE_REMOTE_DISK_FULL
    , pattern Generated.Curl.Curl.CURLE_TFTP_ILLEGAL
    , pattern Generated.Curl.Curl.CURLE_TFTP_UNKNOWNID
    , pattern Generated.Curl.Curl.CURLE_REMOTE_FILE_EXISTS
    , pattern Generated.Curl.Curl.CURLE_TFTP_NOSUCHUSER
    , pattern Generated.Curl.Curl.CURLE_OBSOLETE75
    , pattern Generated.Curl.Curl.CURLE_OBSOLETE76
    , pattern Generated.Curl.Curl.CURLE_SSL_CACERT_BADFILE
    , pattern Generated.Curl.Curl.CURLE_REMOTE_FILE_NOT_FOUND
    , pattern Generated.Curl.Curl.CURLE_SSH
    , pattern Generated.Curl.Curl.CURLE_SSL_SHUTDOWN_FAILED
    , pattern Generated.Curl.Curl.CURLE_AGAIN
    , pattern Generated.Curl.Curl.CURLE_SSL_CRL_BADFILE
    , pattern Generated.Curl.Curl.CURLE_SSL_ISSUER_ERROR
    , pattern Generated.Curl.Curl.CURLE_FTP_PRET_FAILED
    , pattern Generated.Curl.Curl.CURLE_RTSP_CSEQ_ERROR
    , pattern Generated.Curl.Curl.CURLE_RTSP_SESSION_ERROR
    , pattern Generated.Curl.Curl.CURLE_FTP_BAD_FILE_LIST
    , pattern Generated.Curl.Curl.CURLE_CHUNK_FAILED
    , pattern Generated.Curl.Curl.CURLE_NO_CONNECTION_AVAILABLE
    , pattern Generated.Curl.Curl.CURLE_SSL_PINNEDPUBKEYNOTMATCH
    , pattern Generated.Curl.Curl.CURLE_SSL_INVALIDCERTSTATUS
    , pattern Generated.Curl.Curl.CURLE_HTTP2_STREAM
    , pattern Generated.Curl.Curl.CURLE_RECURSIVE_API_CALL
    , pattern Generated.Curl.Curl.CURLE_AUTH_ERROR
    , pattern Generated.Curl.Curl.CURLE_HTTP3
    , pattern Generated.Curl.Curl.CURLE_QUIC_CONNECT_ERROR
    , pattern Generated.Curl.Curl.CURLE_PROXY
    , pattern Generated.Curl.Curl.CURLE_SSL_CLIENTCERT
    , pattern Generated.Curl.Curl.CURLE_UNRECOVERABLE_POLL
    , pattern Generated.Curl.Curl.CURLE_TOO_LARGE
    , pattern Generated.Curl.Curl.CURLE_ECH_REQUIRED
    , pattern Generated.Curl.Curl.CURL_LAST
    , Generated.Curl.Curl.CURLoption(..)
    , pattern Generated.Curl.Curl.CURLOPT_WRITEDATA
    , pattern Generated.Curl.Curl.CURLOPT_URL
    , pattern Generated.Curl.Curl.CURLOPT_PORT
    , pattern Generated.Curl.Curl.CURLOPT_PROXY
    , pattern Generated.Curl.Curl.CURLOPT_USERPWD
    , pattern Generated.Curl.Curl.CURLOPT_PROXYUSERPWD
    , pattern Generated.Curl.Curl.CURLOPT_RANGE
    , pattern Generated.Curl.Curl.CURLOPT_READDATA
    , pattern Generated.Curl.Curl.CURLOPT_ERRORBUFFER
    , pattern Generated.Curl.Curl.CURLOPT_WRITEFUNCTION
    , pattern Generated.Curl.Curl.CURLOPT_READFUNCTION
    , pattern Generated.Curl.Curl.CURLOPT_TIMEOUT
    , pattern Generated.Curl.Curl.CURLOPT_INFILESIZE
    , pattern Generated.Curl.Curl.CURLOPT_POSTFIELDS
    , pattern Generated.Curl.Curl.CURLOPT_REFERER
    , pattern Generated.Curl.Curl.CURLOPT_FTPPORT
    , pattern Generated.Curl.Curl.CURLOPT_USERAGENT
    , pattern Generated.Curl.Curl.CURLOPT_LOW_SPEED_LIMIT
    , pattern Generated.Curl.Curl.CURLOPT_LOW_SPEED_TIME
    , pattern Generated.Curl.Curl.CURLOPT_RESUME_FROM
    , pattern Generated.Curl.Curl.CURLOPT_COOKIE
    , pattern Generated.Curl.Curl.CURLOPT_HTTPHEADER
    , pattern Generated.Curl.Curl.CURLOPT_HTTPPOST
    , pattern Generated.Curl.Curl.CURLOPT_SSLCERT
    , pattern Generated.Curl.Curl.CURLOPT_KEYPASSWD
    , pattern Generated.Curl.Curl.CURLOPT_CRLF
    , pattern Generated.Curl.Curl.CURLOPT_QUOTE
    , pattern Generated.Curl.Curl.CURLOPT_HEADERDATA
    , pattern Generated.Curl.Curl.CURLOPT_COOKIEFILE
    , pattern Generated.Curl.Curl.CURLOPT_SSLVERSION
    , pattern Generated.Curl.Curl.CURLOPT_TIMECONDITION
    , pattern Generated.Curl.Curl.CURLOPT_TIMEVALUE
    , pattern Generated.Curl.Curl.CURLOPT_CUSTOMREQUEST
    , pattern Generated.Curl.Curl.CURLOPT_STDERR
    , pattern Generated.Curl.Curl.CURLOPT_POSTQUOTE
    , pattern Generated.Curl.Curl.CURLOPT_VERBOSE
    , pattern Generated.Curl.Curl.CURLOPT_HEADER
    , pattern Generated.Curl.Curl.CURLOPT_NOPROGRESS
    , pattern Generated.Curl.Curl.CURLOPT_NOBODY
    , pattern Generated.Curl.Curl.CURLOPT_FAILONERROR
    , pattern Generated.Curl.Curl.CURLOPT_UPLOAD
    , pattern Generated.Curl.Curl.CURLOPT_POST
    , pattern Generated.Curl.Curl.CURLOPT_DIRLISTONLY
    , pattern Generated.Curl.Curl.CURLOPT_APPEND
    , pattern Generated.Curl.Curl.CURLOPT_NETRC
    , pattern Generated.Curl.Curl.CURLOPT_FOLLOWLOCATION
    , pattern Generated.Curl.Curl.CURLOPT_TRANSFERTEXT
    , pattern Generated.Curl.Curl.CURLOPT_PUT
    , pattern Generated.Curl.Curl.CURLOPT_PROGRESSFUNCTION
    , pattern Generated.Curl.Curl.CURLOPT_XFERINFODATA
    , pattern Generated.Curl.Curl.CURLOPT_AUTOREFERER
    , pattern Generated.Curl.Curl.CURLOPT_PROXYPORT
    , pattern Generated.Curl.Curl.CURLOPT_POSTFIELDSIZE
    , pattern Generated.Curl.Curl.CURLOPT_HTTPPROXYTUNNEL
    , pattern Generated.Curl.Curl.CURLOPT_INTERFACE
    , pattern Generated.Curl.Curl.CURLOPT_KRBLEVEL
    , pattern Generated.Curl.Curl.CURLOPT_SSL_VERIFYPEER
    , pattern Generated.Curl.Curl.CURLOPT_CAINFO
    , pattern Generated.Curl.Curl.CURLOPT_MAXREDIRS
    , pattern Generated.Curl.Curl.CURLOPT_FILETIME
    , pattern Generated.Curl.Curl.CURLOPT_TELNETOPTIONS
    , pattern Generated.Curl.Curl.CURLOPT_MAXCONNECTS
    , pattern Generated.Curl.Curl.CURLOPT_FRESH_CONNECT
    , pattern Generated.Curl.Curl.CURLOPT_FORBID_REUSE
    , pattern Generated.Curl.Curl.CURLOPT_RANDOM_FILE
    , pattern Generated.Curl.Curl.CURLOPT_EGDSOCKET
    , pattern Generated.Curl.Curl.CURLOPT_CONNECTTIMEOUT
    , pattern Generated.Curl.Curl.CURLOPT_HEADERFUNCTION
    , pattern Generated.Curl.Curl.CURLOPT_HTTPGET
    , pattern Generated.Curl.Curl.CURLOPT_SSL_VERIFYHOST
    , pattern Generated.Curl.Curl.CURLOPT_COOKIEJAR
    , pattern Generated.Curl.Curl.CURLOPT_SSL_CIPHER_LIST
    , pattern Generated.Curl.Curl.CURLOPT_HTTP_VERSION
    , pattern Generated.Curl.Curl.CURLOPT_FTP_USE_EPSV
    , pattern Generated.Curl.Curl.CURLOPT_SSLCERTTYPE
    , pattern Generated.Curl.Curl.CURLOPT_SSLKEY
    , pattern Generated.Curl.Curl.CURLOPT_SSLKEYTYPE
    , pattern Generated.Curl.Curl.CURLOPT_SSLENGINE
    , pattern Generated.Curl.Curl.CURLOPT_SSLENGINE_DEFAULT
    , pattern Generated.Curl.Curl.CURLOPT_DNS_USE_GLOBAL_CACHE
    , pattern Generated.Curl.Curl.CURLOPT_DNS_CACHE_TIMEOUT
    , pattern Generated.Curl.Curl.CURLOPT_PREQUOTE
    , pattern Generated.Curl.Curl.CURLOPT_DEBUGFUNCTION
    , pattern Generated.Curl.Curl.CURLOPT_DEBUGDATA
    , pattern Generated.Curl.Curl.CURLOPT_COOKIESESSION
    , pattern Generated.Curl.Curl.CURLOPT_CAPATH
    , pattern Generated.Curl.Curl.CURLOPT_BUFFERSIZE
    , pattern Generated.Curl.Curl.CURLOPT_NOSIGNAL
    , pattern Generated.Curl.Curl.CURLOPT_SHARE
    , pattern Generated.Curl.Curl.CURLOPT_PROXYTYPE
    , pattern Generated.Curl.Curl.CURLOPT_ACCEPT_ENCODING
    , pattern Generated.Curl.Curl.CURLOPT_PRIVATE
    , pattern Generated.Curl.Curl.CURLOPT_HTTP200ALIASES
    , pattern Generated.Curl.Curl.CURLOPT_UNRESTRICTED_AUTH
    , pattern Generated.Curl.Curl.CURLOPT_FTP_USE_EPRT
    , pattern Generated.Curl.Curl.CURLOPT_HTTPAUTH
    , pattern Generated.Curl.Curl.CURLOPT_SSL_CTX_FUNCTION
    , pattern Generated.Curl.Curl.CURLOPT_SSL_CTX_DATA
    , pattern Generated.Curl.Curl.CURLOPT_FTP_CREATE_MISSING_DIRS
    , pattern Generated.Curl.Curl.CURLOPT_PROXYAUTH
    , pattern Generated.Curl.Curl.CURLOPT_SERVER_RESPONSE_TIMEOUT
    , pattern Generated.Curl.Curl.CURLOPT_IPRESOLVE
    , pattern Generated.Curl.Curl.CURLOPT_MAXFILESIZE
    , pattern Generated.Curl.Curl.CURLOPT_INFILESIZE_LARGE
    , pattern Generated.Curl.Curl.CURLOPT_RESUME_FROM_LARGE
    , pattern Generated.Curl.Curl.CURLOPT_MAXFILESIZE_LARGE
    , pattern Generated.Curl.Curl.CURLOPT_NETRC_FILE
    , pattern Generated.Curl.Curl.CURLOPT_USE_SSL
    , pattern Generated.Curl.Curl.CURLOPT_POSTFIELDSIZE_LARGE
    , pattern Generated.Curl.Curl.CURLOPT_TCP_NODELAY
    , pattern Generated.Curl.Curl.CURLOPT_FTPSSLAUTH
    , pattern Generated.Curl.Curl.CURLOPT_IOCTLFUNCTION
    , pattern Generated.Curl.Curl.CURLOPT_IOCTLDATA
    , pattern Generated.Curl.Curl.CURLOPT_FTP_ACCOUNT
    , pattern Generated.Curl.Curl.CURLOPT_COOKIELIST
    , pattern Generated.Curl.Curl.CURLOPT_IGNORE_CONTENT_LENGTH
    , pattern Generated.Curl.Curl.CURLOPT_FTP_SKIP_PASV_IP
    , pattern Generated.Curl.Curl.CURLOPT_FTP_FILEMETHOD
    , pattern Generated.Curl.Curl.CURLOPT_LOCALPORT
    , pattern Generated.Curl.Curl.CURLOPT_LOCALPORTRANGE
    , pattern Generated.Curl.Curl.CURLOPT_CONNECT_ONLY
    , pattern Generated.Curl.Curl.CURLOPT_CONV_FROM_NETWORK_FUNCTION
    , pattern Generated.Curl.Curl.CURLOPT_CONV_TO_NETWORK_FUNCTION
    , pattern Generated.Curl.Curl.CURLOPT_CONV_FROM_UTF8_FUNCTION
    , pattern Generated.Curl.Curl.CURLOPT_MAX_SEND_SPEED_LARGE
    , pattern Generated.Curl.Curl.CURLOPT_MAX_RECV_SPEED_LARGE
    , pattern Generated.Curl.Curl.CURLOPT_FTP_ALTERNATIVE_TO_USER
    , pattern Generated.Curl.Curl.CURLOPT_SOCKOPTFUNCTION
    , pattern Generated.Curl.Curl.CURLOPT_SOCKOPTDATA
    , pattern Generated.Curl.Curl.CURLOPT_SSL_SESSIONID_CACHE
    , pattern Generated.Curl.Curl.CURLOPT_SSH_AUTH_TYPES
    , pattern Generated.Curl.Curl.CURLOPT_SSH_PUBLIC_KEYFILE
    , pattern Generated.Curl.Curl.CURLOPT_SSH_PRIVATE_KEYFILE
    , pattern Generated.Curl.Curl.CURLOPT_FTP_SSL_CCC
    , pattern Generated.Curl.Curl.CURLOPT_TIMEOUT_MS
    , pattern Generated.Curl.Curl.CURLOPT_CONNECTTIMEOUT_MS
    , pattern Generated.Curl.Curl.CURLOPT_HTTP_TRANSFER_DECODING
    , pattern Generated.Curl.Curl.CURLOPT_HTTP_CONTENT_DECODING
    , pattern Generated.Curl.Curl.CURLOPT_NEW_FILE_PERMS
    , pattern Generated.Curl.Curl.CURLOPT_NEW_DIRECTORY_PERMS
    , pattern Generated.Curl.Curl.CURLOPT_POSTREDIR
    , pattern Generated.Curl.Curl.CURLOPT_SSH_HOST_PUBLIC_KEY_MD5
    , pattern Generated.Curl.Curl.CURLOPT_OPENSOCKETFUNCTION
    , pattern Generated.Curl.Curl.CURLOPT_OPENSOCKETDATA
    , pattern Generated.Curl.Curl.CURLOPT_COPYPOSTFIELDS
    , pattern Generated.Curl.Curl.CURLOPT_PROXY_TRANSFER_MODE
    , pattern Generated.Curl.Curl.CURLOPT_SEEKFUNCTION
    , pattern Generated.Curl.Curl.CURLOPT_SEEKDATA
    , pattern Generated.Curl.Curl.CURLOPT_CRLFILE
    , pattern Generated.Curl.Curl.CURLOPT_ISSUERCERT
    , pattern Generated.Curl.Curl.CURLOPT_ADDRESS_SCOPE
    , pattern Generated.Curl.Curl.CURLOPT_CERTINFO
    , pattern Generated.Curl.Curl.CURLOPT_USERNAME
    , pattern Generated.Curl.Curl.CURLOPT_PASSWORD
    , pattern Generated.Curl.Curl.CURLOPT_PROXYUSERNAME
    , pattern Generated.Curl.Curl.CURLOPT_PROXYPASSWORD
    , pattern Generated.Curl.Curl.CURLOPT_NOPROXY
    , pattern Generated.Curl.Curl.CURLOPT_TFTP_BLKSIZE
    , pattern Generated.Curl.Curl.CURLOPT_SOCKS5_GSSAPI_SERVICE
    , pattern Generated.Curl.Curl.CURLOPT_SOCKS5_GSSAPI_NEC
    , pattern Generated.Curl.Curl.CURLOPT_PROTOCOLS
    , pattern Generated.Curl.Curl.CURLOPT_REDIR_PROTOCOLS
    , pattern Generated.Curl.Curl.CURLOPT_SSH_KNOWNHOSTS
    , pattern Generated.Curl.Curl.CURLOPT_SSH_KEYFUNCTION
    , pattern Generated.Curl.Curl.CURLOPT_SSH_KEYDATA
    , pattern Generated.Curl.Curl.CURLOPT_MAIL_FROM
    , pattern Generated.Curl.Curl.CURLOPT_MAIL_RCPT
    , pattern Generated.Curl.Curl.CURLOPT_FTP_USE_PRET
    , pattern Generated.Curl.Curl.CURLOPT_RTSP_REQUEST
    , pattern Generated.Curl.Curl.CURLOPT_RTSP_SESSION_ID
    , pattern Generated.Curl.Curl.CURLOPT_RTSP_STREAM_URI
    , pattern Generated.Curl.Curl.CURLOPT_RTSP_TRANSPORT
    , pattern Generated.Curl.Curl.CURLOPT_RTSP_CLIENT_CSEQ
    , pattern Generated.Curl.Curl.CURLOPT_RTSP_SERVER_CSEQ
    , pattern Generated.Curl.Curl.CURLOPT_INTERLEAVEDATA
    , pattern Generated.Curl.Curl.CURLOPT_INTERLEAVEFUNCTION
    , pattern Generated.Curl.Curl.CURLOPT_WILDCARDMATCH
    , pattern Generated.Curl.Curl.CURLOPT_CHUNK_BGN_FUNCTION
    , pattern Generated.Curl.Curl.CURLOPT_CHUNK_END_FUNCTION
    , pattern Generated.Curl.Curl.CURLOPT_FNMATCH_FUNCTION
    , pattern Generated.Curl.Curl.CURLOPT_CHUNK_DATA
    , pattern Generated.Curl.Curl.CURLOPT_FNMATCH_DATA
    , pattern Generated.Curl.Curl.CURLOPT_RESOLVE
    , pattern Generated.Curl.Curl.CURLOPT_TLSAUTH_USERNAME
    , pattern Generated.Curl.Curl.CURLOPT_TLSAUTH_PASSWORD
    , pattern Generated.Curl.Curl.CURLOPT_TLSAUTH_TYPE
    , pattern Generated.Curl.Curl.CURLOPT_TRANSFER_ENCODING
    , pattern Generated.Curl.Curl.CURLOPT_CLOSESOCKETFUNCTION
    , pattern Generated.Curl.Curl.CURLOPT_CLOSESOCKETDATA
    , pattern Generated.Curl.Curl.CURLOPT_GSSAPI_DELEGATION
    , pattern Generated.Curl.Curl.CURLOPT_DNS_SERVERS
    , pattern Generated.Curl.Curl.CURLOPT_ACCEPTTIMEOUT_MS
    , pattern Generated.Curl.Curl.CURLOPT_TCP_KEEPALIVE
    , pattern Generated.Curl.Curl.CURLOPT_TCP_KEEPIDLE
    , pattern Generated.Curl.Curl.CURLOPT_TCP_KEEPINTVL
    , pattern Generated.Curl.Curl.CURLOPT_SSL_OPTIONS
    , pattern Generated.Curl.Curl.CURLOPT_MAIL_AUTH
    , pattern Generated.Curl.Curl.CURLOPT_SASL_IR
    , pattern Generated.Curl.Curl.CURLOPT_XFERINFOFUNCTION
    , pattern Generated.Curl.Curl.CURLOPT_XOAUTH2_BEARER
    , pattern Generated.Curl.Curl.CURLOPT_DNS_INTERFACE
    , pattern Generated.Curl.Curl.CURLOPT_DNS_LOCAL_IP4
    , pattern Generated.Curl.Curl.CURLOPT_DNS_LOCAL_IP6
    , pattern Generated.Curl.Curl.CURLOPT_LOGIN_OPTIONS
    , pattern Generated.Curl.Curl.CURLOPT_SSL_ENABLE_NPN
    , pattern Generated.Curl.Curl.CURLOPT_SSL_ENABLE_ALPN
    , pattern Generated.Curl.Curl.CURLOPT_EXPECT_100_TIMEOUT_MS
    , pattern Generated.Curl.Curl.CURLOPT_PROXYHEADER
    , pattern Generated.Curl.Curl.CURLOPT_HEADEROPT
    , pattern Generated.Curl.Curl.CURLOPT_PINNEDPUBLICKEY
    , pattern Generated.Curl.Curl.CURLOPT_UNIX_SOCKET_PATH
    , pattern Generated.Curl.Curl.CURLOPT_SSL_VERIFYSTATUS
    , pattern Generated.Curl.Curl.CURLOPT_SSL_FALSESTART
    , pattern Generated.Curl.Curl.CURLOPT_PATH_AS_IS
    , pattern Generated.Curl.Curl.CURLOPT_PROXY_SERVICE_NAME
    , pattern Generated.Curl.Curl.CURLOPT_SERVICE_NAME
    , pattern Generated.Curl.Curl.CURLOPT_PIPEWAIT
    , pattern Generated.Curl.Curl.CURLOPT_DEFAULT_PROTOCOL
    , pattern Generated.Curl.Curl.CURLOPT_STREAM_WEIGHT
    , pattern Generated.Curl.Curl.CURLOPT_STREAM_DEPENDS
    , pattern Generated.Curl.Curl.CURLOPT_STREAM_DEPENDS_E
    , pattern Generated.Curl.Curl.CURLOPT_TFTP_NO_OPTIONS
    , pattern Generated.Curl.Curl.CURLOPT_CONNECT_TO
    , pattern Generated.Curl.Curl.CURLOPT_TCP_FASTOPEN
    , pattern Generated.Curl.Curl.CURLOPT_KEEP_SENDING_ON_ERROR
    , pattern Generated.Curl.Curl.CURLOPT_PROXY_CAINFO
    , pattern Generated.Curl.Curl.CURLOPT_PROXY_CAPATH
    , pattern Generated.Curl.Curl.CURLOPT_PROXY_SSL_VERIFYPEER
    , pattern Generated.Curl.Curl.CURLOPT_PROXY_SSL_VERIFYHOST
    , pattern Generated.Curl.Curl.CURLOPT_PROXY_SSLVERSION
    , pattern Generated.Curl.Curl.CURLOPT_PROXY_TLSAUTH_USERNAME
    , pattern Generated.Curl.Curl.CURLOPT_PROXY_TLSAUTH_PASSWORD
    , pattern Generated.Curl.Curl.CURLOPT_PROXY_TLSAUTH_TYPE
    , pattern Generated.Curl.Curl.CURLOPT_PROXY_SSLCERT
    , pattern Generated.Curl.Curl.CURLOPT_PROXY_SSLCERTTYPE
    , pattern Generated.Curl.Curl.CURLOPT_PROXY_SSLKEY
    , pattern Generated.Curl.Curl.CURLOPT_PROXY_SSLKEYTYPE
    , pattern Generated.Curl.Curl.CURLOPT_PROXY_KEYPASSWD
    , pattern Generated.Curl.Curl.CURLOPT_PROXY_SSL_CIPHER_LIST
    , pattern Generated.Curl.Curl.CURLOPT_PROXY_CRLFILE
    , pattern Generated.Curl.Curl.CURLOPT_PROXY_SSL_OPTIONS
    , pattern Generated.Curl.Curl.CURLOPT_PRE_PROXY
    , pattern Generated.Curl.Curl.CURLOPT_PROXY_PINNEDPUBLICKEY
    , pattern Generated.Curl.Curl.CURLOPT_ABSTRACT_UNIX_SOCKET
    , pattern Generated.Curl.Curl.CURLOPT_SUPPRESS_CONNECT_HEADERS
    , pattern Generated.Curl.Curl.CURLOPT_REQUEST_TARGET
    , pattern Generated.Curl.Curl.CURLOPT_SOCKS5_AUTH
    , pattern Generated.Curl.Curl.CURLOPT_SSH_COMPRESSION
    , pattern Generated.Curl.Curl.CURLOPT_MIMEPOST
    , pattern Generated.Curl.Curl.CURLOPT_TIMEVALUE_LARGE
    , pattern Generated.Curl.Curl.CURLOPT_HAPPY_EYEBALLS_TIMEOUT_MS
    , pattern Generated.Curl.Curl.CURLOPT_RESOLVER_START_FUNCTION
    , pattern Generated.Curl.Curl.CURLOPT_RESOLVER_START_DATA
    , pattern Generated.Curl.Curl.CURLOPT_HAPROXYPROTOCOL
    , pattern Generated.Curl.Curl.CURLOPT_DNS_SHUFFLE_ADDRESSES
    , pattern Generated.Curl.Curl.CURLOPT_TLS13_CIPHERS
    , pattern Generated.Curl.Curl.CURLOPT_PROXY_TLS13_CIPHERS
    , pattern Generated.Curl.Curl.CURLOPT_DISALLOW_USERNAME_IN_URL
    , pattern Generated.Curl.Curl.CURLOPT_DOH_URL
    , pattern Generated.Curl.Curl.CURLOPT_UPLOAD_BUFFERSIZE
    , pattern Generated.Curl.Curl.CURLOPT_UPKEEP_INTERVAL_MS
    , pattern Generated.Curl.Curl.CURLOPT_CURLU
    , pattern Generated.Curl.Curl.CURLOPT_TRAILERFUNCTION
    , pattern Generated.Curl.Curl.CURLOPT_TRAILERDATA
    , pattern Generated.Curl.Curl.CURLOPT_HTTP09_ALLOWED
    , pattern Generated.Curl.Curl.CURLOPT_ALTSVC_CTRL
    , pattern Generated.Curl.Curl.CURLOPT_ALTSVC
    , pattern Generated.Curl.Curl.CURLOPT_MAXAGE_CONN
    , pattern Generated.Curl.Curl.CURLOPT_SASL_AUTHZID
    , pattern Generated.Curl.Curl.CURLOPT_MAIL_RCPT_ALLOWFAILS
    , pattern Generated.Curl.Curl.CURLOPT_SSLCERT_BLOB
    , pattern Generated.Curl.Curl.CURLOPT_SSLKEY_BLOB
    , pattern Generated.Curl.Curl.CURLOPT_PROXY_SSLCERT_BLOB
    , pattern Generated.Curl.Curl.CURLOPT_PROXY_SSLKEY_BLOB
    , pattern Generated.Curl.Curl.CURLOPT_ISSUERCERT_BLOB
    , pattern Generated.Curl.Curl.CURLOPT_PROXY_ISSUERCERT
    , pattern Generated.Curl.Curl.CURLOPT_PROXY_ISSUERCERT_BLOB
    , pattern Generated.Curl.Curl.CURLOPT_SSL_EC_CURVES
    , pattern Generated.Curl.Curl.CURLOPT_HSTS_CTRL
    , pattern Generated.Curl.Curl.CURLOPT_HSTS
    , pattern Generated.Curl.Curl.CURLOPT_HSTSREADFUNCTION
    , pattern Generated.Curl.Curl.CURLOPT_HSTSREADDATA
    , pattern Generated.Curl.Curl.CURLOPT_HSTSWRITEFUNCTION
    , pattern Generated.Curl.Curl.CURLOPT_HSTSWRITEDATA
    , pattern Generated.Curl.Curl.CURLOPT_AWS_SIGV4
    , pattern Generated.Curl.Curl.CURLOPT_DOH_SSL_VERIFYPEER
    , pattern Generated.Curl.Curl.CURLOPT_DOH_SSL_VERIFYHOST
    , pattern Generated.Curl.Curl.CURLOPT_DOH_SSL_VERIFYSTATUS
    , pattern Generated.Curl.Curl.CURLOPT_CAINFO_BLOB
    , pattern Generated.Curl.Curl.CURLOPT_PROXY_CAINFO_BLOB
    , pattern Generated.Curl.Curl.CURLOPT_SSH_HOST_PUBLIC_KEY_SHA256
    , pattern Generated.Curl.Curl.CURLOPT_PREREQFUNCTION
    , pattern Generated.Curl.Curl.CURLOPT_PREREQDATA
    , pattern Generated.Curl.Curl.CURLOPT_MAXLIFETIME_CONN
    , pattern Generated.Curl.Curl.CURLOPT_MIME_OPTIONS
    , pattern Generated.Curl.Curl.CURLOPT_SSH_HOSTKEYFUNCTION
    , pattern Generated.Curl.Curl.CURLOPT_SSH_HOSTKEYDATA
    , pattern Generated.Curl.Curl.CURLOPT_PROTOCOLS_STR
    , pattern Generated.Curl.Curl.CURLOPT_REDIR_PROTOCOLS_STR
    , pattern Generated.Curl.Curl.CURLOPT_WS_OPTIONS
    , pattern Generated.Curl.Curl.CURLOPT_CA_CACHE_TIMEOUT
    , pattern Generated.Curl.Curl.CURLOPT_QUICK_EXIT
    , pattern Generated.Curl.Curl.CURLOPT_HAPROXY_CLIENT_IP
    , pattern Generated.Curl.Curl.CURLOPT_SERVER_RESPONSE_TIMEOUT_MS
    , pattern Generated.Curl.Curl.CURLOPT_ECH
    , pattern Generated.Curl.Curl.CURLOPT_TCP_KEEPCNT
    , pattern Generated.Curl.Curl.CURLOPT_UPLOAD_FLAGS
    , pattern Generated.Curl.Curl.CURLOPT_SSL_SIGNATURE_ALGORITHMS
    , pattern Generated.Curl.Curl.CURLOPT_LASTENTRY
    , Generated.Curl.Curl.Curl_header(..)
    , Generated.Curl.Curl.cURLH_HEADER
    , Generated.Curl.Curl.cURLH_TRAILER
    , Generated.Curl.Curl.cURLH_CONNECT
    , Generated.Curl.Curl.cURLH_1XX
    , Generated.Curl.Curl.cURLH_PSEUDO
    , Generated.Curl.Curl.CURLHcode(..)
    , pattern Generated.Curl.Curl.CURLHE_OK
    , pattern Generated.Curl.Curl.CURLHE_BADINDEX
    , pattern Generated.Curl.Curl.CURLHE_MISSING
    , pattern Generated.Curl.Curl.CURLHE_NOHEADERS
    , pattern Generated.Curl.Curl.CURLHE_NOREQUEST
    , pattern Generated.Curl.Curl.CURLHE_OUT_OF_MEMORY
    , pattern Generated.Curl.Curl.CURLHE_BAD_ARGUMENT
    , pattern Generated.Curl.Curl.CURLHE_NOT_BUILT_IN
    , Generated.Curl.Curl.cURLOPTTYPE_OBJECTPOINT
    , Generated.Curl.Curl.cURLOPTTYPE_OFF_T
    , Generated.Curl.Curl.cURLOPTTYPE_BLOB
    , Generated.Curl.Curl.cURLINFO_STRING
    , Generated.Curl.Curl.cURLINFO_LONG
    , Generated.Curl.Curl.cURLINFO_DOUBLE
    , Generated.Curl.Curl.cURLINFO_SLIST
    , Generated.Curl.Curl.cURLINFO_SOCKET
    , Generated.Curl.Curl.cURLINFO_OFF_T
    , Generated.Curl.Curl.Curl_resolver_start_callback_Aux(..)
    , Generated.Curl.Curl.Curl_resolver_start_callback(..)
    , Generated.Curl.Curl.Curl_ioctl_callback_Aux(..)
    , Generated.Curl.Curl.Curl_ioctl_callback(..)
    , Generated.Curl.Curl.Curl_sockopt_callback_Aux(..)
    , Generated.Curl.Curl.Curl_sockopt_callback(..)
    , Generated.Curl.Curl.Curl_opensocket_callback_Aux(..)
    , Generated.Curl.Curl.Curl_opensocket_callback(..)
    , Generated.Curl.Curl.Curl_progress_callback_Aux(..)
    , Generated.Curl.Curl.Curl_progress_callback(..)
    , Generated.Curl.Curl.Curl_xferinfo_callback_Aux(..)
    , Generated.Curl.Curl.Curl_xferinfo_callback(..)
    , Generated.Curl.Curl.Curl_debug_callback_Aux(..)
    , Generated.Curl.Curl.Curl_debug_callback(..)
    , Generated.Curl.Curl.Curl_ssl_ctx_callback_Aux(..)
    , Generated.Curl.Curl.Curl_ssl_ctx_callback(..)
    , Generated.Curl.Curl.Curl_conv_callback_Aux(..)
    , Generated.Curl.Curl.Curl_conv_callback(..)
    , Generated.Curl.Curl.Curl_seek_callback_Aux(..)
    , Generated.Curl.Curl.Curl_seek_callback(..)
    , Generated.Curl.Curl.Curl_chunk_bgn_callback_Aux(..)
    , Generated.Curl.Curl.Curl_chunk_bgn_callback(..)
    , Generated.Curl.Curl.Curl_chunk_end_callback_Aux(..)
    , Generated.Curl.Curl.Curl_chunk_end_callback(..)
    , Generated.Curl.Curl.Curl_closesocket_callback_Aux(..)
    , Generated.Curl.Curl.Curl_closesocket_callback(..)
    , Generated.Curl.Curl.Curl_fnmatch_callback_Aux(..)
    , Generated.Curl.Curl.Curl_fnmatch_callback(..)
    , Generated.Curl.Curl.Curl_hstsread_callback_Aux(..)
    , Generated.Curl.Curl.Curl_hstsread_callback(..)
    , Generated.Curl.Curl.Curl_hstswrite_callback_Aux(..)
    , Generated.Curl.Curl.Curl_hstswrite_callback(..)
    , Generated.Curl.Curl.Curl_sshhostkeycallback_Aux(..)
    , Generated.Curl.Curl.Curl_sshhostkeycallback(..)
    , Generated.Curl.Curl.Curl_sshkeycallback_Aux(..)
    , Generated.Curl.Curl.Curl_sshkeycallback(..)
    , Generated.Curl.Curl.Curl_prereq_callback_Aux(..)
    , Generated.Curl.Curl.Curl_prereq_callback(..)
    , Generated.Curl.Curl.Curl_trailer_callback_Aux(..)
    , Generated.Curl.Curl.Curl_trailer_callback(..)
    , Generated.Curl.Curl.CURL
    , Generated.Curl.Curl.CURLSH
    , Generated.Curl.Curl.Curl_socket_t(..)
    , Generated.Curl.Curl.cURL_SOCKET_BAD
    , Generated.Curl.Curl.Curl_sslbackend(..)
    , pattern Generated.Curl.Curl.CURLSSLBACKEND_NONE
    , pattern Generated.Curl.Curl.CURLSSLBACKEND_OPENSSL
    , pattern Generated.Curl.Curl.CURLSSLBACKEND_GNUTLS
    , pattern Generated.Curl.Curl.CURLSSLBACKEND_NSS
    , pattern Generated.Curl.Curl.CURLSSLBACKEND_OBSOLETE4
    , pattern Generated.Curl.Curl.CURLSSLBACKEND_GSKIT
    , pattern Generated.Curl.Curl.CURLSSLBACKEND_POLARSSL
    , pattern Generated.Curl.Curl.CURLSSLBACKEND_WOLFSSL
    , pattern Generated.Curl.Curl.CURLSSLBACKEND_SCHANNEL
    , pattern Generated.Curl.Curl.CURLSSLBACKEND_SECURETRANSPORT
    , pattern Generated.Curl.Curl.CURLSSLBACKEND_AXTLS
    , pattern Generated.Curl.Curl.CURLSSLBACKEND_MBEDTLS
    , pattern Generated.Curl.Curl.CURLSSLBACKEND_MESALINK
    , pattern Generated.Curl.Curl.CURLSSLBACKEND_BEARSSL
    , pattern Generated.Curl.Curl.CURLSSLBACKEND_RUSTLS
    , Generated.Curl.Curl.cURLFOLLOW_ALL
    , Generated.Curl.Curl.cURLFOLLOW_OBEYCODE
    , Generated.Curl.Curl.cURLFOLLOW_FIRSTONLY
    , Generated.Curl.Curl.Curl_httppost(..)
    , Generated.Curl.Curl.cURL_HTTPPOST_FILENAME
    , Generated.Curl.Curl.cURL_HTTPPOST_READFILE
    , Generated.Curl.Curl.cURL_HTTPPOST_PTRNAME
    , Generated.Curl.Curl.cURL_HTTPPOST_PTRCONTENTS
    , Generated.Curl.Curl.cURL_HTTPPOST_BUFFER
    , Generated.Curl.Curl.cURL_HTTPPOST_PTRBUFFER
    , Generated.Curl.Curl.cURL_HTTPPOST_CALLBACK
    , Generated.Curl.Curl.cURL_HTTPPOST_LARGE
    , Generated.Curl.Curl.cURL_PROGRESSFUNC_CONTINUE
    , Generated.Curl.Curl.cURL_MAX_READ_SIZE
    , Generated.Curl.Curl.cURL_MAX_WRITE_SIZE
    , Generated.Curl.Curl.cURL_MAX_HTTP_HEADER
    , Generated.Curl.Curl.cURL_WRITEFUNC_PAUSE
    , Generated.Curl.Curl.cURL_WRITEFUNC_ERROR
    , Generated.Curl.Curl.Curl_write_callback_Aux(..)
    , Generated.Curl.Curl.Curl_write_callback(..)
    , Generated.Curl.Curl.Curlfiletype(..)
    , pattern Generated.Curl.Curl.CURLFILETYPE_FILE
    , pattern Generated.Curl.Curl.CURLFILETYPE_DIRECTORY
    , pattern Generated.Curl.Curl.CURLFILETYPE_SYMLINK
    , pattern Generated.Curl.Curl.CURLFILETYPE_DEVICE_BLOCK
    , pattern Generated.Curl.Curl.CURLFILETYPE_DEVICE_CHAR
    , pattern Generated.Curl.Curl.CURLFILETYPE_NAMEDPIPE
    , pattern Generated.Curl.Curl.CURLFILETYPE_SOCKET
    , pattern Generated.Curl.Curl.CURLFILETYPE_DOOR
    , pattern Generated.Curl.Curl.CURLFILETYPE_UNKNOWN
    , Generated.Curl.Curl.cURLFINFOFLAG_KNOWN_FILENAME
    , Generated.Curl.Curl.cURLFINFOFLAG_KNOWN_FILETYPE
    , Generated.Curl.Curl.cURLFINFOFLAG_KNOWN_TIME
    , Generated.Curl.Curl.cURLFINFOFLAG_KNOWN_PERM
    , Generated.Curl.Curl.cURLFINFOFLAG_KNOWN_UID
    , Generated.Curl.Curl.cURLFINFOFLAG_KNOWN_GID
    , Generated.Curl.Curl.cURLFINFOFLAG_KNOWN_SIZE
    , Generated.Curl.Curl.cURLFINFOFLAG_KNOWN_HLINKCOUNT
    , Generated.Curl.Curl.Curl_fileinfo_strings(..)
    , Generated.Curl.Curl.Curl_fileinfo(..)
    , Generated.Curl.Curl.cURL_CHUNK_BGN_FUNC_OK
    , Generated.Curl.Curl.cURL_CHUNK_BGN_FUNC_FAIL
    , Generated.Curl.Curl.cURL_CHUNK_BGN_FUNC_SKIP
    , Generated.Curl.Curl.cURL_CHUNK_END_FUNC_OK
    , Generated.Curl.Curl.cURL_CHUNK_END_FUNC_FAIL
    , Generated.Curl.Curl.cURL_FNMATCHFUNC_MATCH
    , Generated.Curl.Curl.cURL_FNMATCHFUNC_NOMATCH
    , Generated.Curl.Curl.cURL_FNMATCHFUNC_FAIL
    , Generated.Curl.Curl.cURL_SEEKFUNC_OK
    , Generated.Curl.Curl.cURL_SEEKFUNC_FAIL
    , Generated.Curl.Curl.cURL_SEEKFUNC_CANTSEEK
    , Generated.Curl.Curl.cURL_READFUNC_ABORT
    , Generated.Curl.Curl.cURL_READFUNC_PAUSE
    , Generated.Curl.Curl.cURL_TRAILERFUNC_OK
    , Generated.Curl.Curl.cURL_TRAILERFUNC_ABORT
    , Generated.Curl.Curl.Curl_read_callback_Aux(..)
    , Generated.Curl.Curl.Curl_read_callback(..)
    , Generated.Curl.Curl.Curlsocktype(..)
    , pattern Generated.Curl.Curl.CURLSOCKTYPE_IPCXN
    , pattern Generated.Curl.Curl.CURLSOCKTYPE_ACCEPT
    , pattern Generated.Curl.Curl.CURLSOCKTYPE_LAST
    , Generated.Curl.Curl.cURL_SOCKOPT_OK
    , Generated.Curl.Curl.cURL_SOCKOPT_ERROR
    , Generated.Curl.Curl.cURL_SOCKOPT_ALREADY_CONNECTED
    , Generated.Curl.Curl.Curl_sockaddr(..)
    , Generated.Curl.Curl.Curlioerr(..)
    , pattern Generated.Curl.Curl.CURLIOE_OK
    , pattern Generated.Curl.Curl.CURLIOE_UNKNOWNCMD
    , pattern Generated.Curl.Curl.CURLIOE_FAILRESTART
    , pattern Generated.Curl.Curl.CURLIOE_LAST
    , Generated.Curl.Curl.Curliocmd(..)
    , pattern Generated.Curl.Curl.CURLIOCMD_NOP
    , pattern Generated.Curl.Curl.CURLIOCMD_RESTARTREAD
    , pattern Generated.Curl.Curl.CURLIOCMD_LAST
    , Generated.Curl.Curl.Curl_malloc_callback_Aux(..)
    , Generated.Curl.Curl.Curl_malloc_callback(..)
    , Generated.Curl.Curl.Curl_free_callback_Aux(..)
    , Generated.Curl.Curl.Curl_free_callback(..)
    , Generated.Curl.Curl.Curl_realloc_callback_Aux(..)
    , Generated.Curl.Curl.Curl_realloc_callback(..)
    , Generated.Curl.Curl.Curl_strdup_callback_Aux(..)
    , Generated.Curl.Curl.Curl_strdup_callback(..)
    , Generated.Curl.Curl.Curl_calloc_callback_Aux(..)
    , Generated.Curl.Curl.Curl_calloc_callback(..)
    , Generated.Curl.Curl.Curl_infotype(..)
    , pattern Generated.Curl.Curl.CURLINFO_TEXT
    , pattern Generated.Curl.Curl.CURLINFO_HEADER_IN
    , pattern Generated.Curl.Curl.CURLINFO_HEADER_OUT
    , pattern Generated.Curl.Curl.CURLINFO_DATA_IN
    , pattern Generated.Curl.Curl.CURLINFO_DATA_OUT
    , pattern Generated.Curl.Curl.CURLINFO_SSL_DATA_IN
    , pattern Generated.Curl.Curl.CURLINFO_SSL_DATA_OUT
    , pattern Generated.Curl.Curl.CURLINFO_END
    , Generated.Curl.Curl.cURL_PREREQFUNC_OK
    , Generated.Curl.Curl.cURL_PREREQFUNC_ABORT
    , Generated.Curl.Curl.cURLE_ALREADY_COMPLETE
    , Generated.Curl.Curl.cURLOPT_OBSOLETE40
    , Generated.Curl.Curl.cURLOPT_WRITEINFO
    , Generated.Curl.Curl.cURLOPT_OBSOLETE72
    , Generated.Curl.Curl.cURLOPT_CLOSEPOLICY
    , Generated.Curl.Curl.CURLproxycode(..)
    , pattern Generated.Curl.Curl.CURLPX_OK
    , pattern Generated.Curl.Curl.CURLPX_BAD_ADDRESS_TYPE
    , pattern Generated.Curl.Curl.CURLPX_BAD_VERSION
    , pattern Generated.Curl.Curl.CURLPX_CLOSED
    , pattern Generated.Curl.Curl.CURLPX_GSSAPI
    , pattern Generated.Curl.Curl.CURLPX_GSSAPI_PERMSG
    , pattern Generated.Curl.Curl.CURLPX_GSSAPI_PROTECTION
    , pattern Generated.Curl.Curl.CURLPX_IDENTD
    , pattern Generated.Curl.Curl.CURLPX_IDENTD_DIFFER
    , pattern Generated.Curl.Curl.CURLPX_LONG_HOSTNAME
    , pattern Generated.Curl.Curl.CURLPX_LONG_PASSWD
    , pattern Generated.Curl.Curl.CURLPX_LONG_USER
    , pattern Generated.Curl.Curl.CURLPX_NO_AUTH
    , pattern Generated.Curl.Curl.CURLPX_RECV_ADDRESS
    , pattern Generated.Curl.Curl.CURLPX_RECV_AUTH
    , pattern Generated.Curl.Curl.CURLPX_RECV_CONNECT
    , pattern Generated.Curl.Curl.CURLPX_RECV_REQACK
    , pattern Generated.Curl.Curl.CURLPX_REPLY_ADDRESS_TYPE_NOT_SUPPORTED
    , pattern Generated.Curl.Curl.CURLPX_REPLY_COMMAND_NOT_SUPPORTED
    , pattern Generated.Curl.Curl.CURLPX_REPLY_CONNECTION_REFUSED
    , pattern Generated.Curl.Curl.CURLPX_REPLY_GENERAL_SERVER_FAILURE
    , pattern Generated.Curl.Curl.CURLPX_REPLY_HOST_UNREACHABLE
    , pattern Generated.Curl.Curl.CURLPX_REPLY_NETWORK_UNREACHABLE
    , pattern Generated.Curl.Curl.CURLPX_REPLY_NOT_ALLOWED
    , pattern Generated.Curl.Curl.CURLPX_REPLY_TTL_EXPIRED
    , pattern Generated.Curl.Curl.CURLPX_REPLY_UNASSIGNED
    , pattern Generated.Curl.Curl.CURLPX_REQUEST_FAILED
    , pattern Generated.Curl.Curl.CURLPX_RESOLVE_HOST
    , pattern Generated.Curl.Curl.CURLPX_SEND_AUTH
    , pattern Generated.Curl.Curl.CURLPX_SEND_CONNECT
    , pattern Generated.Curl.Curl.CURLPX_SEND_REQUEST
    , pattern Generated.Curl.Curl.CURLPX_UNKNOWN_FAIL
    , pattern Generated.Curl.Curl.CURLPX_UNKNOWN_MODE
    , pattern Generated.Curl.Curl.CURLPX_USER_REJECTED
    , pattern Generated.Curl.Curl.CURLPX_LAST
    , Generated.Curl.Curl.cURLPROXY_HTTP
    , Generated.Curl.Curl.cURLPROXY_HTTP_1_0
    , Generated.Curl.Curl.cURLPROXY_HTTPS
    , Generated.Curl.Curl.cURLPROXY_HTTPS2
    , Generated.Curl.Curl.cURLPROXY_SOCKS4
    , Generated.Curl.Curl.cURLPROXY_SOCKS5
    , Generated.Curl.Curl.cURLPROXY_SOCKS4A
    , Generated.Curl.Curl.cURLPROXY_SOCKS5_HOSTNAME
    , Generated.Curl.Curl.Curl_proxytype(..)
    , pattern Generated.Curl.Curl.CURLPROXY_LAST
    , Generated.Curl.Curl.cURLSSH_AUTH_NONE
    , Generated.Curl.Curl.cURLSSH_AUTH_PUBLICKEY
    , Generated.Curl.Curl.cURLSSH_AUTH_PASSWORD
    , Generated.Curl.Curl.cURLSSH_AUTH_HOST
    , Generated.Curl.Curl.cURLSSH_AUTH_KEYBOARD
    , Generated.Curl.Curl.cURLSSH_AUTH_AGENT
    , Generated.Curl.Curl.cURLSSH_AUTH_GSSAPI
    , Generated.Curl.Curl.cURLGSSAPI_DELEGATION_NONE
    , Generated.Curl.Curl.cURLGSSAPI_DELEGATION_POLICY_FLAG
    , Generated.Curl.Curl.cURLGSSAPI_DELEGATION_FLAG
    , Generated.Curl.Curl.cURL_ERROR_SIZE
    , Generated.Curl.Curl.Curl_khtype(..)
    , pattern Generated.Curl.Curl.CURLKHTYPE_UNKNOWN
    , pattern Generated.Curl.Curl.CURLKHTYPE_RSA1
    , pattern Generated.Curl.Curl.CURLKHTYPE_RSA
    , pattern Generated.Curl.Curl.CURLKHTYPE_DSS
    , pattern Generated.Curl.Curl.CURLKHTYPE_ECDSA
    , pattern Generated.Curl.Curl.CURLKHTYPE_ED25519
    , Generated.Curl.Curl.Curl_khkey(..)
    , Generated.Curl.Curl.Curl_khstat(..)
    , pattern Generated.Curl.Curl.CURLKHSTAT_FINE_ADD_TO_FILE
    , pattern Generated.Curl.Curl.CURLKHSTAT_FINE
    , pattern Generated.Curl.Curl.CURLKHSTAT_REJECT
    , pattern Generated.Curl.Curl.CURLKHSTAT_DEFER
    , pattern Generated.Curl.Curl.CURLKHSTAT_FINE_REPLACE
    , pattern Generated.Curl.Curl.CURLKHSTAT_LAST
    , Generated.Curl.Curl.Curl_khmatch(..)
    , pattern Generated.Curl.Curl.CURLKHMATCH_OK
    , pattern Generated.Curl.Curl.CURLKHMATCH_MISMATCH
    , pattern Generated.Curl.Curl.CURLKHMATCH_MISSING
    , pattern Generated.Curl.Curl.CURLKHMATCH_LAST
    , Generated.Curl.Curl.cURLUSESSL_NONE
    , Generated.Curl.Curl.cURLUSESSL_TRY
    , Generated.Curl.Curl.cURLUSESSL_CONTROL
    , Generated.Curl.Curl.cURLUSESSL_ALL
    , Generated.Curl.Curl.Curl_usessl(..)
    , pattern Generated.Curl.Curl.CURLUSESSL_LAST
    , Generated.Curl.Curl.cURLSSLOPT_ALLOW_BEAST
    , Generated.Curl.Curl.cURLSSLOPT_NO_REVOKE
    , Generated.Curl.Curl.cURLSSLOPT_NO_PARTIALCHAIN
    , Generated.Curl.Curl.cURLSSLOPT_REVOKE_BEST_EFFORT
    , Generated.Curl.Curl.cURLSSLOPT_NATIVE_CA
    , Generated.Curl.Curl.cURLSSLOPT_AUTO_CLIENT_CERT
    , Generated.Curl.Curl.cURLSSLOPT_EARLYDATA
    , Generated.Curl.Curl.cURL_HET_DEFAULT
    , Generated.Curl.Curl.cURL_UPKEEP_INTERVAL_DEFAULT
    , Generated.Curl.Curl.cURLFTPSSL_NONE
    , Generated.Curl.Curl.cURLFTPSSL_TRY
    , Generated.Curl.Curl.cURLFTPSSL_CONTROL
    , Generated.Curl.Curl.cURLFTPSSL_ALL
    , Generated.Curl.Curl.Curl_ftpssl(..)
    , Generated.Curl.Curl.cURLFTPSSL_CCC_NONE
    , Generated.Curl.Curl.cURLFTPSSL_CCC_PASSIVE
    , Generated.Curl.Curl.cURLFTPSSL_CCC_ACTIVE
    , Generated.Curl.Curl.Curl_ftpccc(..)
    , pattern Generated.Curl.Curl.CURLFTPSSL_CCC_LAST
    , Generated.Curl.Curl.cURLFTPAUTH_DEFAULT
    , Generated.Curl.Curl.cURLFTPAUTH_SSL
    , Generated.Curl.Curl.cURLFTPAUTH_TLS
    , Generated.Curl.Curl.Curl_ftpauth(..)
    , pattern Generated.Curl.Curl.CURLFTPAUTH_LAST
    , Generated.Curl.Curl.cURLFTP_CREATE_DIR_NONE
    , Generated.Curl.Curl.cURLFTP_CREATE_DIR
    , Generated.Curl.Curl.cURLFTP_CREATE_DIR_RETRY
    , Generated.Curl.Curl.Curl_ftpcreatedir(..)
    , pattern Generated.Curl.Curl.CURLFTP_CREATE_DIR_LAST
    , Generated.Curl.Curl.cURLFTPMETHOD_DEFAULT
    , Generated.Curl.Curl.cURLFTPMETHOD_MULTICWD
    , Generated.Curl.Curl.cURLFTPMETHOD_NOCWD
    , Generated.Curl.Curl.cURLFTPMETHOD_SINGLECWD
    , Generated.Curl.Curl.Curl_ftpmethod(..)
    , pattern Generated.Curl.Curl.CURLFTPMETHOD_LAST
    , Generated.Curl.Curl.cURLHEADER_UNIFIED
    , Generated.Curl.Curl.cURLHEADER_SEPARATE
    , Generated.Curl.Curl.cURLALTSVC_READONLYFILE
    , Generated.Curl.Curl.cURLALTSVC_H1
    , Generated.Curl.Curl.cURLALTSVC_H2
    , Generated.Curl.Curl.cURLALTSVC_H3
    , Generated.Curl.Curl.cURLULFLAG_ANSWERED
    , Generated.Curl.Curl.cURLULFLAG_DELETED
    , Generated.Curl.Curl.cURLULFLAG_DRAFT
    , Generated.Curl.Curl.cURLULFLAG_FLAGGED
    , Generated.Curl.Curl.cURLULFLAG_SEEN
    , Generated.Curl.Curl.Curl_hstsentry(..)
    , Generated.Curl.Curl.Curl_index(..)
    , Generated.Curl.Curl.CURLSTScode(..)
    , pattern Generated.Curl.Curl.CURLSTS_OK
    , pattern Generated.Curl.Curl.CURLSTS_DONE
    , pattern Generated.Curl.Curl.CURLSTS_FAIL
    , Generated.Curl.Curl.cURLHSTS_ENABLE
    , Generated.Curl.Curl.cURLHSTS_READONLYFILE
    , Generated.Curl.Curl.cURLPROTO_HTTP
    , Generated.Curl.Curl.cURLPROTO_HTTPS
    , Generated.Curl.Curl.cURLPROTO_FTP
    , Generated.Curl.Curl.cURLPROTO_FTPS
    , Generated.Curl.Curl.cURLPROTO_SCP
    , Generated.Curl.Curl.cURLPROTO_SFTP
    , Generated.Curl.Curl.cURLPROTO_TELNET
    , Generated.Curl.Curl.cURLPROTO_LDAP
    , Generated.Curl.Curl.cURLPROTO_LDAPS
    , Generated.Curl.Curl.cURLPROTO_DICT
    , Generated.Curl.Curl.cURLPROTO_FILE
    , Generated.Curl.Curl.cURLPROTO_TFTP
    , Generated.Curl.Curl.cURLPROTO_IMAP
    , Generated.Curl.Curl.cURLPROTO_IMAPS
    , Generated.Curl.Curl.cURLPROTO_POP3
    , Generated.Curl.Curl.cURLPROTO_POP3S
    , Generated.Curl.Curl.cURLPROTO_SMTP
    , Generated.Curl.Curl.cURLPROTO_SMTPS
    , Generated.Curl.Curl.cURLPROTO_RTSP
    , Generated.Curl.Curl.cURLPROTO_RTMP
    , Generated.Curl.Curl.cURLPROTO_RTMPT
    , Generated.Curl.Curl.cURLPROTO_RTMPE
    , Generated.Curl.Curl.cURLPROTO_RTMPTE
    , Generated.Curl.Curl.cURLPROTO_RTMPS
    , Generated.Curl.Curl.cURLPROTO_RTMPTS
    , Generated.Curl.Curl.cURLPROTO_GOPHER
    , Generated.Curl.Curl.cURLPROTO_SMB
    , Generated.Curl.Curl.cURLPROTO_SMBS
    , Generated.Curl.Curl.cURLPROTO_MQTT
    , Generated.Curl.Curl.cURLPROTO_GOPHERS
    , Generated.Curl.Curl.cURLOPTTYPE_LONG
    , Generated.Curl.Curl.cURLOPTTYPE_FUNCTIONPOINT
    , Generated.Curl.Curl.cURLOPTTYPE_STRINGPOINT
    , Generated.Curl.Curl.cURLOPTTYPE_SLISTPOINT
    , Generated.Curl.Curl.cURLOPTTYPE_CBPOINT
    , Generated.Curl.Curl.cURLOPTTYPE_VALUES
    , Generated.Curl.Curl.cURL_IPRESOLVE_WHATEVER
    , Generated.Curl.Curl.cURL_IPRESOLVE_V4
    , Generated.Curl.Curl.cURL_IPRESOLVE_V6
    , Generated.Curl.Curl.cURL_HTTP_VERSION_NONE
    , Generated.Curl.Curl.cURL_HTTP_VERSION_1_0
    , Generated.Curl.Curl.cURL_HTTP_VERSION_1_1
    , Generated.Curl.Curl.cURL_HTTP_VERSION_2_0
    , Generated.Curl.Curl.cURL_HTTP_VERSION_2TLS
    , Generated.Curl.Curl.cURL_HTTP_VERSION_2_PRIOR_KNOWLEDGE
    , Generated.Curl.Curl.cURL_HTTP_VERSION_3
    , Generated.Curl.Curl.cURL_HTTP_VERSION_3ONLY
    , Generated.Curl.Curl.cURL_HTTP_VERSION_LAST
    , Generated.Curl.Curl.cURL_HTTP_VERSION_2
    , Generated.Curl.Curl.cURL_RTSPREQ_NONE
    , Generated.Curl.Curl.cURL_RTSPREQ_OPTIONS
    , Generated.Curl.Curl.cURL_RTSPREQ_DESCRIBE
    , Generated.Curl.Curl.cURL_RTSPREQ_ANNOUNCE
    , Generated.Curl.Curl.cURL_RTSPREQ_SETUP
    , Generated.Curl.Curl.cURL_RTSPREQ_PLAY
    , Generated.Curl.Curl.cURL_RTSPREQ_PAUSE
    , Generated.Curl.Curl.cURL_RTSPREQ_TEARDOWN
    , Generated.Curl.Curl.cURL_RTSPREQ_GET_PARAMETER
    , Generated.Curl.Curl.cURL_RTSPREQ_SET_PARAMETER
    , Generated.Curl.Curl.cURL_RTSPREQ_RECORD
    , Generated.Curl.Curl.cURL_RTSPREQ_RECEIVE
    , Generated.Curl.Curl.cURL_RTSPREQ_LAST
    , Generated.Curl.Curl.cURL_NETRC_IGNORED
    , Generated.Curl.Curl.cURL_NETRC_OPTIONAL
    , Generated.Curl.Curl.cURL_NETRC_REQUIRED
    , Generated.Curl.Curl.CURL_NETRC_OPTION(..)
    , pattern Generated.Curl.Curl.CURL_NETRC_LAST
    , Generated.Curl.Curl.cURL_SSLVERSION_DEFAULT
    , Generated.Curl.Curl.cURL_SSLVERSION_TLSv1
    , Generated.Curl.Curl.cURL_SSLVERSION_SSLv2
    , Generated.Curl.Curl.cURL_SSLVERSION_SSLv3
    , Generated.Curl.Curl.cURL_SSLVERSION_TLSv1_0
    , Generated.Curl.Curl.cURL_SSLVERSION_TLSv1_1
    , Generated.Curl.Curl.cURL_SSLVERSION_TLSv1_2
    , Generated.Curl.Curl.cURL_SSLVERSION_TLSv1_3
    , Generated.Curl.Curl.cURL_SSLVERSION_LAST
    , Generated.Curl.Curl.cURL_SSLVERSION_MAX_NONE
    , Generated.Curl.Curl.cURL_SSLVERSION_MAX_DEFAULT
    , Generated.Curl.Curl.cURL_SSLVERSION_MAX_TLSv1_0
    , Generated.Curl.Curl.cURL_SSLVERSION_MAX_TLSv1_1
    , Generated.Curl.Curl.cURL_SSLVERSION_MAX_TLSv1_2
    , Generated.Curl.Curl.cURL_SSLVERSION_MAX_TLSv1_3
    , Generated.Curl.Curl.cURL_SSLVERSION_MAX_LAST
    , Generated.Curl.Curl.cURL_TLSAUTH_NONE
    , Generated.Curl.Curl.cURL_TLSAUTH_SRP
    , Generated.Curl.Curl.CURL_TLSAUTH(..)
    , pattern Generated.Curl.Curl.CURL_TLSAUTH_LAST
    , Generated.Curl.Curl.cURL_REDIR_GET_ALL
    , Generated.Curl.Curl.cURL_REDIR_POST_301
    , Generated.Curl.Curl.cURL_REDIR_POST_302
    , Generated.Curl.Curl.cURL_REDIR_POST_303
    , Generated.Curl.Curl.cURL_REDIR_POST_ALL
    , Generated.Curl.Curl.cURL_TIMECOND_NONE
    , Generated.Curl.Curl.cURL_TIMECOND_IFMODSINCE
    , Generated.Curl.Curl.cURL_TIMECOND_IFUNMODSINCE
    , Generated.Curl.Curl.cURL_TIMECOND_LASTMOD
    , Generated.Curl.Curl.Curl_TimeCond(..)
    , pattern Generated.Curl.Curl.CURL_TIMECOND_LAST
    , Generated.Curl.Curl.Curl_mime
    , Generated.Curl.Curl.Curl_mimepart
    , Generated.Curl.Curl.cURLMIMEOPT_FORMESCAPE
    , Generated.Curl.Curl.CURLformoption(..)
    , pattern Generated.Curl.Curl.CURLFORM_NOTHING
    , pattern Generated.Curl.Curl.CURLFORM_COPYNAME
    , pattern Generated.Curl.Curl.CURLFORM_PTRNAME
    , pattern Generated.Curl.Curl.CURLFORM_NAMELENGTH
    , pattern Generated.Curl.Curl.CURLFORM_COPYCONTENTS
    , pattern Generated.Curl.Curl.CURLFORM_PTRCONTENTS
    , pattern Generated.Curl.Curl.CURLFORM_CONTENTSLENGTH
    , pattern Generated.Curl.Curl.CURLFORM_FILECONTENT
    , pattern Generated.Curl.Curl.CURLFORM_ARRAY
    , pattern Generated.Curl.Curl.CURLFORM_OBSOLETE
    , pattern Generated.Curl.Curl.CURLFORM_FILE
    , pattern Generated.Curl.Curl.CURLFORM_BUFFER
    , pattern Generated.Curl.Curl.CURLFORM_BUFFERPTR
    , pattern Generated.Curl.Curl.CURLFORM_BUFFERLENGTH
    , pattern Generated.Curl.Curl.CURLFORM_CONTENTTYPE
    , pattern Generated.Curl.Curl.CURLFORM_CONTENTHEADER
    , pattern Generated.Curl.Curl.CURLFORM_FILENAME
    , pattern Generated.Curl.Curl.CURLFORM_END
    , pattern Generated.Curl.Curl.CURLFORM_OBSOLETE2
    , pattern Generated.Curl.Curl.CURLFORM_STREAM
    , pattern Generated.Curl.Curl.CURLFORM_CONTENTLEN
    , pattern Generated.Curl.Curl.CURLFORM_LASTENTRY
    , Generated.Curl.Curl.Curl_forms(..)
    , Generated.Curl.Curl.CURLFORMcode(..)
    , pattern Generated.Curl.Curl.CURL_FORMADD_OK
    , pattern Generated.Curl.Curl.CURL_FORMADD_MEMORY
    , pattern Generated.Curl.Curl.CURL_FORMADD_OPTION_TWICE
    , pattern Generated.Curl.Curl.CURL_FORMADD_NULL
    , pattern Generated.Curl.Curl.CURL_FORMADD_UNKNOWN_OPTION
    , pattern Generated.Curl.Curl.CURL_FORMADD_INCOMPLETE
    , pattern Generated.Curl.Curl.CURL_FORMADD_ILLEGAL_ARRAY
    , pattern Generated.Curl.Curl.CURL_FORMADD_DISABLED
    , pattern Generated.Curl.Curl.CURL_FORMADD_LAST
    , Generated.Curl.Curl.Curl_formget_callback_Aux(..)
    , Generated.Curl.Curl.Curl_formget_callback(..)
    , Generated.Curl.Curl.Curl_slist(..)
    , Generated.Curl.Curl.Curl_ssl_backend(..)
    , Generated.Curl.Curl.CURLsslset(..)
    , pattern Generated.Curl.Curl.CURLSSLSET_OK
    , pattern Generated.Curl.Curl.CURLSSLSET_UNKNOWN_BACKEND
    , pattern Generated.Curl.Curl.CURLSSLSET_TOO_LATE
    , pattern Generated.Curl.Curl.CURLSSLSET_NO_BACKENDS
    , Generated.Curl.Curl.Curl_certinfo(..)
    , Generated.Curl.Curl.Curl_tlssessioninfo(..)
    , Generated.Curl.Curl.cURLINFO_PTR
    , Generated.Curl.Curl.cURLINFO_MASK
    , Generated.Curl.Curl.cURLINFO_TYPEMASK
    , Generated.Curl.Curl.CURLINFO(..)
    , pattern Generated.Curl.Curl.CURLINFO_NONE
    , pattern Generated.Curl.Curl.CURLINFO_EFFECTIVE_URL
    , pattern Generated.Curl.Curl.CURLINFO_RESPONSE_CODE
    , pattern Generated.Curl.Curl.CURLINFO_TOTAL_TIME
    , pattern Generated.Curl.Curl.CURLINFO_NAMELOOKUP_TIME
    , pattern Generated.Curl.Curl.CURLINFO_CONNECT_TIME
    , pattern Generated.Curl.Curl.CURLINFO_PRETRANSFER_TIME
    , pattern Generated.Curl.Curl.CURLINFO_SIZE_UPLOAD
    , pattern Generated.Curl.Curl.CURLINFO_SIZE_UPLOAD_T
    , pattern Generated.Curl.Curl.CURLINFO_SIZE_DOWNLOAD
    , pattern Generated.Curl.Curl.CURLINFO_SIZE_DOWNLOAD_T
    , pattern Generated.Curl.Curl.CURLINFO_SPEED_DOWNLOAD
    , pattern Generated.Curl.Curl.CURLINFO_SPEED_DOWNLOAD_T
    , pattern Generated.Curl.Curl.CURLINFO_SPEED_UPLOAD
    , pattern Generated.Curl.Curl.CURLINFO_SPEED_UPLOAD_T
    , pattern Generated.Curl.Curl.CURLINFO_HEADER_SIZE
    , pattern Generated.Curl.Curl.CURLINFO_REQUEST_SIZE
    , pattern Generated.Curl.Curl.CURLINFO_SSL_VERIFYRESULT
    , pattern Generated.Curl.Curl.CURLINFO_FILETIME
    , pattern Generated.Curl.Curl.CURLINFO_FILETIME_T
    , pattern Generated.Curl.Curl.CURLINFO_CONTENT_LENGTH_DOWNLOAD
    , pattern Generated.Curl.Curl.CURLINFO_CONTENT_LENGTH_DOWNLOAD_T
    , pattern Generated.Curl.Curl.CURLINFO_CONTENT_LENGTH_UPLOAD
    , pattern Generated.Curl.Curl.CURLINFO_CONTENT_LENGTH_UPLOAD_T
    , pattern Generated.Curl.Curl.CURLINFO_STARTTRANSFER_TIME
    , pattern Generated.Curl.Curl.CURLINFO_CONTENT_TYPE
    , pattern Generated.Curl.Curl.CURLINFO_REDIRECT_TIME
    , pattern Generated.Curl.Curl.CURLINFO_REDIRECT_COUNT
    , pattern Generated.Curl.Curl.CURLINFO_PRIVATE
    , pattern Generated.Curl.Curl.CURLINFO_HTTP_CONNECTCODE
    , pattern Generated.Curl.Curl.CURLINFO_HTTPAUTH_AVAIL
    , pattern Generated.Curl.Curl.CURLINFO_PROXYAUTH_AVAIL
    , pattern Generated.Curl.Curl.CURLINFO_OS_ERRNO
    , pattern Generated.Curl.Curl.CURLINFO_NUM_CONNECTS
    , pattern Generated.Curl.Curl.CURLINFO_SSL_ENGINES
    , pattern Generated.Curl.Curl.CURLINFO_COOKIELIST
    , pattern Generated.Curl.Curl.CURLINFO_LASTSOCKET
    , pattern Generated.Curl.Curl.CURLINFO_FTP_ENTRY_PATH
    , pattern Generated.Curl.Curl.CURLINFO_REDIRECT_URL
    , pattern Generated.Curl.Curl.CURLINFO_PRIMARY_IP
    , pattern Generated.Curl.Curl.CURLINFO_APPCONNECT_TIME
    , pattern Generated.Curl.Curl.CURLINFO_CERTINFO
    , pattern Generated.Curl.Curl.CURLINFO_CONDITION_UNMET
    , pattern Generated.Curl.Curl.CURLINFO_RTSP_SESSION_ID
    , pattern Generated.Curl.Curl.CURLINFO_RTSP_CLIENT_CSEQ
    , pattern Generated.Curl.Curl.CURLINFO_RTSP_SERVER_CSEQ
    , pattern Generated.Curl.Curl.CURLINFO_RTSP_CSEQ_RECV
    , pattern Generated.Curl.Curl.CURLINFO_PRIMARY_PORT
    , pattern Generated.Curl.Curl.CURLINFO_LOCAL_IP
    , pattern Generated.Curl.Curl.CURLINFO_LOCAL_PORT
    , pattern Generated.Curl.Curl.CURLINFO_TLS_SESSION
    , pattern Generated.Curl.Curl.CURLINFO_ACTIVESOCKET
    , pattern Generated.Curl.Curl.CURLINFO_TLS_SSL_PTR
    , pattern Generated.Curl.Curl.CURLINFO_HTTP_VERSION
    , pattern Generated.Curl.Curl.CURLINFO_PROXY_SSL_VERIFYRESULT
    , pattern Generated.Curl.Curl.CURLINFO_PROTOCOL
    , pattern Generated.Curl.Curl.CURLINFO_SCHEME
    , pattern Generated.Curl.Curl.CURLINFO_TOTAL_TIME_T
    , pattern Generated.Curl.Curl.CURLINFO_NAMELOOKUP_TIME_T
    , pattern Generated.Curl.Curl.CURLINFO_CONNECT_TIME_T
    , pattern Generated.Curl.Curl.CURLINFO_PRETRANSFER_TIME_T
    , pattern Generated.Curl.Curl.CURLINFO_STARTTRANSFER_TIME_T
    , pattern Generated.Curl.Curl.CURLINFO_REDIRECT_TIME_T
    , pattern Generated.Curl.Curl.CURLINFO_APPCONNECT_TIME_T
    , pattern Generated.Curl.Curl.CURLINFO_RETRY_AFTER
    , pattern Generated.Curl.Curl.CURLINFO_EFFECTIVE_METHOD
    , pattern Generated.Curl.Curl.CURLINFO_PROXY_ERROR
    , pattern Generated.Curl.Curl.CURLINFO_REFERER
    , pattern Generated.Curl.Curl.CURLINFO_CAINFO
    , pattern Generated.Curl.Curl.CURLINFO_CAPATH
    , pattern Generated.Curl.Curl.CURLINFO_XFER_ID
    , pattern Generated.Curl.Curl.CURLINFO_CONN_ID
    , pattern Generated.Curl.Curl.CURLINFO_QUEUE_TIME_T
    , pattern Generated.Curl.Curl.CURLINFO_USED_PROXY
    , pattern Generated.Curl.Curl.CURLINFO_POSTTRANSFER_TIME_T
    , pattern Generated.Curl.Curl.CURLINFO_EARLYDATA_SENT_T
    , pattern Generated.Curl.Curl.CURLINFO_HTTPAUTH_USED
    , pattern Generated.Curl.Curl.CURLINFO_PROXYAUTH_USED
    , pattern Generated.Curl.Curl.CURLINFO_LASTONE
    , Generated.Curl.Curl.Curl_closepolicy(..)
    , pattern Generated.Curl.Curl.CURLCLOSEPOLICY_NONE
    , pattern Generated.Curl.Curl.CURLCLOSEPOLICY_OLDEST
    , pattern Generated.Curl.Curl.CURLCLOSEPOLICY_LEAST_RECENTLY_USED
    , pattern Generated.Curl.Curl.CURLCLOSEPOLICY_LEAST_TRAFFIC
    , pattern Generated.Curl.Curl.CURLCLOSEPOLICY_SLOWEST
    , pattern Generated.Curl.Curl.CURLCLOSEPOLICY_CALLBACK
    , pattern Generated.Curl.Curl.CURLCLOSEPOLICY_LAST
    , Generated.Curl.Curl.cURL_GLOBAL_SSL
    , Generated.Curl.Curl.cURL_GLOBAL_WIN32
    , Generated.Curl.Curl.cURL_GLOBAL_ALL
    , Generated.Curl.Curl.cURL_GLOBAL_NOTHING
    , Generated.Curl.Curl.cURL_GLOBAL_DEFAULT
    , Generated.Curl.Curl.cURL_GLOBAL_ACK_EINTR
    , Generated.Curl.Curl.Curl_lock_data(..)
    , pattern Generated.Curl.Curl.CURL_LOCK_DATA_NONE
    , pattern Generated.Curl.Curl.CURL_LOCK_DATA_SHARE
    , pattern Generated.Curl.Curl.CURL_LOCK_DATA_COOKIE
    , pattern Generated.Curl.Curl.CURL_LOCK_DATA_DNS
    , pattern Generated.Curl.Curl.CURL_LOCK_DATA_SSL_SESSION
    , pattern Generated.Curl.Curl.CURL_LOCK_DATA_CONNECT
    , pattern Generated.Curl.Curl.CURL_LOCK_DATA_PSL
    , pattern Generated.Curl.Curl.CURL_LOCK_DATA_HSTS
    , pattern Generated.Curl.Curl.CURL_LOCK_DATA_LAST
    , Generated.Curl.Curl.Curl_lock_access(..)
    , pattern Generated.Curl.Curl.CURL_LOCK_ACCESS_NONE
    , pattern Generated.Curl.Curl.CURL_LOCK_ACCESS_SHARED
    , pattern Generated.Curl.Curl.CURL_LOCK_ACCESS_SINGLE
    , pattern Generated.Curl.Curl.CURL_LOCK_ACCESS_LAST
    , Generated.Curl.Curl.Curl_lock_function_Aux(..)
    , Generated.Curl.Curl.Curl_lock_function(..)
    , Generated.Curl.Curl.Curl_unlock_function_Aux(..)
    , Generated.Curl.Curl.Curl_unlock_function(..)
    , Generated.Curl.Curl.CURLSHcode(..)
    , pattern Generated.Curl.Curl.CURLSHE_OK
    , pattern Generated.Curl.Curl.CURLSHE_BAD_OPTION
    , pattern Generated.Curl.Curl.CURLSHE_IN_USE
    , pattern Generated.Curl.Curl.CURLSHE_INVALID
    , pattern Generated.Curl.Curl.CURLSHE_NOMEM
    , pattern Generated.Curl.Curl.CURLSHE_NOT_BUILT_IN
    , pattern Generated.Curl.Curl.CURLSHE_LAST
    , Generated.Curl.Curl.CURLSHoption(..)
    , pattern Generated.Curl.Curl.CURLSHOPT_NONE
    , pattern Generated.Curl.Curl.CURLSHOPT_SHARE
    , pattern Generated.Curl.Curl.CURLSHOPT_UNSHARE
    , pattern Generated.Curl.Curl.CURLSHOPT_LOCKFUNC
    , pattern Generated.Curl.Curl.CURLSHOPT_UNLOCKFUNC
    , pattern Generated.Curl.Curl.CURLSHOPT_USERDATA
    , pattern Generated.Curl.Curl.CURLSHOPT_LAST
    , Generated.Curl.Curl.CURLversion(..)
    , pattern Generated.Curl.Curl.CURLVERSION_FIRST
    , pattern Generated.Curl.Curl.CURLVERSION_SECOND
    , pattern Generated.Curl.Curl.CURLVERSION_THIRD
    , pattern Generated.Curl.Curl.CURLVERSION_FOURTH
    , pattern Generated.Curl.Curl.CURLVERSION_FIFTH
    , pattern Generated.Curl.Curl.CURLVERSION_SIXTH
    , pattern Generated.Curl.Curl.CURLVERSION_SEVENTH
    , pattern Generated.Curl.Curl.CURLVERSION_EIGHTH
    , pattern Generated.Curl.Curl.CURLVERSION_NINTH
    , pattern Generated.Curl.Curl.CURLVERSION_TENTH
    , pattern Generated.Curl.Curl.CURLVERSION_ELEVENTH
    , pattern Generated.Curl.Curl.CURLVERSION_TWELFTH
    , pattern Generated.Curl.Curl.CURLVERSION_LAST
    , Generated.Curl.Curl.Curl_version_info_data(..)
    , Generated.Curl.Curl.cURL_VERSION_IPV6
    , Generated.Curl.Curl.cURL_VERSION_KERBEROS4
    , Generated.Curl.Curl.cURL_VERSION_SSL
    , Generated.Curl.Curl.cURL_VERSION_LIBZ
    , Generated.Curl.Curl.cURL_VERSION_NTLM
    , Generated.Curl.Curl.cURL_VERSION_GSSNEGOTIATE
    , Generated.Curl.Curl.cURL_VERSION_DEBUG
    , Generated.Curl.Curl.cURL_VERSION_ASYNCHDNS
    , Generated.Curl.Curl.cURL_VERSION_SPNEGO
    , Generated.Curl.Curl.cURL_VERSION_LARGEFILE
    , Generated.Curl.Curl.cURL_VERSION_IDN
    , Generated.Curl.Curl.cURL_VERSION_SSPI
    , Generated.Curl.Curl.cURL_VERSION_CONV
    , Generated.Curl.Curl.cURL_VERSION_CURLDEBUG
    , Generated.Curl.Curl.cURL_VERSION_TLSAUTH_SRP
    , Generated.Curl.Curl.cURL_VERSION_NTLM_WB
    , Generated.Curl.Curl.cURL_VERSION_HTTP2
    , Generated.Curl.Curl.cURL_VERSION_GSSAPI
    , Generated.Curl.Curl.cURL_VERSION_KERBEROS5
    , Generated.Curl.Curl.cURL_VERSION_UNIX_SOCKETS
    , Generated.Curl.Curl.cURL_VERSION_PSL
    , Generated.Curl.Curl.cURL_VERSION_HTTPS_PROXY
    , Generated.Curl.Curl.cURL_VERSION_MULTI_SSL
    , Generated.Curl.Curl.cURL_VERSION_BROTLI
    , Generated.Curl.Curl.cURL_VERSION_ALTSVC
    , Generated.Curl.Curl.cURL_VERSION_HTTP3
    , Generated.Curl.Curl.cURL_VERSION_ZSTD
    , Generated.Curl.Curl.cURL_VERSION_UNICODE
    , Generated.Curl.Curl.cURL_VERSION_HSTS
    , Generated.Curl.Curl.cURL_VERSION_GSASL
    , Generated.Curl.Curl.cURL_VERSION_THREADSAFE
    , Generated.Curl.Curl.cURLPAUSE_RECV
    , Generated.Curl.Curl.cURLPAUSE_RECV_CONT
    , Generated.Curl.Curl.cURLPAUSE_SEND
    , Generated.Curl.Curl.cURLPAUSE_SEND_CONT
    , Generated.Curl.Curl.cURLPAUSE_ALL
    , Generated.Curl.Curl.cURLPAUSE_CONT
    , Generated.Curl.Curl.Curl_ssls_export_cb(..)
    )
  where

import qualified C.Expr.HostPlatform
import qualified HsBindgen.Runtime.BitfieldPtr as BitfieldPtr
import qualified HsBindgen.Runtime.CEnum as CEnum
import qualified HsBindgen.Runtime.ConstantArray as CA
import qualified HsBindgen.Runtime.HasCBitfield as HasCBitfield
import qualified HsBindgen.Runtime.HasCField as HasCField
import qualified HsBindgen.Runtime.Internal.Prelude as RIP
import qualified HsBindgen.Runtime.LibC
import qualified HsBindgen.Runtime.Marshal as Marshal
import qualified HsBindgen.Runtime.PtrConst as PtrConst

{-| __C declaration:__ @sa_family_t@

    __defined at:__ @bits\/sockaddr.h 28:28@

    __exported by:__ @curl\/curl.h@
-}
newtype Sa_family_t = Sa_family_t
  { unwrapSa_family_t :: RIP.CUShort
  }
  deriving stock (Eq, RIP.Generic, Ord, Read, Show)
  deriving newtype
    ( RIP.Bitfield
    , RIP.Bits
    , Bounded
    , Enum
    , RIP.FiniteBits
    , RIP.HasFFIType
    , Integral
    , RIP.Ix
    , Num
    , RIP.Prim
    , Marshal.ReadRaw
    , Real
    , Marshal.StaticSize
    , RIP.Storable
    , Marshal.WriteRaw
    )

instance ( ty ~ RIP.CUShort
         ) => RIP.HasField "unwrapSa_family_t" (RIP.Ptr Sa_family_t) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapSa_family_t")

instance HasCField.HasCField Sa_family_t "unwrapSa_family_t" where

  type CFieldType Sa_family_t "unwrapSa_family_t" =
    RIP.CUShort

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @struct sockaddr@

    __defined at:__ @bits\/socket.h 184:39@

    __exported by:__ @curl\/curl.h@
-}
data Sockaddr = Sockaddr
  { sockaddr_sa_family :: Sa_family_t
    {- ^ __C declaration:__ @sa_family@

         __defined at:__ @bits\/socket.h 186:5@

         __exported by:__ @curl\/curl.h@
    -}
  , sockaddr_sa_data :: CA.ConstantArray 14 RIP.CChar
    {- ^ __C declaration:__ @sa_data@

         __defined at:__ @bits\/socket.h 187:10@

         __exported by:__ @curl\/curl.h@
    -}
  }
  deriving stock (Eq, RIP.Generic, Show)

instance Marshal.StaticSize Sockaddr where

  staticSizeOf = \_ -> (16 :: Int)

  staticAlignment = \_ -> (2 :: Int)

instance Marshal.ReadRaw Sockaddr where

  readRaw =
    \ptr0 ->
          pure Sockaddr
      <*> HasCField.readRaw (RIP.Proxy @"sockaddr_sa_family") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"sockaddr_sa_data") ptr0

instance Marshal.WriteRaw Sockaddr where

  writeRaw =
    \ptr0 ->
      \s1 ->
        case s1 of
          Sockaddr sockaddr_sa_family2 sockaddr_sa_data3 ->
               HasCField.writeRaw (RIP.Proxy @"sockaddr_sa_family") ptr0 sockaddr_sa_family2
            >> HasCField.writeRaw (RIP.Proxy @"sockaddr_sa_data") ptr0 sockaddr_sa_data3

deriving via Marshal.EquivStorable Sockaddr instance RIP.Storable Sockaddr

instance HasCField.HasCField Sockaddr "sockaddr_sa_family" where

  type CFieldType Sockaddr "sockaddr_sa_family" =
    Sa_family_t

  offset# = \_ -> \_ -> 0

instance ( ty ~ Sa_family_t
         ) => RIP.HasField "sockaddr_sa_family" (RIP.Ptr Sockaddr) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"sockaddr_sa_family")

instance HasCField.HasCField Sockaddr "sockaddr_sa_data" where

  type CFieldType Sockaddr "sockaddr_sa_data" =
    CA.ConstantArray 14 RIP.CChar

  offset# = \_ -> \_ -> 2

instance ( ty ~ CA.ConstantArray 14 RIP.CChar
         ) => RIP.HasField "sockaddr_sa_data" (RIP.Ptr Sockaddr) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"sockaddr_sa_data")

{-| __C declaration:__ @macro CURL_TYPEOF_CURL_OFF_T@

    __defined at:__ @system.h 340:13@

    __exported by:__ @curl\/curl.h@
-}
newtype CURL_TYPEOF_CURL_OFF_T = CURL_TYPEOF_CURL_OFF_T
  { unwrapCURL_TYPEOF_CURL_OFF_T :: RIP.CLong
  }
  deriving stock (Eq, RIP.Generic, Ord, Read, Show)
  deriving newtype
    ( RIP.Bitfield
    , RIP.Bits
    , Bounded
    , Enum
    , RIP.FiniteBits
    , RIP.HasFFIType
    , Integral
    , RIP.Ix
    , Num
    , RIP.Prim
    , Marshal.ReadRaw
    , Real
    , Marshal.StaticSize
    , RIP.Storable
    , Marshal.WriteRaw
    )

instance ( ty ~ RIP.CLong
         ) => RIP.HasField "unwrapCURL_TYPEOF_CURL_OFF_T" (RIP.Ptr CURL_TYPEOF_CURL_OFF_T) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCURL_TYPEOF_CURL_OFF_T")

instance HasCField.HasCField CURL_TYPEOF_CURL_OFF_T "unwrapCURL_TYPEOF_CURL_OFF_T" where

  type CFieldType CURL_TYPEOF_CURL_OFF_T "unwrapCURL_TYPEOF_CURL_OFF_T" =
    RIP.CLong

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @curl_off_t@

    __defined at:__ @system.h 396:34@

    __exported by:__ @curl\/curl.h@
-}
newtype Curl_off_t = Curl_off_t
  { unwrapCurl_off_t :: CURL_TYPEOF_CURL_OFF_T
  }
  deriving stock (Eq, RIP.Generic, Ord, Read, Show)
  deriving newtype
    ( RIP.Bitfield
    , RIP.Bits
    , Bounded
    , Enum
    , RIP.FiniteBits
    , RIP.HasFFIType
    , Integral
    , RIP.Ix
    , Num
    , RIP.Prim
    , Marshal.ReadRaw
    , Real
    , Marshal.StaticSize
    , RIP.Storable
    , Marshal.WriteRaw
    )

instance ( ty ~ CURL_TYPEOF_CURL_OFF_T
         ) => RIP.HasField "unwrapCurl_off_t" (RIP.Ptr Curl_off_t) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_off_t")

instance HasCField.HasCField Curl_off_t "unwrapCurl_off_t" where

  type CFieldType Curl_off_t "unwrapCurl_off_t" =
    CURL_TYPEOF_CURL_OFF_T

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @enum CURLcode@

    __defined at:__ @curl\/curl.h 518:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype CURLcode = CURLcode
  { unwrapCURLcode :: RIP.CUInt
  }
  deriving stock (Eq, RIP.Generic, Ord)
  deriving newtype (RIP.HasFFIType)

instance Marshal.StaticSize CURLcode where

  staticSizeOf = \_ -> (4 :: Int)

  staticAlignment = \_ -> (4 :: Int)

instance Marshal.ReadRaw CURLcode where

  readRaw =
    \ptr0 ->
          pure CURLcode
      <*> Marshal.readRawByteOff ptr0 (0 :: Int)

instance Marshal.WriteRaw CURLcode where

  writeRaw =
    \ptr0 ->
      \s1 ->
        case s1 of
          CURLcode unwrapCURLcode2 ->
            Marshal.writeRawByteOff ptr0 (0 :: Int) unwrapCURLcode2

deriving via Marshal.EquivStorable CURLcode instance RIP.Storable CURLcode

deriving via RIP.CUInt instance RIP.Prim CURLcode

instance CEnum.CEnum CURLcode where

  type CEnumZ CURLcode = RIP.CUInt

  toCEnum = CURLcode

  fromCEnum = RIP.getField @"unwrapCURLcode"

  declaredValues =
    \_ ->
      CEnum.declaredValuesFromList [ (0, RIP.singleton "CURLE_OK")
                                   , (1, RIP.singleton "CURLE_UNSUPPORTED_PROTOCOL")
                                   , (2, RIP.singleton "CURLE_FAILED_INIT")
                                   , (3, RIP.singleton "CURLE_URL_MALFORMAT")
                                   , (4, RIP.singleton "CURLE_NOT_BUILT_IN")
                                   , (5, RIP.singleton "CURLE_COULDNT_RESOLVE_PROXY")
                                   , (6, RIP.singleton "CURLE_COULDNT_RESOLVE_HOST")
                                   , (7, RIP.singleton "CURLE_COULDNT_CONNECT")
                                   , (8, RIP.singleton "CURLE_WEIRD_SERVER_REPLY")
                                   , (9, RIP.singleton "CURLE_REMOTE_ACCESS_DENIED")
                                   , (10, RIP.singleton "CURLE_FTP_ACCEPT_FAILED")
                                   , (11, RIP.singleton "CURLE_FTP_WEIRD_PASS_REPLY")
                                   , (12, RIP.singleton "CURLE_FTP_ACCEPT_TIMEOUT")
                                   , (13, RIP.singleton "CURLE_FTP_WEIRD_PASV_REPLY")
                                   , (14, RIP.singleton "CURLE_FTP_WEIRD_227_FORMAT")
                                   , (15, RIP.singleton "CURLE_FTP_CANT_GET_HOST")
                                   , (16, RIP.singleton "CURLE_HTTP2")
                                   , (17, RIP.singleton "CURLE_FTP_COULDNT_SET_TYPE")
                                   , (18, RIP.singleton "CURLE_PARTIAL_FILE")
                                   , (19, RIP.singleton "CURLE_FTP_COULDNT_RETR_FILE")
                                   , (20, RIP.singleton "CURLE_OBSOLETE20")
                                   , (21, RIP.singleton "CURLE_QUOTE_ERROR")
                                   , (22, RIP.singleton "CURLE_HTTP_RETURNED_ERROR")
                                   , (23, RIP.singleton "CURLE_WRITE_ERROR")
                                   , (24, RIP.singleton "CURLE_OBSOLETE24")
                                   , (25, RIP.singleton "CURLE_UPLOAD_FAILED")
                                   , (26, RIP.singleton "CURLE_READ_ERROR")
                                   , (27, RIP.singleton "CURLE_OUT_OF_MEMORY")
                                   , (28, RIP.singleton "CURLE_OPERATION_TIMEDOUT")
                                   , (29, RIP.singleton "CURLE_OBSOLETE29")
                                   , (30, RIP.singleton "CURLE_FTP_PORT_FAILED")
                                   , (31, RIP.singleton "CURLE_FTP_COULDNT_USE_REST")
                                   , (32, RIP.singleton "CURLE_OBSOLETE32")
                                   , (33, RIP.singleton "CURLE_RANGE_ERROR")
                                   , (34, RIP.singleton "CURLE_OBSOLETE34")
                                   , (35, RIP.singleton "CURLE_SSL_CONNECT_ERROR")
                                   , (36, RIP.singleton "CURLE_BAD_DOWNLOAD_RESUME")
                                   , (37, RIP.singleton "CURLE_FILE_COULDNT_READ_FILE")
                                   , (38, RIP.singleton "CURLE_LDAP_CANNOT_BIND")
                                   , (39, RIP.singleton "CURLE_LDAP_SEARCH_FAILED")
                                   , (40, RIP.singleton "CURLE_OBSOLETE40")
                                   , (41, RIP.singleton "CURLE_OBSOLETE41")
                                   , (42, RIP.singleton "CURLE_ABORTED_BY_CALLBACK")
                                   , (43, RIP.singleton "CURLE_BAD_FUNCTION_ARGUMENT")
                                   , (44, RIP.singleton "CURLE_OBSOLETE44")
                                   , (45, RIP.singleton "CURLE_INTERFACE_FAILED")
                                   , (46, RIP.singleton "CURLE_OBSOLETE46")
                                   , (47, RIP.singleton "CURLE_TOO_MANY_REDIRECTS")
                                   , (48, RIP.singleton "CURLE_UNKNOWN_OPTION")
                                   , (49, RIP.singleton "CURLE_SETOPT_OPTION_SYNTAX")
                                   , (50, RIP.singleton "CURLE_OBSOLETE50")
                                   , (51, RIP.singleton "CURLE_OBSOLETE51")
                                   , (52, RIP.singleton "CURLE_GOT_NOTHING")
                                   , (53, RIP.singleton "CURLE_SSL_ENGINE_NOTFOUND")
                                   , (54, RIP.singleton "CURLE_SSL_ENGINE_SETFAILED")
                                   , (55, RIP.singleton "CURLE_SEND_ERROR")
                                   , (56, RIP.singleton "CURLE_RECV_ERROR")
                                   , (57, RIP.singleton "CURLE_OBSOLETE57")
                                   , (58, RIP.singleton "CURLE_SSL_CERTPROBLEM")
                                   , (59, RIP.singleton "CURLE_SSL_CIPHER")
                                   , (60, RIP.singleton "CURLE_PEER_FAILED_VERIFICATION")
                                   , (61, RIP.singleton "CURLE_BAD_CONTENT_ENCODING")
                                   , (62, RIP.singleton "CURLE_OBSOLETE62")
                                   , (63, RIP.singleton "CURLE_FILESIZE_EXCEEDED")
                                   , (64, RIP.singleton "CURLE_USE_SSL_FAILED")
                                   , (65, RIP.singleton "CURLE_SEND_FAIL_REWIND")
                                   , (66, RIP.singleton "CURLE_SSL_ENGINE_INITFAILED")
                                   , (67, RIP.singleton "CURLE_LOGIN_DENIED")
                                   , (68, RIP.singleton "CURLE_TFTP_NOTFOUND")
                                   , (69, RIP.singleton "CURLE_TFTP_PERM")
                                   , (70, RIP.singleton "CURLE_REMOTE_DISK_FULL")
                                   , (71, RIP.singleton "CURLE_TFTP_ILLEGAL")
                                   , (72, RIP.singleton "CURLE_TFTP_UNKNOWNID")
                                   , (73, RIP.singleton "CURLE_REMOTE_FILE_EXISTS")
                                   , (74, RIP.singleton "CURLE_TFTP_NOSUCHUSER")
                                   , (75, RIP.singleton "CURLE_OBSOLETE75")
                                   , (76, RIP.singleton "CURLE_OBSOLETE76")
                                   , (77, RIP.singleton "CURLE_SSL_CACERT_BADFILE")
                                   , (78, RIP.singleton "CURLE_REMOTE_FILE_NOT_FOUND")
                                   , (79, RIP.singleton "CURLE_SSH")
                                   , (80, RIP.singleton "CURLE_SSL_SHUTDOWN_FAILED")
                                   , (81, RIP.singleton "CURLE_AGAIN")
                                   , (82, RIP.singleton "CURLE_SSL_CRL_BADFILE")
                                   , (83, RIP.singleton "CURLE_SSL_ISSUER_ERROR")
                                   , (84, RIP.singleton "CURLE_FTP_PRET_FAILED")
                                   , (85, RIP.singleton "CURLE_RTSP_CSEQ_ERROR")
                                   , (86, RIP.singleton "CURLE_RTSP_SESSION_ERROR")
                                   , (87, RIP.singleton "CURLE_FTP_BAD_FILE_LIST")
                                   , (88, RIP.singleton "CURLE_CHUNK_FAILED")
                                   , (89, RIP.singleton "CURLE_NO_CONNECTION_AVAILABLE")
                                   , (90, RIP.singleton "CURLE_SSL_PINNEDPUBKEYNOTMATCH")
                                   , (91, RIP.singleton "CURLE_SSL_INVALIDCERTSTATUS")
                                   , (92, RIP.singleton "CURLE_HTTP2_STREAM")
                                   , (93, RIP.singleton "CURLE_RECURSIVE_API_CALL")
                                   , (94, RIP.singleton "CURLE_AUTH_ERROR")
                                   , (95, RIP.singleton "CURLE_HTTP3")
                                   , (96, RIP.singleton "CURLE_QUIC_CONNECT_ERROR")
                                   , (97, RIP.singleton "CURLE_PROXY")
                                   , (98, RIP.singleton "CURLE_SSL_CLIENTCERT")
                                   , (99, RIP.singleton "CURLE_UNRECOVERABLE_POLL")
                                   , (100, RIP.singleton "CURLE_TOO_LARGE")
                                   , (101, RIP.singleton "CURLE_ECH_REQUIRED")
                                   , (102, RIP.singleton "CURL_LAST")
                                   ]

  showsUndeclared =
    CEnum.showsWrappedUndeclared "CURLcode"

  readPrecUndeclared =
    CEnum.readPrecWrappedUndeclared "CURLcode"

  isDeclared = CEnum.seqIsDeclared

  mkDeclared = CEnum.seqMkDeclared

instance CEnum.SequentialCEnum CURLcode where

  minDeclaredValue = CURLE_OK

  maxDeclaredValue = CURL_LAST

instance Show CURLcode where

  showsPrec = CEnum.shows

instance Read CURLcode where

  readPrec = CEnum.readPrec

  readList = RIP.readListDefault

  readListPrec = RIP.readListPrecDefault

instance ( ty ~ RIP.CUInt
         ) => RIP.HasField "unwrapCURLcode" (RIP.Ptr CURLcode) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCURLcode")

instance HasCField.HasCField CURLcode "unwrapCURLcode" where

  type CFieldType CURLcode "unwrapCURLcode" = RIP.CUInt

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @CURLE_OK@

    __defined at:__ @curl\/curl.h 519:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_OK :: CURLcode
pattern CURLE_OK = CURLcode 0

{-| __C declaration:__ @CURLE_UNSUPPORTED_PROTOCOL@

    __defined at:__ @curl\/curl.h 520:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_UNSUPPORTED_PROTOCOL :: CURLcode
pattern CURLE_UNSUPPORTED_PROTOCOL = CURLcode 1

{-| __C declaration:__ @CURLE_FAILED_INIT@

    __defined at:__ @curl\/curl.h 521:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_FAILED_INIT :: CURLcode
pattern CURLE_FAILED_INIT = CURLcode 2

{-| __C declaration:__ @CURLE_URL_MALFORMAT@

    __defined at:__ @curl\/curl.h 522:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_URL_MALFORMAT :: CURLcode
pattern CURLE_URL_MALFORMAT = CURLcode 3

{-| __C declaration:__ @CURLE_NOT_BUILT_IN@

    __defined at:__ @curl\/curl.h 523:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_NOT_BUILT_IN :: CURLcode
pattern CURLE_NOT_BUILT_IN = CURLcode 4

{-| __C declaration:__ @CURLE_COULDNT_RESOLVE_PROXY@

    __defined at:__ @curl\/curl.h 525:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_COULDNT_RESOLVE_PROXY :: CURLcode
pattern CURLE_COULDNT_RESOLVE_PROXY = CURLcode 5

{-| __C declaration:__ @CURLE_COULDNT_RESOLVE_HOST@

    __defined at:__ @curl\/curl.h 526:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_COULDNT_RESOLVE_HOST :: CURLcode
pattern CURLE_COULDNT_RESOLVE_HOST = CURLcode 6

{-| __C declaration:__ @CURLE_COULDNT_CONNECT@

    __defined at:__ @curl\/curl.h 527:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_COULDNT_CONNECT :: CURLcode
pattern CURLE_COULDNT_CONNECT = CURLcode 7

{-| __C declaration:__ @CURLE_WEIRD_SERVER_REPLY@

    __defined at:__ @curl\/curl.h 528:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_WEIRD_SERVER_REPLY :: CURLcode
pattern CURLE_WEIRD_SERVER_REPLY = CURLcode 8

{-| __C declaration:__ @CURLE_REMOTE_ACCESS_DENIED@

    __defined at:__ @curl\/curl.h 529:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_REMOTE_ACCESS_DENIED :: CURLcode
pattern CURLE_REMOTE_ACCESS_DENIED = CURLcode 9

{-| __C declaration:__ @CURLE_FTP_ACCEPT_FAILED@

    __defined at:__ @curl\/curl.h 532:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_FTP_ACCEPT_FAILED :: CURLcode
pattern CURLE_FTP_ACCEPT_FAILED = CURLcode 10

{-| __C declaration:__ @CURLE_FTP_WEIRD_PASS_REPLY@

    __defined at:__ @curl\/curl.h 534:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_FTP_WEIRD_PASS_REPLY :: CURLcode
pattern CURLE_FTP_WEIRD_PASS_REPLY = CURLcode 11

{-| __C declaration:__ @CURLE_FTP_ACCEPT_TIMEOUT@

    __defined at:__ @curl\/curl.h 535:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_FTP_ACCEPT_TIMEOUT :: CURLcode
pattern CURLE_FTP_ACCEPT_TIMEOUT = CURLcode 12

{-| __C declaration:__ @CURLE_FTP_WEIRD_PASV_REPLY@

    __defined at:__ @curl\/curl.h 538:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_FTP_WEIRD_PASV_REPLY :: CURLcode
pattern CURLE_FTP_WEIRD_PASV_REPLY = CURLcode 13

{-| __C declaration:__ @CURLE_FTP_WEIRD_227_FORMAT@

    __defined at:__ @curl\/curl.h 539:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_FTP_WEIRD_227_FORMAT :: CURLcode
pattern CURLE_FTP_WEIRD_227_FORMAT = CURLcode 14

{-| __C declaration:__ @CURLE_FTP_CANT_GET_HOST@

    __defined at:__ @curl\/curl.h 540:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_FTP_CANT_GET_HOST :: CURLcode
pattern CURLE_FTP_CANT_GET_HOST = CURLcode 15

{-| __C declaration:__ @CURLE_HTTP2@

    __defined at:__ @curl\/curl.h 541:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_HTTP2 :: CURLcode
pattern CURLE_HTTP2 = CURLcode 16

{-| __C declaration:__ @CURLE_FTP_COULDNT_SET_TYPE@

    __defined at:__ @curl\/curl.h 544:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_FTP_COULDNT_SET_TYPE :: CURLcode
pattern CURLE_FTP_COULDNT_SET_TYPE = CURLcode 17

{-| __C declaration:__ @CURLE_PARTIAL_FILE@

    __defined at:__ @curl\/curl.h 545:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_PARTIAL_FILE :: CURLcode
pattern CURLE_PARTIAL_FILE = CURLcode 18

{-| __C declaration:__ @CURLE_FTP_COULDNT_RETR_FILE@

    __defined at:__ @curl\/curl.h 546:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_FTP_COULDNT_RETR_FILE :: CURLcode
pattern CURLE_FTP_COULDNT_RETR_FILE = CURLcode 19

{-| __C declaration:__ @CURLE_OBSOLETE20@

    __defined at:__ @curl\/curl.h 547:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_OBSOLETE20 :: CURLcode
pattern CURLE_OBSOLETE20 = CURLcode 20

{-| __C declaration:__ @CURLE_QUOTE_ERROR@

    __defined at:__ @curl\/curl.h 548:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_QUOTE_ERROR :: CURLcode
pattern CURLE_QUOTE_ERROR = CURLcode 21

{-| __C declaration:__ @CURLE_HTTP_RETURNED_ERROR@

    __defined at:__ @curl\/curl.h 549:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_HTTP_RETURNED_ERROR :: CURLcode
pattern CURLE_HTTP_RETURNED_ERROR = CURLcode 22

{-| __C declaration:__ @CURLE_WRITE_ERROR@

    __defined at:__ @curl\/curl.h 550:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_WRITE_ERROR :: CURLcode
pattern CURLE_WRITE_ERROR = CURLcode 23

{-| __C declaration:__ @CURLE_OBSOLETE24@

    __defined at:__ @curl\/curl.h 551:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_OBSOLETE24 :: CURLcode
pattern CURLE_OBSOLETE24 = CURLcode 24

{-| __C declaration:__ @CURLE_UPLOAD_FAILED@

    __defined at:__ @curl\/curl.h 552:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_UPLOAD_FAILED :: CURLcode
pattern CURLE_UPLOAD_FAILED = CURLcode 25

{-| __C declaration:__ @CURLE_READ_ERROR@

    __defined at:__ @curl\/curl.h 553:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_READ_ERROR :: CURLcode
pattern CURLE_READ_ERROR = CURLcode 26

{-| __C declaration:__ @CURLE_OUT_OF_MEMORY@

    __defined at:__ @curl\/curl.h 554:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_OUT_OF_MEMORY :: CURLcode
pattern CURLE_OUT_OF_MEMORY = CURLcode 27

{-| __C declaration:__ @CURLE_OPERATION_TIMEDOUT@

    __defined at:__ @curl\/curl.h 555:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_OPERATION_TIMEDOUT :: CURLcode
pattern CURLE_OPERATION_TIMEDOUT = CURLcode 28

{-| __C declaration:__ @CURLE_OBSOLETE29@

    __defined at:__ @curl\/curl.h 556:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_OBSOLETE29 :: CURLcode
pattern CURLE_OBSOLETE29 = CURLcode 29

{-| __C declaration:__ @CURLE_FTP_PORT_FAILED@

    __defined at:__ @curl\/curl.h 557:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_FTP_PORT_FAILED :: CURLcode
pattern CURLE_FTP_PORT_FAILED = CURLcode 30

{-| __C declaration:__ @CURLE_FTP_COULDNT_USE_REST@

    __defined at:__ @curl\/curl.h 558:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_FTP_COULDNT_USE_REST :: CURLcode
pattern CURLE_FTP_COULDNT_USE_REST = CURLcode 31

{-| __C declaration:__ @CURLE_OBSOLETE32@

    __defined at:__ @curl\/curl.h 559:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_OBSOLETE32 :: CURLcode
pattern CURLE_OBSOLETE32 = CURLcode 32

{-| __C declaration:__ @CURLE_RANGE_ERROR@

    __defined at:__ @curl\/curl.h 560:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_RANGE_ERROR :: CURLcode
pattern CURLE_RANGE_ERROR = CURLcode 33

{-| __C declaration:__ @CURLE_OBSOLETE34@

    __defined at:__ @curl\/curl.h 561:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_OBSOLETE34 :: CURLcode
pattern CURLE_OBSOLETE34 = CURLcode 34

{-| __C declaration:__ @CURLE_SSL_CONNECT_ERROR@

    __defined at:__ @curl\/curl.h 562:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_SSL_CONNECT_ERROR :: CURLcode
pattern CURLE_SSL_CONNECT_ERROR = CURLcode 35

{-| __C declaration:__ @CURLE_BAD_DOWNLOAD_RESUME@

    __defined at:__ @curl\/curl.h 563:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_BAD_DOWNLOAD_RESUME :: CURLcode
pattern CURLE_BAD_DOWNLOAD_RESUME = CURLcode 36

{-| __C declaration:__ @CURLE_FILE_COULDNT_READ_FILE@

    __defined at:__ @curl\/curl.h 564:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_FILE_COULDNT_READ_FILE :: CURLcode
pattern CURLE_FILE_COULDNT_READ_FILE = CURLcode 37

{-| __C declaration:__ @CURLE_LDAP_CANNOT_BIND@

    __defined at:__ @curl\/curl.h 565:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_LDAP_CANNOT_BIND :: CURLcode
pattern CURLE_LDAP_CANNOT_BIND = CURLcode 38

{-| __C declaration:__ @CURLE_LDAP_SEARCH_FAILED@

    __defined at:__ @curl\/curl.h 566:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_LDAP_SEARCH_FAILED :: CURLcode
pattern CURLE_LDAP_SEARCH_FAILED = CURLcode 39

{-| __C declaration:__ @CURLE_OBSOLETE40@

    __defined at:__ @curl\/curl.h 567:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_OBSOLETE40 :: CURLcode
pattern CURLE_OBSOLETE40 = CURLcode 40

{-| __C declaration:__ @CURLE_OBSOLETE41@

    __defined at:__ @curl\/curl.h 568:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_OBSOLETE41 :: CURLcode
pattern CURLE_OBSOLETE41 = CURLcode 41

{-| __C declaration:__ @CURLE_ABORTED_BY_CALLBACK@

    __defined at:__ @curl\/curl.h 569:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_ABORTED_BY_CALLBACK :: CURLcode
pattern CURLE_ABORTED_BY_CALLBACK = CURLcode 42

{-| __C declaration:__ @CURLE_BAD_FUNCTION_ARGUMENT@

    __defined at:__ @curl\/curl.h 570:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_BAD_FUNCTION_ARGUMENT :: CURLcode
pattern CURLE_BAD_FUNCTION_ARGUMENT = CURLcode 43

{-| __C declaration:__ @CURLE_OBSOLETE44@

    __defined at:__ @curl\/curl.h 571:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_OBSOLETE44 :: CURLcode
pattern CURLE_OBSOLETE44 = CURLcode 44

{-| __C declaration:__ @CURLE_INTERFACE_FAILED@

    __defined at:__ @curl\/curl.h 572:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_INTERFACE_FAILED :: CURLcode
pattern CURLE_INTERFACE_FAILED = CURLcode 45

{-| __C declaration:__ @CURLE_OBSOLETE46@

    __defined at:__ @curl\/curl.h 573:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_OBSOLETE46 :: CURLcode
pattern CURLE_OBSOLETE46 = CURLcode 46

{-| __C declaration:__ @CURLE_TOO_MANY_REDIRECTS@

    __defined at:__ @curl\/curl.h 574:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_TOO_MANY_REDIRECTS :: CURLcode
pattern CURLE_TOO_MANY_REDIRECTS = CURLcode 47

{-| __C declaration:__ @CURLE_UNKNOWN_OPTION@

    __defined at:__ @curl\/curl.h 575:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_UNKNOWN_OPTION :: CURLcode
pattern CURLE_UNKNOWN_OPTION = CURLcode 48

{-| __C declaration:__ @CURLE_SETOPT_OPTION_SYNTAX@

    __defined at:__ @curl\/curl.h 576:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_SETOPT_OPTION_SYNTAX :: CURLcode
pattern CURLE_SETOPT_OPTION_SYNTAX = CURLcode 49

{-| __C declaration:__ @CURLE_OBSOLETE50@

    __defined at:__ @curl\/curl.h 577:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_OBSOLETE50 :: CURLcode
pattern CURLE_OBSOLETE50 = CURLcode 50

{-| __C declaration:__ @CURLE_OBSOLETE51@

    __defined at:__ @curl\/curl.h 578:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_OBSOLETE51 :: CURLcode
pattern CURLE_OBSOLETE51 = CURLcode 51

{-| __C declaration:__ @CURLE_GOT_NOTHING@

    __defined at:__ @curl\/curl.h 579:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_GOT_NOTHING :: CURLcode
pattern CURLE_GOT_NOTHING = CURLcode 52

{-| __C declaration:__ @CURLE_SSL_ENGINE_NOTFOUND@

    __defined at:__ @curl\/curl.h 580:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_SSL_ENGINE_NOTFOUND :: CURLcode
pattern CURLE_SSL_ENGINE_NOTFOUND = CURLcode 53

{-| __C declaration:__ @CURLE_SSL_ENGINE_SETFAILED@

    __defined at:__ @curl\/curl.h 581:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_SSL_ENGINE_SETFAILED :: CURLcode
pattern CURLE_SSL_ENGINE_SETFAILED = CURLcode 54

{-| __C declaration:__ @CURLE_SEND_ERROR@

    __defined at:__ @curl\/curl.h 583:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_SEND_ERROR :: CURLcode
pattern CURLE_SEND_ERROR = CURLcode 55

{-| __C declaration:__ @CURLE_RECV_ERROR@

    __defined at:__ @curl\/curl.h 584:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_RECV_ERROR :: CURLcode
pattern CURLE_RECV_ERROR = CURLcode 56

{-| __C declaration:__ @CURLE_OBSOLETE57@

    __defined at:__ @curl\/curl.h 585:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_OBSOLETE57 :: CURLcode
pattern CURLE_OBSOLETE57 = CURLcode 57

{-| __C declaration:__ @CURLE_SSL_CERTPROBLEM@

    __defined at:__ @curl\/curl.h 586:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_SSL_CERTPROBLEM :: CURLcode
pattern CURLE_SSL_CERTPROBLEM = CURLcode 58

{-| __C declaration:__ @CURLE_SSL_CIPHER@

    __defined at:__ @curl\/curl.h 587:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_SSL_CIPHER :: CURLcode
pattern CURLE_SSL_CIPHER = CURLcode 59

{-| __C declaration:__ @CURLE_PEER_FAILED_VERIFICATION@

    __defined at:__ @curl\/curl.h 588:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_PEER_FAILED_VERIFICATION :: CURLcode
pattern CURLE_PEER_FAILED_VERIFICATION = CURLcode 60

{-| __C declaration:__ @CURLE_BAD_CONTENT_ENCODING@

    __defined at:__ @curl\/curl.h 590:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_BAD_CONTENT_ENCODING :: CURLcode
pattern CURLE_BAD_CONTENT_ENCODING = CURLcode 61

{-| __C declaration:__ @CURLE_OBSOLETE62@

    __defined at:__ @curl\/curl.h 591:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_OBSOLETE62 :: CURLcode
pattern CURLE_OBSOLETE62 = CURLcode 62

{-| __C declaration:__ @CURLE_FILESIZE_EXCEEDED@

    __defined at:__ @curl\/curl.h 592:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_FILESIZE_EXCEEDED :: CURLcode
pattern CURLE_FILESIZE_EXCEEDED = CURLcode 63

{-| __C declaration:__ @CURLE_USE_SSL_FAILED@

    __defined at:__ @curl\/curl.h 593:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_USE_SSL_FAILED :: CURLcode
pattern CURLE_USE_SSL_FAILED = CURLcode 64

{-| __C declaration:__ @CURLE_SEND_FAIL_REWIND@

    __defined at:__ @curl\/curl.h 594:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_SEND_FAIL_REWIND :: CURLcode
pattern CURLE_SEND_FAIL_REWIND = CURLcode 65

{-| __C declaration:__ @CURLE_SSL_ENGINE_INITFAILED@

    __defined at:__ @curl\/curl.h 596:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_SSL_ENGINE_INITFAILED :: CURLcode
pattern CURLE_SSL_ENGINE_INITFAILED = CURLcode 66

{-| __C declaration:__ @CURLE_LOGIN_DENIED@

    __defined at:__ @curl\/curl.h 597:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_LOGIN_DENIED :: CURLcode
pattern CURLE_LOGIN_DENIED = CURLcode 67

{-| __C declaration:__ @CURLE_TFTP_NOTFOUND@

    __defined at:__ @curl\/curl.h 599:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_TFTP_NOTFOUND :: CURLcode
pattern CURLE_TFTP_NOTFOUND = CURLcode 68

{-| __C declaration:__ @CURLE_TFTP_PERM@

    __defined at:__ @curl\/curl.h 600:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_TFTP_PERM :: CURLcode
pattern CURLE_TFTP_PERM = CURLcode 69

{-| __C declaration:__ @CURLE_REMOTE_DISK_FULL@

    __defined at:__ @curl\/curl.h 601:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_REMOTE_DISK_FULL :: CURLcode
pattern CURLE_REMOTE_DISK_FULL = CURLcode 70

{-| __C declaration:__ @CURLE_TFTP_ILLEGAL@

    __defined at:__ @curl\/curl.h 602:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_TFTP_ILLEGAL :: CURLcode
pattern CURLE_TFTP_ILLEGAL = CURLcode 71

{-| __C declaration:__ @CURLE_TFTP_UNKNOWNID@

    __defined at:__ @curl\/curl.h 603:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_TFTP_UNKNOWNID :: CURLcode
pattern CURLE_TFTP_UNKNOWNID = CURLcode 72

{-| __C declaration:__ @CURLE_REMOTE_FILE_EXISTS@

    __defined at:__ @curl\/curl.h 604:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_REMOTE_FILE_EXISTS :: CURLcode
pattern CURLE_REMOTE_FILE_EXISTS = CURLcode 73

{-| __C declaration:__ @CURLE_TFTP_NOSUCHUSER@

    __defined at:__ @curl\/curl.h 605:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_TFTP_NOSUCHUSER :: CURLcode
pattern CURLE_TFTP_NOSUCHUSER = CURLcode 74

{-| __C declaration:__ @CURLE_OBSOLETE75@

    __defined at:__ @curl\/curl.h 606:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_OBSOLETE75 :: CURLcode
pattern CURLE_OBSOLETE75 = CURLcode 75

{-| __C declaration:__ @CURLE_OBSOLETE76@

    __defined at:__ @curl\/curl.h 607:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_OBSOLETE76 :: CURLcode
pattern CURLE_OBSOLETE76 = CURLcode 76

{-| __C declaration:__ @CURLE_SSL_CACERT_BADFILE@

    __defined at:__ @curl\/curl.h 608:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_SSL_CACERT_BADFILE :: CURLcode
pattern CURLE_SSL_CACERT_BADFILE = CURLcode 77

{-| __C declaration:__ @CURLE_REMOTE_FILE_NOT_FOUND@

    __defined at:__ @curl\/curl.h 610:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_REMOTE_FILE_NOT_FOUND :: CURLcode
pattern CURLE_REMOTE_FILE_NOT_FOUND = CURLcode 78

{-| __C declaration:__ @CURLE_SSH@

    __defined at:__ @curl\/curl.h 611:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_SSH :: CURLcode
pattern CURLE_SSH = CURLcode 79

{-| __C declaration:__ @CURLE_SSL_SHUTDOWN_FAILED@

    __defined at:__ @curl\/curl.h 615:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_SSL_SHUTDOWN_FAILED :: CURLcode
pattern CURLE_SSL_SHUTDOWN_FAILED = CURLcode 80

{-| __C declaration:__ @CURLE_AGAIN@

    __defined at:__ @curl\/curl.h 617:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_AGAIN :: CURLcode
pattern CURLE_AGAIN = CURLcode 81

{-| __C declaration:__ @CURLE_SSL_CRL_BADFILE@

    __defined at:__ @curl\/curl.h 620:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_SSL_CRL_BADFILE :: CURLcode
pattern CURLE_SSL_CRL_BADFILE = CURLcode 82

{-| __C declaration:__ @CURLE_SSL_ISSUER_ERROR@

    __defined at:__ @curl\/curl.h 622:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_SSL_ISSUER_ERROR :: CURLcode
pattern CURLE_SSL_ISSUER_ERROR = CURLcode 83

{-| __C declaration:__ @CURLE_FTP_PRET_FAILED@

    __defined at:__ @curl\/curl.h 624:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_FTP_PRET_FAILED :: CURLcode
pattern CURLE_FTP_PRET_FAILED = CURLcode 84

{-| __C declaration:__ @CURLE_RTSP_CSEQ_ERROR@

    __defined at:__ @curl\/curl.h 625:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_RTSP_CSEQ_ERROR :: CURLcode
pattern CURLE_RTSP_CSEQ_ERROR = CURLcode 85

{-| __C declaration:__ @CURLE_RTSP_SESSION_ERROR@

    __defined at:__ @curl\/curl.h 626:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_RTSP_SESSION_ERROR :: CURLcode
pattern CURLE_RTSP_SESSION_ERROR = CURLcode 86

{-| __C declaration:__ @CURLE_FTP_BAD_FILE_LIST@

    __defined at:__ @curl\/curl.h 627:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_FTP_BAD_FILE_LIST :: CURLcode
pattern CURLE_FTP_BAD_FILE_LIST = CURLcode 87

{-| __C declaration:__ @CURLE_CHUNK_FAILED@

    __defined at:__ @curl\/curl.h 628:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_CHUNK_FAILED :: CURLcode
pattern CURLE_CHUNK_FAILED = CURLcode 88

{-| __C declaration:__ @CURLE_NO_CONNECTION_AVAILABLE@

    __defined at:__ @curl\/curl.h 629:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_NO_CONNECTION_AVAILABLE :: CURLcode
pattern CURLE_NO_CONNECTION_AVAILABLE = CURLcode 89

{-| __C declaration:__ @CURLE_SSL_PINNEDPUBKEYNOTMATCH@

    __defined at:__ @curl\/curl.h 631:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_SSL_PINNEDPUBKEYNOTMATCH :: CURLcode
pattern CURLE_SSL_PINNEDPUBKEYNOTMATCH = CURLcode 90

{-| __C declaration:__ @CURLE_SSL_INVALIDCERTSTATUS@

    __defined at:__ @curl\/curl.h 633:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_SSL_INVALIDCERTSTATUS :: CURLcode
pattern CURLE_SSL_INVALIDCERTSTATUS = CURLcode 91

{-| __C declaration:__ @CURLE_HTTP2_STREAM@

    __defined at:__ @curl\/curl.h 634:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_HTTP2_STREAM :: CURLcode
pattern CURLE_HTTP2_STREAM = CURLcode 92

{-| __C declaration:__ @CURLE_RECURSIVE_API_CALL@

    __defined at:__ @curl\/curl.h 636:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_RECURSIVE_API_CALL :: CURLcode
pattern CURLE_RECURSIVE_API_CALL = CURLcode 93

{-| __C declaration:__ @CURLE_AUTH_ERROR@

    __defined at:__ @curl\/curl.h 638:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_AUTH_ERROR :: CURLcode
pattern CURLE_AUTH_ERROR = CURLcode 94

{-| __C declaration:__ @CURLE_HTTP3@

    __defined at:__ @curl\/curl.h 640:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_HTTP3 :: CURLcode
pattern CURLE_HTTP3 = CURLcode 95

{-| __C declaration:__ @CURLE_QUIC_CONNECT_ERROR@

    __defined at:__ @curl\/curl.h 641:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_QUIC_CONNECT_ERROR :: CURLcode
pattern CURLE_QUIC_CONNECT_ERROR = CURLcode 96

{-| __C declaration:__ @CURLE_PROXY@

    __defined at:__ @curl\/curl.h 642:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_PROXY :: CURLcode
pattern CURLE_PROXY = CURLcode 97

{-| __C declaration:__ @CURLE_SSL_CLIENTCERT@

    __defined at:__ @curl\/curl.h 643:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_SSL_CLIENTCERT :: CURLcode
pattern CURLE_SSL_CLIENTCERT = CURLcode 98

{-| __C declaration:__ @CURLE_UNRECOVERABLE_POLL@

    __defined at:__ @curl\/curl.h 644:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_UNRECOVERABLE_POLL :: CURLcode
pattern CURLE_UNRECOVERABLE_POLL = CURLcode 99

{-| __C declaration:__ @CURLE_TOO_LARGE@

    __defined at:__ @curl\/curl.h 645:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_TOO_LARGE :: CURLcode
pattern CURLE_TOO_LARGE = CURLcode 100

{-| __C declaration:__ @CURLE_ECH_REQUIRED@

    __defined at:__ @curl\/curl.h 646:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLE_ECH_REQUIRED :: CURLcode
pattern CURLE_ECH_REQUIRED = CURLcode 101

{-| __C declaration:__ @CURL_LAST@

    __defined at:__ @curl\/curl.h 647:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURL_LAST :: CURLcode
pattern CURL_LAST = CURLcode 102

{-| __C declaration:__ @enum CURLoption@

    __defined at:__ @curl\/curl.h 1142:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype CURLoption = CURLoption
  { unwrapCURLoption :: RIP.CUInt
  }
  deriving stock (Eq, RIP.Generic, Ord)
  deriving newtype (RIP.HasFFIType)

instance Marshal.StaticSize CURLoption where

  staticSizeOf = \_ -> (4 :: Int)

  staticAlignment = \_ -> (4 :: Int)

instance Marshal.ReadRaw CURLoption where

  readRaw =
    \ptr0 ->
          pure CURLoption
      <*> Marshal.readRawByteOff ptr0 (0 :: Int)

instance Marshal.WriteRaw CURLoption where

  writeRaw =
    \ptr0 ->
      \s1 ->
        case s1 of
          CURLoption unwrapCURLoption2 ->
            Marshal.writeRawByteOff ptr0 (0 :: Int) unwrapCURLoption2

deriving via Marshal.EquivStorable CURLoption instance RIP.Storable CURLoption

deriving via RIP.CUInt instance RIP.Prim CURLoption

instance CEnum.CEnum CURLoption where

  type CEnumZ CURLoption = RIP.CUInt

  toCEnum = CURLoption

  fromCEnum = RIP.getField @"unwrapCURLoption"

  declaredValues =
    \_ ->
      CEnum.declaredValuesFromList [ (3, RIP.singleton "CURLOPT_PORT")
                                   , (13, RIP.singleton "CURLOPT_TIMEOUT")
                                   , (14, RIP.singleton "CURLOPT_INFILESIZE")
                                   , (19, RIP.singleton "CURLOPT_LOW_SPEED_LIMIT")
                                   , (20, RIP.singleton "CURLOPT_LOW_SPEED_TIME")
                                   , (21, RIP.singleton "CURLOPT_RESUME_FROM")
                                   , (27, RIP.singleton "CURLOPT_CRLF")
                                   , (32, RIP.singleton "CURLOPT_SSLVERSION")
                                   , (33, RIP.singleton "CURLOPT_TIMECONDITION")
                                   , (34, RIP.singleton "CURLOPT_TIMEVALUE")
                                   , (41, RIP.singleton "CURLOPT_VERBOSE")
                                   , (42, RIP.singleton "CURLOPT_HEADER")
                                   , (43, RIP.singleton "CURLOPT_NOPROGRESS")
                                   , (44, RIP.singleton "CURLOPT_NOBODY")
                                   , (45, RIP.singleton "CURLOPT_FAILONERROR")
                                   , (46, RIP.singleton "CURLOPT_UPLOAD")
                                   , (47, RIP.singleton "CURLOPT_POST")
                                   , (48, RIP.singleton "CURLOPT_DIRLISTONLY")
                                   , (50, RIP.singleton "CURLOPT_APPEND")
                                   , (51, RIP.singleton "CURLOPT_NETRC")
                                   , (52, RIP.singleton "CURLOPT_FOLLOWLOCATION")
                                   , (53, RIP.singleton "CURLOPT_TRANSFERTEXT")
                                   , (54, RIP.singleton "CURLOPT_PUT")
                                   , (58, RIP.singleton "CURLOPT_AUTOREFERER")
                                   , (59, RIP.singleton "CURLOPT_PROXYPORT")
                                   , (60, RIP.singleton "CURLOPT_POSTFIELDSIZE")
                                   , (61, RIP.singleton "CURLOPT_HTTPPROXYTUNNEL")
                                   , (64, RIP.singleton "CURLOPT_SSL_VERIFYPEER")
                                   , (68, RIP.singleton "CURLOPT_MAXREDIRS")
                                   , (69, RIP.singleton "CURLOPT_FILETIME")
                                   , (71, RIP.singleton "CURLOPT_MAXCONNECTS")
                                   , (74, RIP.singleton "CURLOPT_FRESH_CONNECT")
                                   , (75, RIP.singleton "CURLOPT_FORBID_REUSE")
                                   , (78, RIP.singleton "CURLOPT_CONNECTTIMEOUT")
                                   , (80, RIP.singleton "CURLOPT_HTTPGET")
                                   , (81, RIP.singleton "CURLOPT_SSL_VERIFYHOST")
                                   , (84, RIP.singleton "CURLOPT_HTTP_VERSION")
                                   , (85, RIP.singleton "CURLOPT_FTP_USE_EPSV")
                                   , (90, RIP.singleton "CURLOPT_SSLENGINE_DEFAULT")
                                   , (91, RIP.singleton "CURLOPT_DNS_USE_GLOBAL_CACHE")
                                   , (92, RIP.singleton "CURLOPT_DNS_CACHE_TIMEOUT")
                                   , (96, RIP.singleton "CURLOPT_COOKIESESSION")
                                   , (98, RIP.singleton "CURLOPT_BUFFERSIZE")
                                   , (99, RIP.singleton "CURLOPT_NOSIGNAL")
                                   , (101, RIP.singleton "CURLOPT_PROXYTYPE")
                                   , (105, RIP.singleton "CURLOPT_UNRESTRICTED_AUTH")
                                   , (106, RIP.singleton "CURLOPT_FTP_USE_EPRT")
                                   , (107, RIP.singleton "CURLOPT_HTTPAUTH")
                                   , (110, RIP.singleton "CURLOPT_FTP_CREATE_MISSING_DIRS")
                                   , (111, RIP.singleton "CURLOPT_PROXYAUTH")
                                   , (112, RIP.singleton "CURLOPT_SERVER_RESPONSE_TIMEOUT")
                                   , (113, RIP.singleton "CURLOPT_IPRESOLVE")
                                   , (114, RIP.singleton "CURLOPT_MAXFILESIZE")
                                   , (119, RIP.singleton "CURLOPT_USE_SSL")
                                   , (121, RIP.singleton "CURLOPT_TCP_NODELAY")
                                   , (129, RIP.singleton "CURLOPT_FTPSSLAUTH")
                                   , (136, RIP.singleton "CURLOPT_IGNORE_CONTENT_LENGTH")
                                   , (137, RIP.singleton "CURLOPT_FTP_SKIP_PASV_IP")
                                   , (138, RIP.singleton "CURLOPT_FTP_FILEMETHOD")
                                   , (139, RIP.singleton "CURLOPT_LOCALPORT")
                                   , (140, RIP.singleton "CURLOPT_LOCALPORTRANGE")
                                   , (141, RIP.singleton "CURLOPT_CONNECT_ONLY")
                                   , (150, RIP.singleton "CURLOPT_SSL_SESSIONID_CACHE")
                                   , (151, RIP.singleton "CURLOPT_SSH_AUTH_TYPES")
                                   , (154, RIP.singleton "CURLOPT_FTP_SSL_CCC")
                                   , (155, RIP.singleton "CURLOPT_TIMEOUT_MS")
                                   , (156, RIP.singleton "CURLOPT_CONNECTTIMEOUT_MS")
                                   , (157, RIP.singleton "CURLOPT_HTTP_TRANSFER_DECODING")
                                   , (158, RIP.singleton "CURLOPT_HTTP_CONTENT_DECODING")
                                   , (159, RIP.singleton "CURLOPT_NEW_FILE_PERMS")
                                   , (160, RIP.singleton "CURLOPT_NEW_DIRECTORY_PERMS")
                                   , (161, RIP.singleton "CURLOPT_POSTREDIR")
                                   , (166, RIP.singleton "CURLOPT_PROXY_TRANSFER_MODE")
                                   , (171, RIP.singleton "CURLOPT_ADDRESS_SCOPE")
                                   , (172, RIP.singleton "CURLOPT_CERTINFO")
                                   , (178, RIP.singleton "CURLOPT_TFTP_BLKSIZE")
                                   , (180, RIP.singleton "CURLOPT_SOCKS5_GSSAPI_NEC")
                                   , (181, RIP.singleton "CURLOPT_PROTOCOLS")
                                   , (182, RIP.singleton "CURLOPT_REDIR_PROTOCOLS")
                                   , (188, RIP.singleton "CURLOPT_FTP_USE_PRET")
                                   , (189, RIP.singleton "CURLOPT_RTSP_REQUEST")
                                   , (193, RIP.singleton "CURLOPT_RTSP_CLIENT_CSEQ")
                                   , (194, RIP.singleton "CURLOPT_RTSP_SERVER_CSEQ")
                                   , (197, RIP.singleton "CURLOPT_WILDCARDMATCH")
                                   , (207, RIP.singleton "CURLOPT_TRANSFER_ENCODING")
                                   , (210, RIP.singleton "CURLOPT_GSSAPI_DELEGATION")
                                   , (212, RIP.singleton "CURLOPT_ACCEPTTIMEOUT_MS")
                                   , (213, RIP.singleton "CURLOPT_TCP_KEEPALIVE")
                                   , (214, RIP.singleton "CURLOPT_TCP_KEEPIDLE")
                                   , (215, RIP.singleton "CURLOPT_TCP_KEEPINTVL")
                                   , (216, RIP.singleton "CURLOPT_SSL_OPTIONS")
                                   , (218, RIP.singleton "CURLOPT_SASL_IR")
                                   , (225, RIP.singleton "CURLOPT_SSL_ENABLE_NPN")
                                   , (226, RIP.singleton "CURLOPT_SSL_ENABLE_ALPN")
                                   , (227, RIP.singleton "CURLOPT_EXPECT_100_TIMEOUT_MS")
                                   , (229, RIP.singleton "CURLOPT_HEADEROPT")
                                   , (232, RIP.singleton "CURLOPT_SSL_VERIFYSTATUS")
                                   , (233, RIP.singleton "CURLOPT_SSL_FALSESTART")
                                   , (234, RIP.singleton "CURLOPT_PATH_AS_IS")
                                   , (237, RIP.singleton "CURLOPT_PIPEWAIT")
                                   , (239, RIP.singleton "CURLOPT_STREAM_WEIGHT")
                                   , (242, RIP.singleton "CURLOPT_TFTP_NO_OPTIONS")
                                   , (244, RIP.singleton "CURLOPT_TCP_FASTOPEN")
                                   , (245, RIP.singleton "CURLOPT_KEEP_SENDING_ON_ERROR")
                                   , (248, RIP.singleton "CURLOPT_PROXY_SSL_VERIFYPEER")
                                   , (249, RIP.singleton "CURLOPT_PROXY_SSL_VERIFYHOST")
                                   , (250, RIP.singleton "CURLOPT_PROXY_SSLVERSION")
                                   , (261, RIP.singleton "CURLOPT_PROXY_SSL_OPTIONS")
                                   , (265, RIP.singleton "CURLOPT_SUPPRESS_CONNECT_HEADERS")
                                   , (267, RIP.singleton "CURLOPT_SOCKS5_AUTH")
                                   , (268, RIP.singleton "CURLOPT_SSH_COMPRESSION")
                                   , (271, RIP.singleton "CURLOPT_HAPPY_EYEBALLS_TIMEOUT_MS")
                                   , (274, RIP.singleton "CURLOPT_HAPROXYPROTOCOL")
                                   , (275, RIP.singleton "CURLOPT_DNS_SHUFFLE_ADDRESSES")
                                   , (278, RIP.singleton "CURLOPT_DISALLOW_USERNAME_IN_URL")
                                   , (280, RIP.singleton "CURLOPT_UPLOAD_BUFFERSIZE")
                                   , (281, RIP.singleton "CURLOPT_UPKEEP_INTERVAL_MS")
                                   , (285, RIP.singleton "CURLOPT_HTTP09_ALLOWED")
                                   , (286, RIP.singleton "CURLOPT_ALTSVC_CTRL")
                                   , (288, RIP.singleton "CURLOPT_MAXAGE_CONN")
                                   , (290, RIP.singleton "CURLOPT_MAIL_RCPT_ALLOWFAILS")
                                   , (299, RIP.singleton "CURLOPT_HSTS_CTRL")
                                   , (306, RIP.singleton "CURLOPT_DOH_SSL_VERIFYPEER")
                                   , (307, RIP.singleton "CURLOPT_DOH_SSL_VERIFYHOST")
                                   , (308, RIP.singleton "CURLOPT_DOH_SSL_VERIFYSTATUS")
                                   , (314, RIP.singleton "CURLOPT_MAXLIFETIME_CONN")
                                   , (315, RIP.singleton "CURLOPT_MIME_OPTIONS")
                                   , (320, RIP.singleton "CURLOPT_WS_OPTIONS")
                                   , (321, RIP.singleton "CURLOPT_CA_CACHE_TIMEOUT")
                                   , (322, RIP.singleton "CURLOPT_QUICK_EXIT")
                                   , (324, RIP.singleton "CURLOPT_SERVER_RESPONSE_TIMEOUT_MS")
                                   , (326, RIP.singleton "CURLOPT_TCP_KEEPCNT")
                                   , (327, RIP.singleton "CURLOPT_UPLOAD_FLAGS")
                                   , (10001, RIP.singleton "CURLOPT_WRITEDATA")
                                   , (10002, RIP.singleton "CURLOPT_URL")
                                   , (10004, RIP.singleton "CURLOPT_PROXY")
                                   , (10005, RIP.singleton "CURLOPT_USERPWD")
                                   , (10006, RIP.singleton "CURLOPT_PROXYUSERPWD")
                                   , (10007, RIP.singleton "CURLOPT_RANGE")
                                   , (10009, RIP.singleton "CURLOPT_READDATA")
                                   , (10010, RIP.singleton "CURLOPT_ERRORBUFFER")
                                   , (10015, RIP.singleton "CURLOPT_POSTFIELDS")
                                   , (10016, RIP.singleton "CURLOPT_REFERER")
                                   , (10017, RIP.singleton "CURLOPT_FTPPORT")
                                   , (10018, RIP.singleton "CURLOPT_USERAGENT")
                                   , (10022, RIP.singleton "CURLOPT_COOKIE")
                                   , (10023, RIP.singleton "CURLOPT_HTTPHEADER")
                                   , (10024, RIP.singleton "CURLOPT_HTTPPOST")
                                   , (10025, RIP.singleton "CURLOPT_SSLCERT")
                                   , (10026, RIP.singleton "CURLOPT_KEYPASSWD")
                                   , (10028, RIP.singleton "CURLOPT_QUOTE")
                                   , (10029, RIP.singleton "CURLOPT_HEADERDATA")
                                   , (10031, RIP.singleton "CURLOPT_COOKIEFILE")
                                   , (10036, RIP.singleton "CURLOPT_CUSTOMREQUEST")
                                   , (10037, RIP.singleton "CURLOPT_STDERR")
                                   , (10039, RIP.singleton "CURLOPT_POSTQUOTE")
                                   , (10057, RIP.singleton "CURLOPT_XFERINFODATA")
                                   , (10062, RIP.singleton "CURLOPT_INTERFACE")
                                   , (10063, RIP.singleton "CURLOPT_KRBLEVEL")
                                   , (10065, RIP.singleton "CURLOPT_CAINFO")
                                   , (10070, RIP.singleton "CURLOPT_TELNETOPTIONS")
                                   , (10076, RIP.singleton "CURLOPT_RANDOM_FILE")
                                   , (10077, RIP.singleton "CURLOPT_EGDSOCKET")
                                   , (10082, RIP.singleton "CURLOPT_COOKIEJAR")
                                   , (10083, RIP.singleton "CURLOPT_SSL_CIPHER_LIST")
                                   , (10086, RIP.singleton "CURLOPT_SSLCERTTYPE")
                                   , (10087, RIP.singleton "CURLOPT_SSLKEY")
                                   , (10088, RIP.singleton "CURLOPT_SSLKEYTYPE")
                                   , (10089, RIP.singleton "CURLOPT_SSLENGINE")
                                   , (10093, RIP.singleton "CURLOPT_PREQUOTE")
                                   , (10095, RIP.singleton "CURLOPT_DEBUGDATA")
                                   , (10097, RIP.singleton "CURLOPT_CAPATH")
                                   , (10100, RIP.singleton "CURLOPT_SHARE")
                                   , (10102, RIP.singleton "CURLOPT_ACCEPT_ENCODING")
                                   , (10103, RIP.singleton "CURLOPT_PRIVATE")
                                   , (10104, RIP.singleton "CURLOPT_HTTP200ALIASES")
                                   , (10109, RIP.singleton "CURLOPT_SSL_CTX_DATA")
                                   , (10118, RIP.singleton "CURLOPT_NETRC_FILE")
                                   , (10131, RIP.singleton "CURLOPT_IOCTLDATA")
                                   , (10134, RIP.singleton "CURLOPT_FTP_ACCOUNT")
                                   , (10135, RIP.singleton "CURLOPT_COOKIELIST")
                                   , (10147, RIP.singleton "CURLOPT_FTP_ALTERNATIVE_TO_USER")
                                   , (10149, RIP.singleton "CURLOPT_SOCKOPTDATA")
                                   , (10152, RIP.singleton "CURLOPT_SSH_PUBLIC_KEYFILE")
                                   , (10153, RIP.singleton "CURLOPT_SSH_PRIVATE_KEYFILE")
                                   , (10162, RIP.singleton "CURLOPT_SSH_HOST_PUBLIC_KEY_MD5")
                                   , (10164, RIP.singleton "CURLOPT_OPENSOCKETDATA")
                                   , (10165, RIP.singleton "CURLOPT_COPYPOSTFIELDS")
                                   , (10168, RIP.singleton "CURLOPT_SEEKDATA")
                                   , (10169, RIP.singleton "CURLOPT_CRLFILE")
                                   , (10170, RIP.singleton "CURLOPT_ISSUERCERT")
                                   , (10173, RIP.singleton "CURLOPT_USERNAME")
                                   , (10174, RIP.singleton "CURLOPT_PASSWORD")
                                   , (10175, RIP.singleton "CURLOPT_PROXYUSERNAME")
                                   , (10176, RIP.singleton "CURLOPT_PROXYPASSWORD")
                                   , (10177, RIP.singleton "CURLOPT_NOPROXY")
                                   , (10179, RIP.singleton "CURLOPT_SOCKS5_GSSAPI_SERVICE")
                                   , (10183, RIP.singleton "CURLOPT_SSH_KNOWNHOSTS")
                                   , (10185, RIP.singleton "CURLOPT_SSH_KEYDATA")
                                   , (10186, RIP.singleton "CURLOPT_MAIL_FROM")
                                   , (10187, RIP.singleton "CURLOPT_MAIL_RCPT")
                                   , (10190, RIP.singleton "CURLOPT_RTSP_SESSION_ID")
                                   , (10191, RIP.singleton "CURLOPT_RTSP_STREAM_URI")
                                   , (10192, RIP.singleton "CURLOPT_RTSP_TRANSPORT")
                                   , (10195, RIP.singleton "CURLOPT_INTERLEAVEDATA")
                                   , (10201, RIP.singleton "CURLOPT_CHUNK_DATA")
                                   , (10202, RIP.singleton "CURLOPT_FNMATCH_DATA")
                                   , (10203, RIP.singleton "CURLOPT_RESOLVE")
                                   , (10204, RIP.singleton "CURLOPT_TLSAUTH_USERNAME")
                                   , (10205, RIP.singleton "CURLOPT_TLSAUTH_PASSWORD")
                                   , (10206, RIP.singleton "CURLOPT_TLSAUTH_TYPE")
                                   , (10209, RIP.singleton "CURLOPT_CLOSESOCKETDATA")
                                   , (10211, RIP.singleton "CURLOPT_DNS_SERVERS")
                                   , (10217, RIP.singleton "CURLOPT_MAIL_AUTH")
                                   , (10220, RIP.singleton "CURLOPT_XOAUTH2_BEARER")
                                   , (10221, RIP.singleton "CURLOPT_DNS_INTERFACE")
                                   , (10222, RIP.singleton "CURLOPT_DNS_LOCAL_IP4")
                                   , (10223, RIP.singleton "CURLOPT_DNS_LOCAL_IP6")
                                   , (10224, RIP.singleton "CURLOPT_LOGIN_OPTIONS")
                                   , (10228, RIP.singleton "CURLOPT_PROXYHEADER")
                                   , (10230, RIP.singleton "CURLOPT_PINNEDPUBLICKEY")
                                   , (10231, RIP.singleton "CURLOPT_UNIX_SOCKET_PATH")
                                   , (10235, RIP.singleton "CURLOPT_PROXY_SERVICE_NAME")
                                   , (10236, RIP.singleton "CURLOPT_SERVICE_NAME")
                                   , (10238, RIP.singleton "CURLOPT_DEFAULT_PROTOCOL")
                                   , (10240, RIP.singleton "CURLOPT_STREAM_DEPENDS")
                                   , (10241, RIP.singleton "CURLOPT_STREAM_DEPENDS_E")
                                   , (10243, RIP.singleton "CURLOPT_CONNECT_TO")
                                   , (10246, RIP.singleton "CURLOPT_PROXY_CAINFO")
                                   , (10247, RIP.singleton "CURLOPT_PROXY_CAPATH")
                                   , (10251, RIP.singleton "CURLOPT_PROXY_TLSAUTH_USERNAME")
                                   , (10252, RIP.singleton "CURLOPT_PROXY_TLSAUTH_PASSWORD")
                                   , (10253, RIP.singleton "CURLOPT_PROXY_TLSAUTH_TYPE")
                                   , (10254, RIP.singleton "CURLOPT_PROXY_SSLCERT")
                                   , (10255, RIP.singleton "CURLOPT_PROXY_SSLCERTTYPE")
                                   , (10256, RIP.singleton "CURLOPT_PROXY_SSLKEY")
                                   , (10257, RIP.singleton "CURLOPT_PROXY_SSLKEYTYPE")
                                   , (10258, RIP.singleton "CURLOPT_PROXY_KEYPASSWD")
                                   , (10259, RIP.singleton "CURLOPT_PROXY_SSL_CIPHER_LIST")
                                   , (10260, RIP.singleton "CURLOPT_PROXY_CRLFILE")
                                   , (10262, RIP.singleton "CURLOPT_PRE_PROXY")
                                   , (10263, RIP.singleton "CURLOPT_PROXY_PINNEDPUBLICKEY")
                                   , (10264, RIP.singleton "CURLOPT_ABSTRACT_UNIX_SOCKET")
                                   , (10266, RIP.singleton "CURLOPT_REQUEST_TARGET")
                                   , (10269, RIP.singleton "CURLOPT_MIMEPOST")
                                   , (10273, RIP.singleton "CURLOPT_RESOLVER_START_DATA")
                                   , (10276, RIP.singleton "CURLOPT_TLS13_CIPHERS")
                                   , (10277, RIP.singleton "CURLOPT_PROXY_TLS13_CIPHERS")
                                   , (10279, RIP.singleton "CURLOPT_DOH_URL")
                                   , (10282, RIP.singleton "CURLOPT_CURLU")
                                   , (10284, RIP.singleton "CURLOPT_TRAILERDATA")
                                   , (10287, RIP.singleton "CURLOPT_ALTSVC")
                                   , (10289, RIP.singleton "CURLOPT_SASL_AUTHZID")
                                   , (10296, RIP.singleton "CURLOPT_PROXY_ISSUERCERT")
                                   , (10298, RIP.singleton "CURLOPT_SSL_EC_CURVES")
                                   , (10300, RIP.singleton "CURLOPT_HSTS")
                                   , (10302, RIP.singleton "CURLOPT_HSTSREADDATA")
                                   , (10304, RIP.singleton "CURLOPT_HSTSWRITEDATA")
                                   , (10305, RIP.singleton "CURLOPT_AWS_SIGV4")
                                   , (10311, RIP.singleton "CURLOPT_SSH_HOST_PUBLIC_KEY_SHA256")
                                   , (10313, RIP.singleton "CURLOPT_PREREQDATA")
                                   , (10317, RIP.singleton "CURLOPT_SSH_HOSTKEYDATA")
                                   , (10318, RIP.singleton "CURLOPT_PROTOCOLS_STR")
                                   , (10319, RIP.singleton "CURLOPT_REDIR_PROTOCOLS_STR")
                                   , (10323, RIP.singleton "CURLOPT_HAPROXY_CLIENT_IP")
                                   , (10325, RIP.singleton "CURLOPT_ECH")
                                   , (10328, RIP.singleton "CURLOPT_SSL_SIGNATURE_ALGORITHMS")
                                   , (10329, RIP.singleton "CURLOPT_LASTENTRY")
                                   , (20011, RIP.singleton "CURLOPT_WRITEFUNCTION")
                                   , (20012, RIP.singleton "CURLOPT_READFUNCTION")
                                   , (20056, RIP.singleton "CURLOPT_PROGRESSFUNCTION")
                                   , (20079, RIP.singleton "CURLOPT_HEADERFUNCTION")
                                   , (20094, RIP.singleton "CURLOPT_DEBUGFUNCTION")
                                   , (20108, RIP.singleton "CURLOPT_SSL_CTX_FUNCTION")
                                   , (20130, RIP.singleton "CURLOPT_IOCTLFUNCTION")
                                   , (20142, RIP.singleton "CURLOPT_CONV_FROM_NETWORK_FUNCTION")
                                   , (20143, RIP.singleton "CURLOPT_CONV_TO_NETWORK_FUNCTION")
                                   , (20144, RIP.singleton "CURLOPT_CONV_FROM_UTF8_FUNCTION")
                                   , (20148, RIP.singleton "CURLOPT_SOCKOPTFUNCTION")
                                   , (20163, RIP.singleton "CURLOPT_OPENSOCKETFUNCTION")
                                   , (20167, RIP.singleton "CURLOPT_SEEKFUNCTION")
                                   , (20184, RIP.singleton "CURLOPT_SSH_KEYFUNCTION")
                                   , (20196, RIP.singleton "CURLOPT_INTERLEAVEFUNCTION")
                                   , (20198, RIP.singleton "CURLOPT_CHUNK_BGN_FUNCTION")
                                   , (20199, RIP.singleton "CURLOPT_CHUNK_END_FUNCTION")
                                   , (20200, RIP.singleton "CURLOPT_FNMATCH_FUNCTION")
                                   , (20208, RIP.singleton "CURLOPT_CLOSESOCKETFUNCTION")
                                   , (20219, RIP.singleton "CURLOPT_XFERINFOFUNCTION")
                                   , (20272, RIP.singleton "CURLOPT_RESOLVER_START_FUNCTION")
                                   , (20283, RIP.singleton "CURLOPT_TRAILERFUNCTION")
                                   , (20301, RIP.singleton "CURLOPT_HSTSREADFUNCTION")
                                   , (20303, RIP.singleton "CURLOPT_HSTSWRITEFUNCTION")
                                   , (20312, RIP.singleton "CURLOPT_PREREQFUNCTION")
                                   , (20316, RIP.singleton "CURLOPT_SSH_HOSTKEYFUNCTION")
                                   , (30115, RIP.singleton "CURLOPT_INFILESIZE_LARGE")
                                   , (30116, RIP.singleton "CURLOPT_RESUME_FROM_LARGE")
                                   , (30117, RIP.singleton "CURLOPT_MAXFILESIZE_LARGE")
                                   , (30120, RIP.singleton "CURLOPT_POSTFIELDSIZE_LARGE")
                                   , (30145, RIP.singleton "CURLOPT_MAX_SEND_SPEED_LARGE")
                                   , (30146, RIP.singleton "CURLOPT_MAX_RECV_SPEED_LARGE")
                                   , (30270, RIP.singleton "CURLOPT_TIMEVALUE_LARGE")
                                   , (40291, RIP.singleton "CURLOPT_SSLCERT_BLOB")
                                   , (40292, RIP.singleton "CURLOPT_SSLKEY_BLOB")
                                   , (40293, RIP.singleton "CURLOPT_PROXY_SSLCERT_BLOB")
                                   , (40294, RIP.singleton "CURLOPT_PROXY_SSLKEY_BLOB")
                                   , (40295, RIP.singleton "CURLOPT_ISSUERCERT_BLOB")
                                   , (40297, RIP.singleton "CURLOPT_PROXY_ISSUERCERT_BLOB")
                                   , (40309, RIP.singleton "CURLOPT_CAINFO_BLOB")
                                   , (40310, RIP.singleton "CURLOPT_PROXY_CAINFO_BLOB")
                                   ]

  showsUndeclared =
    CEnum.showsWrappedUndeclared "CURLoption"

  readPrecUndeclared =
    CEnum.readPrecWrappedUndeclared "CURLoption"

instance Show CURLoption where

  showsPrec = CEnum.shows

instance Read CURLoption where

  readPrec = CEnum.readPrec

  readList = RIP.readListDefault

  readListPrec = RIP.readListPrecDefault

instance ( ty ~ RIP.CUInt
         ) => RIP.HasField "unwrapCURLoption" (RIP.Ptr CURLoption) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCURLoption")

instance HasCField.HasCField CURLoption "unwrapCURLoption" where

  type CFieldType CURLoption "unwrapCURLoption" =
    RIP.CUInt

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @CURLOPT_WRITEDATA@

    __defined at:__ @curl\/curl.h 1144:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_WRITEDATA :: CURLoption
pattern CURLOPT_WRITEDATA = CURLoption 10001

{-| __C declaration:__ @CURLOPT_URL@

    __defined at:__ @curl\/curl.h 1147:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_URL :: CURLoption
pattern CURLOPT_URL = CURLoption 10002

{-| __C declaration:__ @CURLOPT_PORT@

    __defined at:__ @curl\/curl.h 1150:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_PORT :: CURLoption
pattern CURLOPT_PORT = CURLoption 3

{-| __C declaration:__ @CURLOPT_PROXY@

    __defined at:__ @curl\/curl.h 1153:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_PROXY :: CURLoption
pattern CURLOPT_PROXY = CURLoption 10004

{-| __C declaration:__ @CURLOPT_USERPWD@

    __defined at:__ @curl\/curl.h 1156:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_USERPWD :: CURLoption
pattern CURLOPT_USERPWD = CURLoption 10005

{-| __C declaration:__ @CURLOPT_PROXYUSERPWD@

    __defined at:__ @curl\/curl.h 1159:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_PROXYUSERPWD :: CURLoption
pattern CURLOPT_PROXYUSERPWD = CURLoption 10006

{-| __C declaration:__ @CURLOPT_RANGE@

    __defined at:__ @curl\/curl.h 1162:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_RANGE :: CURLoption
pattern CURLOPT_RANGE = CURLoption 10007

{-| __C declaration:__ @CURLOPT_READDATA@

    __defined at:__ @curl\/curl.h 1167:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_READDATA :: CURLoption
pattern CURLOPT_READDATA = CURLoption 10009

{-| __C declaration:__ @CURLOPT_ERRORBUFFER@

    __defined at:__ @curl\/curl.h 1171:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_ERRORBUFFER :: CURLoption
pattern CURLOPT_ERRORBUFFER = CURLoption 10010

{-| __C declaration:__ @CURLOPT_WRITEFUNCTION@

    __defined at:__ @curl\/curl.h 1175:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_WRITEFUNCTION :: CURLoption
pattern CURLOPT_WRITEFUNCTION = CURLoption 20011

{-| __C declaration:__ @CURLOPT_READFUNCTION@

    __defined at:__ @curl\/curl.h 1179:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_READFUNCTION :: CURLoption
pattern CURLOPT_READFUNCTION = CURLoption 20012

{-| __C declaration:__ @CURLOPT_TIMEOUT@

    __defined at:__ @curl\/curl.h 1182:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_TIMEOUT :: CURLoption
pattern CURLOPT_TIMEOUT = CURLoption 13

{-| __C declaration:__ @CURLOPT_INFILESIZE@

    __defined at:__ @curl\/curl.h 1193:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_INFILESIZE :: CURLoption
pattern CURLOPT_INFILESIZE = CURLoption 14

{-| __C declaration:__ @CURLOPT_POSTFIELDS@

    __defined at:__ @curl\/curl.h 1196:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_POSTFIELDS :: CURLoption
pattern CURLOPT_POSTFIELDS = CURLoption 10015

{-| __C declaration:__ @CURLOPT_REFERER@

    __defined at:__ @curl\/curl.h 1199:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_REFERER :: CURLoption
pattern CURLOPT_REFERER = CURLoption 10016

{-| __C declaration:__ @CURLOPT_FTPPORT@

    __defined at:__ @curl\/curl.h 1203:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_FTPPORT :: CURLoption
pattern CURLOPT_FTPPORT = CURLoption 10017

{-| __C declaration:__ @CURLOPT_USERAGENT@

    __defined at:__ @curl\/curl.h 1206:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_USERAGENT :: CURLoption
pattern CURLOPT_USERAGENT = CURLoption 10018

{-| __C declaration:__ @CURLOPT_LOW_SPEED_LIMIT@

    __defined at:__ @curl\/curl.h 1215:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_LOW_SPEED_LIMIT :: CURLoption
pattern CURLOPT_LOW_SPEED_LIMIT = CURLoption 19

{-| __C declaration:__ @CURLOPT_LOW_SPEED_TIME@

    __defined at:__ @curl\/curl.h 1218:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_LOW_SPEED_TIME :: CURLoption
pattern CURLOPT_LOW_SPEED_TIME = CURLoption 20

{-| __C declaration:__ @CURLOPT_RESUME_FROM@

    __defined at:__ @curl\/curl.h 1226:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_RESUME_FROM :: CURLoption
pattern CURLOPT_RESUME_FROM = CURLoption 21

{-| __C declaration:__ @CURLOPT_COOKIE@

    __defined at:__ @curl\/curl.h 1229:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_COOKIE :: CURLoption
pattern CURLOPT_COOKIE = CURLoption 10022

{-| __C declaration:__ @CURLOPT_HTTPHEADER@

    __defined at:__ @curl\/curl.h 1233:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_HTTPHEADER :: CURLoption
pattern CURLOPT_HTTPHEADER = CURLoption 10023

{-| __C declaration:__ @CURLOPT_HTTPPOST@

    __defined at:__ @curl\/curl.h 1236:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_HTTPPOST :: CURLoption
pattern CURLOPT_HTTPPOST = CURLoption 10024

{-| __C declaration:__ @CURLOPT_SSLCERT@

    __defined at:__ @curl\/curl.h 1240:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_SSLCERT :: CURLoption
pattern CURLOPT_SSLCERT = CURLoption 10025

{-| __C declaration:__ @CURLOPT_KEYPASSWD@

    __defined at:__ @curl\/curl.h 1243:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_KEYPASSWD :: CURLoption
pattern CURLOPT_KEYPASSWD = CURLoption 10026

{-| __C declaration:__ @CURLOPT_CRLF@

    __defined at:__ @curl\/curl.h 1246:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_CRLF :: CURLoption
pattern CURLOPT_CRLF = CURLoption 27

{-| __C declaration:__ @CURLOPT_QUOTE@

    __defined at:__ @curl\/curl.h 1249:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_QUOTE :: CURLoption
pattern CURLOPT_QUOTE = CURLoption 10028

{-| __C declaration:__ @CURLOPT_HEADERDATA@

    __defined at:__ @curl\/curl.h 1253:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_HEADERDATA :: CURLoption
pattern CURLOPT_HEADERDATA = CURLoption 10029

{-| __C declaration:__ @CURLOPT_COOKIEFILE@

    __defined at:__ @curl\/curl.h 1257:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_COOKIEFILE :: CURLoption
pattern CURLOPT_COOKIEFILE = CURLoption 10031

{-| __C declaration:__ @CURLOPT_SSLVERSION@

    __defined at:__ @curl\/curl.h 1261:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_SSLVERSION :: CURLoption
pattern CURLOPT_SSLVERSION = CURLoption 32

{-| __C declaration:__ @CURLOPT_TIMECONDITION@

    __defined at:__ @curl\/curl.h 1264:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_TIMECONDITION :: CURLoption
pattern CURLOPT_TIMECONDITION = CURLoption 33

{-| __C declaration:__ @CURLOPT_TIMEVALUE@

    __defined at:__ @curl\/curl.h 1268:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_TIMEVALUE :: CURLoption
pattern CURLOPT_TIMEVALUE = CURLoption 34

{-| __C declaration:__ @CURLOPT_CUSTOMREQUEST@

    __defined at:__ @curl\/curl.h 1276:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_CUSTOMREQUEST :: CURLoption
pattern CURLOPT_CUSTOMREQUEST = CURLoption 10036

{-| __C declaration:__ @CURLOPT_STDERR@

    __defined at:__ @curl\/curl.h 1279:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_STDERR :: CURLoption
pattern CURLOPT_STDERR = CURLoption 10037

{-| __C declaration:__ @CURLOPT_POSTQUOTE@

    __defined at:__ @curl\/curl.h 1284:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_POSTQUOTE :: CURLoption
pattern CURLOPT_POSTQUOTE = CURLoption 10039

{-| __C declaration:__ @CURLOPT_VERBOSE@

    __defined at:__ @curl\/curl.h 1289:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_VERBOSE :: CURLoption
pattern CURLOPT_VERBOSE = CURLoption 41

{-| __C declaration:__ @CURLOPT_HEADER@

    __defined at:__ @curl\/curl.h 1292:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_HEADER :: CURLoption
pattern CURLOPT_HEADER = CURLoption 42

{-| __C declaration:__ @CURLOPT_NOPROGRESS@

    __defined at:__ @curl\/curl.h 1295:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_NOPROGRESS :: CURLoption
pattern CURLOPT_NOPROGRESS = CURLoption 43

{-| __C declaration:__ @CURLOPT_NOBODY@

    __defined at:__ @curl\/curl.h 1298:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_NOBODY :: CURLoption
pattern CURLOPT_NOBODY = CURLoption 44

{-| __C declaration:__ @CURLOPT_FAILONERROR@

    __defined at:__ @curl\/curl.h 1301:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_FAILONERROR :: CURLoption
pattern CURLOPT_FAILONERROR = CURLoption 45

{-| __C declaration:__ @CURLOPT_UPLOAD@

    __defined at:__ @curl\/curl.h 1304:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_UPLOAD :: CURLoption
pattern CURLOPT_UPLOAD = CURLoption 46

{-| __C declaration:__ @CURLOPT_POST@

    __defined at:__ @curl\/curl.h 1307:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_POST :: CURLoption
pattern CURLOPT_POST = CURLoption 47

{-| __C declaration:__ @CURLOPT_DIRLISTONLY@

    __defined at:__ @curl\/curl.h 1310:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_DIRLISTONLY :: CURLoption
pattern CURLOPT_DIRLISTONLY = CURLoption 48

{-| __C declaration:__ @CURLOPT_APPEND@

    __defined at:__ @curl\/curl.h 1313:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_APPEND :: CURLoption
pattern CURLOPT_APPEND = CURLoption 50

{-| __C declaration:__ @CURLOPT_NETRC@

    __defined at:__ @curl\/curl.h 1317:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_NETRC :: CURLoption
pattern CURLOPT_NETRC = CURLoption 51

{-| __C declaration:__ @CURLOPT_FOLLOWLOCATION@

    __defined at:__ @curl\/curl.h 1320:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_FOLLOWLOCATION :: CURLoption
pattern CURLOPT_FOLLOWLOCATION = CURLoption 52

{-| __C declaration:__ @CURLOPT_TRANSFERTEXT@

    __defined at:__ @curl\/curl.h 1323:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_TRANSFERTEXT :: CURLoption
pattern CURLOPT_TRANSFERTEXT = CURLoption 53

{-| __C declaration:__ @CURLOPT_PUT@

    __defined at:__ @curl\/curl.h 1326:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_PUT :: CURLoption
pattern CURLOPT_PUT = CURLoption 54

{-| __C declaration:__ @CURLOPT_PROGRESSFUNCTION@

    __defined at:__ @curl\/curl.h 1335:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_PROGRESSFUNCTION :: CURLoption
pattern CURLOPT_PROGRESSFUNCTION = CURLoption 20056

{-| __C declaration:__ @CURLOPT_XFERINFODATA@

    __defined at:__ @curl\/curl.h 1340:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_XFERINFODATA :: CURLoption
pattern CURLOPT_XFERINFODATA = CURLoption 10057

{-| __C declaration:__ @CURLOPT_AUTOREFERER@

    __defined at:__ @curl\/curl.h 1344:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_AUTOREFERER :: CURLoption
pattern CURLOPT_AUTOREFERER = CURLoption 58

{-| __C declaration:__ @CURLOPT_PROXYPORT@

    __defined at:__ @curl\/curl.h 1348:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_PROXYPORT :: CURLoption
pattern CURLOPT_PROXYPORT = CURLoption 59

{-| __C declaration:__ @CURLOPT_POSTFIELDSIZE@

    __defined at:__ @curl\/curl.h 1351:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_POSTFIELDSIZE :: CURLoption
pattern CURLOPT_POSTFIELDSIZE = CURLoption 60

{-| __C declaration:__ @CURLOPT_HTTPPROXYTUNNEL@

    __defined at:__ @curl\/curl.h 1354:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_HTTPPROXYTUNNEL :: CURLoption
pattern CURLOPT_HTTPPROXYTUNNEL = CURLoption 61

{-| __C declaration:__ @CURLOPT_INTERFACE@

    __defined at:__ @curl\/curl.h 1357:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_INTERFACE :: CURLoption
pattern CURLOPT_INTERFACE = CURLoption 10062

{-| __C declaration:__ @CURLOPT_KRBLEVEL@

    __defined at:__ @curl\/curl.h 1362:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_KRBLEVEL :: CURLoption
pattern CURLOPT_KRBLEVEL = CURLoption 10063

{-| __C declaration:__ @CURLOPT_SSL_VERIFYPEER@

    __defined at:__ @curl\/curl.h 1366:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_SSL_VERIFYPEER :: CURLoption
pattern CURLOPT_SSL_VERIFYPEER = CURLoption 64

{-| __C declaration:__ @CURLOPT_CAINFO@

    __defined at:__ @curl\/curl.h 1370:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_CAINFO :: CURLoption
pattern CURLOPT_CAINFO = CURLoption 10065

{-| __C declaration:__ @CURLOPT_MAXREDIRS@

    __defined at:__ @curl\/curl.h 1376:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_MAXREDIRS :: CURLoption
pattern CURLOPT_MAXREDIRS = CURLoption 68

{-| __C declaration:__ @CURLOPT_FILETIME@

    __defined at:__ @curl\/curl.h 1380:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_FILETIME :: CURLoption
pattern CURLOPT_FILETIME = CURLoption 69

{-| __C declaration:__ @CURLOPT_TELNETOPTIONS@

    __defined at:__ @curl\/curl.h 1383:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_TELNETOPTIONS :: CURLoption
pattern CURLOPT_TELNETOPTIONS = CURLoption 10070

{-| __C declaration:__ @CURLOPT_MAXCONNECTS@

    __defined at:__ @curl\/curl.h 1386:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_MAXCONNECTS :: CURLoption
pattern CURLOPT_MAXCONNECTS = CURLoption 71

{-| __C declaration:__ @CURLOPT_FRESH_CONNECT@

    __defined at:__ @curl\/curl.h 1394:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_FRESH_CONNECT :: CURLoption
pattern CURLOPT_FRESH_CONNECT = CURLoption 74

{-| __C declaration:__ @CURLOPT_FORBID_REUSE@

    __defined at:__ @curl\/curl.h 1399:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_FORBID_REUSE :: CURLoption
pattern CURLOPT_FORBID_REUSE = CURLoption 75

{-| __C declaration:__ @CURLOPT_RANDOM_FILE@

    __defined at:__ @curl\/curl.h 1403:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_RANDOM_FILE :: CURLoption
pattern CURLOPT_RANDOM_FILE = CURLoption 10076

{-| __C declaration:__ @CURLOPT_EGDSOCKET@

    __defined at:__ @curl\/curl.h 1407:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_EGDSOCKET :: CURLoption
pattern CURLOPT_EGDSOCKET = CURLoption 10077

{-| __C declaration:__ @CURLOPT_CONNECTTIMEOUT@

    __defined at:__ @curl\/curl.h 1412:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_CONNECTTIMEOUT :: CURLoption
pattern CURLOPT_CONNECTTIMEOUT = CURLoption 78

{-| __C declaration:__ @CURLOPT_HEADERFUNCTION@

    __defined at:__ @curl\/curl.h 1416:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_HEADERFUNCTION :: CURLoption
pattern CURLOPT_HEADERFUNCTION = CURLoption 20079

{-| __C declaration:__ @CURLOPT_HTTPGET@

    __defined at:__ @curl\/curl.h 1421:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_HTTPGET :: CURLoption
pattern CURLOPT_HTTPGET = CURLoption 80

{-| __C declaration:__ @CURLOPT_SSL_VERIFYHOST@

    __defined at:__ @curl\/curl.h 1426:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_SSL_VERIFYHOST :: CURLoption
pattern CURLOPT_SSL_VERIFYHOST = CURLoption 81

{-| __C declaration:__ @CURLOPT_COOKIEJAR@

    __defined at:__ @curl\/curl.h 1430:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_COOKIEJAR :: CURLoption
pattern CURLOPT_COOKIEJAR = CURLoption 10082

{-| __C declaration:__ @CURLOPT_SSL_CIPHER_LIST@

    __defined at:__ @curl\/curl.h 1433:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_SSL_CIPHER_LIST :: CURLoption
pattern CURLOPT_SSL_CIPHER_LIST = CURLoption 10083

{-| __C declaration:__ @CURLOPT_HTTP_VERSION@

    __defined at:__ @curl\/curl.h 1437:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_HTTP_VERSION :: CURLoption
pattern CURLOPT_HTTP_VERSION = CURLoption 84

{-| __C declaration:__ @CURLOPT_FTP_USE_EPSV@

    __defined at:__ @curl\/curl.h 1442:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_FTP_USE_EPSV :: CURLoption
pattern CURLOPT_FTP_USE_EPSV = CURLoption 85

{-| __C declaration:__ @CURLOPT_SSLCERTTYPE@

    __defined at:__ @curl\/curl.h 1445:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_SSLCERTTYPE :: CURLoption
pattern CURLOPT_SSLCERTTYPE = CURLoption 10086

{-| __C declaration:__ @CURLOPT_SSLKEY@

    __defined at:__ @curl\/curl.h 1448:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_SSLKEY :: CURLoption
pattern CURLOPT_SSLKEY = CURLoption 10087

{-| __C declaration:__ @CURLOPT_SSLKEYTYPE@

    __defined at:__ @curl\/curl.h 1451:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_SSLKEYTYPE :: CURLoption
pattern CURLOPT_SSLKEYTYPE = CURLoption 10088

{-| __C declaration:__ @CURLOPT_SSLENGINE@

    __defined at:__ @curl\/curl.h 1454:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_SSLENGINE :: CURLoption
pattern CURLOPT_SSLENGINE = CURLoption 10089

{-| __C declaration:__ @CURLOPT_SSLENGINE_DEFAULT@

    __defined at:__ @curl\/curl.h 1459:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_SSLENGINE_DEFAULT :: CURLoption
pattern CURLOPT_SSLENGINE_DEFAULT = CURLoption 90

{-| __C declaration:__ @CURLOPT_DNS_USE_GLOBAL_CACHE@

    __defined at:__ @curl\/curl.h 1463:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_DNS_USE_GLOBAL_CACHE :: CURLoption
pattern CURLOPT_DNS_USE_GLOBAL_CACHE = CURLoption 91

{-| __C declaration:__ @CURLOPT_DNS_CACHE_TIMEOUT@

    __defined at:__ @curl\/curl.h 1467:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_DNS_CACHE_TIMEOUT :: CURLoption
pattern CURLOPT_DNS_CACHE_TIMEOUT = CURLoption 92

{-| __C declaration:__ @CURLOPT_PREQUOTE@

    __defined at:__ @curl\/curl.h 1470:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_PREQUOTE :: CURLoption
pattern CURLOPT_PREQUOTE = CURLoption 10093

{-| __C declaration:__ @CURLOPT_DEBUGFUNCTION@

    __defined at:__ @curl\/curl.h 1473:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_DEBUGFUNCTION :: CURLoption
pattern CURLOPT_DEBUGFUNCTION = CURLoption 20094

{-| __C declaration:__ @CURLOPT_DEBUGDATA@

    __defined at:__ @curl\/curl.h 1476:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_DEBUGDATA :: CURLoption
pattern CURLOPT_DEBUGDATA = CURLoption 10095

{-| __C declaration:__ @CURLOPT_COOKIESESSION@

    __defined at:__ @curl\/curl.h 1479:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_COOKIESESSION :: CURLoption
pattern CURLOPT_COOKIESESSION = CURLoption 96

{-| __C declaration:__ @CURLOPT_CAPATH@

    __defined at:__ @curl\/curl.h 1483:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_CAPATH :: CURLoption
pattern CURLOPT_CAPATH = CURLoption 10097

{-| __C declaration:__ @CURLOPT_BUFFERSIZE@

    __defined at:__ @curl\/curl.h 1486:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_BUFFERSIZE :: CURLoption
pattern CURLOPT_BUFFERSIZE = CURLoption 98

{-| __C declaration:__ @CURLOPT_NOSIGNAL@

    __defined at:__ @curl\/curl.h 1491:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_NOSIGNAL :: CURLoption
pattern CURLOPT_NOSIGNAL = CURLoption 99

{-| __C declaration:__ @CURLOPT_SHARE@

    __defined at:__ @curl\/curl.h 1494:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_SHARE :: CURLoption
pattern CURLOPT_SHARE = CURLoption 10100

{-| __C declaration:__ @CURLOPT_PROXYTYPE@

    __defined at:__ @curl\/curl.h 1499:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_PROXYTYPE :: CURLoption
pattern CURLOPT_PROXYTYPE = CURLoption 101

{-| __C declaration:__ @CURLOPT_ACCEPT_ENCODING@

    __defined at:__ @curl\/curl.h 1504:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_ACCEPT_ENCODING :: CURLoption
pattern CURLOPT_ACCEPT_ENCODING = CURLoption 10102

{-| __C declaration:__ @CURLOPT_PRIVATE@

    __defined at:__ @curl\/curl.h 1507:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_PRIVATE :: CURLoption
pattern CURLOPT_PRIVATE = CURLoption 10103

{-| __C declaration:__ @CURLOPT_HTTP200ALIASES@

    __defined at:__ @curl\/curl.h 1510:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_HTTP200ALIASES :: CURLoption
pattern CURLOPT_HTTP200ALIASES = CURLoption 10104

{-| __C declaration:__ @CURLOPT_UNRESTRICTED_AUTH@

    __defined at:__ @curl\/curl.h 1515:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_UNRESTRICTED_AUTH :: CURLoption
pattern CURLOPT_UNRESTRICTED_AUTH = CURLoption 105

{-| __C declaration:__ @CURLOPT_FTP_USE_EPRT@

    __defined at:__ @curl\/curl.h 1520:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_FTP_USE_EPRT :: CURLoption
pattern CURLOPT_FTP_USE_EPRT = CURLoption 106

{-| __C declaration:__ @CURLOPT_HTTPAUTH@

    __defined at:__ @curl\/curl.h 1525:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_HTTPAUTH :: CURLoption
pattern CURLOPT_HTTPAUTH = CURLoption 107

{-| __C declaration:__ @CURLOPT_SSL_CTX_FUNCTION@

    __defined at:__ @curl\/curl.h 1530:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_SSL_CTX_FUNCTION :: CURLoption
pattern CURLOPT_SSL_CTX_FUNCTION = CURLoption 20108

{-| __C declaration:__ @CURLOPT_SSL_CTX_DATA@

    __defined at:__ @curl\/curl.h 1534:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_SSL_CTX_DATA :: CURLoption
pattern CURLOPT_SSL_CTX_DATA = CURLoption 10109

{-| __C declaration:__ @CURLOPT_FTP_CREATE_MISSING_DIRS@

    __defined at:__ @curl\/curl.h 1540:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_FTP_CREATE_MISSING_DIRS :: CURLoption
pattern CURLOPT_FTP_CREATE_MISSING_DIRS = CURLoption 110

{-| __C declaration:__ @CURLOPT_PROXYAUTH@

    __defined at:__ @curl\/curl.h 1545:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_PROXYAUTH :: CURLoption
pattern CURLOPT_PROXYAUTH = CURLoption 111

{-| __C declaration:__ @CURLOPT_SERVER_RESPONSE_TIMEOUT@

    __defined at:__ @curl\/curl.h 1551:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_SERVER_RESPONSE_TIMEOUT :: CURLoption
pattern CURLOPT_SERVER_RESPONSE_TIMEOUT = CURLoption 112

{-| __C declaration:__ @CURLOPT_IPRESOLVE@

    __defined at:__ @curl\/curl.h 1556:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_IPRESOLVE :: CURLoption
pattern CURLOPT_IPRESOLVE = CURLoption 113

{-| __C declaration:__ @CURLOPT_MAXFILESIZE@

    __defined at:__ @curl\/curl.h 1563:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_MAXFILESIZE :: CURLoption
pattern CURLOPT_MAXFILESIZE = CURLoption 114

{-| __C declaration:__ @CURLOPT_INFILESIZE_LARGE@

    __defined at:__ @curl\/curl.h 1568:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_INFILESIZE_LARGE :: CURLoption
pattern CURLOPT_INFILESIZE_LARGE = CURLoption 30115

{-| __C declaration:__ @CURLOPT_RESUME_FROM_LARGE@

    __defined at:__ @curl\/curl.h 1573:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_RESUME_FROM_LARGE :: CURLoption
pattern CURLOPT_RESUME_FROM_LARGE = CURLoption 30116

{-| __C declaration:__ @CURLOPT_MAXFILESIZE_LARGE@

    __defined at:__ @curl\/curl.h 1578:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_MAXFILESIZE_LARGE :: CURLoption
pattern CURLOPT_MAXFILESIZE_LARGE = CURLoption 30117

{-| __C declaration:__ @CURLOPT_NETRC_FILE@

    __defined at:__ @curl\/curl.h 1584:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_NETRC_FILE :: CURLoption
pattern CURLOPT_NETRC_FILE = CURLoption 10118

{-| __C declaration:__ @CURLOPT_USE_SSL@

    __defined at:__ @curl\/curl.h 1591:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_USE_SSL :: CURLoption
pattern CURLOPT_USE_SSL = CURLoption 119

{-| __C declaration:__ @CURLOPT_POSTFIELDSIZE_LARGE@

    __defined at:__ @curl\/curl.h 1594:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_POSTFIELDSIZE_LARGE :: CURLoption
pattern CURLOPT_POSTFIELDSIZE_LARGE = CURLoption 30120

{-| __C declaration:__ @CURLOPT_TCP_NODELAY@

    __defined at:__ @curl\/curl.h 1597:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_TCP_NODELAY :: CURLoption
pattern CURLOPT_TCP_NODELAY = CURLoption 121

{-| __C declaration:__ @CURLOPT_FTPSSLAUTH@

    __defined at:__ @curl\/curl.h 1617:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_FTPSSLAUTH :: CURLoption
pattern CURLOPT_FTPSSLAUTH = CURLoption 129

{-| __C declaration:__ @CURLOPT_IOCTLFUNCTION@

    __defined at:__ @curl\/curl.h 1619:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_IOCTLFUNCTION :: CURLoption
pattern CURLOPT_IOCTLFUNCTION = CURLoption 20130

{-| __C declaration:__ @CURLOPT_IOCTLDATA@

    __defined at:__ @curl\/curl.h 1621:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_IOCTLDATA :: CURLoption
pattern CURLOPT_IOCTLDATA = CURLoption 10131

{-| __C declaration:__ @CURLOPT_FTP_ACCOUNT@

    __defined at:__ @curl\/curl.h 1629:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_FTP_ACCOUNT :: CURLoption
pattern CURLOPT_FTP_ACCOUNT = CURLoption 10134

{-| __C declaration:__ @CURLOPT_COOKIELIST@

    __defined at:__ @curl\/curl.h 1632:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_COOKIELIST :: CURLoption
pattern CURLOPT_COOKIELIST = CURLoption 10135

{-| __C declaration:__ @CURLOPT_IGNORE_CONTENT_LENGTH@

    __defined at:__ @curl\/curl.h 1635:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_IGNORE_CONTENT_LENGTH :: CURLoption
pattern CURLOPT_IGNORE_CONTENT_LENGTH = CURLoption 136

{-| __C declaration:__ @CURLOPT_FTP_SKIP_PASV_IP@

    __defined at:__ @curl\/curl.h 1641:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_FTP_SKIP_PASV_IP :: CURLoption
pattern CURLOPT_FTP_SKIP_PASV_IP = CURLoption 137

{-| __C declaration:__ @CURLOPT_FTP_FILEMETHOD@

    __defined at:__ @curl\/curl.h 1645:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_FTP_FILEMETHOD :: CURLoption
pattern CURLOPT_FTP_FILEMETHOD = CURLoption 138

{-| __C declaration:__ @CURLOPT_LOCALPORT@

    __defined at:__ @curl\/curl.h 1648:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_LOCALPORT :: CURLoption
pattern CURLOPT_LOCALPORT = CURLoption 139

{-| __C declaration:__ @CURLOPT_LOCALPORTRANGE@

    __defined at:__ @curl\/curl.h 1653:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_LOCALPORTRANGE :: CURLoption
pattern CURLOPT_LOCALPORTRANGE = CURLoption 140

{-| __C declaration:__ @CURLOPT_CONNECT_ONLY@

    __defined at:__ @curl\/curl.h 1657:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_CONNECT_ONLY :: CURLoption
pattern CURLOPT_CONNECT_ONLY = CURLoption 141

{-| __C declaration:__ @CURLOPT_CONV_FROM_NETWORK_FUNCTION@

    __defined at:__ @curl\/curl.h 1661:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_CONV_FROM_NETWORK_FUNCTION :: CURLoption
pattern CURLOPT_CONV_FROM_NETWORK_FUNCTION = CURLoption 20142

{-| __C declaration:__ @CURLOPT_CONV_TO_NETWORK_FUNCTION@

    __defined at:__ @curl\/curl.h 1667:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_CONV_TO_NETWORK_FUNCTION :: CURLoption
pattern CURLOPT_CONV_TO_NETWORK_FUNCTION = CURLoption 20143

{-| __C declaration:__ @CURLOPT_CONV_FROM_UTF8_FUNCTION@

    __defined at:__ @curl\/curl.h 1674:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_CONV_FROM_UTF8_FUNCTION :: CURLoption
pattern CURLOPT_CONV_FROM_UTF8_FUNCTION = CURLoption 20144

{-| __C declaration:__ @CURLOPT_MAX_SEND_SPEED_LARGE@

    __defined at:__ @curl\/curl.h 1680:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_MAX_SEND_SPEED_LARGE :: CURLoption
pattern CURLOPT_MAX_SEND_SPEED_LARGE = CURLoption 30145

{-| __C declaration:__ @CURLOPT_MAX_RECV_SPEED_LARGE@

    __defined at:__ @curl\/curl.h 1681:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_MAX_RECV_SPEED_LARGE :: CURLoption
pattern CURLOPT_MAX_RECV_SPEED_LARGE = CURLoption 30146

{-| __C declaration:__ @CURLOPT_FTP_ALTERNATIVE_TO_USER@

    __defined at:__ @curl\/curl.h 1684:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_FTP_ALTERNATIVE_TO_USER :: CURLoption
pattern CURLOPT_FTP_ALTERNATIVE_TO_USER = CURLoption 10147

{-| __C declaration:__ @CURLOPT_SOCKOPTFUNCTION@

    __defined at:__ @curl\/curl.h 1687:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_SOCKOPTFUNCTION :: CURLoption
pattern CURLOPT_SOCKOPTFUNCTION = CURLoption 20148

{-| __C declaration:__ @CURLOPT_SOCKOPTDATA@

    __defined at:__ @curl\/curl.h 1688:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_SOCKOPTDATA :: CURLoption
pattern CURLOPT_SOCKOPTDATA = CURLoption 10149

{-| __C declaration:__ @CURLOPT_SSL_SESSIONID_CACHE@

    __defined at:__ @curl\/curl.h 1692:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_SSL_SESSIONID_CACHE :: CURLoption
pattern CURLOPT_SSL_SESSIONID_CACHE = CURLoption 150

{-| __C declaration:__ @CURLOPT_SSH_AUTH_TYPES@

    __defined at:__ @curl\/curl.h 1695:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_SSH_AUTH_TYPES :: CURLoption
pattern CURLOPT_SSH_AUTH_TYPES = CURLoption 151

{-| __C declaration:__ @CURLOPT_SSH_PUBLIC_KEYFILE@

    __defined at:__ @curl\/curl.h 1698:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_SSH_PUBLIC_KEYFILE :: CURLoption
pattern CURLOPT_SSH_PUBLIC_KEYFILE = CURLoption 10152

{-| __C declaration:__ @CURLOPT_SSH_PRIVATE_KEYFILE@

    __defined at:__ @curl\/curl.h 1699:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_SSH_PRIVATE_KEYFILE :: CURLoption
pattern CURLOPT_SSH_PRIVATE_KEYFILE = CURLoption 10153

{-| __C declaration:__ @CURLOPT_FTP_SSL_CCC@

    __defined at:__ @curl\/curl.h 1702:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_FTP_SSL_CCC :: CURLoption
pattern CURLOPT_FTP_SSL_CCC = CURLoption 154

{-| __C declaration:__ @CURLOPT_TIMEOUT_MS@

    __defined at:__ @curl\/curl.h 1705:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_TIMEOUT_MS :: CURLoption
pattern CURLOPT_TIMEOUT_MS = CURLoption 155

{-| __C declaration:__ @CURLOPT_CONNECTTIMEOUT_MS@

    __defined at:__ @curl\/curl.h 1706:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_CONNECTTIMEOUT_MS :: CURLoption
pattern CURLOPT_CONNECTTIMEOUT_MS = CURLoption 156

{-| __C declaration:__ @CURLOPT_HTTP_TRANSFER_DECODING@

    __defined at:__ @curl\/curl.h 1710:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_HTTP_TRANSFER_DECODING :: CURLoption
pattern CURLOPT_HTTP_TRANSFER_DECODING = CURLoption 157

{-| __C declaration:__ @CURLOPT_HTTP_CONTENT_DECODING@

    __defined at:__ @curl\/curl.h 1711:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_HTTP_CONTENT_DECODING :: CURLoption
pattern CURLOPT_HTTP_CONTENT_DECODING = CURLoption 158

{-| __C declaration:__ @CURLOPT_NEW_FILE_PERMS@

    __defined at:__ @curl\/curl.h 1715:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_NEW_FILE_PERMS :: CURLoption
pattern CURLOPT_NEW_FILE_PERMS = CURLoption 159

{-| __C declaration:__ @CURLOPT_NEW_DIRECTORY_PERMS@

    __defined at:__ @curl\/curl.h 1716:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_NEW_DIRECTORY_PERMS :: CURLoption
pattern CURLOPT_NEW_DIRECTORY_PERMS = CURLoption 160

{-| __C declaration:__ @CURLOPT_POSTREDIR@

    __defined at:__ @curl\/curl.h 1720:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_POSTREDIR :: CURLoption
pattern CURLOPT_POSTREDIR = CURLoption 161

{-| __C declaration:__ @CURLOPT_SSH_HOST_PUBLIC_KEY_MD5@

    __defined at:__ @curl\/curl.h 1723:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_SSH_HOST_PUBLIC_KEY_MD5 :: CURLoption
pattern CURLOPT_SSH_HOST_PUBLIC_KEY_MD5 = CURLoption 10162

{-| __C declaration:__ @CURLOPT_OPENSOCKETFUNCTION@

    __defined at:__ @curl\/curl.h 1729:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_OPENSOCKETFUNCTION :: CURLoption
pattern CURLOPT_OPENSOCKETFUNCTION = CURLoption 20163

{-| __C declaration:__ @CURLOPT_OPENSOCKETDATA@

    __defined at:__ @curl\/curl.h 1730:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_OPENSOCKETDATA :: CURLoption
pattern CURLOPT_OPENSOCKETDATA = CURLoption 10164

{-| __C declaration:__ @CURLOPT_COPYPOSTFIELDS@

    __defined at:__ @curl\/curl.h 1733:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_COPYPOSTFIELDS :: CURLoption
pattern CURLOPT_COPYPOSTFIELDS = CURLoption 10165

{-| __C declaration:__ @CURLOPT_PROXY_TRANSFER_MODE@

    __defined at:__ @curl\/curl.h 1736:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_PROXY_TRANSFER_MODE :: CURLoption
pattern CURLOPT_PROXY_TRANSFER_MODE = CURLoption 166

{-| __C declaration:__ @CURLOPT_SEEKFUNCTION@

    __defined at:__ @curl\/curl.h 1739:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_SEEKFUNCTION :: CURLoption
pattern CURLOPT_SEEKFUNCTION = CURLoption 20167

{-| __C declaration:__ @CURLOPT_SEEKDATA@

    __defined at:__ @curl\/curl.h 1740:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_SEEKDATA :: CURLoption
pattern CURLOPT_SEEKDATA = CURLoption 10168

{-| __C declaration:__ @CURLOPT_CRLFILE@

    __defined at:__ @curl\/curl.h 1743:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_CRLFILE :: CURLoption
pattern CURLOPT_CRLFILE = CURLoption 10169

{-| __C declaration:__ @CURLOPT_ISSUERCERT@

    __defined at:__ @curl\/curl.h 1746:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_ISSUERCERT :: CURLoption
pattern CURLOPT_ISSUERCERT = CURLoption 10170

{-| __C declaration:__ @CURLOPT_ADDRESS_SCOPE@

    __defined at:__ @curl\/curl.h 1749:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_ADDRESS_SCOPE :: CURLoption
pattern CURLOPT_ADDRESS_SCOPE = CURLoption 171

{-| __C declaration:__ @CURLOPT_CERTINFO@

    __defined at:__ @curl\/curl.h 1753:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_CERTINFO :: CURLoption
pattern CURLOPT_CERTINFO = CURLoption 172

{-| __C declaration:__ @CURLOPT_USERNAME@

    __defined at:__ @curl\/curl.h 1756:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_USERNAME :: CURLoption
pattern CURLOPT_USERNAME = CURLoption 10173

{-| __C declaration:__ @CURLOPT_PASSWORD@

    __defined at:__ @curl\/curl.h 1757:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_PASSWORD :: CURLoption
pattern CURLOPT_PASSWORD = CURLoption 10174

{-| __C declaration:__ @CURLOPT_PROXYUSERNAME@

    __defined at:__ @curl\/curl.h 1760:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_PROXYUSERNAME :: CURLoption
pattern CURLOPT_PROXYUSERNAME = CURLoption 10175

{-| __C declaration:__ @CURLOPT_PROXYPASSWORD@

    __defined at:__ @curl\/curl.h 1761:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_PROXYPASSWORD :: CURLoption
pattern CURLOPT_PROXYPASSWORD = CURLoption 10176

{-| __C declaration:__ @CURLOPT_NOPROXY@

    __defined at:__ @curl\/curl.h 1770:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_NOPROXY :: CURLoption
pattern CURLOPT_NOPROXY = CURLoption 10177

{-| __C declaration:__ @CURLOPT_TFTP_BLKSIZE@

    __defined at:__ @curl\/curl.h 1773:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_TFTP_BLKSIZE :: CURLoption
pattern CURLOPT_TFTP_BLKSIZE = CURLoption 178

{-| __C declaration:__ @CURLOPT_SOCKS5_GSSAPI_SERVICE@

    __defined at:__ @curl\/curl.h 1777:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_SOCKS5_GSSAPI_SERVICE :: CURLoption
pattern CURLOPT_SOCKS5_GSSAPI_SERVICE = CURLoption 10179

{-| __C declaration:__ @CURLOPT_SOCKS5_GSSAPI_NEC@

    __defined at:__ @curl\/curl.h 1782:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_SOCKS5_GSSAPI_NEC :: CURLoption
pattern CURLOPT_SOCKS5_GSSAPI_NEC = CURLoption 180

{-| __C declaration:__ @CURLOPT_PROTOCOLS@

    __defined at:__ @curl\/curl.h 1788:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_PROTOCOLS :: CURLoption
pattern CURLOPT_PROTOCOLS = CURLoption 181

{-| __C declaration:__ @CURLOPT_REDIR_PROTOCOLS@

    __defined at:__ @curl\/curl.h 1794:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_REDIR_PROTOCOLS :: CURLoption
pattern CURLOPT_REDIR_PROTOCOLS = CURLoption 182

{-| __C declaration:__ @CURLOPT_SSH_KNOWNHOSTS@

    __defined at:__ @curl\/curl.h 1798:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_SSH_KNOWNHOSTS :: CURLoption
pattern CURLOPT_SSH_KNOWNHOSTS = CURLoption 10183

{-| __C declaration:__ @CURLOPT_SSH_KEYFUNCTION@

    __defined at:__ @curl\/curl.h 1802:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_SSH_KEYFUNCTION :: CURLoption
pattern CURLOPT_SSH_KEYFUNCTION = CURLoption 20184

{-| __C declaration:__ @CURLOPT_SSH_KEYDATA@

    __defined at:__ @curl\/curl.h 1805:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_SSH_KEYDATA :: CURLoption
pattern CURLOPT_SSH_KEYDATA = CURLoption 10185

{-| __C declaration:__ @CURLOPT_MAIL_FROM@

    __defined at:__ @curl\/curl.h 1808:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_MAIL_FROM :: CURLoption
pattern CURLOPT_MAIL_FROM = CURLoption 10186

{-| __C declaration:__ @CURLOPT_MAIL_RCPT@

    __defined at:__ @curl\/curl.h 1811:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_MAIL_RCPT :: CURLoption
pattern CURLOPT_MAIL_RCPT = CURLoption 10187

{-| __C declaration:__ @CURLOPT_FTP_USE_PRET@

    __defined at:__ @curl\/curl.h 1814:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_FTP_USE_PRET :: CURLoption
pattern CURLOPT_FTP_USE_PRET = CURLoption 188

{-| __C declaration:__ @CURLOPT_RTSP_REQUEST@

    __defined at:__ @curl\/curl.h 1817:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_RTSP_REQUEST :: CURLoption
pattern CURLOPT_RTSP_REQUEST = CURLoption 189

{-| __C declaration:__ @CURLOPT_RTSP_SESSION_ID@

    __defined at:__ @curl\/curl.h 1820:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_RTSP_SESSION_ID :: CURLoption
pattern CURLOPT_RTSP_SESSION_ID = CURLoption 10190

{-| __C declaration:__ @CURLOPT_RTSP_STREAM_URI@

    __defined at:__ @curl\/curl.h 1823:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_RTSP_STREAM_URI :: CURLoption
pattern CURLOPT_RTSP_STREAM_URI = CURLoption 10191

{-| __C declaration:__ @CURLOPT_RTSP_TRANSPORT@

    __defined at:__ @curl\/curl.h 1826:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_RTSP_TRANSPORT :: CURLoption
pattern CURLOPT_RTSP_TRANSPORT = CURLoption 10192

{-| __C declaration:__ @CURLOPT_RTSP_CLIENT_CSEQ@

    __defined at:__ @curl\/curl.h 1829:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_RTSP_CLIENT_CSEQ :: CURLoption
pattern CURLOPT_RTSP_CLIENT_CSEQ = CURLoption 193

{-| __C declaration:__ @CURLOPT_RTSP_SERVER_CSEQ@

    __defined at:__ @curl\/curl.h 1832:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_RTSP_SERVER_CSEQ :: CURLoption
pattern CURLOPT_RTSP_SERVER_CSEQ = CURLoption 194

{-| __C declaration:__ @CURLOPT_INTERLEAVEDATA@

    __defined at:__ @curl\/curl.h 1835:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_INTERLEAVEDATA :: CURLoption
pattern CURLOPT_INTERLEAVEDATA = CURLoption 10195

{-| __C declaration:__ @CURLOPT_INTERLEAVEFUNCTION@

    __defined at:__ @curl\/curl.h 1838:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_INTERLEAVEFUNCTION :: CURLoption
pattern CURLOPT_INTERLEAVEFUNCTION = CURLoption 20196

{-| __C declaration:__ @CURLOPT_WILDCARDMATCH@

    __defined at:__ @curl\/curl.h 1841:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_WILDCARDMATCH :: CURLoption
pattern CURLOPT_WILDCARDMATCH = CURLoption 197

{-| __C declaration:__ @CURLOPT_CHUNK_BGN_FUNCTION@

    __defined at:__ @curl\/curl.h 1845:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_CHUNK_BGN_FUNCTION :: CURLoption
pattern CURLOPT_CHUNK_BGN_FUNCTION = CURLoption 20198

{-| __C declaration:__ @CURLOPT_CHUNK_END_FUNCTION@

    __defined at:__ @curl\/curl.h 1849:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_CHUNK_END_FUNCTION :: CURLoption
pattern CURLOPT_CHUNK_END_FUNCTION = CURLoption 20199

{-| __C declaration:__ @CURLOPT_FNMATCH_FUNCTION@

    __defined at:__ @curl\/curl.h 1852:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_FNMATCH_FUNCTION :: CURLoption
pattern CURLOPT_FNMATCH_FUNCTION = CURLoption 20200

{-| __C declaration:__ @CURLOPT_CHUNK_DATA@

    __defined at:__ @curl\/curl.h 1855:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_CHUNK_DATA :: CURLoption
pattern CURLOPT_CHUNK_DATA = CURLoption 10201

{-| __C declaration:__ @CURLOPT_FNMATCH_DATA@

    __defined at:__ @curl\/curl.h 1858:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_FNMATCH_DATA :: CURLoption
pattern CURLOPT_FNMATCH_DATA = CURLoption 10202

{-| __C declaration:__ @CURLOPT_RESOLVE@

    __defined at:__ @curl\/curl.h 1861:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_RESOLVE :: CURLoption
pattern CURLOPT_RESOLVE = CURLoption 10203

{-| __C declaration:__ @CURLOPT_TLSAUTH_USERNAME@

    __defined at:__ @curl\/curl.h 1864:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_TLSAUTH_USERNAME :: CURLoption
pattern CURLOPT_TLSAUTH_USERNAME = CURLoption 10204

{-| __C declaration:__ @CURLOPT_TLSAUTH_PASSWORD@

    __defined at:__ @curl\/curl.h 1867:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_TLSAUTH_PASSWORD :: CURLoption
pattern CURLOPT_TLSAUTH_PASSWORD = CURLoption 10205

{-| __C declaration:__ @CURLOPT_TLSAUTH_TYPE@

    __defined at:__ @curl\/curl.h 1870:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_TLSAUTH_TYPE :: CURLoption
pattern CURLOPT_TLSAUTH_TYPE = CURLoption 10206

{-| __C declaration:__ @CURLOPT_TRANSFER_ENCODING@

    __defined at:__ @curl\/curl.h 1880:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_TRANSFER_ENCODING :: CURLoption
pattern CURLOPT_TRANSFER_ENCODING = CURLoption 207

{-| __C declaration:__ @CURLOPT_CLOSESOCKETFUNCTION@

    __defined at:__ @curl\/curl.h 1884:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_CLOSESOCKETFUNCTION :: CURLoption
pattern CURLOPT_CLOSESOCKETFUNCTION = CURLoption 20208

{-| __C declaration:__ @CURLOPT_CLOSESOCKETDATA@

    __defined at:__ @curl\/curl.h 1885:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_CLOSESOCKETDATA :: CURLoption
pattern CURLOPT_CLOSESOCKETDATA = CURLoption 10209

{-| __C declaration:__ @CURLOPT_GSSAPI_DELEGATION@

    __defined at:__ @curl\/curl.h 1888:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_GSSAPI_DELEGATION :: CURLoption
pattern CURLOPT_GSSAPI_DELEGATION = CURLoption 210

{-| __C declaration:__ @CURLOPT_DNS_SERVERS@

    __defined at:__ @curl\/curl.h 1892:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_DNS_SERVERS :: CURLoption
pattern CURLOPT_DNS_SERVERS = CURLoption 10211

{-| __C declaration:__ @CURLOPT_ACCEPTTIMEOUT_MS@

    __defined at:__ @curl\/curl.h 1896:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_ACCEPTTIMEOUT_MS :: CURLoption
pattern CURLOPT_ACCEPTTIMEOUT_MS = CURLoption 212

{-| __C declaration:__ @CURLOPT_TCP_KEEPALIVE@

    __defined at:__ @curl\/curl.h 1899:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_TCP_KEEPALIVE :: CURLoption
pattern CURLOPT_TCP_KEEPALIVE = CURLoption 213

{-| __C declaration:__ @CURLOPT_TCP_KEEPIDLE@

    __defined at:__ @curl\/curl.h 1902:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_TCP_KEEPIDLE :: CURLoption
pattern CURLOPT_TCP_KEEPIDLE = CURLoption 214

{-| __C declaration:__ @CURLOPT_TCP_KEEPINTVL@

    __defined at:__ @curl\/curl.h 1903:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_TCP_KEEPINTVL :: CURLoption
pattern CURLOPT_TCP_KEEPINTVL = CURLoption 215

{-| __C declaration:__ @CURLOPT_SSL_OPTIONS@

    __defined at:__ @curl\/curl.h 1906:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_SSL_OPTIONS :: CURLoption
pattern CURLOPT_SSL_OPTIONS = CURLoption 216

{-| __C declaration:__ @CURLOPT_MAIL_AUTH@

    __defined at:__ @curl\/curl.h 1909:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_MAIL_AUTH :: CURLoption
pattern CURLOPT_MAIL_AUTH = CURLoption 10217

{-| __C declaration:__ @CURLOPT_SASL_IR@

    __defined at:__ @curl\/curl.h 1912:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_SASL_IR :: CURLoption
pattern CURLOPT_SASL_IR = CURLoption 218

{-| __C declaration:__ @CURLOPT_XFERINFOFUNCTION@

    __defined at:__ @curl\/curl.h 1917:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_XFERINFOFUNCTION :: CURLoption
pattern CURLOPT_XFERINFOFUNCTION = CURLoption 20219

{-| __C declaration:__ @CURLOPT_XOAUTH2_BEARER@

    __defined at:__ @curl\/curl.h 1920:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_XOAUTH2_BEARER :: CURLoption
pattern CURLOPT_XOAUTH2_BEARER = CURLoption 10220

{-| __C declaration:__ @CURLOPT_DNS_INTERFACE@

    __defined at:__ @curl\/curl.h 1925:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_DNS_INTERFACE :: CURLoption
pattern CURLOPT_DNS_INTERFACE = CURLoption 10221

{-| __C declaration:__ @CURLOPT_DNS_LOCAL_IP4@

    __defined at:__ @curl\/curl.h 1929:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_DNS_LOCAL_IP4 :: CURLoption
pattern CURLOPT_DNS_LOCAL_IP4 = CURLoption 10222

{-| __C declaration:__ @CURLOPT_DNS_LOCAL_IP6@

    __defined at:__ @curl\/curl.h 1933:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_DNS_LOCAL_IP6 :: CURLoption
pattern CURLOPT_DNS_LOCAL_IP6 = CURLoption 10223

{-| __C declaration:__ @CURLOPT_LOGIN_OPTIONS@

    __defined at:__ @curl\/curl.h 1936:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_LOGIN_OPTIONS :: CURLoption
pattern CURLOPT_LOGIN_OPTIONS = CURLoption 10224

{-| __C declaration:__ @CURLOPT_SSL_ENABLE_NPN@

    __defined at:__ @curl\/curl.h 1939:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_SSL_ENABLE_NPN :: CURLoption
pattern CURLOPT_SSL_ENABLE_NPN = CURLoption 225

{-| __C declaration:__ @CURLOPT_SSL_ENABLE_ALPN@

    __defined at:__ @curl\/curl.h 1943:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_SSL_ENABLE_ALPN :: CURLoption
pattern CURLOPT_SSL_ENABLE_ALPN = CURLoption 226

{-| __C declaration:__ @CURLOPT_EXPECT_100_TIMEOUT_MS@

    __defined at:__ @curl\/curl.h 1947:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_EXPECT_100_TIMEOUT_MS :: CURLoption
pattern CURLOPT_EXPECT_100_TIMEOUT_MS = CURLoption 227

{-| __C declaration:__ @CURLOPT_PROXYHEADER@

    __defined at:__ @curl\/curl.h 1951:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_PROXYHEADER :: CURLoption
pattern CURLOPT_PROXYHEADER = CURLoption 10228

{-| __C declaration:__ @CURLOPT_HEADEROPT@

    __defined at:__ @curl\/curl.h 1954:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_HEADEROPT :: CURLoption
pattern CURLOPT_HEADEROPT = CURLoption 229

{-| __C declaration:__ @CURLOPT_PINNEDPUBLICKEY@

    __defined at:__ @curl\/curl.h 1957:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_PINNEDPUBLICKEY :: CURLoption
pattern CURLOPT_PINNEDPUBLICKEY = CURLoption 10230

{-| __C declaration:__ @CURLOPT_UNIX_SOCKET_PATH@

    __defined at:__ @curl\/curl.h 1960:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_UNIX_SOCKET_PATH :: CURLoption
pattern CURLOPT_UNIX_SOCKET_PATH = CURLoption 10231

{-| __C declaration:__ @CURLOPT_SSL_VERIFYSTATUS@

    __defined at:__ @curl\/curl.h 1963:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_SSL_VERIFYSTATUS :: CURLoption
pattern CURLOPT_SSL_VERIFYSTATUS = CURLoption 232

{-| __C declaration:__ @CURLOPT_SSL_FALSESTART@

    __defined at:__ @curl\/curl.h 1966:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_SSL_FALSESTART :: CURLoption
pattern CURLOPT_SSL_FALSESTART = CURLoption 233

{-| __C declaration:__ @CURLOPT_PATH_AS_IS@

    __defined at:__ @curl\/curl.h 1970:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_PATH_AS_IS :: CURLoption
pattern CURLOPT_PATH_AS_IS = CURLoption 234

{-| __C declaration:__ @CURLOPT_PROXY_SERVICE_NAME@

    __defined at:__ @curl\/curl.h 1973:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_PROXY_SERVICE_NAME :: CURLoption
pattern CURLOPT_PROXY_SERVICE_NAME = CURLoption 10235

{-| __C declaration:__ @CURLOPT_SERVICE_NAME@

    __defined at:__ @curl\/curl.h 1976:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_SERVICE_NAME :: CURLoption
pattern CURLOPT_SERVICE_NAME = CURLoption 10236

{-| __C declaration:__ @CURLOPT_PIPEWAIT@

    __defined at:__ @curl\/curl.h 1979:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_PIPEWAIT :: CURLoption
pattern CURLOPT_PIPEWAIT = CURLoption 237

{-| __C declaration:__ @CURLOPT_DEFAULT_PROTOCOL@

    __defined at:__ @curl\/curl.h 1982:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_DEFAULT_PROTOCOL :: CURLoption
pattern CURLOPT_DEFAULT_PROTOCOL = CURLoption 10238

{-| __C declaration:__ @CURLOPT_STREAM_WEIGHT@

    __defined at:__ @curl\/curl.h 1985:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_STREAM_WEIGHT :: CURLoption
pattern CURLOPT_STREAM_WEIGHT = CURLoption 239

{-| __C declaration:__ @CURLOPT_STREAM_DEPENDS@

    __defined at:__ @curl\/curl.h 1988:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_STREAM_DEPENDS :: CURLoption
pattern CURLOPT_STREAM_DEPENDS = CURLoption 10240

{-| __C declaration:__ @CURLOPT_STREAM_DEPENDS_E@

    __defined at:__ @curl\/curl.h 1991:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_STREAM_DEPENDS_E :: CURLoption
pattern CURLOPT_STREAM_DEPENDS_E = CURLoption 10241

{-| __C declaration:__ @CURLOPT_TFTP_NO_OPTIONS@

    __defined at:__ @curl\/curl.h 1994:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_TFTP_NO_OPTIONS :: CURLoption
pattern CURLOPT_TFTP_NO_OPTIONS = CURLoption 242

{-| __C declaration:__ @CURLOPT_CONNECT_TO@

    __defined at:__ @curl\/curl.h 1998:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_CONNECT_TO :: CURLoption
pattern CURLOPT_CONNECT_TO = CURLoption 10243

{-| __C declaration:__ @CURLOPT_TCP_FASTOPEN@

    __defined at:__ @curl\/curl.h 2001:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_TCP_FASTOPEN :: CURLoption
pattern CURLOPT_TCP_FASTOPEN = CURLoption 244

{-| __C declaration:__ @CURLOPT_KEEP_SENDING_ON_ERROR@

    __defined at:__ @curl\/curl.h 2005:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_KEEP_SENDING_ON_ERROR :: CURLoption
pattern CURLOPT_KEEP_SENDING_ON_ERROR = CURLoption 245

{-| __C declaration:__ @CURLOPT_PROXY_CAINFO@

    __defined at:__ @curl\/curl.h 2009:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_PROXY_CAINFO :: CURLoption
pattern CURLOPT_PROXY_CAINFO = CURLoption 10246

{-| __C declaration:__ @CURLOPT_PROXY_CAPATH@

    __defined at:__ @curl\/curl.h 2013:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_PROXY_CAPATH :: CURLoption
pattern CURLOPT_PROXY_CAPATH = CURLoption 10247

{-| __C declaration:__ @CURLOPT_PROXY_SSL_VERIFYPEER@

    __defined at:__ @curl\/curl.h 2017:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_PROXY_SSL_VERIFYPEER :: CURLoption
pattern CURLOPT_PROXY_SSL_VERIFYPEER = CURLoption 248

{-| __C declaration:__ @CURLOPT_PROXY_SSL_VERIFYHOST@

    __defined at:__ @curl\/curl.h 2022:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_PROXY_SSL_VERIFYHOST :: CURLoption
pattern CURLOPT_PROXY_SSL_VERIFYHOST = CURLoption 249

{-| __C declaration:__ @CURLOPT_PROXY_SSLVERSION@

    __defined at:__ @curl\/curl.h 2026:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_PROXY_SSLVERSION :: CURLoption
pattern CURLOPT_PROXY_SSLVERSION = CURLoption 250

{-| __C declaration:__ @CURLOPT_PROXY_TLSAUTH_USERNAME@

    __defined at:__ @curl\/curl.h 2029:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_PROXY_TLSAUTH_USERNAME :: CURLoption
pattern CURLOPT_PROXY_TLSAUTH_USERNAME = CURLoption 10251

{-| __C declaration:__ @CURLOPT_PROXY_TLSAUTH_PASSWORD@

    __defined at:__ @curl\/curl.h 2032:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_PROXY_TLSAUTH_PASSWORD :: CURLoption
pattern CURLOPT_PROXY_TLSAUTH_PASSWORD = CURLoption 10252

{-| __C declaration:__ @CURLOPT_PROXY_TLSAUTH_TYPE@

    __defined at:__ @curl\/curl.h 2035:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_PROXY_TLSAUTH_TYPE :: CURLoption
pattern CURLOPT_PROXY_TLSAUTH_TYPE = CURLoption 10253

{-| __C declaration:__ @CURLOPT_PROXY_SSLCERT@

    __defined at:__ @curl\/curl.h 2038:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_PROXY_SSLCERT :: CURLoption
pattern CURLOPT_PROXY_SSLCERT = CURLoption 10254

{-| __C declaration:__ @CURLOPT_PROXY_SSLCERTTYPE@

    __defined at:__ @curl\/curl.h 2042:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_PROXY_SSLCERTTYPE :: CURLoption
pattern CURLOPT_PROXY_SSLCERTTYPE = CURLoption 10255

{-| __C declaration:__ @CURLOPT_PROXY_SSLKEY@

    __defined at:__ @curl\/curl.h 2045:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_PROXY_SSLKEY :: CURLoption
pattern CURLOPT_PROXY_SSLKEY = CURLoption 10256

{-| __C declaration:__ @CURLOPT_PROXY_SSLKEYTYPE@

    __defined at:__ @curl\/curl.h 2049:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_PROXY_SSLKEYTYPE :: CURLoption
pattern CURLOPT_PROXY_SSLKEYTYPE = CURLoption 10257

{-| __C declaration:__ @CURLOPT_PROXY_KEYPASSWD@

    __defined at:__ @curl\/curl.h 2052:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_PROXY_KEYPASSWD :: CURLoption
pattern CURLOPT_PROXY_KEYPASSWD = CURLoption 10258

{-| __C declaration:__ @CURLOPT_PROXY_SSL_CIPHER_LIST@

    __defined at:__ @curl\/curl.h 2055:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_PROXY_SSL_CIPHER_LIST :: CURLoption
pattern CURLOPT_PROXY_SSL_CIPHER_LIST = CURLoption 10259

{-| __C declaration:__ @CURLOPT_PROXY_CRLFILE@

    __defined at:__ @curl\/curl.h 2058:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_PROXY_CRLFILE :: CURLoption
pattern CURLOPT_PROXY_CRLFILE = CURLoption 10260

{-| __C declaration:__ @CURLOPT_PROXY_SSL_OPTIONS@

    __defined at:__ @curl\/curl.h 2062:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_PROXY_SSL_OPTIONS :: CURLoption
pattern CURLOPT_PROXY_SSL_OPTIONS = CURLoption 261

{-| __C declaration:__ @CURLOPT_PRE_PROXY@

    __defined at:__ @curl\/curl.h 2065:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_PRE_PROXY :: CURLoption
pattern CURLOPT_PRE_PROXY = CURLoption 10262

{-| __C declaration:__ @CURLOPT_PROXY_PINNEDPUBLICKEY@

    __defined at:__ @curl\/curl.h 2069:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_PROXY_PINNEDPUBLICKEY :: CURLoption
pattern CURLOPT_PROXY_PINNEDPUBLICKEY = CURLoption 10263

{-| __C declaration:__ @CURLOPT_ABSTRACT_UNIX_SOCKET@

    __defined at:__ @curl\/curl.h 2072:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_ABSTRACT_UNIX_SOCKET :: CURLoption
pattern CURLOPT_ABSTRACT_UNIX_SOCKET = CURLoption 10264

{-| __C declaration:__ @CURLOPT_SUPPRESS_CONNECT_HEADERS@

    __defined at:__ @curl\/curl.h 2075:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_SUPPRESS_CONNECT_HEADERS :: CURLoption
pattern CURLOPT_SUPPRESS_CONNECT_HEADERS = CURLoption 265

{-| __C declaration:__ @CURLOPT_REQUEST_TARGET@

    __defined at:__ @curl\/curl.h 2078:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_REQUEST_TARGET :: CURLoption
pattern CURLOPT_REQUEST_TARGET = CURLoption 10266

{-| __C declaration:__ @CURLOPT_SOCKS5_AUTH@

    __defined at:__ @curl\/curl.h 2081:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_SOCKS5_AUTH :: CURLoption
pattern CURLOPT_SOCKS5_AUTH = CURLoption 267

{-| __C declaration:__ @CURLOPT_SSH_COMPRESSION@

    __defined at:__ @curl\/curl.h 2084:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_SSH_COMPRESSION :: CURLoption
pattern CURLOPT_SSH_COMPRESSION = CURLoption 268

{-| __C declaration:__ @CURLOPT_MIMEPOST@

    __defined at:__ @curl\/curl.h 2087:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_MIMEPOST :: CURLoption
pattern CURLOPT_MIMEPOST = CURLoption 10269

{-| __C declaration:__ @CURLOPT_TIMEVALUE_LARGE@

    __defined at:__ @curl\/curl.h 2091:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_TIMEVALUE_LARGE :: CURLoption
pattern CURLOPT_TIMEVALUE_LARGE = CURLoption 30270

{-| __C declaration:__ @CURLOPT_HAPPY_EYEBALLS_TIMEOUT_MS@

    __defined at:__ @curl\/curl.h 2094:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_HAPPY_EYEBALLS_TIMEOUT_MS :: CURLoption
pattern CURLOPT_HAPPY_EYEBALLS_TIMEOUT_MS = CURLoption 271

{-| __C declaration:__ @CURLOPT_RESOLVER_START_FUNCTION@

    __defined at:__ @curl\/curl.h 2097:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_RESOLVER_START_FUNCTION :: CURLoption
pattern CURLOPT_RESOLVER_START_FUNCTION = CURLoption 20272

{-| __C declaration:__ @CURLOPT_RESOLVER_START_DATA@

    __defined at:__ @curl\/curl.h 2100:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_RESOLVER_START_DATA :: CURLoption
pattern CURLOPT_RESOLVER_START_DATA = CURLoption 10273

{-| __C declaration:__ @CURLOPT_HAPROXYPROTOCOL@

    __defined at:__ @curl\/curl.h 2103:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_HAPROXYPROTOCOL :: CURLoption
pattern CURLOPT_HAPROXYPROTOCOL = CURLoption 274

{-| __C declaration:__ @CURLOPT_DNS_SHUFFLE_ADDRESSES@

    __defined at:__ @curl\/curl.h 2106:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_DNS_SHUFFLE_ADDRESSES :: CURLoption
pattern CURLOPT_DNS_SHUFFLE_ADDRESSES = CURLoption 275

{-| __C declaration:__ @CURLOPT_TLS13_CIPHERS@

    __defined at:__ @curl\/curl.h 2109:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_TLS13_CIPHERS :: CURLoption
pattern CURLOPT_TLS13_CIPHERS = CURLoption 10276

{-| __C declaration:__ @CURLOPT_PROXY_TLS13_CIPHERS@

    __defined at:__ @curl\/curl.h 2110:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_PROXY_TLS13_CIPHERS :: CURLoption
pattern CURLOPT_PROXY_TLS13_CIPHERS = CURLoption 10277

{-| __C declaration:__ @CURLOPT_DISALLOW_USERNAME_IN_URL@

    __defined at:__ @curl\/curl.h 2113:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_DISALLOW_USERNAME_IN_URL :: CURLoption
pattern CURLOPT_DISALLOW_USERNAME_IN_URL = CURLoption 278

{-| __C declaration:__ @CURLOPT_DOH_URL@

    __defined at:__ @curl\/curl.h 2116:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_DOH_URL :: CURLoption
pattern CURLOPT_DOH_URL = CURLoption 10279

{-| __C declaration:__ @CURLOPT_UPLOAD_BUFFERSIZE@

    __defined at:__ @curl\/curl.h 2119:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_UPLOAD_BUFFERSIZE :: CURLoption
pattern CURLOPT_UPLOAD_BUFFERSIZE = CURLoption 280

{-| __C declaration:__ @CURLOPT_UPKEEP_INTERVAL_MS@

    __defined at:__ @curl\/curl.h 2122:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_UPKEEP_INTERVAL_MS :: CURLoption
pattern CURLOPT_UPKEEP_INTERVAL_MS = CURLoption 281

{-| __C declaration:__ @CURLOPT_CURLU@

    __defined at:__ @curl\/curl.h 2125:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_CURLU :: CURLoption
pattern CURLOPT_CURLU = CURLoption 10282

{-| __C declaration:__ @CURLOPT_TRAILERFUNCTION@

    __defined at:__ @curl\/curl.h 2128:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_TRAILERFUNCTION :: CURLoption
pattern CURLOPT_TRAILERFUNCTION = CURLoption 20283

{-| __C declaration:__ @CURLOPT_TRAILERDATA@

    __defined at:__ @curl\/curl.h 2131:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_TRAILERDATA :: CURLoption
pattern CURLOPT_TRAILERDATA = CURLoption 10284

{-| __C declaration:__ @CURLOPT_HTTP09_ALLOWED@

    __defined at:__ @curl\/curl.h 2134:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_HTTP09_ALLOWED :: CURLoption
pattern CURLOPT_HTTP09_ALLOWED = CURLoption 285

{-| __C declaration:__ @CURLOPT_ALTSVC_CTRL@

    __defined at:__ @curl\/curl.h 2137:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_ALTSVC_CTRL :: CURLoption
pattern CURLOPT_ALTSVC_CTRL = CURLoption 286

{-| __C declaration:__ @CURLOPT_ALTSVC@

    __defined at:__ @curl\/curl.h 2140:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_ALTSVC :: CURLoption
pattern CURLOPT_ALTSVC = CURLoption 10287

{-| __C declaration:__ @CURLOPT_MAXAGE_CONN@

    __defined at:__ @curl\/curl.h 2144:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_MAXAGE_CONN :: CURLoption
pattern CURLOPT_MAXAGE_CONN = CURLoption 288

{-| __C declaration:__ @CURLOPT_SASL_AUTHZID@

    __defined at:__ @curl\/curl.h 2147:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_SASL_AUTHZID :: CURLoption
pattern CURLOPT_SASL_AUTHZID = CURLoption 10289

{-| __C declaration:__ @CURLOPT_MAIL_RCPT_ALLOWFAILS@

    __defined at:__ @curl\/curl.h 2150:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_MAIL_RCPT_ALLOWFAILS :: CURLoption
pattern CURLOPT_MAIL_RCPT_ALLOWFAILS = CURLoption 290

{-| __C declaration:__ @CURLOPT_SSLCERT_BLOB@

    __defined at:__ @curl\/curl.h 2153:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_SSLCERT_BLOB :: CURLoption
pattern CURLOPT_SSLCERT_BLOB = CURLoption 40291

{-| __C declaration:__ @CURLOPT_SSLKEY_BLOB@

    __defined at:__ @curl\/curl.h 2154:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_SSLKEY_BLOB :: CURLoption
pattern CURLOPT_SSLKEY_BLOB = CURLoption 40292

{-| __C declaration:__ @CURLOPT_PROXY_SSLCERT_BLOB@

    __defined at:__ @curl\/curl.h 2155:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_PROXY_SSLCERT_BLOB :: CURLoption
pattern CURLOPT_PROXY_SSLCERT_BLOB = CURLoption 40293

{-| __C declaration:__ @CURLOPT_PROXY_SSLKEY_BLOB@

    __defined at:__ @curl\/curl.h 2156:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_PROXY_SSLKEY_BLOB :: CURLoption
pattern CURLOPT_PROXY_SSLKEY_BLOB = CURLoption 40294

{-| __C declaration:__ @CURLOPT_ISSUERCERT_BLOB@

    __defined at:__ @curl\/curl.h 2157:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_ISSUERCERT_BLOB :: CURLoption
pattern CURLOPT_ISSUERCERT_BLOB = CURLoption 40295

{-| __C declaration:__ @CURLOPT_PROXY_ISSUERCERT@

    __defined at:__ @curl\/curl.h 2160:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_PROXY_ISSUERCERT :: CURLoption
pattern CURLOPT_PROXY_ISSUERCERT = CURLoption 10296

{-| __C declaration:__ @CURLOPT_PROXY_ISSUERCERT_BLOB@

    __defined at:__ @curl\/curl.h 2161:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_PROXY_ISSUERCERT_BLOB :: CURLoption
pattern CURLOPT_PROXY_ISSUERCERT_BLOB = CURLoption 40297

{-| __C declaration:__ @CURLOPT_SSL_EC_CURVES@

    __defined at:__ @curl\/curl.h 2167:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_SSL_EC_CURVES :: CURLoption
pattern CURLOPT_SSL_EC_CURVES = CURLoption 10298

{-| __C declaration:__ @CURLOPT_HSTS_CTRL@

    __defined at:__ @curl\/curl.h 2170:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_HSTS_CTRL :: CURLoption
pattern CURLOPT_HSTS_CTRL = CURLoption 299

{-| __C declaration:__ @CURLOPT_HSTS@

    __defined at:__ @curl\/curl.h 2172:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_HSTS :: CURLoption
pattern CURLOPT_HSTS = CURLoption 10300

{-| __C declaration:__ @CURLOPT_HSTSREADFUNCTION@

    __defined at:__ @curl\/curl.h 2175:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_HSTSREADFUNCTION :: CURLoption
pattern CURLOPT_HSTSREADFUNCTION = CURLoption 20301

{-| __C declaration:__ @CURLOPT_HSTSREADDATA@

    __defined at:__ @curl\/curl.h 2176:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_HSTSREADDATA :: CURLoption
pattern CURLOPT_HSTSREADDATA = CURLoption 10302

{-| __C declaration:__ @CURLOPT_HSTSWRITEFUNCTION@

    __defined at:__ @curl\/curl.h 2179:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_HSTSWRITEFUNCTION :: CURLoption
pattern CURLOPT_HSTSWRITEFUNCTION = CURLoption 20303

{-| __C declaration:__ @CURLOPT_HSTSWRITEDATA@

    __defined at:__ @curl\/curl.h 2180:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_HSTSWRITEDATA :: CURLoption
pattern CURLOPT_HSTSWRITEDATA = CURLoption 10304

{-| __C declaration:__ @CURLOPT_AWS_SIGV4@

    __defined at:__ @curl\/curl.h 2183:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_AWS_SIGV4 :: CURLoption
pattern CURLOPT_AWS_SIGV4 = CURLoption 10305

{-| __C declaration:__ @CURLOPT_DOH_SSL_VERIFYPEER@

    __defined at:__ @curl\/curl.h 2186:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_DOH_SSL_VERIFYPEER :: CURLoption
pattern CURLOPT_DOH_SSL_VERIFYPEER = CURLoption 306

{-| __C declaration:__ @CURLOPT_DOH_SSL_VERIFYHOST@

    __defined at:__ @curl\/curl.h 2189:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_DOH_SSL_VERIFYHOST :: CURLoption
pattern CURLOPT_DOH_SSL_VERIFYHOST = CURLoption 307

{-| __C declaration:__ @CURLOPT_DOH_SSL_VERIFYSTATUS@

    __defined at:__ @curl\/curl.h 2192:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_DOH_SSL_VERIFYSTATUS :: CURLoption
pattern CURLOPT_DOH_SSL_VERIFYSTATUS = CURLoption 308

{-| __C declaration:__ @CURLOPT_CAINFO_BLOB@

    __defined at:__ @curl\/curl.h 2196:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_CAINFO_BLOB :: CURLoption
pattern CURLOPT_CAINFO_BLOB = CURLoption 40309

{-| __C declaration:__ @CURLOPT_PROXY_CAINFO_BLOB@

    __defined at:__ @curl\/curl.h 2200:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_PROXY_CAINFO_BLOB :: CURLoption
pattern CURLOPT_PROXY_CAINFO_BLOB = CURLoption 40310

{-| __C declaration:__ @CURLOPT_SSH_HOST_PUBLIC_KEY_SHA256@

    __defined at:__ @curl\/curl.h 2203:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_SSH_HOST_PUBLIC_KEY_SHA256 :: CURLoption
pattern CURLOPT_SSH_HOST_PUBLIC_KEY_SHA256 = CURLoption 10311

{-| __C declaration:__ @CURLOPT_PREREQFUNCTION@

    __defined at:__ @curl\/curl.h 2207:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_PREREQFUNCTION :: CURLoption
pattern CURLOPT_PREREQFUNCTION = CURLoption 20312

{-| __C declaration:__ @CURLOPT_PREREQDATA@

    __defined at:__ @curl\/curl.h 2210:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_PREREQDATA :: CURLoption
pattern CURLOPT_PREREQDATA = CURLoption 10313

{-| __C declaration:__ @CURLOPT_MAXLIFETIME_CONN@

    __defined at:__ @curl\/curl.h 2214:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_MAXLIFETIME_CONN :: CURLoption
pattern CURLOPT_MAXLIFETIME_CONN = CURLoption 314

{-| __C declaration:__ @CURLOPT_MIME_OPTIONS@

    __defined at:__ @curl\/curl.h 2217:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_MIME_OPTIONS :: CURLoption
pattern CURLOPT_MIME_OPTIONS = CURLoption 315

{-| __C declaration:__ @CURLOPT_SSH_HOSTKEYFUNCTION@

    __defined at:__ @curl\/curl.h 2221:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_SSH_HOSTKEYFUNCTION :: CURLoption
pattern CURLOPT_SSH_HOSTKEYFUNCTION = CURLoption 20316

{-| __C declaration:__ @CURLOPT_SSH_HOSTKEYDATA@

    __defined at:__ @curl\/curl.h 2224:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_SSH_HOSTKEYDATA :: CURLoption
pattern CURLOPT_SSH_HOSTKEYDATA = CURLoption 10317

{-| __C declaration:__ @CURLOPT_PROTOCOLS_STR@

    __defined at:__ @curl\/curl.h 2230:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_PROTOCOLS_STR :: CURLoption
pattern CURLOPT_PROTOCOLS_STR = CURLoption 10318

{-| __C declaration:__ @CURLOPT_REDIR_PROTOCOLS_STR@

    __defined at:__ @curl\/curl.h 2233:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_REDIR_PROTOCOLS_STR :: CURLoption
pattern CURLOPT_REDIR_PROTOCOLS_STR = CURLoption 10319

{-| __C declaration:__ @CURLOPT_WS_OPTIONS@

    __defined at:__ @curl\/curl.h 2236:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_WS_OPTIONS :: CURLoption
pattern CURLOPT_WS_OPTIONS = CURLoption 320

{-| __C declaration:__ @CURLOPT_CA_CACHE_TIMEOUT@

    __defined at:__ @curl\/curl.h 2239:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_CA_CACHE_TIMEOUT :: CURLoption
pattern CURLOPT_CA_CACHE_TIMEOUT = CURLoption 321

{-| __C declaration:__ @CURLOPT_QUICK_EXIT@

    __defined at:__ @curl\/curl.h 2242:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_QUICK_EXIT :: CURLoption
pattern CURLOPT_QUICK_EXIT = CURLoption 322

{-| __C declaration:__ @CURLOPT_HAPROXY_CLIENT_IP@

    __defined at:__ @curl\/curl.h 2245:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_HAPROXY_CLIENT_IP :: CURLoption
pattern CURLOPT_HAPROXY_CLIENT_IP = CURLoption 10323

{-| __C declaration:__ @CURLOPT_SERVER_RESPONSE_TIMEOUT_MS@

    __defined at:__ @curl\/curl.h 2248:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_SERVER_RESPONSE_TIMEOUT_MS :: CURLoption
pattern CURLOPT_SERVER_RESPONSE_TIMEOUT_MS = CURLoption 324

{-| __C declaration:__ @CURLOPT_ECH@

    __defined at:__ @curl\/curl.h 2251:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_ECH :: CURLoption
pattern CURLOPT_ECH = CURLoption 10325

{-| __C declaration:__ @CURLOPT_TCP_KEEPCNT@

    __defined at:__ @curl\/curl.h 2254:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_TCP_KEEPCNT :: CURLoption
pattern CURLOPT_TCP_KEEPCNT = CURLoption 326

{-| __C declaration:__ @CURLOPT_UPLOAD_FLAGS@

    __defined at:__ @curl\/curl.h 2256:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_UPLOAD_FLAGS :: CURLoption
pattern CURLOPT_UPLOAD_FLAGS = CURLoption 327

{-| __C declaration:__ @CURLOPT_SSL_SIGNATURE_ALGORITHMS@

    __defined at:__ @curl\/curl.h 2259:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_SSL_SIGNATURE_ALGORITHMS :: CURLoption
pattern CURLOPT_SSL_SIGNATURE_ALGORITHMS = CURLoption 10328

{-| __C declaration:__ @CURLOPT_LASTENTRY@

    __defined at:__ @curl\/curl.h 2261:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLOPT_LASTENTRY :: CURLoption
pattern CURLOPT_LASTENTRY = CURLoption 10329

{-| __C declaration:__ @struct curl_header@

    __defined at:__ @header.h 31:8@

    __exported by:__ @curl\/curl.h@
-}
data Curl_header = Curl_header
  { curl_header_name :: RIP.Ptr RIP.CChar
    {- ^ __C declaration:__ @name@

         __defined at:__ @header.h 32:9@

         __exported by:__ @curl\/curl.h@
    -}
  , curl_header_value :: RIP.Ptr RIP.CChar
    {- ^ __C declaration:__ @value@

         __defined at:__ @header.h 33:9@

         __exported by:__ @curl\/curl.h@
    -}
  , curl_header_amount :: HsBindgen.Runtime.LibC.CSize
    {- ^ __C declaration:__ @amount@

         __defined at:__ @header.h 34:10@

         __exported by:__ @curl\/curl.h@
    -}
  , curl_header_index :: HsBindgen.Runtime.LibC.CSize
    {- ^ __C declaration:__ @index@

         __defined at:__ @header.h 35:10@

         __exported by:__ @curl\/curl.h@
    -}
  , curl_header_origin :: RIP.CUInt
    {- ^ __C declaration:__ @origin@

         __defined at:__ @header.h 36:16@

         __exported by:__ @curl\/curl.h@
    -}
  , curl_header_anchor :: RIP.Ptr RIP.Void
    {- ^ __C declaration:__ @anchor@

         __defined at:__ @header.h 37:9@

         __exported by:__ @curl\/curl.h@
    -}
  }
  deriving stock (Eq, RIP.Generic, Show)

instance Marshal.StaticSize Curl_header where

  staticSizeOf = \_ -> (48 :: Int)

  staticAlignment = \_ -> (8 :: Int)

instance Marshal.ReadRaw Curl_header where

  readRaw =
    \ptr0 ->
          pure Curl_header
      <*> HasCField.readRaw (RIP.Proxy @"curl_header_name") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_header_value") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_header_amount") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_header_index") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_header_origin") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_header_anchor") ptr0

instance Marshal.WriteRaw Curl_header where

  writeRaw =
    \ptr0 ->
      \s1 ->
        case s1 of
          Curl_header
            curl_header_name2
            curl_header_value3
            curl_header_amount4
            curl_header_index5
            curl_header_origin6
            curl_header_anchor7 ->
                 HasCField.writeRaw (RIP.Proxy @"curl_header_name") ptr0 curl_header_name2
              >> HasCField.writeRaw (RIP.Proxy @"curl_header_value") ptr0 curl_header_value3
              >> HasCField.writeRaw (RIP.Proxy @"curl_header_amount") ptr0 curl_header_amount4
              >> HasCField.writeRaw (RIP.Proxy @"curl_header_index") ptr0 curl_header_index5
              >> HasCField.writeRaw (RIP.Proxy @"curl_header_origin") ptr0 curl_header_origin6
              >> HasCField.writeRaw (RIP.Proxy @"curl_header_anchor") ptr0 curl_header_anchor7

deriving via Marshal.EquivStorable Curl_header instance RIP.Storable Curl_header

instance HasCField.HasCField Curl_header "curl_header_name" where

  type CFieldType Curl_header "curl_header_name" =
    RIP.Ptr RIP.CChar

  offset# = \_ -> \_ -> 0

instance ( ty ~ RIP.Ptr RIP.CChar
         ) => RIP.HasField "curl_header_name" (RIP.Ptr Curl_header) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_header_name")

instance HasCField.HasCField Curl_header "curl_header_value" where

  type CFieldType Curl_header "curl_header_value" =
    RIP.Ptr RIP.CChar

  offset# = \_ -> \_ -> 8

instance ( ty ~ RIP.Ptr RIP.CChar
         ) => RIP.HasField "curl_header_value" (RIP.Ptr Curl_header) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_header_value")

instance HasCField.HasCField Curl_header "curl_header_amount" where

  type CFieldType Curl_header "curl_header_amount" =
    HsBindgen.Runtime.LibC.CSize

  offset# = \_ -> \_ -> 16

instance ( ty ~ HsBindgen.Runtime.LibC.CSize
         ) => RIP.HasField "curl_header_amount" (RIP.Ptr Curl_header) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_header_amount")

instance HasCField.HasCField Curl_header "curl_header_index" where

  type CFieldType Curl_header "curl_header_index" =
    HsBindgen.Runtime.LibC.CSize

  offset# = \_ -> \_ -> 24

instance ( ty ~ HsBindgen.Runtime.LibC.CSize
         ) => RIP.HasField "curl_header_index" (RIP.Ptr Curl_header) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_header_index")

instance HasCField.HasCField Curl_header "curl_header_origin" where

  type CFieldType Curl_header "curl_header_origin" =
    RIP.CUInt

  offset# = \_ -> \_ -> 32

instance ( ty ~ RIP.CUInt
         ) => RIP.HasField "curl_header_origin" (RIP.Ptr Curl_header) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_header_origin")

instance HasCField.HasCField Curl_header "curl_header_anchor" where

  type CFieldType Curl_header "curl_header_anchor" =
    RIP.Ptr RIP.Void

  offset# = \_ -> \_ -> 40

instance ( ty ~ RIP.Ptr RIP.Void
         ) => RIP.HasField "curl_header_anchor" (RIP.Ptr Curl_header) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_header_anchor")

{-| __C declaration:__ @macro CURLH_HEADER@

    __defined at:__ @header.h 41:9@

    __exported by:__ @curl\/curl.h@
-}
cURLH_HEADER :: RIP.CInt
cURLH_HEADER =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CInt) (0 :: RIP.CInt)

{-| __C declaration:__ @macro CURLH_TRAILER@

    __defined at:__ @header.h 42:9@

    __exported by:__ @curl\/curl.h@
-}
cURLH_TRAILER :: RIP.CInt
cURLH_TRAILER =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CInt) (1 :: RIP.CInt)

{-| __C declaration:__ @macro CURLH_CONNECT@

    __defined at:__ @header.h 43:9@

    __exported by:__ @curl\/curl.h@
-}
cURLH_CONNECT :: RIP.CInt
cURLH_CONNECT =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CInt) (2 :: RIP.CInt)

{-| __C declaration:__ @macro CURLH_1XX@

    __defined at:__ @header.h 44:9@

    __exported by:__ @curl\/curl.h@
-}
cURLH_1XX :: RIP.CInt
cURLH_1XX =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CInt) (3 :: RIP.CInt)

{-| __C declaration:__ @macro CURLH_PSEUDO@

    __defined at:__ @header.h 45:9@

    __exported by:__ @curl\/curl.h@
-}
cURLH_PSEUDO :: RIP.CInt
cURLH_PSEUDO =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CInt) (4 :: RIP.CInt)

{-| __C declaration:__ @enum CURLHcode@

    __defined at:__ @header.h 47:9@

    __exported by:__ @curl\/curl.h@
-}
newtype CURLHcode = CURLHcode
  { unwrapCURLHcode :: RIP.CUInt
  }
  deriving stock (Eq, RIP.Generic, Ord)
  deriving newtype (RIP.HasFFIType)

instance Marshal.StaticSize CURLHcode where

  staticSizeOf = \_ -> (4 :: Int)

  staticAlignment = \_ -> (4 :: Int)

instance Marshal.ReadRaw CURLHcode where

  readRaw =
    \ptr0 ->
          pure CURLHcode
      <*> Marshal.readRawByteOff ptr0 (0 :: Int)

instance Marshal.WriteRaw CURLHcode where

  writeRaw =
    \ptr0 ->
      \s1 ->
        case s1 of
          CURLHcode unwrapCURLHcode2 ->
            Marshal.writeRawByteOff ptr0 (0 :: Int) unwrapCURLHcode2

deriving via Marshal.EquivStorable CURLHcode instance RIP.Storable CURLHcode

deriving via RIP.CUInt instance RIP.Prim CURLHcode

instance CEnum.CEnum CURLHcode where

  type CEnumZ CURLHcode = RIP.CUInt

  toCEnum = CURLHcode

  fromCEnum = RIP.getField @"unwrapCURLHcode"

  declaredValues =
    \_ ->
      CEnum.declaredValuesFromList [ (0, RIP.singleton "CURLHE_OK")
                                   , (1, RIP.singleton "CURLHE_BADINDEX")
                                   , (2, RIP.singleton "CURLHE_MISSING")
                                   , (3, RIP.singleton "CURLHE_NOHEADERS")
                                   , (4, RIP.singleton "CURLHE_NOREQUEST")
                                   , (5, RIP.singleton "CURLHE_OUT_OF_MEMORY")
                                   , (6, RIP.singleton "CURLHE_BAD_ARGUMENT")
                                   , (7, RIP.singleton "CURLHE_NOT_BUILT_IN")
                                   ]

  showsUndeclared =
    CEnum.showsWrappedUndeclared "CURLHcode"

  readPrecUndeclared =
    CEnum.readPrecWrappedUndeclared "CURLHcode"

  isDeclared = CEnum.seqIsDeclared

  mkDeclared = CEnum.seqMkDeclared

instance CEnum.SequentialCEnum CURLHcode where

  minDeclaredValue = CURLHE_OK

  maxDeclaredValue = CURLHE_NOT_BUILT_IN

instance Show CURLHcode where

  showsPrec = CEnum.shows

instance Read CURLHcode where

  readPrec = CEnum.readPrec

  readList = RIP.readListDefault

  readListPrec = RIP.readListPrecDefault

instance ( ty ~ RIP.CUInt
         ) => RIP.HasField "unwrapCURLHcode" (RIP.Ptr CURLHcode) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCURLHcode")

instance HasCField.HasCField CURLHcode "unwrapCURLHcode" where

  type CFieldType CURLHcode "unwrapCURLHcode" =
    RIP.CUInt

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @CURLHE_OK@

    __defined at:__ @header.h 48:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLHE_OK :: CURLHcode
pattern CURLHE_OK = CURLHcode 0

{-| __C declaration:__ @CURLHE_BADINDEX@

    __defined at:__ @header.h 49:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLHE_BADINDEX :: CURLHcode
pattern CURLHE_BADINDEX = CURLHcode 1

{-| __C declaration:__ @CURLHE_MISSING@

    __defined at:__ @header.h 50:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLHE_MISSING :: CURLHcode
pattern CURLHE_MISSING = CURLHcode 2

{-| __C declaration:__ @CURLHE_NOHEADERS@

    __defined at:__ @header.h 51:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLHE_NOHEADERS :: CURLHcode
pattern CURLHE_NOHEADERS = CURLHcode 3

{-| __C declaration:__ @CURLHE_NOREQUEST@

    __defined at:__ @header.h 52:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLHE_NOREQUEST :: CURLHcode
pattern CURLHE_NOREQUEST = CURLHcode 4

{-| __C declaration:__ @CURLHE_OUT_OF_MEMORY@

    __defined at:__ @header.h 53:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLHE_OUT_OF_MEMORY :: CURLHcode
pattern CURLHE_OUT_OF_MEMORY = CURLHcode 5

{-| __C declaration:__ @CURLHE_BAD_ARGUMENT@

    __defined at:__ @header.h 54:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLHE_BAD_ARGUMENT :: CURLHcode
pattern CURLHE_BAD_ARGUMENT = CURLHcode 6

{-| __C declaration:__ @CURLHE_NOT_BUILT_IN@

    __defined at:__ @header.h 55:3@

    __exported by:__ @curl\/curl.h@
-}
pattern CURLHE_NOT_BUILT_IN :: CURLHcode
pattern CURLHE_NOT_BUILT_IN = CURLHcode 7

{-| __C declaration:__ @macro CURLOPTTYPE_OBJECTPOINT@

    __defined at:__ @curl\/curl.h 1112:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLOPTTYPE_OBJECTPOINT :: RIP.CInt
cURLOPTTYPE_OBJECTPOINT = (10000 :: RIP.CInt)

{-| __C declaration:__ @macro CURLOPTTYPE_OFF_T@

    __defined at:__ @curl\/curl.h 1114:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLOPTTYPE_OFF_T :: RIP.CInt
cURLOPTTYPE_OFF_T = (30000 :: RIP.CInt)

{-| __C declaration:__ @macro CURLOPTTYPE_BLOB@

    __defined at:__ @curl\/curl.h 1115:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLOPTTYPE_BLOB :: RIP.CInt
cURLOPTTYPE_BLOB = (40000 :: RIP.CInt)

{-| __C declaration:__ @macro CURLINFO_STRING@

    __defined at:__ @curl\/curl.h 2889:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLINFO_STRING :: RIP.CInt
cURLINFO_STRING = (1048576 :: RIP.CInt)

{-| __C declaration:__ @macro CURLINFO_LONG@

    __defined at:__ @curl\/curl.h 2890:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLINFO_LONG :: RIP.CInt
cURLINFO_LONG = (2097152 :: RIP.CInt)

{-| __C declaration:__ @macro CURLINFO_DOUBLE@

    __defined at:__ @curl\/curl.h 2891:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLINFO_DOUBLE :: RIP.CInt
cURLINFO_DOUBLE = (3145728 :: RIP.CInt)

{-| __C declaration:__ @macro CURLINFO_SLIST@

    __defined at:__ @curl\/curl.h 2892:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLINFO_SLIST :: RIP.CInt
cURLINFO_SLIST = (4194304 :: RIP.CInt)

{-| __C declaration:__ @macro CURLINFO_SOCKET@

    __defined at:__ @curl\/curl.h 2894:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLINFO_SOCKET :: RIP.CInt
cURLINFO_SOCKET = (5242880 :: RIP.CInt)

{-| __C declaration:__ @macro CURLINFO_OFF_T@

    __defined at:__ @curl\/curl.h 2895:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLINFO_OFF_T :: RIP.CInt
cURLINFO_OFF_T = (6291456 :: RIP.CInt)

{-| Auxiliary type used by 'Curl_resolver_start_callback'

    __C declaration:__ @curl_resolver_start_callback@

    __defined at:__ @curl\/curl.h 289:15@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_resolver_start_callback_Aux = Curl_resolver_start_callback_Aux
  { unwrapCurl_resolver_start_callback_Aux :: RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> IO RIP.CInt
  }
  deriving stock (RIP.Generic)
  deriving newtype (RIP.HasFFIType)

-- __unique:__ @toCurl_resolver_start_callback_Aux@
foreign import ccall safe "wrapper" hs_bindgen_4a58068ad72b867b_base ::
     (RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> IO RIP.Int32)
  -> IO (RIP.FunPtr (RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> IO RIP.Int32))

-- __unique:__ @toCurl_resolver_start_callback_Aux@
hs_bindgen_4a58068ad72b867b ::
     Curl_resolver_start_callback_Aux
  -> IO (RIP.FunPtr Curl_resolver_start_callback_Aux)
hs_bindgen_4a58068ad72b867b =
  \fun0 ->
    fmap RIP.castFunPtrFromFFIType (hs_bindgen_4a58068ad72b867b_base (RIP.toFFIType fun0))

-- __unique:__ @fromCurl_resolver_start_callback_Aux@
foreign import ccall safe "dynamic" hs_bindgen_ebb5f8743dcc613d_base ::
     RIP.FunPtr (RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> IO RIP.Int32)
  -> RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> IO RIP.Int32

-- __unique:__ @fromCurl_resolver_start_callback_Aux@
hs_bindgen_ebb5f8743dcc613d ::
     RIP.FunPtr Curl_resolver_start_callback_Aux
  -> Curl_resolver_start_callback_Aux
hs_bindgen_ebb5f8743dcc613d =
  \funPtr0 ->
    RIP.fromFFIType (hs_bindgen_ebb5f8743dcc613d_base (RIP.castFunPtrToFFIType funPtr0))

instance RIP.ToFunPtr Curl_resolver_start_callback_Aux where

  toFunPtr = hs_bindgen_4a58068ad72b867b

instance RIP.FromFunPtr Curl_resolver_start_callback_Aux where

  fromFunPtr = hs_bindgen_ebb5f8743dcc613d

instance ( ty ~ (RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> IO RIP.CInt)
         ) => RIP.HasField "unwrapCurl_resolver_start_callback_Aux" (RIP.Ptr Curl_resolver_start_callback_Aux) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_resolver_start_callback_Aux")

instance HasCField.HasCField Curl_resolver_start_callback_Aux "unwrapCurl_resolver_start_callback_Aux" where

  type CFieldType Curl_resolver_start_callback_Aux "unwrapCurl_resolver_start_callback_Aux" =
    RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> IO RIP.CInt

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @curl_resolver_start_callback@

    __defined at:__ @curl\/curl.h 289:15@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_resolver_start_callback = Curl_resolver_start_callback
  { unwrapCurl_resolver_start_callback :: RIP.FunPtr Curl_resolver_start_callback_Aux
  }
  deriving stock (Eq, RIP.Generic, Ord, Show)
  deriving newtype
    ( RIP.HasFFIType
    , Marshal.ReadRaw
    , Marshal.StaticSize
    , RIP.Storable
    , Marshal.WriteRaw
    )

instance ( ty ~ RIP.FunPtr Curl_resolver_start_callback_Aux
         ) => RIP.HasField "unwrapCurl_resolver_start_callback" (RIP.Ptr Curl_resolver_start_callback) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_resolver_start_callback")

instance HasCField.HasCField Curl_resolver_start_callback "unwrapCurl_resolver_start_callback" where

  type CFieldType Curl_resolver_start_callback "unwrapCurl_resolver_start_callback" =
    RIP.FunPtr Curl_resolver_start_callback_Aux

  offset# = \_ -> \_ -> 0

{-| Auxiliary type used by 'Curl_ioctl_callback'

    __C declaration:__ @curl_ioctl_callback@

    __defined at:__ @curl\/curl.h 458:21@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_ioctl_callback_Aux = Curl_ioctl_callback_Aux
  { unwrapCurl_ioctl_callback_Aux :: RIP.Ptr CURL -> RIP.CInt -> RIP.Ptr RIP.Void -> IO Curlioerr
  }
  deriving stock (RIP.Generic)
  deriving newtype (RIP.HasFFIType)

-- __unique:__ @toCurl_ioctl_callback_Aux@
foreign import ccall safe "wrapper" hs_bindgen_47fd991855d21695_base ::
     (RIP.Ptr RIP.Void -> RIP.Int32 -> RIP.Ptr RIP.Void -> IO RIP.Word32)
  -> IO (RIP.FunPtr (RIP.Ptr RIP.Void -> RIP.Int32 -> RIP.Ptr RIP.Void -> IO RIP.Word32))

-- __unique:__ @toCurl_ioctl_callback_Aux@
hs_bindgen_47fd991855d21695 ::
     Curl_ioctl_callback_Aux
  -> IO (RIP.FunPtr Curl_ioctl_callback_Aux)
hs_bindgen_47fd991855d21695 =
  \fun0 ->
    fmap RIP.castFunPtrFromFFIType (hs_bindgen_47fd991855d21695_base (RIP.toFFIType fun0))

-- __unique:__ @fromCurl_ioctl_callback_Aux@
foreign import ccall safe "dynamic" hs_bindgen_0c10fd956c530346_base ::
     RIP.FunPtr (RIP.Ptr RIP.Void -> RIP.Int32 -> RIP.Ptr RIP.Void -> IO RIP.Word32)
  -> RIP.Ptr RIP.Void -> RIP.Int32 -> RIP.Ptr RIP.Void -> IO RIP.Word32

-- __unique:__ @fromCurl_ioctl_callback_Aux@
hs_bindgen_0c10fd956c530346 ::
     RIP.FunPtr Curl_ioctl_callback_Aux
  -> Curl_ioctl_callback_Aux
hs_bindgen_0c10fd956c530346 =
  \funPtr0 ->
    RIP.fromFFIType (hs_bindgen_0c10fd956c530346_base (RIP.castFunPtrToFFIType funPtr0))

instance RIP.ToFunPtr Curl_ioctl_callback_Aux where

  toFunPtr = hs_bindgen_47fd991855d21695

instance RIP.FromFunPtr Curl_ioctl_callback_Aux where

  fromFunPtr = hs_bindgen_0c10fd956c530346

instance ( ty ~ (RIP.Ptr CURL -> RIP.CInt -> RIP.Ptr RIP.Void -> IO Curlioerr)
         ) => RIP.HasField "unwrapCurl_ioctl_callback_Aux" (RIP.Ptr Curl_ioctl_callback_Aux) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_ioctl_callback_Aux")

instance HasCField.HasCField Curl_ioctl_callback_Aux "unwrapCurl_ioctl_callback_Aux" where

  type CFieldType Curl_ioctl_callback_Aux "unwrapCurl_ioctl_callback_Aux" =
    RIP.Ptr CURL -> RIP.CInt -> RIP.Ptr RIP.Void -> IO Curlioerr

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @curl_ioctl_callback@

    __defined at:__ @curl\/curl.h 458:21@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_ioctl_callback = Curl_ioctl_callback
  { unwrapCurl_ioctl_callback :: RIP.FunPtr Curl_ioctl_callback_Aux
  }
  deriving stock (Eq, RIP.Generic, Ord, Show)
  deriving newtype
    ( RIP.HasFFIType
    , Marshal.ReadRaw
    , Marshal.StaticSize
    , RIP.Storable
    , Marshal.WriteRaw
    )

instance ( ty ~ RIP.FunPtr Curl_ioctl_callback_Aux
         ) => RIP.HasField "unwrapCurl_ioctl_callback" (RIP.Ptr Curl_ioctl_callback) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_ioctl_callback")

instance HasCField.HasCField Curl_ioctl_callback "unwrapCurl_ioctl_callback" where

  type CFieldType Curl_ioctl_callback "unwrapCurl_ioctl_callback" =
    RIP.FunPtr Curl_ioctl_callback_Aux

  offset# = \_ -> \_ -> 0

{-| Auxiliary type used by 'Curl_sockopt_callback'

    __C declaration:__ @curl_sockopt_callback@

    __defined at:__ @curl\/curl.h 423:15@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_sockopt_callback_Aux = Curl_sockopt_callback_Aux
  { unwrapCurl_sockopt_callback_Aux :: RIP.Ptr RIP.Void -> Curl_socket_t -> Curlsocktype -> IO RIP.CInt
  }
  deriving stock (RIP.Generic)
  deriving newtype (RIP.HasFFIType)

-- __unique:__ @toCurl_sockopt_callback_Aux@
foreign import ccall safe "wrapper" hs_bindgen_20ecf1865eeafe18_base ::
     (RIP.Ptr RIP.Void -> RIP.Int32 -> RIP.Word32 -> IO RIP.Int32)
  -> IO (RIP.FunPtr (RIP.Ptr RIP.Void -> RIP.Int32 -> RIP.Word32 -> IO RIP.Int32))

-- __unique:__ @toCurl_sockopt_callback_Aux@
hs_bindgen_20ecf1865eeafe18 ::
     Curl_sockopt_callback_Aux
  -> IO (RIP.FunPtr Curl_sockopt_callback_Aux)
hs_bindgen_20ecf1865eeafe18 =
  \fun0 ->
    fmap RIP.castFunPtrFromFFIType (hs_bindgen_20ecf1865eeafe18_base (RIP.toFFIType fun0))

-- __unique:__ @fromCurl_sockopt_callback_Aux@
foreign import ccall safe "dynamic" hs_bindgen_99bada9639e00ae8_base ::
     RIP.FunPtr (RIP.Ptr RIP.Void -> RIP.Int32 -> RIP.Word32 -> IO RIP.Int32)
  -> RIP.Ptr RIP.Void -> RIP.Int32 -> RIP.Word32 -> IO RIP.Int32

-- __unique:__ @fromCurl_sockopt_callback_Aux@
hs_bindgen_99bada9639e00ae8 ::
     RIP.FunPtr Curl_sockopt_callback_Aux
  -> Curl_sockopt_callback_Aux
hs_bindgen_99bada9639e00ae8 =
  \funPtr0 ->
    RIP.fromFFIType (hs_bindgen_99bada9639e00ae8_base (RIP.castFunPtrToFFIType funPtr0))

instance RIP.ToFunPtr Curl_sockopt_callback_Aux where

  toFunPtr = hs_bindgen_20ecf1865eeafe18

instance RIP.FromFunPtr Curl_sockopt_callback_Aux where

  fromFunPtr = hs_bindgen_99bada9639e00ae8

instance ( ty ~ (RIP.Ptr RIP.Void -> Curl_socket_t -> Curlsocktype -> IO RIP.CInt)
         ) => RIP.HasField "unwrapCurl_sockopt_callback_Aux" (RIP.Ptr Curl_sockopt_callback_Aux) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_sockopt_callback_Aux")

instance HasCField.HasCField Curl_sockopt_callback_Aux "unwrapCurl_sockopt_callback_Aux" where

  type CFieldType Curl_sockopt_callback_Aux "unwrapCurl_sockopt_callback_Aux" =
    RIP.Ptr RIP.Void -> Curl_socket_t -> Curlsocktype -> IO RIP.CInt

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @curl_sockopt_callback@

    __defined at:__ @curl\/curl.h 423:15@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_sockopt_callback = Curl_sockopt_callback
  { unwrapCurl_sockopt_callback :: RIP.FunPtr Curl_sockopt_callback_Aux
  }
  deriving stock (Eq, RIP.Generic, Ord, Show)
  deriving newtype
    ( RIP.HasFFIType
    , Marshal.ReadRaw
    , Marshal.StaticSize
    , RIP.Storable
    , Marshal.WriteRaw
    )

instance ( ty ~ RIP.FunPtr Curl_sockopt_callback_Aux
         ) => RIP.HasField "unwrapCurl_sockopt_callback" (RIP.Ptr Curl_sockopt_callback) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_sockopt_callback")

instance HasCField.HasCField Curl_sockopt_callback "unwrapCurl_sockopt_callback" where

  type CFieldType Curl_sockopt_callback "unwrapCurl_sockopt_callback" =
    RIP.FunPtr Curl_sockopt_callback_Aux

  offset# = \_ -> \_ -> 0

{-| Auxiliary type used by 'Curl_opensocket_callback'

    __C declaration:__ @curl_opensocket_callback@

    __defined at:__ @curl\/curl.h 438:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_opensocket_callback_Aux = Curl_opensocket_callback_Aux
  { unwrapCurl_opensocket_callback_Aux :: RIP.Ptr RIP.Void -> Curlsocktype -> RIP.Ptr Curl_sockaddr -> IO Curl_socket_t
  }
  deriving stock (RIP.Generic)
  deriving newtype (RIP.HasFFIType)

-- __unique:__ @toCurl_opensocket_callback_Aux@
foreign import ccall safe "wrapper" hs_bindgen_9442dddc353bff72_base ::
     (RIP.Ptr RIP.Void -> RIP.Word32 -> RIP.Ptr RIP.Void -> IO RIP.Int32)
  -> IO (RIP.FunPtr (RIP.Ptr RIP.Void -> RIP.Word32 -> RIP.Ptr RIP.Void -> IO RIP.Int32))

-- __unique:__ @toCurl_opensocket_callback_Aux@
hs_bindgen_9442dddc353bff72 ::
     Curl_opensocket_callback_Aux
  -> IO (RIP.FunPtr Curl_opensocket_callback_Aux)
hs_bindgen_9442dddc353bff72 =
  \fun0 ->
    fmap RIP.castFunPtrFromFFIType (hs_bindgen_9442dddc353bff72_base (RIP.toFFIType fun0))

-- __unique:__ @fromCurl_opensocket_callback_Aux@
foreign import ccall safe "dynamic" hs_bindgen_ed3d0611237320e1_base ::
     RIP.FunPtr (RIP.Ptr RIP.Void -> RIP.Word32 -> RIP.Ptr RIP.Void -> IO RIP.Int32)
  -> RIP.Ptr RIP.Void -> RIP.Word32 -> RIP.Ptr RIP.Void -> IO RIP.Int32

-- __unique:__ @fromCurl_opensocket_callback_Aux@
hs_bindgen_ed3d0611237320e1 ::
     RIP.FunPtr Curl_opensocket_callback_Aux
  -> Curl_opensocket_callback_Aux
hs_bindgen_ed3d0611237320e1 =
  \funPtr0 ->
    RIP.fromFFIType (hs_bindgen_ed3d0611237320e1_base (RIP.castFunPtrToFFIType funPtr0))

instance RIP.ToFunPtr Curl_opensocket_callback_Aux where

  toFunPtr = hs_bindgen_9442dddc353bff72

instance RIP.FromFunPtr Curl_opensocket_callback_Aux where

  fromFunPtr = hs_bindgen_ed3d0611237320e1

instance ( ty ~ (RIP.Ptr RIP.Void -> Curlsocktype -> RIP.Ptr Curl_sockaddr -> IO Curl_socket_t)
         ) => RIP.HasField "unwrapCurl_opensocket_callback_Aux" (RIP.Ptr Curl_opensocket_callback_Aux) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_opensocket_callback_Aux")

instance HasCField.HasCField Curl_opensocket_callback_Aux "unwrapCurl_opensocket_callback_Aux" where

  type CFieldType Curl_opensocket_callback_Aux "unwrapCurl_opensocket_callback_Aux" =
    RIP.Ptr RIP.Void -> Curlsocktype -> RIP.Ptr Curl_sockaddr -> IO Curl_socket_t

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @curl_opensocket_callback@

    __defined at:__ @curl\/curl.h 438:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_opensocket_callback = Curl_opensocket_callback
  { unwrapCurl_opensocket_callback :: RIP.FunPtr Curl_opensocket_callback_Aux
  }
  deriving stock (Eq, RIP.Generic, Ord, Show)
  deriving newtype
    ( RIP.HasFFIType
    , Marshal.ReadRaw
    , Marshal.StaticSize
    , RIP.Storable
    , Marshal.WriteRaw
    )

instance ( ty ~ RIP.FunPtr Curl_opensocket_callback_Aux
         ) => RIP.HasField "unwrapCurl_opensocket_callback" (RIP.Ptr Curl_opensocket_callback) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_opensocket_callback")

instance HasCField.HasCField Curl_opensocket_callback "unwrapCurl_opensocket_callback" where

  type CFieldType Curl_opensocket_callback "unwrapCurl_opensocket_callback" =
    RIP.FunPtr Curl_opensocket_callback_Aux

  offset# = \_ -> \_ -> 0

{-| Auxiliary type used by 'Curl_progress_callback'

    __C declaration:__ @curl_progress_callback@

    __defined at:__ @curl\/curl.h 238:15@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_progress_callback_Aux = Curl_progress_callback_Aux
  { unwrapCurl_progress_callback_Aux :: RIP.Ptr RIP.Void -> RIP.CDouble -> RIP.CDouble -> RIP.CDouble -> RIP.CDouble -> IO RIP.CInt
  }
  deriving stock (RIP.Generic)
  deriving newtype (RIP.HasFFIType)

-- __unique:__ @toCurl_progress_callback_Aux@
foreign import ccall safe "wrapper" hs_bindgen_96721a0eab05db07_base ::
     (RIP.Ptr RIP.Void -> Double -> Double -> Double -> Double -> IO RIP.Int32)
  -> IO (RIP.FunPtr (RIP.Ptr RIP.Void -> Double -> Double -> Double -> Double -> IO RIP.Int32))

-- __unique:__ @toCurl_progress_callback_Aux@
hs_bindgen_96721a0eab05db07 ::
     Curl_progress_callback_Aux
  -> IO (RIP.FunPtr Curl_progress_callback_Aux)
hs_bindgen_96721a0eab05db07 =
  \fun0 ->
    fmap RIP.castFunPtrFromFFIType (hs_bindgen_96721a0eab05db07_base (RIP.toFFIType fun0))

-- __unique:__ @fromCurl_progress_callback_Aux@
foreign import ccall safe "dynamic" hs_bindgen_3359d745f4c7962c_base ::
     RIP.FunPtr (RIP.Ptr RIP.Void -> Double -> Double -> Double -> Double -> IO RIP.Int32)
  -> RIP.Ptr RIP.Void -> Double -> Double -> Double -> Double -> IO RIP.Int32

-- __unique:__ @fromCurl_progress_callback_Aux@
hs_bindgen_3359d745f4c7962c ::
     RIP.FunPtr Curl_progress_callback_Aux
  -> Curl_progress_callback_Aux
hs_bindgen_3359d745f4c7962c =
  \funPtr0 ->
    RIP.fromFFIType (hs_bindgen_3359d745f4c7962c_base (RIP.castFunPtrToFFIType funPtr0))

instance RIP.ToFunPtr Curl_progress_callback_Aux where

  toFunPtr = hs_bindgen_96721a0eab05db07

instance RIP.FromFunPtr Curl_progress_callback_Aux where

  fromFunPtr = hs_bindgen_3359d745f4c7962c

instance ( ty ~ (RIP.Ptr RIP.Void -> RIP.CDouble -> RIP.CDouble -> RIP.CDouble -> RIP.CDouble -> IO RIP.CInt)
         ) => RIP.HasField "unwrapCurl_progress_callback_Aux" (RIP.Ptr Curl_progress_callback_Aux) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_progress_callback_Aux")

instance HasCField.HasCField Curl_progress_callback_Aux "unwrapCurl_progress_callback_Aux" where

  type CFieldType Curl_progress_callback_Aux "unwrapCurl_progress_callback_Aux" =
    RIP.Ptr RIP.Void -> RIP.CDouble -> RIP.CDouble -> RIP.CDouble -> RIP.CDouble -> IO RIP.CInt

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @curl_progress_callback@

    __defined at:__ @curl\/curl.h 238:15@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_progress_callback = Curl_progress_callback
  { unwrapCurl_progress_callback :: RIP.FunPtr Curl_progress_callback_Aux
  }
  deriving stock (Eq, RIP.Generic, Ord, Show)
  deriving newtype
    ( RIP.HasFFIType
    , Marshal.ReadRaw
    , Marshal.StaticSize
    , RIP.Storable
    , Marshal.WriteRaw
    )

instance ( ty ~ RIP.FunPtr Curl_progress_callback_Aux
         ) => RIP.HasField "unwrapCurl_progress_callback" (RIP.Ptr Curl_progress_callback) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_progress_callback")

instance HasCField.HasCField Curl_progress_callback "unwrapCurl_progress_callback" where

  type CFieldType Curl_progress_callback "unwrapCurl_progress_callback" =
    RIP.FunPtr Curl_progress_callback_Aux

  offset# = \_ -> \_ -> 0

{-| Auxiliary type used by 'Curl_xferinfo_callback'

    __C declaration:__ @curl_xferinfo_callback@

    __defined at:__ @curl\/curl.h 247:15@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_xferinfo_callback_Aux = Curl_xferinfo_callback_Aux
  { unwrapCurl_xferinfo_callback_Aux :: RIP.Ptr RIP.Void -> Curl_off_t -> Curl_off_t -> Curl_off_t -> Curl_off_t -> IO RIP.CInt
  }
  deriving stock (RIP.Generic)
  deriving newtype (RIP.HasFFIType)

-- __unique:__ @toCurl_xferinfo_callback_Aux@
foreign import ccall safe "wrapper" hs_bindgen_90f64f86273c4275_base ::
     (RIP.Ptr RIP.Void -> RIP.Int64 -> RIP.Int64 -> RIP.Int64 -> RIP.Int64 -> IO RIP.Int32)
  -> IO (RIP.FunPtr (RIP.Ptr RIP.Void -> RIP.Int64 -> RIP.Int64 -> RIP.Int64 -> RIP.Int64 -> IO RIP.Int32))

-- __unique:__ @toCurl_xferinfo_callback_Aux@
hs_bindgen_90f64f86273c4275 ::
     Curl_xferinfo_callback_Aux
  -> IO (RIP.FunPtr Curl_xferinfo_callback_Aux)
hs_bindgen_90f64f86273c4275 =
  \fun0 ->
    fmap RIP.castFunPtrFromFFIType (hs_bindgen_90f64f86273c4275_base (RIP.toFFIType fun0))

-- __unique:__ @fromCurl_xferinfo_callback_Aux@
foreign import ccall safe "dynamic" hs_bindgen_d0cd5d4300bd7372_base ::
     RIP.FunPtr (RIP.Ptr RIP.Void -> RIP.Int64 -> RIP.Int64 -> RIP.Int64 -> RIP.Int64 -> IO RIP.Int32)
  -> RIP.Ptr RIP.Void -> RIP.Int64 -> RIP.Int64 -> RIP.Int64 -> RIP.Int64 -> IO RIP.Int32

-- __unique:__ @fromCurl_xferinfo_callback_Aux@
hs_bindgen_d0cd5d4300bd7372 ::
     RIP.FunPtr Curl_xferinfo_callback_Aux
  -> Curl_xferinfo_callback_Aux
hs_bindgen_d0cd5d4300bd7372 =
  \funPtr0 ->
    RIP.fromFFIType (hs_bindgen_d0cd5d4300bd7372_base (RIP.castFunPtrToFFIType funPtr0))

instance RIP.ToFunPtr Curl_xferinfo_callback_Aux where

  toFunPtr = hs_bindgen_90f64f86273c4275

instance RIP.FromFunPtr Curl_xferinfo_callback_Aux where

  fromFunPtr = hs_bindgen_d0cd5d4300bd7372

instance ( ty ~ (RIP.Ptr RIP.Void -> Curl_off_t -> Curl_off_t -> Curl_off_t -> Curl_off_t -> IO RIP.CInt)
         ) => RIP.HasField "unwrapCurl_xferinfo_callback_Aux" (RIP.Ptr Curl_xferinfo_callback_Aux) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_xferinfo_callback_Aux")

instance HasCField.HasCField Curl_xferinfo_callback_Aux "unwrapCurl_xferinfo_callback_Aux" where

  type CFieldType Curl_xferinfo_callback_Aux "unwrapCurl_xferinfo_callback_Aux" =
    RIP.Ptr RIP.Void -> Curl_off_t -> Curl_off_t -> Curl_off_t -> Curl_off_t -> IO RIP.CInt

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @curl_xferinfo_callback@

    __defined at:__ @curl\/curl.h 247:15@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_xferinfo_callback = Curl_xferinfo_callback
  { unwrapCurl_xferinfo_callback :: RIP.FunPtr Curl_xferinfo_callback_Aux
  }
  deriving stock (Eq, RIP.Generic, Ord, Show)
  deriving newtype
    ( RIP.HasFFIType
    , Marshal.ReadRaw
    , Marshal.StaticSize
    , RIP.Storable
    , Marshal.WriteRaw
    )

instance ( ty ~ RIP.FunPtr Curl_xferinfo_callback_Aux
         ) => RIP.HasField "unwrapCurl_xferinfo_callback" (RIP.Ptr Curl_xferinfo_callback) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_xferinfo_callback")

instance HasCField.HasCField Curl_xferinfo_callback "unwrapCurl_xferinfo_callback" where

  type CFieldType Curl_xferinfo_callback "unwrapCurl_xferinfo_callback" =
    RIP.FunPtr Curl_xferinfo_callback_Aux

  offset# = \_ -> \_ -> 0

{-| Auxiliary type used by 'Curl_debug_callback'

    __C declaration:__ @curl_debug_callback@

    __defined at:__ @curl\/curl.h 490:15@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_debug_callback_Aux = Curl_debug_callback_Aux
  { unwrapCurl_debug_callback_Aux :: RIP.Ptr CURL -> Curl_infotype -> RIP.Ptr RIP.CChar -> HsBindgen.Runtime.LibC.CSize -> RIP.Ptr RIP.Void -> IO RIP.CInt
  }
  deriving stock (RIP.Generic)
  deriving newtype (RIP.HasFFIType)

-- __unique:__ @toCurl_debug_callback_Aux@
foreign import ccall safe "wrapper" hs_bindgen_6b09dcf027881542_base ::
     (RIP.Ptr RIP.Void -> RIP.Word32 -> RIP.Ptr RIP.Void -> RIP.Word64 -> RIP.Ptr RIP.Void -> IO RIP.Int32)
  -> IO (RIP.FunPtr (RIP.Ptr RIP.Void -> RIP.Word32 -> RIP.Ptr RIP.Void -> RIP.Word64 -> RIP.Ptr RIP.Void -> IO RIP.Int32))

-- __unique:__ @toCurl_debug_callback_Aux@
hs_bindgen_6b09dcf027881542 ::
     Curl_debug_callback_Aux
  -> IO (RIP.FunPtr Curl_debug_callback_Aux)
hs_bindgen_6b09dcf027881542 =
  \fun0 ->
    fmap RIP.castFunPtrFromFFIType (hs_bindgen_6b09dcf027881542_base (RIP.toFFIType fun0))

-- __unique:__ @fromCurl_debug_callback_Aux@
foreign import ccall safe "dynamic" hs_bindgen_23c02919601938c2_base ::
     RIP.FunPtr (RIP.Ptr RIP.Void -> RIP.Word32 -> RIP.Ptr RIP.Void -> RIP.Word64 -> RIP.Ptr RIP.Void -> IO RIP.Int32)
  -> RIP.Ptr RIP.Void -> RIP.Word32 -> RIP.Ptr RIP.Void -> RIP.Word64 -> RIP.Ptr RIP.Void -> IO RIP.Int32

-- __unique:__ @fromCurl_debug_callback_Aux@
hs_bindgen_23c02919601938c2 ::
     RIP.FunPtr Curl_debug_callback_Aux
  -> Curl_debug_callback_Aux
hs_bindgen_23c02919601938c2 =
  \funPtr0 ->
    RIP.fromFFIType (hs_bindgen_23c02919601938c2_base (RIP.castFunPtrToFFIType funPtr0))

instance RIP.ToFunPtr Curl_debug_callback_Aux where

  toFunPtr = hs_bindgen_6b09dcf027881542

instance RIP.FromFunPtr Curl_debug_callback_Aux where

  fromFunPtr = hs_bindgen_23c02919601938c2

instance ( ty ~ (RIP.Ptr CURL -> Curl_infotype -> RIP.Ptr RIP.CChar -> HsBindgen.Runtime.LibC.CSize -> RIP.Ptr RIP.Void -> IO RIP.CInt)
         ) => RIP.HasField "unwrapCurl_debug_callback_Aux" (RIP.Ptr Curl_debug_callback_Aux) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_debug_callback_Aux")

instance HasCField.HasCField Curl_debug_callback_Aux "unwrapCurl_debug_callback_Aux" where

  type CFieldType Curl_debug_callback_Aux "unwrapCurl_debug_callback_Aux" =
    RIP.Ptr CURL -> Curl_infotype -> RIP.Ptr RIP.CChar -> HsBindgen.Runtime.LibC.CSize -> RIP.Ptr RIP.Void -> IO RIP.CInt

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @curl_debug_callback@

    __defined at:__ @curl\/curl.h 490:15@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_debug_callback = Curl_debug_callback
  { unwrapCurl_debug_callback :: RIP.FunPtr Curl_debug_callback_Aux
  }
  deriving stock (Eq, RIP.Generic, Ord, Show)
  deriving newtype
    ( RIP.HasFFIType
    , Marshal.ReadRaw
    , Marshal.StaticSize
    , RIP.Storable
    , Marshal.WriteRaw
    )

instance ( ty ~ RIP.FunPtr Curl_debug_callback_Aux
         ) => RIP.HasField "unwrapCurl_debug_callback" (RIP.Ptr Curl_debug_callback) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_debug_callback")

instance HasCField.HasCField Curl_debug_callback "unwrapCurl_debug_callback" where

  type CFieldType Curl_debug_callback "unwrapCurl_debug_callback" =
    RIP.FunPtr Curl_debug_callback_Aux

  offset# = \_ -> \_ -> 0

{-| Auxiliary type used by 'Curl_ssl_ctx_callback'

    __C declaration:__ @curl_ssl_ctx_callback@

    __defined at:__ @curl\/curl.h 783:20@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_ssl_ctx_callback_Aux = Curl_ssl_ctx_callback_Aux
  { unwrapCurl_ssl_ctx_callback_Aux :: RIP.Ptr CURL -> RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> IO CURLcode
  }
  deriving stock (RIP.Generic)
  deriving newtype (RIP.HasFFIType)

-- __unique:__ @toCurl_ssl_ctx_callback_Aux@
foreign import ccall safe "wrapper" hs_bindgen_d89465a9e7de91d4_base ::
     (RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> IO RIP.Word32)
  -> IO (RIP.FunPtr (RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> IO RIP.Word32))

-- __unique:__ @toCurl_ssl_ctx_callback_Aux@
hs_bindgen_d89465a9e7de91d4 ::
     Curl_ssl_ctx_callback_Aux
  -> IO (RIP.FunPtr Curl_ssl_ctx_callback_Aux)
hs_bindgen_d89465a9e7de91d4 =
  \fun0 ->
    fmap RIP.castFunPtrFromFFIType (hs_bindgen_d89465a9e7de91d4_base (RIP.toFFIType fun0))

-- __unique:__ @fromCurl_ssl_ctx_callback_Aux@
foreign import ccall safe "dynamic" hs_bindgen_b57f7b3a05ec5be3_base ::
     RIP.FunPtr (RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> IO RIP.Word32)
  -> RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> IO RIP.Word32

-- __unique:__ @fromCurl_ssl_ctx_callback_Aux@
hs_bindgen_b57f7b3a05ec5be3 ::
     RIP.FunPtr Curl_ssl_ctx_callback_Aux
  -> Curl_ssl_ctx_callback_Aux
hs_bindgen_b57f7b3a05ec5be3 =
  \funPtr0 ->
    RIP.fromFFIType (hs_bindgen_b57f7b3a05ec5be3_base (RIP.castFunPtrToFFIType funPtr0))

instance RIP.ToFunPtr Curl_ssl_ctx_callback_Aux where

  toFunPtr = hs_bindgen_d89465a9e7de91d4

instance RIP.FromFunPtr Curl_ssl_ctx_callback_Aux where

  fromFunPtr = hs_bindgen_b57f7b3a05ec5be3

instance ( ty ~ (RIP.Ptr CURL -> RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> IO CURLcode)
         ) => RIP.HasField "unwrapCurl_ssl_ctx_callback_Aux" (RIP.Ptr Curl_ssl_ctx_callback_Aux) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_ssl_ctx_callback_Aux")

instance HasCField.HasCField Curl_ssl_ctx_callback_Aux "unwrapCurl_ssl_ctx_callback_Aux" where

  type CFieldType Curl_ssl_ctx_callback_Aux "unwrapCurl_ssl_ctx_callback_Aux" =
    RIP.Ptr CURL -> RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> IO CURLcode

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @curl_ssl_ctx_callback@

    __defined at:__ @curl\/curl.h 783:20@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_ssl_ctx_callback = Curl_ssl_ctx_callback
  { unwrapCurl_ssl_ctx_callback :: RIP.FunPtr Curl_ssl_ctx_callback_Aux
  }
  deriving stock (Eq, RIP.Generic, Ord, Show)
  deriving newtype
    ( RIP.HasFFIType
    , Marshal.ReadRaw
    , Marshal.StaticSize
    , RIP.Storable
    , Marshal.WriteRaw
    )

instance ( ty ~ RIP.FunPtr Curl_ssl_ctx_callback_Aux
         ) => RIP.HasField "unwrapCurl_ssl_ctx_callback" (RIP.Ptr Curl_ssl_ctx_callback) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_ssl_ctx_callback")

instance HasCField.HasCField Curl_ssl_ctx_callback "unwrapCurl_ssl_ctx_callback" where

  type CFieldType Curl_ssl_ctx_callback "unwrapCurl_ssl_ctx_callback" =
    RIP.FunPtr Curl_ssl_ctx_callback_Aux

  offset# = \_ -> \_ -> 0

{-| Auxiliary type used by 'Curl_conv_callback'

    __C declaration:__ @curl_conv_callback@

    __defined at:__ @curl\/curl.h 781:20@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_conv_callback_Aux = Curl_conv_callback_Aux
  { unwrapCurl_conv_callback_Aux :: RIP.Ptr RIP.CChar -> HsBindgen.Runtime.LibC.CSize -> IO CURLcode
  }
  deriving stock (RIP.Generic)
  deriving newtype (RIP.HasFFIType)

-- __unique:__ @toCurl_conv_callback_Aux@
foreign import ccall safe "wrapper" hs_bindgen_042c7f8594fa8ff3_base ::
     (RIP.Ptr RIP.Void -> RIP.Word64 -> IO RIP.Word32)
  -> IO (RIP.FunPtr (RIP.Ptr RIP.Void -> RIP.Word64 -> IO RIP.Word32))

-- __unique:__ @toCurl_conv_callback_Aux@
hs_bindgen_042c7f8594fa8ff3 ::
     Curl_conv_callback_Aux
  -> IO (RIP.FunPtr Curl_conv_callback_Aux)
hs_bindgen_042c7f8594fa8ff3 =
  \fun0 ->
    fmap RIP.castFunPtrFromFFIType (hs_bindgen_042c7f8594fa8ff3_base (RIP.toFFIType fun0))

-- __unique:__ @fromCurl_conv_callback_Aux@
foreign import ccall safe "dynamic" hs_bindgen_ba2fae569a718cb7_base ::
     RIP.FunPtr (RIP.Ptr RIP.Void -> RIP.Word64 -> IO RIP.Word32)
  -> RIP.Ptr RIP.Void -> RIP.Word64 -> IO RIP.Word32

-- __unique:__ @fromCurl_conv_callback_Aux@
hs_bindgen_ba2fae569a718cb7 ::
     RIP.FunPtr Curl_conv_callback_Aux
  -> Curl_conv_callback_Aux
hs_bindgen_ba2fae569a718cb7 =
  \funPtr0 ->
    RIP.fromFFIType (hs_bindgen_ba2fae569a718cb7_base (RIP.castFunPtrToFFIType funPtr0))

instance RIP.ToFunPtr Curl_conv_callback_Aux where

  toFunPtr = hs_bindgen_042c7f8594fa8ff3

instance RIP.FromFunPtr Curl_conv_callback_Aux where

  fromFunPtr = hs_bindgen_ba2fae569a718cb7

instance ( ty ~ (RIP.Ptr RIP.CChar -> HsBindgen.Runtime.LibC.CSize -> IO CURLcode)
         ) => RIP.HasField "unwrapCurl_conv_callback_Aux" (RIP.Ptr Curl_conv_callback_Aux) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_conv_callback_Aux")

instance HasCField.HasCField Curl_conv_callback_Aux "unwrapCurl_conv_callback_Aux" where

  type CFieldType Curl_conv_callback_Aux "unwrapCurl_conv_callback_Aux" =
    RIP.Ptr RIP.CChar -> HsBindgen.Runtime.LibC.CSize -> IO CURLcode

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @curl_conv_callback@

    __defined at:__ @curl\/curl.h 781:20@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_conv_callback = Curl_conv_callback
  { unwrapCurl_conv_callback :: RIP.FunPtr Curl_conv_callback_Aux
  }
  deriving stock (Eq, RIP.Generic, Ord, Show)
  deriving newtype
    ( RIP.HasFFIType
    , Marshal.ReadRaw
    , Marshal.StaticSize
    , RIP.Storable
    , Marshal.WriteRaw
    )

instance ( ty ~ RIP.FunPtr Curl_conv_callback_Aux
         ) => RIP.HasField "unwrapCurl_conv_callback" (RIP.Ptr Curl_conv_callback) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_conv_callback")

instance HasCField.HasCField Curl_conv_callback "unwrapCurl_conv_callback" where

  type CFieldType Curl_conv_callback "unwrapCurl_conv_callback" =
    RIP.FunPtr Curl_conv_callback_Aux

  offset# = \_ -> \_ -> 0

{-| Auxiliary type used by 'Curl_seek_callback'

    __C declaration:__ @curl_seek_callback@

    __defined at:__ @curl\/curl.h 384:15@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_seek_callback_Aux = Curl_seek_callback_Aux
  { unwrapCurl_seek_callback_Aux :: RIP.Ptr RIP.Void -> Curl_off_t -> RIP.CInt -> IO RIP.CInt
  }
  deriving stock (RIP.Generic)
  deriving newtype (RIP.HasFFIType)

-- __unique:__ @toCurl_seek_callback_Aux@
foreign import ccall safe "wrapper" hs_bindgen_c2cc87daa2e0aa0d_base ::
     (RIP.Ptr RIP.Void -> RIP.Int64 -> RIP.Int32 -> IO RIP.Int32)
  -> IO (RIP.FunPtr (RIP.Ptr RIP.Void -> RIP.Int64 -> RIP.Int32 -> IO RIP.Int32))

-- __unique:__ @toCurl_seek_callback_Aux@
hs_bindgen_c2cc87daa2e0aa0d ::
     Curl_seek_callback_Aux
  -> IO (RIP.FunPtr Curl_seek_callback_Aux)
hs_bindgen_c2cc87daa2e0aa0d =
  \fun0 ->
    fmap RIP.castFunPtrFromFFIType (hs_bindgen_c2cc87daa2e0aa0d_base (RIP.toFFIType fun0))

-- __unique:__ @fromCurl_seek_callback_Aux@
foreign import ccall safe "dynamic" hs_bindgen_8027abeb378913be_base ::
     RIP.FunPtr (RIP.Ptr RIP.Void -> RIP.Int64 -> RIP.Int32 -> IO RIP.Int32)
  -> RIP.Ptr RIP.Void -> RIP.Int64 -> RIP.Int32 -> IO RIP.Int32

-- __unique:__ @fromCurl_seek_callback_Aux@
hs_bindgen_8027abeb378913be ::
     RIP.FunPtr Curl_seek_callback_Aux
  -> Curl_seek_callback_Aux
hs_bindgen_8027abeb378913be =
  \funPtr0 ->
    RIP.fromFFIType (hs_bindgen_8027abeb378913be_base (RIP.castFunPtrToFFIType funPtr0))

instance RIP.ToFunPtr Curl_seek_callback_Aux where

  toFunPtr = hs_bindgen_c2cc87daa2e0aa0d

instance RIP.FromFunPtr Curl_seek_callback_Aux where

  fromFunPtr = hs_bindgen_8027abeb378913be

instance ( ty ~ (RIP.Ptr RIP.Void -> Curl_off_t -> RIP.CInt -> IO RIP.CInt)
         ) => RIP.HasField "unwrapCurl_seek_callback_Aux" (RIP.Ptr Curl_seek_callback_Aux) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_seek_callback_Aux")

instance HasCField.HasCField Curl_seek_callback_Aux "unwrapCurl_seek_callback_Aux" where

  type CFieldType Curl_seek_callback_Aux "unwrapCurl_seek_callback_Aux" =
    RIP.Ptr RIP.Void -> Curl_off_t -> RIP.CInt -> IO RIP.CInt

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @curl_seek_callback@

    __defined at:__ @curl\/curl.h 384:15@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_seek_callback = Curl_seek_callback
  { unwrapCurl_seek_callback :: RIP.FunPtr Curl_seek_callback_Aux
  }
  deriving stock (Eq, RIP.Generic, Ord, Show)
  deriving newtype
    ( RIP.HasFFIType
    , Marshal.ReadRaw
    , Marshal.StaticSize
    , RIP.Storable
    , Marshal.WriteRaw
    )

instance ( ty ~ RIP.FunPtr Curl_seek_callback_Aux
         ) => RIP.HasField "unwrapCurl_seek_callback" (RIP.Ptr Curl_seek_callback) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_seek_callback")

instance HasCField.HasCField Curl_seek_callback "unwrapCurl_seek_callback" where

  type CFieldType Curl_seek_callback "unwrapCurl_seek_callback" =
    RIP.FunPtr Curl_seek_callback_Aux

  offset# = \_ -> \_ -> 0

{-| Auxiliary type used by 'Curl_chunk_bgn_callback'

    __C declaration:__ @curl_chunk_bgn_callback@

    __defined at:__ @curl\/curl.h 352:16@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_chunk_bgn_callback_Aux = Curl_chunk_bgn_callback_Aux
  { unwrapCurl_chunk_bgn_callback_Aux :: PtrConst.PtrConst RIP.Void -> RIP.Ptr RIP.Void -> RIP.CInt -> IO RIP.CLong
  }
  deriving stock (RIP.Generic)
  deriving newtype (RIP.HasFFIType)

-- __unique:__ @toCurl_chunk_bgn_callback_Aux@
foreign import ccall safe "wrapper" hs_bindgen_9ed6c77b1a242000_base ::
     (RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> RIP.Int32 -> IO RIP.Int64)
  -> IO (RIP.FunPtr (RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> RIP.Int32 -> IO RIP.Int64))

-- __unique:__ @toCurl_chunk_bgn_callback_Aux@
hs_bindgen_9ed6c77b1a242000 ::
     Curl_chunk_bgn_callback_Aux
  -> IO (RIP.FunPtr Curl_chunk_bgn_callback_Aux)
hs_bindgen_9ed6c77b1a242000 =
  \fun0 ->
    fmap RIP.castFunPtrFromFFIType (hs_bindgen_9ed6c77b1a242000_base (RIP.toFFIType fun0))

-- __unique:__ @fromCurl_chunk_bgn_callback_Aux@
foreign import ccall safe "dynamic" hs_bindgen_b1d62c46c18e0a93_base ::
     RIP.FunPtr (RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> RIP.Int32 -> IO RIP.Int64)
  -> RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> RIP.Int32 -> IO RIP.Int64

-- __unique:__ @fromCurl_chunk_bgn_callback_Aux@
hs_bindgen_b1d62c46c18e0a93 ::
     RIP.FunPtr Curl_chunk_bgn_callback_Aux
  -> Curl_chunk_bgn_callback_Aux
hs_bindgen_b1d62c46c18e0a93 =
  \funPtr0 ->
    RIP.fromFFIType (hs_bindgen_b1d62c46c18e0a93_base (RIP.castFunPtrToFFIType funPtr0))

instance RIP.ToFunPtr Curl_chunk_bgn_callback_Aux where

  toFunPtr = hs_bindgen_9ed6c77b1a242000

instance RIP.FromFunPtr Curl_chunk_bgn_callback_Aux where

  fromFunPtr = hs_bindgen_b1d62c46c18e0a93

instance ( ty ~ (PtrConst.PtrConst RIP.Void -> RIP.Ptr RIP.Void -> RIP.CInt -> IO RIP.CLong)
         ) => RIP.HasField "unwrapCurl_chunk_bgn_callback_Aux" (RIP.Ptr Curl_chunk_bgn_callback_Aux) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_chunk_bgn_callback_Aux")

instance HasCField.HasCField Curl_chunk_bgn_callback_Aux "unwrapCurl_chunk_bgn_callback_Aux" where

  type CFieldType Curl_chunk_bgn_callback_Aux "unwrapCurl_chunk_bgn_callback_Aux" =
    PtrConst.PtrConst RIP.Void -> RIP.Ptr RIP.Void -> RIP.CInt -> IO RIP.CLong

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @curl_chunk_bgn_callback@

    __defined at:__ @curl\/curl.h 352:16@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_chunk_bgn_callback = Curl_chunk_bgn_callback
  { unwrapCurl_chunk_bgn_callback :: RIP.FunPtr Curl_chunk_bgn_callback_Aux
  }
  deriving stock (Eq, RIP.Generic, Ord, Show)
  deriving newtype
    ( RIP.HasFFIType
    , Marshal.ReadRaw
    , Marshal.StaticSize
    , RIP.Storable
    , Marshal.WriteRaw
    )

instance ( ty ~ RIP.FunPtr Curl_chunk_bgn_callback_Aux
         ) => RIP.HasField "unwrapCurl_chunk_bgn_callback" (RIP.Ptr Curl_chunk_bgn_callback) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_chunk_bgn_callback")

instance HasCField.HasCField Curl_chunk_bgn_callback "unwrapCurl_chunk_bgn_callback" where

  type CFieldType Curl_chunk_bgn_callback "unwrapCurl_chunk_bgn_callback" =
    RIP.FunPtr Curl_chunk_bgn_callback_Aux

  offset# = \_ -> \_ -> 0

{-| Auxiliary type used by 'Curl_chunk_end_callback'

    __C declaration:__ @curl_chunk_end_callback@

    __defined at:__ @curl\/curl.h 366:16@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_chunk_end_callback_Aux = Curl_chunk_end_callback_Aux
  { unwrapCurl_chunk_end_callback_Aux :: RIP.Ptr RIP.Void -> IO RIP.CLong
  }
  deriving stock (RIP.Generic)
  deriving newtype (RIP.HasFFIType)

-- __unique:__ @toCurl_chunk_end_callback_Aux@
foreign import ccall safe "wrapper" hs_bindgen_9d07035c22064526_base ::
     (RIP.Ptr RIP.Void -> IO RIP.Int64)
  -> IO (RIP.FunPtr (RIP.Ptr RIP.Void -> IO RIP.Int64))

-- __unique:__ @toCurl_chunk_end_callback_Aux@
hs_bindgen_9d07035c22064526 ::
     Curl_chunk_end_callback_Aux
  -> IO (RIP.FunPtr Curl_chunk_end_callback_Aux)
hs_bindgen_9d07035c22064526 =
  \fun0 ->
    fmap RIP.castFunPtrFromFFIType (hs_bindgen_9d07035c22064526_base (RIP.toFFIType fun0))

-- __unique:__ @fromCurl_chunk_end_callback_Aux@
foreign import ccall safe "dynamic" hs_bindgen_e1e57ba7020ca618_base ::
     RIP.FunPtr (RIP.Ptr RIP.Void -> IO RIP.Int64)
  -> RIP.Ptr RIP.Void -> IO RIP.Int64

-- __unique:__ @fromCurl_chunk_end_callback_Aux@
hs_bindgen_e1e57ba7020ca618 ::
     RIP.FunPtr Curl_chunk_end_callback_Aux
  -> Curl_chunk_end_callback_Aux
hs_bindgen_e1e57ba7020ca618 =
  \funPtr0 ->
    RIP.fromFFIType (hs_bindgen_e1e57ba7020ca618_base (RIP.castFunPtrToFFIType funPtr0))

instance RIP.ToFunPtr Curl_chunk_end_callback_Aux where

  toFunPtr = hs_bindgen_9d07035c22064526

instance RIP.FromFunPtr Curl_chunk_end_callback_Aux where

  fromFunPtr = hs_bindgen_e1e57ba7020ca618

instance ( ty ~ (RIP.Ptr RIP.Void -> IO RIP.CLong)
         ) => RIP.HasField "unwrapCurl_chunk_end_callback_Aux" (RIP.Ptr Curl_chunk_end_callback_Aux) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_chunk_end_callback_Aux")

instance HasCField.HasCField Curl_chunk_end_callback_Aux "unwrapCurl_chunk_end_callback_Aux" where

  type CFieldType Curl_chunk_end_callback_Aux "unwrapCurl_chunk_end_callback_Aux" =
    RIP.Ptr RIP.Void -> IO RIP.CLong

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @curl_chunk_end_callback@

    __defined at:__ @curl\/curl.h 366:16@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_chunk_end_callback = Curl_chunk_end_callback
  { unwrapCurl_chunk_end_callback :: RIP.FunPtr Curl_chunk_end_callback_Aux
  }
  deriving stock (Eq, RIP.Generic, Ord, Show)
  deriving newtype
    ( RIP.HasFFIType
    , Marshal.ReadRaw
    , Marshal.StaticSize
    , RIP.Storable
    , Marshal.WriteRaw
    )

instance ( ty ~ RIP.FunPtr Curl_chunk_end_callback_Aux
         ) => RIP.HasField "unwrapCurl_chunk_end_callback" (RIP.Ptr Curl_chunk_end_callback) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_chunk_end_callback")

instance HasCField.HasCField Curl_chunk_end_callback "unwrapCurl_chunk_end_callback" where

  type CFieldType Curl_chunk_end_callback "unwrapCurl_chunk_end_callback" =
    RIP.FunPtr Curl_chunk_end_callback_Aux

  offset# = \_ -> \_ -> 0

{-| Auxiliary type used by 'Curl_closesocket_callback'

    __C declaration:__ @curl_closesocket_callback@

    __defined at:__ @curl\/curl.h 443:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_closesocket_callback_Aux = Curl_closesocket_callback_Aux
  { unwrapCurl_closesocket_callback_Aux :: RIP.Ptr RIP.Void -> Curl_socket_t -> IO RIP.CInt
  }
  deriving stock (RIP.Generic)
  deriving newtype (RIP.HasFFIType)

-- __unique:__ @toCurl_closesocket_callback_Aux@
foreign import ccall safe "wrapper" hs_bindgen_98704d0f8138fcce_base ::
     (RIP.Ptr RIP.Void -> RIP.Int32 -> IO RIP.Int32)
  -> IO (RIP.FunPtr (RIP.Ptr RIP.Void -> RIP.Int32 -> IO RIP.Int32))

-- __unique:__ @toCurl_closesocket_callback_Aux@
hs_bindgen_98704d0f8138fcce ::
     Curl_closesocket_callback_Aux
  -> IO (RIP.FunPtr Curl_closesocket_callback_Aux)
hs_bindgen_98704d0f8138fcce =
  \fun0 ->
    fmap RIP.castFunPtrFromFFIType (hs_bindgen_98704d0f8138fcce_base (RIP.toFFIType fun0))

-- __unique:__ @fromCurl_closesocket_callback_Aux@
foreign import ccall safe "dynamic" hs_bindgen_d3dda39b4eec4213_base ::
     RIP.FunPtr (RIP.Ptr RIP.Void -> RIP.Int32 -> IO RIP.Int32)
  -> RIP.Ptr RIP.Void -> RIP.Int32 -> IO RIP.Int32

-- __unique:__ @fromCurl_closesocket_callback_Aux@
hs_bindgen_d3dda39b4eec4213 ::
     RIP.FunPtr Curl_closesocket_callback_Aux
  -> Curl_closesocket_callback_Aux
hs_bindgen_d3dda39b4eec4213 =
  \funPtr0 ->
    RIP.fromFFIType (hs_bindgen_d3dda39b4eec4213_base (RIP.castFunPtrToFFIType funPtr0))

instance RIP.ToFunPtr Curl_closesocket_callback_Aux where

  toFunPtr = hs_bindgen_98704d0f8138fcce

instance RIP.FromFunPtr Curl_closesocket_callback_Aux where

  fromFunPtr = hs_bindgen_d3dda39b4eec4213

instance ( ty ~ (RIP.Ptr RIP.Void -> Curl_socket_t -> IO RIP.CInt)
         ) => RIP.HasField "unwrapCurl_closesocket_callback_Aux" (RIP.Ptr Curl_closesocket_callback_Aux) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_closesocket_callback_Aux")

instance HasCField.HasCField Curl_closesocket_callback_Aux "unwrapCurl_closesocket_callback_Aux" where

  type CFieldType Curl_closesocket_callback_Aux "unwrapCurl_closesocket_callback_Aux" =
    RIP.Ptr RIP.Void -> Curl_socket_t -> IO RIP.CInt

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @curl_closesocket_callback@

    __defined at:__ @curl\/curl.h 443:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_closesocket_callback = Curl_closesocket_callback
  { unwrapCurl_closesocket_callback :: RIP.FunPtr Curl_closesocket_callback_Aux
  }
  deriving stock (Eq, RIP.Generic, Ord, Show)
  deriving newtype
    ( RIP.HasFFIType
    , Marshal.ReadRaw
    , Marshal.StaticSize
    , RIP.Storable
    , Marshal.WriteRaw
    )

instance ( ty ~ RIP.FunPtr Curl_closesocket_callback_Aux
         ) => RIP.HasField "unwrapCurl_closesocket_callback" (RIP.Ptr Curl_closesocket_callback) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_closesocket_callback")

instance HasCField.HasCField Curl_closesocket_callback "unwrapCurl_closesocket_callback" where

  type CFieldType Curl_closesocket_callback "unwrapCurl_closesocket_callback" =
    RIP.FunPtr Curl_closesocket_callback_Aux

  offset# = \_ -> \_ -> 0

{-| Auxiliary type used by 'Curl_fnmatch_callback'

    __C declaration:__ @curl_fnmatch_callback@

    __defined at:__ @curl\/curl.h 375:15@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_fnmatch_callback_Aux = Curl_fnmatch_callback_Aux
  { unwrapCurl_fnmatch_callback_Aux :: RIP.Ptr RIP.Void -> PtrConst.PtrConst RIP.CChar -> PtrConst.PtrConst RIP.CChar -> IO RIP.CInt
  }
  deriving stock (RIP.Generic)
  deriving newtype (RIP.HasFFIType)

-- __unique:__ @toCurl_fnmatch_callback_Aux@
foreign import ccall safe "wrapper" hs_bindgen_ef2594f28d40cb36_base ::
     (RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> IO RIP.Int32)
  -> IO (RIP.FunPtr (RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> IO RIP.Int32))

-- __unique:__ @toCurl_fnmatch_callback_Aux@
hs_bindgen_ef2594f28d40cb36 ::
     Curl_fnmatch_callback_Aux
  -> IO (RIP.FunPtr Curl_fnmatch_callback_Aux)
hs_bindgen_ef2594f28d40cb36 =
  \fun0 ->
    fmap RIP.castFunPtrFromFFIType (hs_bindgen_ef2594f28d40cb36_base (RIP.toFFIType fun0))

-- __unique:__ @fromCurl_fnmatch_callback_Aux@
foreign import ccall safe "dynamic" hs_bindgen_8efd9316387fad20_base ::
     RIP.FunPtr (RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> IO RIP.Int32)
  -> RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> IO RIP.Int32

-- __unique:__ @fromCurl_fnmatch_callback_Aux@
hs_bindgen_8efd9316387fad20 ::
     RIP.FunPtr Curl_fnmatch_callback_Aux
  -> Curl_fnmatch_callback_Aux
hs_bindgen_8efd9316387fad20 =
  \funPtr0 ->
    RIP.fromFFIType (hs_bindgen_8efd9316387fad20_base (RIP.castFunPtrToFFIType funPtr0))

instance RIP.ToFunPtr Curl_fnmatch_callback_Aux where

  toFunPtr = hs_bindgen_ef2594f28d40cb36

instance RIP.FromFunPtr Curl_fnmatch_callback_Aux where

  fromFunPtr = hs_bindgen_8efd9316387fad20

instance ( ty ~ (RIP.Ptr RIP.Void -> PtrConst.PtrConst RIP.CChar -> PtrConst.PtrConst RIP.CChar -> IO RIP.CInt)
         ) => RIP.HasField "unwrapCurl_fnmatch_callback_Aux" (RIP.Ptr Curl_fnmatch_callback_Aux) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_fnmatch_callback_Aux")

instance HasCField.HasCField Curl_fnmatch_callback_Aux "unwrapCurl_fnmatch_callback_Aux" where

  type CFieldType Curl_fnmatch_callback_Aux "unwrapCurl_fnmatch_callback_Aux" =
    RIP.Ptr RIP.Void -> PtrConst.PtrConst RIP.CChar -> PtrConst.PtrConst RIP.CChar -> IO RIP.CInt

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @curl_fnmatch_callback@

    __defined at:__ @curl\/curl.h 375:15@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_fnmatch_callback = Curl_fnmatch_callback
  { unwrapCurl_fnmatch_callback :: RIP.FunPtr Curl_fnmatch_callback_Aux
  }
  deriving stock (Eq, RIP.Generic, Ord, Show)
  deriving newtype
    ( RIP.HasFFIType
    , Marshal.ReadRaw
    , Marshal.StaticSize
    , RIP.Storable
    , Marshal.WriteRaw
    )

instance ( ty ~ RIP.FunPtr Curl_fnmatch_callback_Aux
         ) => RIP.HasField "unwrapCurl_fnmatch_callback" (RIP.Ptr Curl_fnmatch_callback) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_fnmatch_callback")

instance HasCField.HasCField Curl_fnmatch_callback "unwrapCurl_fnmatch_callback" where

  type CFieldType Curl_fnmatch_callback "unwrapCurl_fnmatch_callback" =
    RIP.FunPtr Curl_fnmatch_callback_Aux

  offset# = \_ -> \_ -> 0

{-| Auxiliary type used by 'Curl_hstsread_callback'

    __C declaration:__ @curl_hstsread_callback@

    __defined at:__ @curl\/curl.h 1062:23@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_hstsread_callback_Aux = Curl_hstsread_callback_Aux
  { unwrapCurl_hstsread_callback_Aux :: RIP.Ptr CURL -> RIP.Ptr Curl_hstsentry -> RIP.Ptr RIP.Void -> IO CURLSTScode
  }
  deriving stock (RIP.Generic)
  deriving newtype (RIP.HasFFIType)

-- __unique:__ @toCurl_hstsread_callback_Aux@
foreign import ccall safe "wrapper" hs_bindgen_08e480994434df42_base ::
     (RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> IO RIP.Word32)
  -> IO (RIP.FunPtr (RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> IO RIP.Word32))

-- __unique:__ @toCurl_hstsread_callback_Aux@
hs_bindgen_08e480994434df42 ::
     Curl_hstsread_callback_Aux
  -> IO (RIP.FunPtr Curl_hstsread_callback_Aux)
hs_bindgen_08e480994434df42 =
  \fun0 ->
    fmap RIP.castFunPtrFromFFIType (hs_bindgen_08e480994434df42_base (RIP.toFFIType fun0))

-- __unique:__ @fromCurl_hstsread_callback_Aux@
foreign import ccall safe "dynamic" hs_bindgen_d0ea7299fcb01418_base ::
     RIP.FunPtr (RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> IO RIP.Word32)
  -> RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> IO RIP.Word32

-- __unique:__ @fromCurl_hstsread_callback_Aux@
hs_bindgen_d0ea7299fcb01418 ::
     RIP.FunPtr Curl_hstsread_callback_Aux
  -> Curl_hstsread_callback_Aux
hs_bindgen_d0ea7299fcb01418 =
  \funPtr0 ->
    RIP.fromFFIType (hs_bindgen_d0ea7299fcb01418_base (RIP.castFunPtrToFFIType funPtr0))

instance RIP.ToFunPtr Curl_hstsread_callback_Aux where

  toFunPtr = hs_bindgen_08e480994434df42

instance RIP.FromFunPtr Curl_hstsread_callback_Aux where

  fromFunPtr = hs_bindgen_d0ea7299fcb01418

instance ( ty ~ (RIP.Ptr CURL -> RIP.Ptr Curl_hstsentry -> RIP.Ptr RIP.Void -> IO CURLSTScode)
         ) => RIP.HasField "unwrapCurl_hstsread_callback_Aux" (RIP.Ptr Curl_hstsread_callback_Aux) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_hstsread_callback_Aux")

instance HasCField.HasCField Curl_hstsread_callback_Aux "unwrapCurl_hstsread_callback_Aux" where

  type CFieldType Curl_hstsread_callback_Aux "unwrapCurl_hstsread_callback_Aux" =
    RIP.Ptr CURL -> RIP.Ptr Curl_hstsentry -> RIP.Ptr RIP.Void -> IO CURLSTScode

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @curl_hstsread_callback@

    __defined at:__ @curl\/curl.h 1062:23@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_hstsread_callback = Curl_hstsread_callback
  { unwrapCurl_hstsread_callback :: RIP.FunPtr Curl_hstsread_callback_Aux
  }
  deriving stock (Eq, RIP.Generic, Ord, Show)
  deriving newtype
    ( RIP.HasFFIType
    , Marshal.ReadRaw
    , Marshal.StaticSize
    , RIP.Storable
    , Marshal.WriteRaw
    )

instance ( ty ~ RIP.FunPtr Curl_hstsread_callback_Aux
         ) => RIP.HasField "unwrapCurl_hstsread_callback" (RIP.Ptr Curl_hstsread_callback) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_hstsread_callback")

instance HasCField.HasCField Curl_hstsread_callback "unwrapCurl_hstsread_callback" where

  type CFieldType Curl_hstsread_callback "unwrapCurl_hstsread_callback" =
    RIP.FunPtr Curl_hstsread_callback_Aux

  offset# = \_ -> \_ -> 0

{-| Auxiliary type used by 'Curl_hstswrite_callback'

    __C declaration:__ @curl_hstswrite_callback@

    __defined at:__ @curl\/curl.h 1065:23@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_hstswrite_callback_Aux = Curl_hstswrite_callback_Aux
  { unwrapCurl_hstswrite_callback_Aux :: RIP.Ptr CURL -> RIP.Ptr Curl_hstsentry -> RIP.Ptr Curl_index -> RIP.Ptr RIP.Void -> IO CURLSTScode
  }
  deriving stock (RIP.Generic)
  deriving newtype (RIP.HasFFIType)

-- __unique:__ @toCurl_hstswrite_callback_Aux@
foreign import ccall safe "wrapper" hs_bindgen_8066760d880130a2_base ::
     (RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> IO RIP.Word32)
  -> IO (RIP.FunPtr (RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> IO RIP.Word32))

-- __unique:__ @toCurl_hstswrite_callback_Aux@
hs_bindgen_8066760d880130a2 ::
     Curl_hstswrite_callback_Aux
  -> IO (RIP.FunPtr Curl_hstswrite_callback_Aux)
hs_bindgen_8066760d880130a2 =
  \fun0 ->
    fmap RIP.castFunPtrFromFFIType (hs_bindgen_8066760d880130a2_base (RIP.toFFIType fun0))

-- __unique:__ @fromCurl_hstswrite_callback_Aux@
foreign import ccall safe "dynamic" hs_bindgen_7e6c63d3f8734a6a_base ::
     RIP.FunPtr (RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> IO RIP.Word32)
  -> RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> IO RIP.Word32

-- __unique:__ @fromCurl_hstswrite_callback_Aux@
hs_bindgen_7e6c63d3f8734a6a ::
     RIP.FunPtr Curl_hstswrite_callback_Aux
  -> Curl_hstswrite_callback_Aux
hs_bindgen_7e6c63d3f8734a6a =
  \funPtr0 ->
    RIP.fromFFIType (hs_bindgen_7e6c63d3f8734a6a_base (RIP.castFunPtrToFFIType funPtr0))

instance RIP.ToFunPtr Curl_hstswrite_callback_Aux where

  toFunPtr = hs_bindgen_8066760d880130a2

instance RIP.FromFunPtr Curl_hstswrite_callback_Aux where

  fromFunPtr = hs_bindgen_7e6c63d3f8734a6a

instance ( ty ~ (RIP.Ptr CURL -> RIP.Ptr Curl_hstsentry -> RIP.Ptr Curl_index -> RIP.Ptr RIP.Void -> IO CURLSTScode)
         ) => RIP.HasField "unwrapCurl_hstswrite_callback_Aux" (RIP.Ptr Curl_hstswrite_callback_Aux) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_hstswrite_callback_Aux")

instance HasCField.HasCField Curl_hstswrite_callback_Aux "unwrapCurl_hstswrite_callback_Aux" where

  type CFieldType Curl_hstswrite_callback_Aux "unwrapCurl_hstswrite_callback_Aux" =
    RIP.Ptr CURL -> RIP.Ptr Curl_hstsentry -> RIP.Ptr Curl_index -> RIP.Ptr RIP.Void -> IO CURLSTScode

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @curl_hstswrite_callback@

    __defined at:__ @curl\/curl.h 1065:23@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_hstswrite_callback = Curl_hstswrite_callback
  { unwrapCurl_hstswrite_callback :: RIP.FunPtr Curl_hstswrite_callback_Aux
  }
  deriving stock (Eq, RIP.Generic, Ord, Show)
  deriving newtype
    ( RIP.HasFFIType
    , Marshal.ReadRaw
    , Marshal.StaticSize
    , RIP.Storable
    , Marshal.WriteRaw
    )

instance ( ty ~ RIP.FunPtr Curl_hstswrite_callback_Aux
         ) => RIP.HasField "unwrapCurl_hstswrite_callback" (RIP.Ptr Curl_hstswrite_callback) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_hstswrite_callback")

instance HasCField.HasCField Curl_hstswrite_callback "unwrapCurl_hstswrite_callback" where

  type CFieldType Curl_hstswrite_callback "unwrapCurl_hstswrite_callback" =
    RIP.FunPtr Curl_hstswrite_callback_Aux

  offset# = \_ -> \_ -> 0

{-| Auxiliary type used by 'Curl_sshhostkeycallback'

    __C declaration:__ @curl_sshhostkeycallback@

    __defined at:__ @curl\/curl.h 913:5@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_sshhostkeycallback_Aux = Curl_sshhostkeycallback_Aux
  { unwrapCurl_sshhostkeycallback_Aux :: RIP.Ptr RIP.Void -> RIP.CInt -> PtrConst.PtrConst RIP.CChar -> HsBindgen.Runtime.LibC.CSize -> IO RIP.CInt
  }
  deriving stock (RIP.Generic)
  deriving newtype (RIP.HasFFIType)

-- __unique:__ @toCurl_sshhostkeycallback_Aux@
foreign import ccall safe "wrapper" hs_bindgen_4ca6493529443cf5_base ::
     (RIP.Ptr RIP.Void -> RIP.Int32 -> RIP.Ptr RIP.Void -> RIP.Word64 -> IO RIP.Int32)
  -> IO (RIP.FunPtr (RIP.Ptr RIP.Void -> RIP.Int32 -> RIP.Ptr RIP.Void -> RIP.Word64 -> IO RIP.Int32))

-- __unique:__ @toCurl_sshhostkeycallback_Aux@
hs_bindgen_4ca6493529443cf5 ::
     Curl_sshhostkeycallback_Aux
  -> IO (RIP.FunPtr Curl_sshhostkeycallback_Aux)
hs_bindgen_4ca6493529443cf5 =
  \fun0 ->
    fmap RIP.castFunPtrFromFFIType (hs_bindgen_4ca6493529443cf5_base (RIP.toFFIType fun0))

-- __unique:__ @fromCurl_sshhostkeycallback_Aux@
foreign import ccall safe "dynamic" hs_bindgen_771c70632a683af3_base ::
     RIP.FunPtr (RIP.Ptr RIP.Void -> RIP.Int32 -> RIP.Ptr RIP.Void -> RIP.Word64 -> IO RIP.Int32)
  -> RIP.Ptr RIP.Void -> RIP.Int32 -> RIP.Ptr RIP.Void -> RIP.Word64 -> IO RIP.Int32

-- __unique:__ @fromCurl_sshhostkeycallback_Aux@
hs_bindgen_771c70632a683af3 ::
     RIP.FunPtr Curl_sshhostkeycallback_Aux
  -> Curl_sshhostkeycallback_Aux
hs_bindgen_771c70632a683af3 =
  \funPtr0 ->
    RIP.fromFFIType (hs_bindgen_771c70632a683af3_base (RIP.castFunPtrToFFIType funPtr0))

instance RIP.ToFunPtr Curl_sshhostkeycallback_Aux where

  toFunPtr = hs_bindgen_4ca6493529443cf5

instance RIP.FromFunPtr Curl_sshhostkeycallback_Aux where

  fromFunPtr = hs_bindgen_771c70632a683af3

instance ( ty ~ (RIP.Ptr RIP.Void -> RIP.CInt -> PtrConst.PtrConst RIP.CChar -> HsBindgen.Runtime.LibC.CSize -> IO RIP.CInt)
         ) => RIP.HasField "unwrapCurl_sshhostkeycallback_Aux" (RIP.Ptr Curl_sshhostkeycallback_Aux) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_sshhostkeycallback_Aux")

instance HasCField.HasCField Curl_sshhostkeycallback_Aux "unwrapCurl_sshhostkeycallback_Aux" where

  type CFieldType Curl_sshhostkeycallback_Aux "unwrapCurl_sshhostkeycallback_Aux" =
    RIP.Ptr RIP.Void -> RIP.CInt -> PtrConst.PtrConst RIP.CChar -> HsBindgen.Runtime.LibC.CSize -> IO RIP.CInt

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @curl_sshhostkeycallback@

    __defined at:__ @curl\/curl.h 913:5@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_sshhostkeycallback = Curl_sshhostkeycallback
  { unwrapCurl_sshhostkeycallback :: RIP.FunPtr Curl_sshhostkeycallback_Aux
  }
  deriving stock (Eq, RIP.Generic, Ord, Show)
  deriving newtype
    ( RIP.HasFFIType
    , Marshal.ReadRaw
    , Marshal.StaticSize
    , RIP.Storable
    , Marshal.WriteRaw
    )

instance ( ty ~ RIP.FunPtr Curl_sshhostkeycallback_Aux
         ) => RIP.HasField "unwrapCurl_sshhostkeycallback" (RIP.Ptr Curl_sshhostkeycallback) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_sshhostkeycallback")

instance HasCField.HasCField Curl_sshhostkeycallback "unwrapCurl_sshhostkeycallback" where

  type CFieldType Curl_sshhostkeycallback "unwrapCurl_sshhostkeycallback" =
    RIP.FunPtr Curl_sshhostkeycallback_Aux

  offset# = \_ -> \_ -> 0

{-| Auxiliary type used by 'Curl_sshkeycallback'

    __C declaration:__ @curl_sshkeycallback@

    __defined at:__ @curl\/curl.h 905:5@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_sshkeycallback_Aux = Curl_sshkeycallback_Aux
  { unwrapCurl_sshkeycallback_Aux :: RIP.Ptr CURL -> PtrConst.PtrConst Curl_khkey -> PtrConst.PtrConst Curl_khkey -> Curl_khmatch -> RIP.Ptr RIP.Void -> IO RIP.CInt
  }
  deriving stock (RIP.Generic)
  deriving newtype (RIP.HasFFIType)

-- __unique:__ @toCurl_sshkeycallback_Aux@
foreign import ccall safe "wrapper" hs_bindgen_7ff7dece0a600dab_base ::
     (RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> RIP.Word32 -> RIP.Ptr RIP.Void -> IO RIP.Int32)
  -> IO (RIP.FunPtr (RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> RIP.Word32 -> RIP.Ptr RIP.Void -> IO RIP.Int32))

-- __unique:__ @toCurl_sshkeycallback_Aux@
hs_bindgen_7ff7dece0a600dab ::
     Curl_sshkeycallback_Aux
  -> IO (RIP.FunPtr Curl_sshkeycallback_Aux)
hs_bindgen_7ff7dece0a600dab =
  \fun0 ->
    fmap RIP.castFunPtrFromFFIType (hs_bindgen_7ff7dece0a600dab_base (RIP.toFFIType fun0))

-- __unique:__ @fromCurl_sshkeycallback_Aux@
foreign import ccall safe "dynamic" hs_bindgen_0541463b23327975_base ::
     RIP.FunPtr (RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> RIP.Word32 -> RIP.Ptr RIP.Void -> IO RIP.Int32)
  -> RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> RIP.Word32 -> RIP.Ptr RIP.Void -> IO RIP.Int32

-- __unique:__ @fromCurl_sshkeycallback_Aux@
hs_bindgen_0541463b23327975 ::
     RIP.FunPtr Curl_sshkeycallback_Aux
  -> Curl_sshkeycallback_Aux
hs_bindgen_0541463b23327975 =
  \funPtr0 ->
    RIP.fromFFIType (hs_bindgen_0541463b23327975_base (RIP.castFunPtrToFFIType funPtr0))

instance RIP.ToFunPtr Curl_sshkeycallback_Aux where

  toFunPtr = hs_bindgen_7ff7dece0a600dab

instance RIP.FromFunPtr Curl_sshkeycallback_Aux where

  fromFunPtr = hs_bindgen_0541463b23327975

instance ( ty ~ (RIP.Ptr CURL -> PtrConst.PtrConst Curl_khkey -> PtrConst.PtrConst Curl_khkey -> Curl_khmatch -> RIP.Ptr RIP.Void -> IO RIP.CInt)
         ) => RIP.HasField "unwrapCurl_sshkeycallback_Aux" (RIP.Ptr Curl_sshkeycallback_Aux) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_sshkeycallback_Aux")

instance HasCField.HasCField Curl_sshkeycallback_Aux "unwrapCurl_sshkeycallback_Aux" where

  type CFieldType Curl_sshkeycallback_Aux "unwrapCurl_sshkeycallback_Aux" =
    RIP.Ptr CURL -> PtrConst.PtrConst Curl_khkey -> PtrConst.PtrConst Curl_khkey -> Curl_khmatch -> RIP.Ptr RIP.Void -> IO RIP.CInt

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @curl_sshkeycallback@

    __defined at:__ @curl\/curl.h 905:5@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_sshkeycallback = Curl_sshkeycallback
  { unwrapCurl_sshkeycallback :: RIP.FunPtr Curl_sshkeycallback_Aux
  }
  deriving stock (Eq, RIP.Generic, Ord, Show)
  deriving newtype
    ( RIP.HasFFIType
    , Marshal.ReadRaw
    , Marshal.StaticSize
    , RIP.Storable
    , Marshal.WriteRaw
    )

instance ( ty ~ RIP.FunPtr Curl_sshkeycallback_Aux
         ) => RIP.HasField "unwrapCurl_sshkeycallback" (RIP.Ptr Curl_sshkeycallback) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_sshkeycallback")

instance HasCField.HasCField Curl_sshkeycallback "unwrapCurl_sshkeycallback" where

  type CFieldType Curl_sshkeycallback "unwrapCurl_sshkeycallback" =
    RIP.FunPtr Curl_sshkeycallback_Aux

  offset# = \_ -> \_ -> 0

{-| Auxiliary type used by 'Curl_prereq_callback'

    __C declaration:__ @curl_prereq_callback@

    __defined at:__ @curl\/curl.h 498:15@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_prereq_callback_Aux = Curl_prereq_callback_Aux
  { unwrapCurl_prereq_callback_Aux :: RIP.Ptr RIP.Void -> RIP.Ptr RIP.CChar -> RIP.Ptr RIP.CChar -> RIP.CInt -> RIP.CInt -> IO RIP.CInt
  }
  deriving stock (RIP.Generic)
  deriving newtype (RIP.HasFFIType)

-- __unique:__ @toCurl_prereq_callback_Aux@
foreign import ccall safe "wrapper" hs_bindgen_0761328a2289640e_base ::
     (RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> RIP.Int32 -> RIP.Int32 -> IO RIP.Int32)
  -> IO (RIP.FunPtr (RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> RIP.Int32 -> RIP.Int32 -> IO RIP.Int32))

-- __unique:__ @toCurl_prereq_callback_Aux@
hs_bindgen_0761328a2289640e ::
     Curl_prereq_callback_Aux
  -> IO (RIP.FunPtr Curl_prereq_callback_Aux)
hs_bindgen_0761328a2289640e =
  \fun0 ->
    fmap RIP.castFunPtrFromFFIType (hs_bindgen_0761328a2289640e_base (RIP.toFFIType fun0))

-- __unique:__ @fromCurl_prereq_callback_Aux@
foreign import ccall safe "dynamic" hs_bindgen_5b0bc764ad174d02_base ::
     RIP.FunPtr (RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> RIP.Int32 -> RIP.Int32 -> IO RIP.Int32)
  -> RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> RIP.Int32 -> RIP.Int32 -> IO RIP.Int32

-- __unique:__ @fromCurl_prereq_callback_Aux@
hs_bindgen_5b0bc764ad174d02 ::
     RIP.FunPtr Curl_prereq_callback_Aux
  -> Curl_prereq_callback_Aux
hs_bindgen_5b0bc764ad174d02 =
  \funPtr0 ->
    RIP.fromFFIType (hs_bindgen_5b0bc764ad174d02_base (RIP.castFunPtrToFFIType funPtr0))

instance RIP.ToFunPtr Curl_prereq_callback_Aux where

  toFunPtr = hs_bindgen_0761328a2289640e

instance RIP.FromFunPtr Curl_prereq_callback_Aux where

  fromFunPtr = hs_bindgen_5b0bc764ad174d02

instance ( ty ~ (RIP.Ptr RIP.Void -> RIP.Ptr RIP.CChar -> RIP.Ptr RIP.CChar -> RIP.CInt -> RIP.CInt -> IO RIP.CInt)
         ) => RIP.HasField "unwrapCurl_prereq_callback_Aux" (RIP.Ptr Curl_prereq_callback_Aux) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_prereq_callback_Aux")

instance HasCField.HasCField Curl_prereq_callback_Aux "unwrapCurl_prereq_callback_Aux" where

  type CFieldType Curl_prereq_callback_Aux "unwrapCurl_prereq_callback_Aux" =
    RIP.Ptr RIP.Void -> RIP.Ptr RIP.CChar -> RIP.Ptr RIP.CChar -> RIP.CInt -> RIP.CInt -> IO RIP.CInt

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @curl_prereq_callback@

    __defined at:__ @curl\/curl.h 498:15@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_prereq_callback = Curl_prereq_callback
  { unwrapCurl_prereq_callback :: RIP.FunPtr Curl_prereq_callback_Aux
  }
  deriving stock (Eq, RIP.Generic, Ord, Show)
  deriving newtype
    ( RIP.HasFFIType
    , Marshal.ReadRaw
    , Marshal.StaticSize
    , RIP.Storable
    , Marshal.WriteRaw
    )

instance ( ty ~ RIP.FunPtr Curl_prereq_callback_Aux
         ) => RIP.HasField "unwrapCurl_prereq_callback" (RIP.Ptr Curl_prereq_callback) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_prereq_callback")

instance HasCField.HasCField Curl_prereq_callback "unwrapCurl_prereq_callback" where

  type CFieldType Curl_prereq_callback "unwrapCurl_prereq_callback" =
    RIP.FunPtr Curl_prereq_callback_Aux

  offset# = \_ -> \_ -> 0

{-| Auxiliary type used by 'Curl_trailer_callback'

    __C declaration:__ @curl_trailer_callback@

    __defined at:__ @curl\/curl.h 407:15@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_trailer_callback_Aux = Curl_trailer_callback_Aux
  { unwrapCurl_trailer_callback_Aux :: RIP.Ptr (RIP.Ptr Curl_slist) -> RIP.Ptr RIP.Void -> IO RIP.CInt
  }
  deriving stock (RIP.Generic)
  deriving newtype (RIP.HasFFIType)

-- __unique:__ @toCurl_trailer_callback_Aux@
foreign import ccall safe "wrapper" hs_bindgen_d8dc52caf1dde6ca_base ::
     (RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> IO RIP.Int32)
  -> IO (RIP.FunPtr (RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> IO RIP.Int32))

-- __unique:__ @toCurl_trailer_callback_Aux@
hs_bindgen_d8dc52caf1dde6ca ::
     Curl_trailer_callback_Aux
  -> IO (RIP.FunPtr Curl_trailer_callback_Aux)
hs_bindgen_d8dc52caf1dde6ca =
  \fun0 ->
    fmap RIP.castFunPtrFromFFIType (hs_bindgen_d8dc52caf1dde6ca_base (RIP.toFFIType fun0))

-- __unique:__ @fromCurl_trailer_callback_Aux@
foreign import ccall safe "dynamic" hs_bindgen_637b88c7590c543a_base ::
     RIP.FunPtr (RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> IO RIP.Int32)
  -> RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> IO RIP.Int32

-- __unique:__ @fromCurl_trailer_callback_Aux@
hs_bindgen_637b88c7590c543a ::
     RIP.FunPtr Curl_trailer_callback_Aux
  -> Curl_trailer_callback_Aux
hs_bindgen_637b88c7590c543a =
  \funPtr0 ->
    RIP.fromFFIType (hs_bindgen_637b88c7590c543a_base (RIP.castFunPtrToFFIType funPtr0))

instance RIP.ToFunPtr Curl_trailer_callback_Aux where

  toFunPtr = hs_bindgen_d8dc52caf1dde6ca

instance RIP.FromFunPtr Curl_trailer_callback_Aux where

  fromFunPtr = hs_bindgen_637b88c7590c543a

instance ( ty ~ (RIP.Ptr (RIP.Ptr Curl_slist) -> RIP.Ptr RIP.Void -> IO RIP.CInt)
         ) => RIP.HasField "unwrapCurl_trailer_callback_Aux" (RIP.Ptr Curl_trailer_callback_Aux) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_trailer_callback_Aux")

instance HasCField.HasCField Curl_trailer_callback_Aux "unwrapCurl_trailer_callback_Aux" where

  type CFieldType Curl_trailer_callback_Aux "unwrapCurl_trailer_callback_Aux" =
    RIP.Ptr (RIP.Ptr Curl_slist) -> RIP.Ptr RIP.Void -> IO RIP.CInt

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @curl_trailer_callback@

    __defined at:__ @curl\/curl.h 407:15@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_trailer_callback = Curl_trailer_callback
  { unwrapCurl_trailer_callback :: RIP.FunPtr Curl_trailer_callback_Aux
  }
  deriving stock (Eq, RIP.Generic, Ord, Show)
  deriving newtype
    ( RIP.HasFFIType
    , Marshal.ReadRaw
    , Marshal.StaticSize
    , RIP.Storable
    , Marshal.WriteRaw
    )

instance ( ty ~ RIP.FunPtr Curl_trailer_callback_Aux
         ) => RIP.HasField "unwrapCurl_trailer_callback" (RIP.Ptr Curl_trailer_callback) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_trailer_callback")

instance HasCField.HasCField Curl_trailer_callback "unwrapCurl_trailer_callback" where

  type CFieldType Curl_trailer_callback "unwrapCurl_trailer_callback" =
    RIP.FunPtr Curl_trailer_callback_Aux

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @CURL@

    __defined at:__ @curl\/curl.h 109:14@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
data CURL

{-| __C declaration:__ @CURLSH@

    __defined at:__ @curl\/curl.h 110:14@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
data CURLSH

{-| __C declaration:__ @curl_socket_t@

    __defined at:__ @curl\/curl.h 144:13@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_socket_t = Curl_socket_t
  { unwrapCurl_socket_t :: RIP.CInt
  }
  deriving stock (Eq, RIP.Generic, Ord, Read, Show)
  deriving newtype
    ( RIP.Bitfield
    , RIP.Bits
    , Bounded
    , Enum
    , RIP.FiniteBits
    , RIP.HasFFIType
    , Integral
    , RIP.Ix
    , Num
    , RIP.Prim
    , Marshal.ReadRaw
    , Real
    , Marshal.StaticSize
    , RIP.Storable
    , Marshal.WriteRaw
    )

instance ( ty ~ RIP.CInt
         ) => RIP.HasField "unwrapCurl_socket_t" (RIP.Ptr Curl_socket_t) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_socket_t")

instance HasCField.HasCField Curl_socket_t "unwrapCurl_socket_t" where

  type CFieldType Curl_socket_t "unwrapCurl_socket_t" =
    RIP.CInt

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @macro CURL_SOCKET_BAD@

    __defined at:__ @curl\/curl.h 145:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_SOCKET_BAD :: RIP.CInt
cURL_SOCKET_BAD =
  C.Expr.HostPlatform.negate (1 :: RIP.CInt)

{-| __C declaration:__ @enum curl_sslbackend@

    __defined at:__ @curl\/curl.h 151:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_sslbackend = Curl_sslbackend
  { unwrapCurl_sslbackend :: RIP.CUInt
  }
  deriving stock (Eq, RIP.Generic, Ord)
  deriving newtype (RIP.HasFFIType)

instance Marshal.StaticSize Curl_sslbackend where

  staticSizeOf = \_ -> (4 :: Int)

  staticAlignment = \_ -> (4 :: Int)

instance Marshal.ReadRaw Curl_sslbackend where

  readRaw =
    \ptr0 ->
          pure Curl_sslbackend
      <*> Marshal.readRawByteOff ptr0 (0 :: Int)

instance Marshal.WriteRaw Curl_sslbackend where

  writeRaw =
    \ptr0 ->
      \s1 ->
        case s1 of
          Curl_sslbackend unwrapCurl_sslbackend2 ->
            Marshal.writeRawByteOff ptr0 (0 :: Int) unwrapCurl_sslbackend2

deriving via Marshal.EquivStorable Curl_sslbackend instance RIP.Storable Curl_sslbackend

deriving via RIP.CUInt instance RIP.Prim Curl_sslbackend

instance CEnum.CEnum Curl_sslbackend where

  type CEnumZ Curl_sslbackend = RIP.CUInt

  toCEnum = Curl_sslbackend

  fromCEnum = RIP.getField @"unwrapCurl_sslbackend"

  declaredValues =
    \_ ->
      CEnum.declaredValuesFromList [ (0, RIP.singleton "CURLSSLBACKEND_NONE")
                                   , (1, RIP.singleton "CURLSSLBACKEND_OPENSSL")
                                   , (2, RIP.singleton "CURLSSLBACKEND_GNUTLS")
                                   , (3, RIP.singleton "CURLSSLBACKEND_NSS")
                                   , (4, RIP.singleton "CURLSSLBACKEND_OBSOLETE4")
                                   , (5, RIP.singleton "CURLSSLBACKEND_GSKIT")
                                   , (6, RIP.singleton "CURLSSLBACKEND_POLARSSL")
                                   , (7, RIP.singleton "CURLSSLBACKEND_WOLFSSL")
                                   , (8, RIP.singleton "CURLSSLBACKEND_SCHANNEL")
                                   , (9, RIP.singleton "CURLSSLBACKEND_SECURETRANSPORT")
                                   , (10, RIP.singleton "CURLSSLBACKEND_AXTLS")
                                   , (11, RIP.singleton "CURLSSLBACKEND_MBEDTLS")
                                   , (12, RIP.singleton "CURLSSLBACKEND_MESALINK")
                                   , (13, RIP.singleton "CURLSSLBACKEND_BEARSSL")
                                   , (14, RIP.singleton "CURLSSLBACKEND_RUSTLS")
                                   ]

  showsUndeclared =
    CEnum.showsWrappedUndeclared "Curl_sslbackend"

  readPrecUndeclared =
    CEnum.readPrecWrappedUndeclared "Curl_sslbackend"

  isDeclared = CEnum.seqIsDeclared

  mkDeclared = CEnum.seqMkDeclared

instance CEnum.SequentialCEnum Curl_sslbackend where

  minDeclaredValue = CURLSSLBACKEND_NONE

  maxDeclaredValue = CURLSSLBACKEND_RUSTLS

instance Show Curl_sslbackend where

  showsPrec = CEnum.shows

instance Read Curl_sslbackend where

  readPrec = CEnum.readPrec

  readList = RIP.readListDefault

  readListPrec = RIP.readListPrecDefault

instance ( ty ~ RIP.CUInt
         ) => RIP.HasField "unwrapCurl_sslbackend" (RIP.Ptr Curl_sslbackend) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_sslbackend")

instance HasCField.HasCField Curl_sslbackend "unwrapCurl_sslbackend" where

  type CFieldType Curl_sslbackend "unwrapCurl_sslbackend" =
    RIP.CUInt

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @CURLSSLBACKEND_NONE@

    __defined at:__ @curl\/curl.h 152:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLSSLBACKEND_NONE :: Curl_sslbackend
pattern CURLSSLBACKEND_NONE = Curl_sslbackend 0

{-| __C declaration:__ @CURLSSLBACKEND_OPENSSL@

    __defined at:__ @curl\/curl.h 153:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLSSLBACKEND_OPENSSL :: Curl_sslbackend
pattern CURLSSLBACKEND_OPENSSL = Curl_sslbackend 1

{-| __C declaration:__ @CURLSSLBACKEND_GNUTLS@

    __defined at:__ @curl\/curl.h 154:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLSSLBACKEND_GNUTLS :: Curl_sslbackend
pattern CURLSSLBACKEND_GNUTLS = Curl_sslbackend 2

{-| __C declaration:__ @CURLSSLBACKEND_NSS@

    __defined at:__ @curl\/curl.h 155:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLSSLBACKEND_NSS :: Curl_sslbackend
pattern CURLSSLBACKEND_NSS = Curl_sslbackend 3

{-| __C declaration:__ @CURLSSLBACKEND_OBSOLETE4@

    __defined at:__ @curl\/curl.h 156:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLSSLBACKEND_OBSOLETE4 :: Curl_sslbackend
pattern CURLSSLBACKEND_OBSOLETE4 = Curl_sslbackend 4

{-| __C declaration:__ @CURLSSLBACKEND_GSKIT@

    __defined at:__ @curl\/curl.h 157:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLSSLBACKEND_GSKIT :: Curl_sslbackend
pattern CURLSSLBACKEND_GSKIT = Curl_sslbackend 5

{-| __C declaration:__ @CURLSSLBACKEND_POLARSSL@

    __defined at:__ @curl\/curl.h 158:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLSSLBACKEND_POLARSSL :: Curl_sslbackend
pattern CURLSSLBACKEND_POLARSSL = Curl_sslbackend 6

{-| __C declaration:__ @CURLSSLBACKEND_WOLFSSL@

    __defined at:__ @curl\/curl.h 159:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLSSLBACKEND_WOLFSSL :: Curl_sslbackend
pattern CURLSSLBACKEND_WOLFSSL = Curl_sslbackend 7

{-| __C declaration:__ @CURLSSLBACKEND_SCHANNEL@

    __defined at:__ @curl\/curl.h 160:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLSSLBACKEND_SCHANNEL :: Curl_sslbackend
pattern CURLSSLBACKEND_SCHANNEL = Curl_sslbackend 8

{-| __C declaration:__ @CURLSSLBACKEND_SECURETRANSPORT@

    __defined at:__ @curl\/curl.h 161:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLSSLBACKEND_SECURETRANSPORT :: Curl_sslbackend
pattern CURLSSLBACKEND_SECURETRANSPORT = Curl_sslbackend 9

{-| __C declaration:__ @CURLSSLBACKEND_AXTLS@

    __defined at:__ @curl\/curl.h 162:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLSSLBACKEND_AXTLS :: Curl_sslbackend
pattern CURLSSLBACKEND_AXTLS = Curl_sslbackend 10

{-| __C declaration:__ @CURLSSLBACKEND_MBEDTLS@

    __defined at:__ @curl\/curl.h 163:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLSSLBACKEND_MBEDTLS :: Curl_sslbackend
pattern CURLSSLBACKEND_MBEDTLS = Curl_sslbackend 11

{-| __C declaration:__ @CURLSSLBACKEND_MESALINK@

    __defined at:__ @curl\/curl.h 164:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLSSLBACKEND_MESALINK :: Curl_sslbackend
pattern CURLSSLBACKEND_MESALINK = Curl_sslbackend 12

{-| __C declaration:__ @CURLSSLBACKEND_BEARSSL@

    __defined at:__ @curl\/curl.h 165:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLSSLBACKEND_BEARSSL :: Curl_sslbackend
pattern CURLSSLBACKEND_BEARSSL = Curl_sslbackend 13

{-| __C declaration:__ @CURLSSLBACKEND_RUSTLS@

    __defined at:__ @curl\/curl.h 166:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLSSLBACKEND_RUSTLS :: Curl_sslbackend
pattern CURLSSLBACKEND_RUSTLS = Curl_sslbackend 14

{-| __C declaration:__ @macro CURLFOLLOW_ALL@

    __defined at:__ @curl\/curl.h 179:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLFOLLOW_ALL :: RIP.CLong
cURLFOLLOW_ALL = (1 :: RIP.CLong)

{-| __C declaration:__ @macro CURLFOLLOW_OBEYCODE@

    __defined at:__ @curl\/curl.h 183:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLFOLLOW_OBEYCODE :: RIP.CLong
cURLFOLLOW_OBEYCODE = (2 :: RIP.CLong)

{-| __C declaration:__ @macro CURLFOLLOW_FIRSTONLY@

    __defined at:__ @curl\/curl.h 186:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLFOLLOW_FIRSTONLY :: RIP.CLong
cURLFOLLOW_FIRSTONLY = (3 :: RIP.CLong)

{-| __C declaration:__ @struct curl_httppost@

    __defined at:__ @curl\/curl.h 188:8@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
data Curl_httppost = Curl_httppost
  { curl_httppost_next :: RIP.Ptr Curl_httppost
    {- ^ __C declaration:__ @next@

         __defined at:__ @curl\/curl.h 189:25@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  , curl_httppost_name :: RIP.Ptr RIP.CChar
    {- ^ __C declaration:__ @name@

         __defined at:__ @curl\/curl.h 190:9@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  , curl_httppost_namelength :: RIP.CLong
    {- ^ __C declaration:__ @namelength@

         __defined at:__ @curl\/curl.h 191:8@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  , curl_httppost_contents :: RIP.Ptr RIP.CChar
    {- ^ __C declaration:__ @contents@

         __defined at:__ @curl\/curl.h 192:9@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  , curl_httppost_contentslength :: RIP.CLong
    {- ^ __C declaration:__ @contentslength@

         __defined at:__ @curl\/curl.h 193:8@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  , curl_httppost_buffer :: RIP.Ptr RIP.CChar
    {- ^ __C declaration:__ @buffer@

         __defined at:__ @curl\/curl.h 195:9@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  , curl_httppost_bufferlength :: RIP.CLong
    {- ^ __C declaration:__ @bufferlength@

         __defined at:__ @curl\/curl.h 196:8@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  , curl_httppost_contenttype :: RIP.Ptr RIP.CChar
    {- ^ __C declaration:__ @contenttype@

         __defined at:__ @curl\/curl.h 197:9@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  , curl_httppost_contentheader :: RIP.Ptr Curl_slist
    {- ^ __C declaration:__ @contentheader@

         __defined at:__ @curl\/curl.h 198:22@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  , curl_httppost_more :: RIP.Ptr Curl_httppost
    {- ^ __C declaration:__ @more@

         __defined at:__ @curl\/curl.h 199:25@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  , curl_httppost_flags :: RIP.CLong
    {- ^ __C declaration:__ @flags@

         __defined at:__ @curl\/curl.h 202:8@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  , curl_httppost_showfilename :: RIP.Ptr RIP.CChar
    {- ^ __C declaration:__ @showfilename@

         __defined at:__ @curl\/curl.h 222:9@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  , curl_httppost_userp :: RIP.Ptr RIP.Void
    {- ^ __C declaration:__ @userp@

         __defined at:__ @curl\/curl.h 225:9@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  , curl_httppost_contentlen :: Curl_off_t
    {- ^ __C declaration:__ @contentlen@

         __defined at:__ @curl\/curl.h 227:14@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  }
  deriving stock (Eq, RIP.Generic, Show)

instance Marshal.StaticSize Curl_httppost where

  staticSizeOf = \_ -> (112 :: Int)

  staticAlignment = \_ -> (8 :: Int)

instance Marshal.ReadRaw Curl_httppost where

  readRaw =
    \ptr0 ->
          pure Curl_httppost
      <*> HasCField.readRaw (RIP.Proxy @"curl_httppost_next") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_httppost_name") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_httppost_namelength") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_httppost_contents") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_httppost_contentslength") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_httppost_buffer") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_httppost_bufferlength") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_httppost_contenttype") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_httppost_contentheader") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_httppost_more") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_httppost_flags") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_httppost_showfilename") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_httppost_userp") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_httppost_contentlen") ptr0

instance Marshal.WriteRaw Curl_httppost where

  writeRaw =
    \ptr0 ->
      \s1 ->
        case s1 of
          Curl_httppost
            curl_httppost_next2
            curl_httppost_name3
            curl_httppost_namelength4
            curl_httppost_contents5
            curl_httppost_contentslength6
            curl_httppost_buffer7
            curl_httppost_bufferlength8
            curl_httppost_contenttype9
            curl_httppost_contentheader10
            curl_httppost_more11
            curl_httppost_flags12
            curl_httppost_showfilename13
            curl_httppost_userp14
            curl_httppost_contentlen15 ->
                 HasCField.writeRaw (RIP.Proxy @"curl_httppost_next") ptr0 curl_httppost_next2
              >> HasCField.writeRaw (RIP.Proxy @"curl_httppost_name") ptr0 curl_httppost_name3
              >> HasCField.writeRaw (RIP.Proxy @"curl_httppost_namelength") ptr0 curl_httppost_namelength4
              >> HasCField.writeRaw (RIP.Proxy @"curl_httppost_contents") ptr0 curl_httppost_contents5
              >> HasCField.writeRaw (RIP.Proxy @"curl_httppost_contentslength") ptr0 curl_httppost_contentslength6
              >> HasCField.writeRaw (RIP.Proxy @"curl_httppost_buffer") ptr0 curl_httppost_buffer7
              >> HasCField.writeRaw (RIP.Proxy @"curl_httppost_bufferlength") ptr0 curl_httppost_bufferlength8
              >> HasCField.writeRaw (RIP.Proxy @"curl_httppost_contenttype") ptr0 curl_httppost_contenttype9
              >> HasCField.writeRaw (RIP.Proxy @"curl_httppost_contentheader") ptr0 curl_httppost_contentheader10
              >> HasCField.writeRaw (RIP.Proxy @"curl_httppost_more") ptr0 curl_httppost_more11
              >> HasCField.writeRaw (RIP.Proxy @"curl_httppost_flags") ptr0 curl_httppost_flags12
              >> HasCField.writeRaw (RIP.Proxy @"curl_httppost_showfilename") ptr0 curl_httppost_showfilename13
              >> HasCField.writeRaw (RIP.Proxy @"curl_httppost_userp") ptr0 curl_httppost_userp14
              >> HasCField.writeRaw (RIP.Proxy @"curl_httppost_contentlen") ptr0 curl_httppost_contentlen15

deriving via Marshal.EquivStorable Curl_httppost instance RIP.Storable Curl_httppost

instance HasCField.HasCField Curl_httppost "curl_httppost_next" where

  type CFieldType Curl_httppost "curl_httppost_next" =
    RIP.Ptr Curl_httppost

  offset# = \_ -> \_ -> 0

instance ( ty ~ RIP.Ptr Curl_httppost
         ) => RIP.HasField "curl_httppost_next" (RIP.Ptr Curl_httppost) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_httppost_next")

instance HasCField.HasCField Curl_httppost "curl_httppost_name" where

  type CFieldType Curl_httppost "curl_httppost_name" =
    RIP.Ptr RIP.CChar

  offset# = \_ -> \_ -> 8

instance ( ty ~ RIP.Ptr RIP.CChar
         ) => RIP.HasField "curl_httppost_name" (RIP.Ptr Curl_httppost) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_httppost_name")

instance HasCField.HasCField Curl_httppost "curl_httppost_namelength" where

  type CFieldType Curl_httppost "curl_httppost_namelength" =
    RIP.CLong

  offset# = \_ -> \_ -> 16

instance ( ty ~ RIP.CLong
         ) => RIP.HasField "curl_httppost_namelength" (RIP.Ptr Curl_httppost) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_httppost_namelength")

instance HasCField.HasCField Curl_httppost "curl_httppost_contents" where

  type CFieldType Curl_httppost "curl_httppost_contents" =
    RIP.Ptr RIP.CChar

  offset# = \_ -> \_ -> 24

instance ( ty ~ RIP.Ptr RIP.CChar
         ) => RIP.HasField "curl_httppost_contents" (RIP.Ptr Curl_httppost) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_httppost_contents")

instance HasCField.HasCField Curl_httppost "curl_httppost_contentslength" where

  type CFieldType Curl_httppost "curl_httppost_contentslength" =
    RIP.CLong

  offset# = \_ -> \_ -> 32

instance ( ty ~ RIP.CLong
         ) => RIP.HasField "curl_httppost_contentslength" (RIP.Ptr Curl_httppost) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_httppost_contentslength")

instance HasCField.HasCField Curl_httppost "curl_httppost_buffer" where

  type CFieldType Curl_httppost "curl_httppost_buffer" =
    RIP.Ptr RIP.CChar

  offset# = \_ -> \_ -> 40

instance ( ty ~ RIP.Ptr RIP.CChar
         ) => RIP.HasField "curl_httppost_buffer" (RIP.Ptr Curl_httppost) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_httppost_buffer")

instance HasCField.HasCField Curl_httppost "curl_httppost_bufferlength" where

  type CFieldType Curl_httppost "curl_httppost_bufferlength" =
    RIP.CLong

  offset# = \_ -> \_ -> 48

instance ( ty ~ RIP.CLong
         ) => RIP.HasField "curl_httppost_bufferlength" (RIP.Ptr Curl_httppost) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_httppost_bufferlength")

instance HasCField.HasCField Curl_httppost "curl_httppost_contenttype" where

  type CFieldType Curl_httppost "curl_httppost_contenttype" =
    RIP.Ptr RIP.CChar

  offset# = \_ -> \_ -> 56

instance ( ty ~ RIP.Ptr RIP.CChar
         ) => RIP.HasField "curl_httppost_contenttype" (RIP.Ptr Curl_httppost) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_httppost_contenttype")

instance HasCField.HasCField Curl_httppost "curl_httppost_contentheader" where

  type CFieldType Curl_httppost "curl_httppost_contentheader" =
    RIP.Ptr Curl_slist

  offset# = \_ -> \_ -> 64

instance ( ty ~ RIP.Ptr Curl_slist
         ) => RIP.HasField "curl_httppost_contentheader" (RIP.Ptr Curl_httppost) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_httppost_contentheader")

instance HasCField.HasCField Curl_httppost "curl_httppost_more" where

  type CFieldType Curl_httppost "curl_httppost_more" =
    RIP.Ptr Curl_httppost

  offset# = \_ -> \_ -> 72

instance ( ty ~ RIP.Ptr Curl_httppost
         ) => RIP.HasField "curl_httppost_more" (RIP.Ptr Curl_httppost) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_httppost_more")

instance HasCField.HasCField Curl_httppost "curl_httppost_flags" where

  type CFieldType Curl_httppost "curl_httppost_flags" =
    RIP.CLong

  offset# = \_ -> \_ -> 80

instance ( ty ~ RIP.CLong
         ) => RIP.HasField "curl_httppost_flags" (RIP.Ptr Curl_httppost) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_httppost_flags")

instance HasCField.HasCField Curl_httppost "curl_httppost_showfilename" where

  type CFieldType Curl_httppost "curl_httppost_showfilename" =
    RIP.Ptr RIP.CChar

  offset# = \_ -> \_ -> 88

instance ( ty ~ RIP.Ptr RIP.CChar
         ) => RIP.HasField "curl_httppost_showfilename" (RIP.Ptr Curl_httppost) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_httppost_showfilename")

instance HasCField.HasCField Curl_httppost "curl_httppost_userp" where

  type CFieldType Curl_httppost "curl_httppost_userp" =
    RIP.Ptr RIP.Void

  offset# = \_ -> \_ -> 96

instance ( ty ~ RIP.Ptr RIP.Void
         ) => RIP.HasField "curl_httppost_userp" (RIP.Ptr Curl_httppost) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_httppost_userp")

instance HasCField.HasCField Curl_httppost "curl_httppost_contentlen" where

  type CFieldType Curl_httppost "curl_httppost_contentlen" =
    Curl_off_t

  offset# = \_ -> \_ -> 104

instance ( ty ~ Curl_off_t
         ) => RIP.HasField "curl_httppost_contentlen" (RIP.Ptr Curl_httppost) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_httppost_contentlen")

{-| __C declaration:__ @macro CURL_HTTPPOST_FILENAME@

    __defined at:__ @curl\/curl.h 205:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_HTTPPOST_FILENAME :: RIP.CInt
cURL_HTTPPOST_FILENAME =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CInt) (0 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_HTTPPOST_READFILE@

    __defined at:__ @curl\/curl.h 207:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_HTTPPOST_READFILE :: RIP.CInt
cURL_HTTPPOST_READFILE =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CInt) (1 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_HTTPPOST_PTRNAME@

    __defined at:__ @curl\/curl.h 209:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_HTTPPOST_PTRNAME :: RIP.CInt
cURL_HTTPPOST_PTRNAME =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CInt) (2 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_HTTPPOST_PTRCONTENTS@

    __defined at:__ @curl\/curl.h 211:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_HTTPPOST_PTRCONTENTS :: RIP.CInt
cURL_HTTPPOST_PTRCONTENTS =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CInt) (3 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_HTTPPOST_BUFFER@

    __defined at:__ @curl\/curl.h 213:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_HTTPPOST_BUFFER :: RIP.CInt
cURL_HTTPPOST_BUFFER =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CInt) (4 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_HTTPPOST_PTRBUFFER@

    __defined at:__ @curl\/curl.h 215:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_HTTPPOST_PTRBUFFER :: RIP.CInt
cURL_HTTPPOST_PTRBUFFER =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CInt) (5 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_HTTPPOST_CALLBACK@

    __defined at:__ @curl\/curl.h 218:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_HTTPPOST_CALLBACK :: RIP.CInt
cURL_HTTPPOST_CALLBACK =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CInt) (6 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_HTTPPOST_LARGE@

    __defined at:__ @curl\/curl.h 220:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_HTTPPOST_LARGE :: RIP.CInt
cURL_HTTPPOST_LARGE =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CInt) (7 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_PROGRESSFUNC_CONTINUE@

    __defined at:__ @curl\/curl.h 234:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_PROGRESSFUNC_CONTINUE :: RIP.CInt
cURL_PROGRESSFUNC_CONTINUE = (268435457 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_MAX_READ_SIZE@

    __defined at:__ @curl\/curl.h 255:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_MAX_READ_SIZE :: RIP.CInt
cURL_MAX_READ_SIZE =
  (C.Expr.HostPlatform.*) ((C.Expr.HostPlatform.*) (10 :: RIP.CInt) (1024 :: RIP.CInt)) (1024 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_MAX_WRITE_SIZE@

    __defined at:__ @curl\/curl.h 265:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_MAX_WRITE_SIZE :: RIP.CInt
cURL_MAX_WRITE_SIZE = (16384 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_MAX_HTTP_HEADER@

    __defined at:__ @curl\/curl.h 272:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_MAX_HTTP_HEADER :: RIP.CInt
cURL_MAX_HTTP_HEADER =
  (C.Expr.HostPlatform.*) (100 :: RIP.CInt) (1024 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_WRITEFUNC_PAUSE@

    __defined at:__ @curl\/curl.h 277:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_WRITEFUNC_PAUSE :: RIP.CInt
cURL_WRITEFUNC_PAUSE = (268435457 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_WRITEFUNC_ERROR@

    __defined at:__ @curl\/curl.h 281:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_WRITEFUNC_ERROR :: RIP.CInt
cURL_WRITEFUNC_ERROR = (4294967295 :: RIP.CInt)

{-| Auxiliary type used by 'Curl_write_callback'

    __C declaration:__ @curl_write_callback@

    __defined at:__ @curl\/curl.h 283:18@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_write_callback_Aux = Curl_write_callback_Aux
  { unwrapCurl_write_callback_Aux :: RIP.Ptr RIP.CChar -> HsBindgen.Runtime.LibC.CSize -> HsBindgen.Runtime.LibC.CSize -> RIP.Ptr RIP.Void -> IO HsBindgen.Runtime.LibC.CSize
  }
  deriving stock (RIP.Generic)
  deriving newtype (RIP.HasFFIType)

-- __unique:__ @toCurl_write_callback_Aux@
foreign import ccall safe "wrapper" hs_bindgen_33831dce9f21ebc4_base ::
     (RIP.Ptr RIP.Void -> RIP.Word64 -> RIP.Word64 -> RIP.Ptr RIP.Void -> IO RIP.Word64)
  -> IO (RIP.FunPtr (RIP.Ptr RIP.Void -> RIP.Word64 -> RIP.Word64 -> RIP.Ptr RIP.Void -> IO RIP.Word64))

-- __unique:__ @toCurl_write_callback_Aux@
hs_bindgen_33831dce9f21ebc4 ::
     Curl_write_callback_Aux
  -> IO (RIP.FunPtr Curl_write_callback_Aux)
hs_bindgen_33831dce9f21ebc4 =
  \fun0 ->
    fmap RIP.castFunPtrFromFFIType (hs_bindgen_33831dce9f21ebc4_base (RIP.toFFIType fun0))

-- __unique:__ @fromCurl_write_callback_Aux@
foreign import ccall safe "dynamic" hs_bindgen_df97e01c0585065e_base ::
     RIP.FunPtr (RIP.Ptr RIP.Void -> RIP.Word64 -> RIP.Word64 -> RIP.Ptr RIP.Void -> IO RIP.Word64)
  -> RIP.Ptr RIP.Void -> RIP.Word64 -> RIP.Word64 -> RIP.Ptr RIP.Void -> IO RIP.Word64

-- __unique:__ @fromCurl_write_callback_Aux@
hs_bindgen_df97e01c0585065e ::
     RIP.FunPtr Curl_write_callback_Aux
  -> Curl_write_callback_Aux
hs_bindgen_df97e01c0585065e =
  \funPtr0 ->
    RIP.fromFFIType (hs_bindgen_df97e01c0585065e_base (RIP.castFunPtrToFFIType funPtr0))

instance RIP.ToFunPtr Curl_write_callback_Aux where

  toFunPtr = hs_bindgen_33831dce9f21ebc4

instance RIP.FromFunPtr Curl_write_callback_Aux where

  fromFunPtr = hs_bindgen_df97e01c0585065e

instance ( ty ~ (RIP.Ptr RIP.CChar -> HsBindgen.Runtime.LibC.CSize -> HsBindgen.Runtime.LibC.CSize -> RIP.Ptr RIP.Void -> IO HsBindgen.Runtime.LibC.CSize)
         ) => RIP.HasField "unwrapCurl_write_callback_Aux" (RIP.Ptr Curl_write_callback_Aux) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_write_callback_Aux")

instance HasCField.HasCField Curl_write_callback_Aux "unwrapCurl_write_callback_Aux" where

  type CFieldType Curl_write_callback_Aux "unwrapCurl_write_callback_Aux" =
    RIP.Ptr RIP.CChar -> HsBindgen.Runtime.LibC.CSize -> HsBindgen.Runtime.LibC.CSize -> RIP.Ptr RIP.Void -> IO HsBindgen.Runtime.LibC.CSize

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @curl_write_callback@

    __defined at:__ @curl\/curl.h 283:18@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_write_callback = Curl_write_callback
  { unwrapCurl_write_callback :: RIP.FunPtr Curl_write_callback_Aux
  }
  deriving stock (Eq, RIP.Generic, Ord, Show)
  deriving newtype
    ( RIP.HasFFIType
    , Marshal.ReadRaw
    , Marshal.StaticSize
    , RIP.Storable
    , Marshal.WriteRaw
    )

instance ( ty ~ RIP.FunPtr Curl_write_callback_Aux
         ) => RIP.HasField "unwrapCurl_write_callback" (RIP.Ptr Curl_write_callback) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_write_callback")

instance HasCField.HasCField Curl_write_callback "unwrapCurl_write_callback" where

  type CFieldType Curl_write_callback "unwrapCurl_write_callback" =
    RIP.FunPtr Curl_write_callback_Aux

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @enum curlfiletype@

    __defined at:__ @curl\/curl.h 293:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curlfiletype = Curlfiletype
  { unwrapCurlfiletype :: RIP.CUInt
  }
  deriving stock (Eq, RIP.Generic, Ord)
  deriving newtype (RIP.HasFFIType)

instance Marshal.StaticSize Curlfiletype where

  staticSizeOf = \_ -> (4 :: Int)

  staticAlignment = \_ -> (4 :: Int)

instance Marshal.ReadRaw Curlfiletype where

  readRaw =
    \ptr0 ->
          pure Curlfiletype
      <*> Marshal.readRawByteOff ptr0 (0 :: Int)

instance Marshal.WriteRaw Curlfiletype where

  writeRaw =
    \ptr0 ->
      \s1 ->
        case s1 of
          Curlfiletype unwrapCurlfiletype2 ->
            Marshal.writeRawByteOff ptr0 (0 :: Int) unwrapCurlfiletype2

deriving via Marshal.EquivStorable Curlfiletype instance RIP.Storable Curlfiletype

deriving via RIP.CUInt instance RIP.Prim Curlfiletype

instance CEnum.CEnum Curlfiletype where

  type CEnumZ Curlfiletype = RIP.CUInt

  toCEnum = Curlfiletype

  fromCEnum = RIP.getField @"unwrapCurlfiletype"

  declaredValues =
    \_ ->
      CEnum.declaredValuesFromList [ (0, RIP.singleton "CURLFILETYPE_FILE")
                                   , (1, RIP.singleton "CURLFILETYPE_DIRECTORY")
                                   , (2, RIP.singleton "CURLFILETYPE_SYMLINK")
                                   , (3, RIP.singleton "CURLFILETYPE_DEVICE_BLOCK")
                                   , (4, RIP.singleton "CURLFILETYPE_DEVICE_CHAR")
                                   , (5, RIP.singleton "CURLFILETYPE_NAMEDPIPE")
                                   , (6, RIP.singleton "CURLFILETYPE_SOCKET")
                                   , (7, RIP.singleton "CURLFILETYPE_DOOR")
                                   , (8, RIP.singleton "CURLFILETYPE_UNKNOWN")
                                   ]

  showsUndeclared =
    CEnum.showsWrappedUndeclared "Curlfiletype"

  readPrecUndeclared =
    CEnum.readPrecWrappedUndeclared "Curlfiletype"

  isDeclared = CEnum.seqIsDeclared

  mkDeclared = CEnum.seqMkDeclared

instance CEnum.SequentialCEnum Curlfiletype where

  minDeclaredValue = CURLFILETYPE_FILE

  maxDeclaredValue = CURLFILETYPE_UNKNOWN

instance Show Curlfiletype where

  showsPrec = CEnum.shows

instance Read Curlfiletype where

  readPrec = CEnum.readPrec

  readList = RIP.readListDefault

  readListPrec = RIP.readListPrecDefault

instance ( ty ~ RIP.CUInt
         ) => RIP.HasField "unwrapCurlfiletype" (RIP.Ptr Curlfiletype) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurlfiletype")

instance HasCField.HasCField Curlfiletype "unwrapCurlfiletype" where

  type CFieldType Curlfiletype "unwrapCurlfiletype" =
    RIP.CUInt

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @CURLFILETYPE_FILE@

    __defined at:__ @curl\/curl.h 294:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLFILETYPE_FILE :: Curlfiletype
pattern CURLFILETYPE_FILE = Curlfiletype 0

{-| __C declaration:__ @CURLFILETYPE_DIRECTORY@

    __defined at:__ @curl\/curl.h 295:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLFILETYPE_DIRECTORY :: Curlfiletype
pattern CURLFILETYPE_DIRECTORY = Curlfiletype 1

{-| __C declaration:__ @CURLFILETYPE_SYMLINK@

    __defined at:__ @curl\/curl.h 296:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLFILETYPE_SYMLINK :: Curlfiletype
pattern CURLFILETYPE_SYMLINK = Curlfiletype 2

{-| __C declaration:__ @CURLFILETYPE_DEVICE_BLOCK@

    __defined at:__ @curl\/curl.h 297:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLFILETYPE_DEVICE_BLOCK :: Curlfiletype
pattern CURLFILETYPE_DEVICE_BLOCK = Curlfiletype 3

{-| __C declaration:__ @CURLFILETYPE_DEVICE_CHAR@

    __defined at:__ @curl\/curl.h 298:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLFILETYPE_DEVICE_CHAR :: Curlfiletype
pattern CURLFILETYPE_DEVICE_CHAR = Curlfiletype 4

{-| __C declaration:__ @CURLFILETYPE_NAMEDPIPE@

    __defined at:__ @curl\/curl.h 299:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLFILETYPE_NAMEDPIPE :: Curlfiletype
pattern CURLFILETYPE_NAMEDPIPE = Curlfiletype 5

{-| __C declaration:__ @CURLFILETYPE_SOCKET@

    __defined at:__ @curl\/curl.h 300:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLFILETYPE_SOCKET :: Curlfiletype
pattern CURLFILETYPE_SOCKET = Curlfiletype 6

{-| __C declaration:__ @CURLFILETYPE_DOOR@

    __defined at:__ @curl\/curl.h 301:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLFILETYPE_DOOR :: Curlfiletype
pattern CURLFILETYPE_DOOR = Curlfiletype 7

{-| __C declaration:__ @CURLFILETYPE_UNKNOWN@

    __defined at:__ @curl\/curl.h 303:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLFILETYPE_UNKNOWN :: Curlfiletype
pattern CURLFILETYPE_UNKNOWN = Curlfiletype 8

{-| __C declaration:__ @macro CURLFINFOFLAG_KNOWN_FILENAME@

    __defined at:__ @curl\/curl.h 306:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLFINFOFLAG_KNOWN_FILENAME :: RIP.CInt
cURLFINFOFLAG_KNOWN_FILENAME =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CInt) (0 :: RIP.CInt)

{-| __C declaration:__ @macro CURLFINFOFLAG_KNOWN_FILETYPE@

    __defined at:__ @curl\/curl.h 307:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLFINFOFLAG_KNOWN_FILETYPE :: RIP.CInt
cURLFINFOFLAG_KNOWN_FILETYPE =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CInt) (1 :: RIP.CInt)

{-| __C declaration:__ @macro CURLFINFOFLAG_KNOWN_TIME@

    __defined at:__ @curl\/curl.h 308:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLFINFOFLAG_KNOWN_TIME :: RIP.CInt
cURLFINFOFLAG_KNOWN_TIME =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CInt) (2 :: RIP.CInt)

{-| __C declaration:__ @macro CURLFINFOFLAG_KNOWN_PERM@

    __defined at:__ @curl\/curl.h 309:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLFINFOFLAG_KNOWN_PERM :: RIP.CInt
cURLFINFOFLAG_KNOWN_PERM =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CInt) (3 :: RIP.CInt)

{-| __C declaration:__ @macro CURLFINFOFLAG_KNOWN_UID@

    __defined at:__ @curl\/curl.h 310:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLFINFOFLAG_KNOWN_UID :: RIP.CInt
cURLFINFOFLAG_KNOWN_UID =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CInt) (4 :: RIP.CInt)

{-| __C declaration:__ @macro CURLFINFOFLAG_KNOWN_GID@

    __defined at:__ @curl\/curl.h 311:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLFINFOFLAG_KNOWN_GID :: RIP.CInt
cURLFINFOFLAG_KNOWN_GID =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CInt) (5 :: RIP.CInt)

{-| __C declaration:__ @macro CURLFINFOFLAG_KNOWN_SIZE@

    __defined at:__ @curl\/curl.h 312:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLFINFOFLAG_KNOWN_SIZE :: RIP.CInt
cURLFINFOFLAG_KNOWN_SIZE =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CInt) (6 :: RIP.CInt)

{-| __C declaration:__ @macro CURLFINFOFLAG_KNOWN_HLINKCOUNT@

    __defined at:__ @curl\/curl.h 313:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLFINFOFLAG_KNOWN_HLINKCOUNT :: RIP.CInt
cURLFINFOFLAG_KNOWN_HLINKCOUNT =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CInt) (7 :: RIP.CInt)

{-| __C declaration:__ @struct \@curl_fileinfo_strings@

    __defined at:__ @curl\/curl.h 326:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
data Curl_fileinfo_strings = Curl_fileinfo_strings
  { curl_fileinfo_strings_time :: RIP.Ptr RIP.CChar
    {- ^ __C declaration:__ @time@

         __defined at:__ @curl\/curl.h 328:11@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  , curl_fileinfo_strings_perm :: RIP.Ptr RIP.CChar
    {- ^ __C declaration:__ @perm@

         __defined at:__ @curl\/curl.h 329:11@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  , curl_fileinfo_strings_user :: RIP.Ptr RIP.CChar
    {- ^ __C declaration:__ @user@

         __defined at:__ @curl\/curl.h 330:11@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  , curl_fileinfo_strings_group :: RIP.Ptr RIP.CChar
    {- ^ __C declaration:__ @group@

         __defined at:__ @curl\/curl.h 331:11@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  , curl_fileinfo_strings_target :: RIP.Ptr RIP.CChar
    {- ^ __C declaration:__ @target@

         __defined at:__ @curl\/curl.h 332:11@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  }
  deriving stock (Eq, RIP.Generic, Show)

instance Marshal.StaticSize Curl_fileinfo_strings where

  staticSizeOf = \_ -> (40 :: Int)

  staticAlignment = \_ -> (8 :: Int)

instance Marshal.ReadRaw Curl_fileinfo_strings where

  readRaw =
    \ptr0 ->
          pure Curl_fileinfo_strings
      <*> HasCField.readRaw (RIP.Proxy @"curl_fileinfo_strings_time") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_fileinfo_strings_perm") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_fileinfo_strings_user") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_fileinfo_strings_group") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_fileinfo_strings_target") ptr0

instance Marshal.WriteRaw Curl_fileinfo_strings where

  writeRaw =
    \ptr0 ->
      \s1 ->
        case s1 of
          Curl_fileinfo_strings
            curl_fileinfo_strings_time2
            curl_fileinfo_strings_perm3
            curl_fileinfo_strings_user4
            curl_fileinfo_strings_group5
            curl_fileinfo_strings_target6 ->
                 HasCField.writeRaw (RIP.Proxy @"curl_fileinfo_strings_time") ptr0 curl_fileinfo_strings_time2
              >> HasCField.writeRaw (RIP.Proxy @"curl_fileinfo_strings_perm") ptr0 curl_fileinfo_strings_perm3
              >> HasCField.writeRaw (RIP.Proxy @"curl_fileinfo_strings_user") ptr0 curl_fileinfo_strings_user4
              >> HasCField.writeRaw (RIP.Proxy @"curl_fileinfo_strings_group") ptr0 curl_fileinfo_strings_group5
              >> HasCField.writeRaw (RIP.Proxy @"curl_fileinfo_strings_target") ptr0 curl_fileinfo_strings_target6

deriving via Marshal.EquivStorable Curl_fileinfo_strings instance RIP.Storable Curl_fileinfo_strings

instance HasCField.HasCField Curl_fileinfo_strings "curl_fileinfo_strings_time" where

  type CFieldType Curl_fileinfo_strings "curl_fileinfo_strings_time" =
    RIP.Ptr RIP.CChar

  offset# = \_ -> \_ -> 0

instance ( ty ~ RIP.Ptr RIP.CChar
         ) => RIP.HasField "curl_fileinfo_strings_time" (RIP.Ptr Curl_fileinfo_strings) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_fileinfo_strings_time")

instance HasCField.HasCField Curl_fileinfo_strings "curl_fileinfo_strings_perm" where

  type CFieldType Curl_fileinfo_strings "curl_fileinfo_strings_perm" =
    RIP.Ptr RIP.CChar

  offset# = \_ -> \_ -> 8

instance ( ty ~ RIP.Ptr RIP.CChar
         ) => RIP.HasField "curl_fileinfo_strings_perm" (RIP.Ptr Curl_fileinfo_strings) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_fileinfo_strings_perm")

instance HasCField.HasCField Curl_fileinfo_strings "curl_fileinfo_strings_user" where

  type CFieldType Curl_fileinfo_strings "curl_fileinfo_strings_user" =
    RIP.Ptr RIP.CChar

  offset# = \_ -> \_ -> 16

instance ( ty ~ RIP.Ptr RIP.CChar
         ) => RIP.HasField "curl_fileinfo_strings_user" (RIP.Ptr Curl_fileinfo_strings) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_fileinfo_strings_user")

instance HasCField.HasCField Curl_fileinfo_strings "curl_fileinfo_strings_group" where

  type CFieldType Curl_fileinfo_strings "curl_fileinfo_strings_group" =
    RIP.Ptr RIP.CChar

  offset# = \_ -> \_ -> 24

instance ( ty ~ RIP.Ptr RIP.CChar
         ) => RIP.HasField "curl_fileinfo_strings_group" (RIP.Ptr Curl_fileinfo_strings) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_fileinfo_strings_group")

instance HasCField.HasCField Curl_fileinfo_strings "curl_fileinfo_strings_target" where

  type CFieldType Curl_fileinfo_strings "curl_fileinfo_strings_target" =
    RIP.Ptr RIP.CChar

  offset# = \_ -> \_ -> 32

instance ( ty ~ RIP.Ptr RIP.CChar
         ) => RIP.HasField "curl_fileinfo_strings_target" (RIP.Ptr Curl_fileinfo_strings) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_fileinfo_strings_target")

{-| __C declaration:__ @struct curl_fileinfo@

    __defined at:__ @curl\/curl.h 316:8@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
data Curl_fileinfo = Curl_fileinfo
  { curl_fileinfo_filename :: RIP.Ptr RIP.CChar
    {- ^ __C declaration:__ @filename@

         __defined at:__ @curl\/curl.h 317:9@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  , curl_fileinfo_filetype :: Curlfiletype
    {- ^ __C declaration:__ @filetype@

         __defined at:__ @curl\/curl.h 318:16@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  , curl_fileinfo_time :: HsBindgen.Runtime.LibC.CTime
    {- ^ __C declaration:__ @time@

         __defined at:__ @curl\/curl.h 319:10@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  , curl_fileinfo_perm :: RIP.CUInt
    {- ^ __C declaration:__ @perm@

         __defined at:__ @curl\/curl.h 320:16@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  , curl_fileinfo_uid :: RIP.CInt
    {- ^ __C declaration:__ @uid@

         __defined at:__ @curl\/curl.h 321:7@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  , curl_fileinfo_gid :: RIP.CInt
    {- ^ __C declaration:__ @gid@

         __defined at:__ @curl\/curl.h 322:7@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  , curl_fileinfo_size :: Curl_off_t
    {- ^ __C declaration:__ @size@

         __defined at:__ @curl\/curl.h 323:14@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  , curl_fileinfo_hardlinks :: RIP.CLong
    {- ^ __C declaration:__ @hardlinks@

         __defined at:__ @curl\/curl.h 324:12@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  , curl_fileinfo_strings :: Curl_fileinfo_strings
    {- ^ __C declaration:__ @strings@

         __defined at:__ @curl\/curl.h 333:5@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  , curl_fileinfo_flags :: RIP.CUInt
    {- ^ __C declaration:__ @flags@

         __defined at:__ @curl\/curl.h 335:16@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  , curl_fileinfo_b_data :: RIP.Ptr RIP.CChar
    {- ^ __C declaration:__ @b_data@

         __defined at:__ @curl\/curl.h 339:9@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  , curl_fileinfo_b_size :: HsBindgen.Runtime.LibC.CSize
    {- ^ __C declaration:__ @b_size@

         __defined at:__ @curl\/curl.h 340:10@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  , curl_fileinfo_b_used :: HsBindgen.Runtime.LibC.CSize
    {- ^ __C declaration:__ @b_used@

         __defined at:__ @curl\/curl.h 341:10@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  }
  deriving stock (Eq, RIP.Generic, Show)

instance Marshal.StaticSize Curl_fileinfo where

  staticSizeOf = \_ -> (128 :: Int)

  staticAlignment = \_ -> (8 :: Int)

instance Marshal.ReadRaw Curl_fileinfo where

  readRaw =
    \ptr0 ->
          pure Curl_fileinfo
      <*> HasCField.readRaw (RIP.Proxy @"curl_fileinfo_filename") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_fileinfo_filetype") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_fileinfo_time") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_fileinfo_perm") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_fileinfo_uid") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_fileinfo_gid") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_fileinfo_size") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_fileinfo_hardlinks") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_fileinfo_strings") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_fileinfo_flags") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_fileinfo_b_data") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_fileinfo_b_size") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_fileinfo_b_used") ptr0

instance Marshal.WriteRaw Curl_fileinfo where

  writeRaw =
    \ptr0 ->
      \s1 ->
        case s1 of
          Curl_fileinfo
            curl_fileinfo_filename2
            curl_fileinfo_filetype3
            curl_fileinfo_time4
            curl_fileinfo_perm5
            curl_fileinfo_uid6
            curl_fileinfo_gid7
            curl_fileinfo_size8
            curl_fileinfo_hardlinks9
            curl_fileinfo_strings10
            curl_fileinfo_flags11
            curl_fileinfo_b_data12
            curl_fileinfo_b_size13
            curl_fileinfo_b_used14 ->
                 HasCField.writeRaw (RIP.Proxy @"curl_fileinfo_filename") ptr0 curl_fileinfo_filename2
              >> HasCField.writeRaw (RIP.Proxy @"curl_fileinfo_filetype") ptr0 curl_fileinfo_filetype3
              >> HasCField.writeRaw (RIP.Proxy @"curl_fileinfo_time") ptr0 curl_fileinfo_time4
              >> HasCField.writeRaw (RIP.Proxy @"curl_fileinfo_perm") ptr0 curl_fileinfo_perm5
              >> HasCField.writeRaw (RIP.Proxy @"curl_fileinfo_uid") ptr0 curl_fileinfo_uid6
              >> HasCField.writeRaw (RIP.Proxy @"curl_fileinfo_gid") ptr0 curl_fileinfo_gid7
              >> HasCField.writeRaw (RIP.Proxy @"curl_fileinfo_size") ptr0 curl_fileinfo_size8
              >> HasCField.writeRaw (RIP.Proxy @"curl_fileinfo_hardlinks") ptr0 curl_fileinfo_hardlinks9
              >> HasCField.writeRaw (RIP.Proxy @"curl_fileinfo_strings") ptr0 curl_fileinfo_strings10
              >> HasCField.writeRaw (RIP.Proxy @"curl_fileinfo_flags") ptr0 curl_fileinfo_flags11
              >> HasCField.writeRaw (RIP.Proxy @"curl_fileinfo_b_data") ptr0 curl_fileinfo_b_data12
              >> HasCField.writeRaw (RIP.Proxy @"curl_fileinfo_b_size") ptr0 curl_fileinfo_b_size13
              >> HasCField.writeRaw (RIP.Proxy @"curl_fileinfo_b_used") ptr0 curl_fileinfo_b_used14

deriving via Marshal.EquivStorable Curl_fileinfo instance RIP.Storable Curl_fileinfo

instance HasCField.HasCField Curl_fileinfo "curl_fileinfo_filename" where

  type CFieldType Curl_fileinfo "curl_fileinfo_filename" =
    RIP.Ptr RIP.CChar

  offset# = \_ -> \_ -> 0

instance ( ty ~ RIP.Ptr RIP.CChar
         ) => RIP.HasField "curl_fileinfo_filename" (RIP.Ptr Curl_fileinfo) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_fileinfo_filename")

instance HasCField.HasCField Curl_fileinfo "curl_fileinfo_filetype" where

  type CFieldType Curl_fileinfo "curl_fileinfo_filetype" =
    Curlfiletype

  offset# = \_ -> \_ -> 8

instance ( ty ~ Curlfiletype
         ) => RIP.HasField "curl_fileinfo_filetype" (RIP.Ptr Curl_fileinfo) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_fileinfo_filetype")

instance HasCField.HasCField Curl_fileinfo "curl_fileinfo_time" where

  type CFieldType Curl_fileinfo "curl_fileinfo_time" =
    HsBindgen.Runtime.LibC.CTime

  offset# = \_ -> \_ -> 16

instance ( ty ~ HsBindgen.Runtime.LibC.CTime
         ) => RIP.HasField "curl_fileinfo_time" (RIP.Ptr Curl_fileinfo) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_fileinfo_time")

instance HasCField.HasCField Curl_fileinfo "curl_fileinfo_perm" where

  type CFieldType Curl_fileinfo "curl_fileinfo_perm" =
    RIP.CUInt

  offset# = \_ -> \_ -> 24

instance ( ty ~ RIP.CUInt
         ) => RIP.HasField "curl_fileinfo_perm" (RIP.Ptr Curl_fileinfo) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_fileinfo_perm")

instance HasCField.HasCField Curl_fileinfo "curl_fileinfo_uid" where

  type CFieldType Curl_fileinfo "curl_fileinfo_uid" =
    RIP.CInt

  offset# = \_ -> \_ -> 28

instance ( ty ~ RIP.CInt
         ) => RIP.HasField "curl_fileinfo_uid" (RIP.Ptr Curl_fileinfo) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_fileinfo_uid")

instance HasCField.HasCField Curl_fileinfo "curl_fileinfo_gid" where

  type CFieldType Curl_fileinfo "curl_fileinfo_gid" =
    RIP.CInt

  offset# = \_ -> \_ -> 32

instance ( ty ~ RIP.CInt
         ) => RIP.HasField "curl_fileinfo_gid" (RIP.Ptr Curl_fileinfo) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_fileinfo_gid")

instance HasCField.HasCField Curl_fileinfo "curl_fileinfo_size" where

  type CFieldType Curl_fileinfo "curl_fileinfo_size" =
    Curl_off_t

  offset# = \_ -> \_ -> 40

instance ( ty ~ Curl_off_t
         ) => RIP.HasField "curl_fileinfo_size" (RIP.Ptr Curl_fileinfo) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_fileinfo_size")

instance HasCField.HasCField Curl_fileinfo "curl_fileinfo_hardlinks" where

  type CFieldType Curl_fileinfo "curl_fileinfo_hardlinks" =
    RIP.CLong

  offset# = \_ -> \_ -> 48

instance ( ty ~ RIP.CLong
         ) => RIP.HasField "curl_fileinfo_hardlinks" (RIP.Ptr Curl_fileinfo) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_fileinfo_hardlinks")

instance HasCField.HasCField Curl_fileinfo "curl_fileinfo_strings" where

  type CFieldType Curl_fileinfo "curl_fileinfo_strings" =
    Curl_fileinfo_strings

  offset# = \_ -> \_ -> 56

instance ( ty ~ Curl_fileinfo_strings
         ) => RIP.HasField "curl_fileinfo_strings" (RIP.Ptr Curl_fileinfo) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_fileinfo_strings")

instance HasCField.HasCField Curl_fileinfo "curl_fileinfo_flags" where

  type CFieldType Curl_fileinfo "curl_fileinfo_flags" =
    RIP.CUInt

  offset# = \_ -> \_ -> 96

instance ( ty ~ RIP.CUInt
         ) => RIP.HasField "curl_fileinfo_flags" (RIP.Ptr Curl_fileinfo) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_fileinfo_flags")

instance HasCField.HasCField Curl_fileinfo "curl_fileinfo_b_data" where

  type CFieldType Curl_fileinfo "curl_fileinfo_b_data" =
    RIP.Ptr RIP.CChar

  offset# = \_ -> \_ -> 104

instance ( ty ~ RIP.Ptr RIP.CChar
         ) => RIP.HasField "curl_fileinfo_b_data" (RIP.Ptr Curl_fileinfo) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_fileinfo_b_data")

instance HasCField.HasCField Curl_fileinfo "curl_fileinfo_b_size" where

  type CFieldType Curl_fileinfo "curl_fileinfo_b_size" =
    HsBindgen.Runtime.LibC.CSize

  offset# = \_ -> \_ -> 112

instance ( ty ~ HsBindgen.Runtime.LibC.CSize
         ) => RIP.HasField "curl_fileinfo_b_size" (RIP.Ptr Curl_fileinfo) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_fileinfo_b_size")

instance HasCField.HasCField Curl_fileinfo "curl_fileinfo_b_used" where

  type CFieldType Curl_fileinfo "curl_fileinfo_b_used" =
    HsBindgen.Runtime.LibC.CSize

  offset# = \_ -> \_ -> 120

instance ( ty ~ HsBindgen.Runtime.LibC.CSize
         ) => RIP.HasField "curl_fileinfo_b_used" (RIP.Ptr Curl_fileinfo) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_fileinfo_b_used")

{-| __C declaration:__ @macro CURL_CHUNK_BGN_FUNC_OK@

    __defined at:__ @curl\/curl.h 345:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_CHUNK_BGN_FUNC_OK :: RIP.CInt
cURL_CHUNK_BGN_FUNC_OK = (0 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_CHUNK_BGN_FUNC_FAIL@

    __defined at:__ @curl\/curl.h 346:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_CHUNK_BGN_FUNC_FAIL :: RIP.CInt
cURL_CHUNK_BGN_FUNC_FAIL = (1 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_CHUNK_BGN_FUNC_SKIP@

    __defined at:__ @curl\/curl.h 347:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_CHUNK_BGN_FUNC_SKIP :: RIP.CInt
cURL_CHUNK_BGN_FUNC_SKIP = (2 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_CHUNK_END_FUNC_OK@

    __defined at:__ @curl\/curl.h 357:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_CHUNK_END_FUNC_OK :: RIP.CInt
cURL_CHUNK_END_FUNC_OK = (0 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_CHUNK_END_FUNC_FAIL@

    __defined at:__ @curl\/curl.h 358:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_CHUNK_END_FUNC_FAIL :: RIP.CInt
cURL_CHUNK_END_FUNC_FAIL = (1 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_FNMATCHFUNC_MATCH@

    __defined at:__ @curl\/curl.h 369:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_FNMATCHFUNC_MATCH :: RIP.CInt
cURL_FNMATCHFUNC_MATCH = (0 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_FNMATCHFUNC_NOMATCH@

    __defined at:__ @curl\/curl.h 370:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_FNMATCHFUNC_NOMATCH :: RIP.CInt
cURL_FNMATCHFUNC_NOMATCH = (1 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_FNMATCHFUNC_FAIL@

    __defined at:__ @curl\/curl.h 371:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_FNMATCHFUNC_FAIL :: RIP.CInt
cURL_FNMATCHFUNC_FAIL = (2 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_SEEKFUNC_OK@

    __defined at:__ @curl\/curl.h 380:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_SEEKFUNC_OK :: RIP.CInt
cURL_SEEKFUNC_OK = (0 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_SEEKFUNC_FAIL@

    __defined at:__ @curl\/curl.h 381:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_SEEKFUNC_FAIL :: RIP.CInt
cURL_SEEKFUNC_FAIL = (1 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_SEEKFUNC_CANTSEEK@

    __defined at:__ @curl\/curl.h 382:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_SEEKFUNC_CANTSEEK :: RIP.CInt
cURL_SEEKFUNC_CANTSEEK = (2 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_READFUNC_ABORT@

    __defined at:__ @curl\/curl.h 390:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_READFUNC_ABORT :: RIP.CInt
cURL_READFUNC_ABORT = (268435456 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_READFUNC_PAUSE@

    __defined at:__ @curl\/curl.h 393:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_READFUNC_PAUSE :: RIP.CInt
cURL_READFUNC_PAUSE = (268435457 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_TRAILERFUNC_OK@

    __defined at:__ @curl\/curl.h 397:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_TRAILERFUNC_OK :: RIP.CInt
cURL_TRAILERFUNC_OK = (0 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_TRAILERFUNC_ABORT@

    __defined at:__ @curl\/curl.h 400:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_TRAILERFUNC_ABORT :: RIP.CInt
cURL_TRAILERFUNC_ABORT = (1 :: RIP.CInt)

{-| Auxiliary type used by 'Curl_read_callback'

    __C declaration:__ @curl_read_callback@

    __defined at:__ @curl\/curl.h 402:18@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_read_callback_Aux = Curl_read_callback_Aux
  { unwrapCurl_read_callback_Aux :: RIP.Ptr RIP.CChar -> HsBindgen.Runtime.LibC.CSize -> HsBindgen.Runtime.LibC.CSize -> RIP.Ptr RIP.Void -> IO HsBindgen.Runtime.LibC.CSize
  }
  deriving stock (RIP.Generic)
  deriving newtype (RIP.HasFFIType)

-- __unique:__ @toCurl_read_callback_Aux@
foreign import ccall safe "wrapper" hs_bindgen_9b9b3d16ef7be300_base ::
     (RIP.Ptr RIP.Void -> RIP.Word64 -> RIP.Word64 -> RIP.Ptr RIP.Void -> IO RIP.Word64)
  -> IO (RIP.FunPtr (RIP.Ptr RIP.Void -> RIP.Word64 -> RIP.Word64 -> RIP.Ptr RIP.Void -> IO RIP.Word64))

-- __unique:__ @toCurl_read_callback_Aux@
hs_bindgen_9b9b3d16ef7be300 ::
     Curl_read_callback_Aux
  -> IO (RIP.FunPtr Curl_read_callback_Aux)
hs_bindgen_9b9b3d16ef7be300 =
  \fun0 ->
    fmap RIP.castFunPtrFromFFIType (hs_bindgen_9b9b3d16ef7be300_base (RIP.toFFIType fun0))

-- __unique:__ @fromCurl_read_callback_Aux@
foreign import ccall safe "dynamic" hs_bindgen_3520fc08a22d4626_base ::
     RIP.FunPtr (RIP.Ptr RIP.Void -> RIP.Word64 -> RIP.Word64 -> RIP.Ptr RIP.Void -> IO RIP.Word64)
  -> RIP.Ptr RIP.Void -> RIP.Word64 -> RIP.Word64 -> RIP.Ptr RIP.Void -> IO RIP.Word64

-- __unique:__ @fromCurl_read_callback_Aux@
hs_bindgen_3520fc08a22d4626 ::
     RIP.FunPtr Curl_read_callback_Aux
  -> Curl_read_callback_Aux
hs_bindgen_3520fc08a22d4626 =
  \funPtr0 ->
    RIP.fromFFIType (hs_bindgen_3520fc08a22d4626_base (RIP.castFunPtrToFFIType funPtr0))

instance RIP.ToFunPtr Curl_read_callback_Aux where

  toFunPtr = hs_bindgen_9b9b3d16ef7be300

instance RIP.FromFunPtr Curl_read_callback_Aux where

  fromFunPtr = hs_bindgen_3520fc08a22d4626

instance ( ty ~ (RIP.Ptr RIP.CChar -> HsBindgen.Runtime.LibC.CSize -> HsBindgen.Runtime.LibC.CSize -> RIP.Ptr RIP.Void -> IO HsBindgen.Runtime.LibC.CSize)
         ) => RIP.HasField "unwrapCurl_read_callback_Aux" (RIP.Ptr Curl_read_callback_Aux) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_read_callback_Aux")

instance HasCField.HasCField Curl_read_callback_Aux "unwrapCurl_read_callback_Aux" where

  type CFieldType Curl_read_callback_Aux "unwrapCurl_read_callback_Aux" =
    RIP.Ptr RIP.CChar -> HsBindgen.Runtime.LibC.CSize -> HsBindgen.Runtime.LibC.CSize -> RIP.Ptr RIP.Void -> IO HsBindgen.Runtime.LibC.CSize

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @curl_read_callback@

    __defined at:__ @curl\/curl.h 402:18@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_read_callback = Curl_read_callback
  { unwrapCurl_read_callback :: RIP.FunPtr Curl_read_callback_Aux
  }
  deriving stock (Eq, RIP.Generic, Ord, Show)
  deriving newtype
    ( RIP.HasFFIType
    , Marshal.ReadRaw
    , Marshal.StaticSize
    , RIP.Storable
    , Marshal.WriteRaw
    )

instance ( ty ~ RIP.FunPtr Curl_read_callback_Aux
         ) => RIP.HasField "unwrapCurl_read_callback" (RIP.Ptr Curl_read_callback) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_read_callback")

instance HasCField.HasCField Curl_read_callback "unwrapCurl_read_callback" where

  type CFieldType Curl_read_callback "unwrapCurl_read_callback" =
    RIP.FunPtr Curl_read_callback_Aux

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @enum curlsocktype@

    __defined at:__ @curl\/curl.h 410:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curlsocktype = Curlsocktype
  { unwrapCurlsocktype :: RIP.CUInt
  }
  deriving stock (Eq, RIP.Generic, Ord)
  deriving newtype (RIP.HasFFIType)

instance Marshal.StaticSize Curlsocktype where

  staticSizeOf = \_ -> (4 :: Int)

  staticAlignment = \_ -> (4 :: Int)

instance Marshal.ReadRaw Curlsocktype where

  readRaw =
    \ptr0 ->
          pure Curlsocktype
      <*> Marshal.readRawByteOff ptr0 (0 :: Int)

instance Marshal.WriteRaw Curlsocktype where

  writeRaw =
    \ptr0 ->
      \s1 ->
        case s1 of
          Curlsocktype unwrapCurlsocktype2 ->
            Marshal.writeRawByteOff ptr0 (0 :: Int) unwrapCurlsocktype2

deriving via Marshal.EquivStorable Curlsocktype instance RIP.Storable Curlsocktype

deriving via RIP.CUInt instance RIP.Prim Curlsocktype

instance CEnum.CEnum Curlsocktype where

  type CEnumZ Curlsocktype = RIP.CUInt

  toCEnum = Curlsocktype

  fromCEnum = RIP.getField @"unwrapCurlsocktype"

  declaredValues =
    \_ ->
      CEnum.declaredValuesFromList [ (0, RIP.singleton "CURLSOCKTYPE_IPCXN")
                                   , (1, RIP.singleton "CURLSOCKTYPE_ACCEPT")
                                   , (2, RIP.singleton "CURLSOCKTYPE_LAST")
                                   ]

  showsUndeclared =
    CEnum.showsWrappedUndeclared "Curlsocktype"

  readPrecUndeclared =
    CEnum.readPrecWrappedUndeclared "Curlsocktype"

  isDeclared = CEnum.seqIsDeclared

  mkDeclared = CEnum.seqMkDeclared

instance CEnum.SequentialCEnum Curlsocktype where

  minDeclaredValue = CURLSOCKTYPE_IPCXN

  maxDeclaredValue = CURLSOCKTYPE_LAST

instance Show Curlsocktype where

  showsPrec = CEnum.shows

instance Read Curlsocktype where

  readPrec = CEnum.readPrec

  readList = RIP.readListDefault

  readListPrec = RIP.readListPrecDefault

instance ( ty ~ RIP.CUInt
         ) => RIP.HasField "unwrapCurlsocktype" (RIP.Ptr Curlsocktype) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurlsocktype")

instance HasCField.HasCField Curlsocktype "unwrapCurlsocktype" where

  type CFieldType Curlsocktype "unwrapCurlsocktype" =
    RIP.CUInt

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @CURLSOCKTYPE_IPCXN@

    __defined at:__ @curl\/curl.h 411:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLSOCKTYPE_IPCXN :: Curlsocktype
pattern CURLSOCKTYPE_IPCXN = Curlsocktype 0

{-| __C declaration:__ @CURLSOCKTYPE_ACCEPT@

    __defined at:__ @curl\/curl.h 412:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLSOCKTYPE_ACCEPT :: Curlsocktype
pattern CURLSOCKTYPE_ACCEPT = Curlsocktype 1

{-| __C declaration:__ @CURLSOCKTYPE_LAST@

    __defined at:__ @curl\/curl.h 413:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLSOCKTYPE_LAST :: Curlsocktype
pattern CURLSOCKTYPE_LAST = Curlsocktype 2

{-| __C declaration:__ @macro CURL_SOCKOPT_OK@

    __defined at:__ @curl\/curl.h 418:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_SOCKOPT_OK :: RIP.CInt
cURL_SOCKOPT_OK = (0 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_SOCKOPT_ERROR@

    __defined at:__ @curl\/curl.h 419:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_SOCKOPT_ERROR :: RIP.CInt
cURL_SOCKOPT_ERROR = (1 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_SOCKOPT_ALREADY_CONNECTED@

    __defined at:__ @curl\/curl.h 421:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_SOCKOPT_ALREADY_CONNECTED :: RIP.CInt
cURL_SOCKOPT_ALREADY_CONNECTED = (2 :: RIP.CInt)

{-| __C declaration:__ @struct curl_sockaddr@

    __defined at:__ @curl\/curl.h 427:8@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
data Curl_sockaddr = Curl_sockaddr
  { curl_sockaddr_family :: RIP.CInt
    {- ^ __C declaration:__ @family@

         __defined at:__ @curl\/curl.h 428:7@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  , curl_sockaddr_socktype :: RIP.CInt
    {- ^ __C declaration:__ @socktype@

         __defined at:__ @curl\/curl.h 429:7@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  , curl_sockaddr_protocol :: RIP.CInt
    {- ^ __C declaration:__ @protocol@

         __defined at:__ @curl\/curl.h 430:7@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  , curl_sockaddr_addrlen :: RIP.CUInt
    {- ^ __C declaration:__ @addrlen@

         __defined at:__ @curl\/curl.h 431:16@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  , curl_sockaddr_addr :: Sockaddr
    {- ^ __C declaration:__ @addr@

         __defined at:__ @curl\/curl.h 434:19@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  }
  deriving stock (Eq, RIP.Generic, Show)

instance Marshal.StaticSize Curl_sockaddr where

  staticSizeOf = \_ -> (32 :: Int)

  staticAlignment = \_ -> (4 :: Int)

instance Marshal.ReadRaw Curl_sockaddr where

  readRaw =
    \ptr0 ->
          pure Curl_sockaddr
      <*> HasCField.readRaw (RIP.Proxy @"curl_sockaddr_family") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_sockaddr_socktype") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_sockaddr_protocol") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_sockaddr_addrlen") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_sockaddr_addr") ptr0

instance Marshal.WriteRaw Curl_sockaddr where

  writeRaw =
    \ptr0 ->
      \s1 ->
        case s1 of
          Curl_sockaddr
            curl_sockaddr_family2
            curl_sockaddr_socktype3
            curl_sockaddr_protocol4
            curl_sockaddr_addrlen5
            curl_sockaddr_addr6 ->
                 HasCField.writeRaw (RIP.Proxy @"curl_sockaddr_family") ptr0 curl_sockaddr_family2
              >> HasCField.writeRaw (RIP.Proxy @"curl_sockaddr_socktype") ptr0 curl_sockaddr_socktype3
              >> HasCField.writeRaw (RIP.Proxy @"curl_sockaddr_protocol") ptr0 curl_sockaddr_protocol4
              >> HasCField.writeRaw (RIP.Proxy @"curl_sockaddr_addrlen") ptr0 curl_sockaddr_addrlen5
              >> HasCField.writeRaw (RIP.Proxy @"curl_sockaddr_addr") ptr0 curl_sockaddr_addr6

deriving via Marshal.EquivStorable Curl_sockaddr instance RIP.Storable Curl_sockaddr

instance HasCField.HasCField Curl_sockaddr "curl_sockaddr_family" where

  type CFieldType Curl_sockaddr "curl_sockaddr_family" =
    RIP.CInt

  offset# = \_ -> \_ -> 0

instance ( ty ~ RIP.CInt
         ) => RIP.HasField "curl_sockaddr_family" (RIP.Ptr Curl_sockaddr) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_sockaddr_family")

instance HasCField.HasCField Curl_sockaddr "curl_sockaddr_socktype" where

  type CFieldType Curl_sockaddr "curl_sockaddr_socktype" =
    RIP.CInt

  offset# = \_ -> \_ -> 4

instance ( ty ~ RIP.CInt
         ) => RIP.HasField "curl_sockaddr_socktype" (RIP.Ptr Curl_sockaddr) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_sockaddr_socktype")

instance HasCField.HasCField Curl_sockaddr "curl_sockaddr_protocol" where

  type CFieldType Curl_sockaddr "curl_sockaddr_protocol" =
    RIP.CInt

  offset# = \_ -> \_ -> 8

instance ( ty ~ RIP.CInt
         ) => RIP.HasField "curl_sockaddr_protocol" (RIP.Ptr Curl_sockaddr) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_sockaddr_protocol")

instance HasCField.HasCField Curl_sockaddr "curl_sockaddr_addrlen" where

  type CFieldType Curl_sockaddr "curl_sockaddr_addrlen" =
    RIP.CUInt

  offset# = \_ -> \_ -> 12

instance ( ty ~ RIP.CUInt
         ) => RIP.HasField "curl_sockaddr_addrlen" (RIP.Ptr Curl_sockaddr) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_sockaddr_addrlen")

instance HasCField.HasCField Curl_sockaddr "curl_sockaddr_addr" where

  type CFieldType Curl_sockaddr "curl_sockaddr_addr" =
    Sockaddr

  offset# = \_ -> \_ -> 16

instance ( ty ~ Sockaddr
         ) => RIP.HasField "curl_sockaddr_addr" (RIP.Ptr Curl_sockaddr) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_sockaddr_addr")

{-| __C declaration:__ @enum curlioerr@

    __defined at:__ @curl\/curl.h 445:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curlioerr = Curlioerr
  { unwrapCurlioerr :: RIP.CUInt
  }
  deriving stock (Eq, RIP.Generic, Ord)
  deriving newtype (RIP.HasFFIType)

instance Marshal.StaticSize Curlioerr where

  staticSizeOf = \_ -> (4 :: Int)

  staticAlignment = \_ -> (4 :: Int)

instance Marshal.ReadRaw Curlioerr where

  readRaw =
    \ptr0 ->
          pure Curlioerr
      <*> Marshal.readRawByteOff ptr0 (0 :: Int)

instance Marshal.WriteRaw Curlioerr where

  writeRaw =
    \ptr0 ->
      \s1 ->
        case s1 of
          Curlioerr unwrapCurlioerr2 ->
            Marshal.writeRawByteOff ptr0 (0 :: Int) unwrapCurlioerr2

deriving via Marshal.EquivStorable Curlioerr instance RIP.Storable Curlioerr

deriving via RIP.CUInt instance RIP.Prim Curlioerr

instance CEnum.CEnum Curlioerr where

  type CEnumZ Curlioerr = RIP.CUInt

  toCEnum = Curlioerr

  fromCEnum = RIP.getField @"unwrapCurlioerr"

  declaredValues =
    \_ ->
      CEnum.declaredValuesFromList [ (0, RIP.singleton "CURLIOE_OK")
                                   , (1, RIP.singleton "CURLIOE_UNKNOWNCMD")
                                   , (2, RIP.singleton "CURLIOE_FAILRESTART")
                                   , (3, RIP.singleton "CURLIOE_LAST")
                                   ]

  showsUndeclared =
    CEnum.showsWrappedUndeclared "Curlioerr"

  readPrecUndeclared =
    CEnum.readPrecWrappedUndeclared "Curlioerr"

  isDeclared = CEnum.seqIsDeclared

  mkDeclared = CEnum.seqMkDeclared

instance CEnum.SequentialCEnum Curlioerr where

  minDeclaredValue = CURLIOE_OK

  maxDeclaredValue = CURLIOE_LAST

instance Show Curlioerr where

  showsPrec = CEnum.shows

instance Read Curlioerr where

  readPrec = CEnum.readPrec

  readList = RIP.readListDefault

  readListPrec = RIP.readListPrecDefault

instance ( ty ~ RIP.CUInt
         ) => RIP.HasField "unwrapCurlioerr" (RIP.Ptr Curlioerr) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurlioerr")

instance HasCField.HasCField Curlioerr "unwrapCurlioerr" where

  type CFieldType Curlioerr "unwrapCurlioerr" =
    RIP.CUInt

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @CURLIOE_OK@

    __defined at:__ @curl\/curl.h 446:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLIOE_OK :: Curlioerr
pattern CURLIOE_OK = Curlioerr 0

{-| __C declaration:__ @CURLIOE_UNKNOWNCMD@

    __defined at:__ @curl\/curl.h 447:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLIOE_UNKNOWNCMD :: Curlioerr
pattern CURLIOE_UNKNOWNCMD = Curlioerr 1

{-| __C declaration:__ @CURLIOE_FAILRESTART@

    __defined at:__ @curl\/curl.h 448:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLIOE_FAILRESTART :: Curlioerr
pattern CURLIOE_FAILRESTART = Curlioerr 2

{-| __C declaration:__ @CURLIOE_LAST@

    __defined at:__ @curl\/curl.h 449:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLIOE_LAST :: Curlioerr
pattern CURLIOE_LAST = Curlioerr 3

{-| __C declaration:__ @enum curliocmd@

    __defined at:__ @curl\/curl.h 452:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curliocmd = Curliocmd
  { unwrapCurliocmd :: RIP.CUInt
  }
  deriving stock (Eq, RIP.Generic, Ord)
  deriving newtype (RIP.HasFFIType)

instance Marshal.StaticSize Curliocmd where

  staticSizeOf = \_ -> (4 :: Int)

  staticAlignment = \_ -> (4 :: Int)

instance Marshal.ReadRaw Curliocmd where

  readRaw =
    \ptr0 ->
          pure Curliocmd
      <*> Marshal.readRawByteOff ptr0 (0 :: Int)

instance Marshal.WriteRaw Curliocmd where

  writeRaw =
    \ptr0 ->
      \s1 ->
        case s1 of
          Curliocmd unwrapCurliocmd2 ->
            Marshal.writeRawByteOff ptr0 (0 :: Int) unwrapCurliocmd2

deriving via Marshal.EquivStorable Curliocmd instance RIP.Storable Curliocmd

deriving via RIP.CUInt instance RIP.Prim Curliocmd

instance CEnum.CEnum Curliocmd where

  type CEnumZ Curliocmd = RIP.CUInt

  toCEnum = Curliocmd

  fromCEnum = RIP.getField @"unwrapCurliocmd"

  declaredValues =
    \_ ->
      CEnum.declaredValuesFromList [ (0, RIP.singleton "CURLIOCMD_NOP")
                                   , (1, RIP.singleton "CURLIOCMD_RESTARTREAD")
                                   , (2, RIP.singleton "CURLIOCMD_LAST")
                                   ]

  showsUndeclared =
    CEnum.showsWrappedUndeclared "Curliocmd"

  readPrecUndeclared =
    CEnum.readPrecWrappedUndeclared "Curliocmd"

  isDeclared = CEnum.seqIsDeclared

  mkDeclared = CEnum.seqMkDeclared

instance CEnum.SequentialCEnum Curliocmd where

  minDeclaredValue = CURLIOCMD_NOP

  maxDeclaredValue = CURLIOCMD_LAST

instance Show Curliocmd where

  showsPrec = CEnum.shows

instance Read Curliocmd where

  readPrec = CEnum.readPrec

  readList = RIP.readListDefault

  readListPrec = RIP.readListPrecDefault

instance ( ty ~ RIP.CUInt
         ) => RIP.HasField "unwrapCurliocmd" (RIP.Ptr Curliocmd) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurliocmd")

instance HasCField.HasCField Curliocmd "unwrapCurliocmd" where

  type CFieldType Curliocmd "unwrapCurliocmd" =
    RIP.CUInt

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @CURLIOCMD_NOP@

    __defined at:__ @curl\/curl.h 453:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLIOCMD_NOP :: Curliocmd
pattern CURLIOCMD_NOP = Curliocmd 0

{-| __C declaration:__ @CURLIOCMD_RESTARTREAD@

    __defined at:__ @curl\/curl.h 454:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLIOCMD_RESTARTREAD :: Curliocmd
pattern CURLIOCMD_RESTARTREAD = Curliocmd 1

{-| __C declaration:__ @CURLIOCMD_LAST@

    __defined at:__ @curl\/curl.h 455:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLIOCMD_LAST :: Curliocmd
pattern CURLIOCMD_LAST = Curliocmd 2

{-| Auxiliary type used by 'Curl_malloc_callback'

    __C declaration:__ @curl_malloc_callback@

    __defined at:__ @curl\/curl.h 469:17@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_malloc_callback_Aux = Curl_malloc_callback_Aux
  { unwrapCurl_malloc_callback_Aux :: HsBindgen.Runtime.LibC.CSize -> IO (RIP.Ptr RIP.Void)
  }
  deriving stock (RIP.Generic)
  deriving newtype (RIP.HasFFIType)

-- __unique:__ @toCurl_malloc_callback_Aux@
foreign import ccall safe "wrapper" hs_bindgen_3f222b199e018907_base ::
     (RIP.Word64 -> IO (RIP.Ptr RIP.Void))
  -> IO (RIP.FunPtr (RIP.Word64 -> IO (RIP.Ptr RIP.Void)))

-- __unique:__ @toCurl_malloc_callback_Aux@
hs_bindgen_3f222b199e018907 ::
     Curl_malloc_callback_Aux
  -> IO (RIP.FunPtr Curl_malloc_callback_Aux)
hs_bindgen_3f222b199e018907 =
  \fun0 ->
    fmap RIP.castFunPtrFromFFIType (hs_bindgen_3f222b199e018907_base (RIP.toFFIType fun0))

-- __unique:__ @fromCurl_malloc_callback_Aux@
foreign import ccall safe "dynamic" hs_bindgen_6d06cbdc0157cb2b_base ::
     RIP.FunPtr (RIP.Word64 -> IO (RIP.Ptr RIP.Void))
  -> RIP.Word64 -> IO (RIP.Ptr RIP.Void)

-- __unique:__ @fromCurl_malloc_callback_Aux@
hs_bindgen_6d06cbdc0157cb2b ::
     RIP.FunPtr Curl_malloc_callback_Aux
  -> Curl_malloc_callback_Aux
hs_bindgen_6d06cbdc0157cb2b =
  \funPtr0 ->
    RIP.fromFFIType (hs_bindgen_6d06cbdc0157cb2b_base (RIP.castFunPtrToFFIType funPtr0))

instance RIP.ToFunPtr Curl_malloc_callback_Aux where

  toFunPtr = hs_bindgen_3f222b199e018907

instance RIP.FromFunPtr Curl_malloc_callback_Aux where

  fromFunPtr = hs_bindgen_6d06cbdc0157cb2b

instance ( ty ~ (HsBindgen.Runtime.LibC.CSize -> IO (RIP.Ptr RIP.Void))
         ) => RIP.HasField "unwrapCurl_malloc_callback_Aux" (RIP.Ptr Curl_malloc_callback_Aux) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_malloc_callback_Aux")

instance HasCField.HasCField Curl_malloc_callback_Aux "unwrapCurl_malloc_callback_Aux" where

  type CFieldType Curl_malloc_callback_Aux "unwrapCurl_malloc_callback_Aux" =
    HsBindgen.Runtime.LibC.CSize -> IO (RIP.Ptr RIP.Void)

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @curl_malloc_callback@

    __defined at:__ @curl\/curl.h 469:17@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_malloc_callback = Curl_malloc_callback
  { unwrapCurl_malloc_callback :: RIP.FunPtr Curl_malloc_callback_Aux
  }
  deriving stock (Eq, RIP.Generic, Ord, Show)
  deriving newtype
    ( RIP.HasFFIType
    , Marshal.ReadRaw
    , Marshal.StaticSize
    , RIP.Storable
    , Marshal.WriteRaw
    )

instance ( ty ~ RIP.FunPtr Curl_malloc_callback_Aux
         ) => RIP.HasField "unwrapCurl_malloc_callback" (RIP.Ptr Curl_malloc_callback) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_malloc_callback")

instance HasCField.HasCField Curl_malloc_callback "unwrapCurl_malloc_callback" where

  type CFieldType Curl_malloc_callback "unwrapCurl_malloc_callback" =
    RIP.FunPtr Curl_malloc_callback_Aux

  offset# = \_ -> \_ -> 0

{-| Auxiliary type used by 'Curl_free_callback'

    __C declaration:__ @curl_free_callback@

    __defined at:__ @curl\/curl.h 470:16@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_free_callback_Aux = Curl_free_callback_Aux
  { unwrapCurl_free_callback_Aux :: RIP.Ptr RIP.Void -> IO ()
  }
  deriving stock (RIP.Generic)
  deriving newtype (RIP.HasFFIType)

-- __unique:__ @toCurl_free_callback_Aux@
foreign import ccall safe "wrapper" hs_bindgen_4285700076157f20_base ::
     (RIP.Ptr RIP.Void -> IO ())
  -> IO (RIP.FunPtr (RIP.Ptr RIP.Void -> IO ()))

-- __unique:__ @toCurl_free_callback_Aux@
hs_bindgen_4285700076157f20 ::
     Curl_free_callback_Aux
  -> IO (RIP.FunPtr Curl_free_callback_Aux)
hs_bindgen_4285700076157f20 =
  \fun0 ->
    fmap RIP.castFunPtrFromFFIType (hs_bindgen_4285700076157f20_base (RIP.toFFIType fun0))

-- __unique:__ @fromCurl_free_callback_Aux@
foreign import ccall safe "dynamic" hs_bindgen_68d8644a5a97a2f9_base ::
     RIP.FunPtr (RIP.Ptr RIP.Void -> IO ())
  -> RIP.Ptr RIP.Void -> IO ()

-- __unique:__ @fromCurl_free_callback_Aux@
hs_bindgen_68d8644a5a97a2f9 ::
     RIP.FunPtr Curl_free_callback_Aux
  -> Curl_free_callback_Aux
hs_bindgen_68d8644a5a97a2f9 =
  \funPtr0 ->
    RIP.fromFFIType (hs_bindgen_68d8644a5a97a2f9_base (RIP.castFunPtrToFFIType funPtr0))

instance RIP.ToFunPtr Curl_free_callback_Aux where

  toFunPtr = hs_bindgen_4285700076157f20

instance RIP.FromFunPtr Curl_free_callback_Aux where

  fromFunPtr = hs_bindgen_68d8644a5a97a2f9

instance ( ty ~ (RIP.Ptr RIP.Void -> IO ())
         ) => RIP.HasField "unwrapCurl_free_callback_Aux" (RIP.Ptr Curl_free_callback_Aux) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_free_callback_Aux")

instance HasCField.HasCField Curl_free_callback_Aux "unwrapCurl_free_callback_Aux" where

  type CFieldType Curl_free_callback_Aux "unwrapCurl_free_callback_Aux" =
    RIP.Ptr RIP.Void -> IO ()

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @curl_free_callback@

    __defined at:__ @curl\/curl.h 470:16@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_free_callback = Curl_free_callback
  { unwrapCurl_free_callback :: RIP.FunPtr Curl_free_callback_Aux
  }
  deriving stock (Eq, RIP.Generic, Ord, Show)
  deriving newtype
    ( RIP.HasFFIType
    , Marshal.ReadRaw
    , Marshal.StaticSize
    , RIP.Storable
    , Marshal.WriteRaw
    )

instance ( ty ~ RIP.FunPtr Curl_free_callback_Aux
         ) => RIP.HasField "unwrapCurl_free_callback" (RIP.Ptr Curl_free_callback) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_free_callback")

instance HasCField.HasCField Curl_free_callback "unwrapCurl_free_callback" where

  type CFieldType Curl_free_callback "unwrapCurl_free_callback" =
    RIP.FunPtr Curl_free_callback_Aux

  offset# = \_ -> \_ -> 0

{-| Auxiliary type used by 'Curl_realloc_callback'

    __C declaration:__ @curl_realloc_callback@

    __defined at:__ @curl\/curl.h 471:17@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_realloc_callback_Aux = Curl_realloc_callback_Aux
  { unwrapCurl_realloc_callback_Aux :: RIP.Ptr RIP.Void -> HsBindgen.Runtime.LibC.CSize -> IO (RIP.Ptr RIP.Void)
  }
  deriving stock (RIP.Generic)
  deriving newtype (RIP.HasFFIType)

-- __unique:__ @toCurl_realloc_callback_Aux@
foreign import ccall safe "wrapper" hs_bindgen_9393ea8fdcdf1dcc_base ::
     (RIP.Ptr RIP.Void -> RIP.Word64 -> IO (RIP.Ptr RIP.Void))
  -> IO (RIP.FunPtr (RIP.Ptr RIP.Void -> RIP.Word64 -> IO (RIP.Ptr RIP.Void)))

-- __unique:__ @toCurl_realloc_callback_Aux@
hs_bindgen_9393ea8fdcdf1dcc ::
     Curl_realloc_callback_Aux
  -> IO (RIP.FunPtr Curl_realloc_callback_Aux)
hs_bindgen_9393ea8fdcdf1dcc =
  \fun0 ->
    fmap RIP.castFunPtrFromFFIType (hs_bindgen_9393ea8fdcdf1dcc_base (RIP.toFFIType fun0))

-- __unique:__ @fromCurl_realloc_callback_Aux@
foreign import ccall safe "dynamic" hs_bindgen_10b31c6866f88b70_base ::
     RIP.FunPtr (RIP.Ptr RIP.Void -> RIP.Word64 -> IO (RIP.Ptr RIP.Void))
  -> RIP.Ptr RIP.Void -> RIP.Word64 -> IO (RIP.Ptr RIP.Void)

-- __unique:__ @fromCurl_realloc_callback_Aux@
hs_bindgen_10b31c6866f88b70 ::
     RIP.FunPtr Curl_realloc_callback_Aux
  -> Curl_realloc_callback_Aux
hs_bindgen_10b31c6866f88b70 =
  \funPtr0 ->
    RIP.fromFFIType (hs_bindgen_10b31c6866f88b70_base (RIP.castFunPtrToFFIType funPtr0))

instance RIP.ToFunPtr Curl_realloc_callback_Aux where

  toFunPtr = hs_bindgen_9393ea8fdcdf1dcc

instance RIP.FromFunPtr Curl_realloc_callback_Aux where

  fromFunPtr = hs_bindgen_10b31c6866f88b70

instance ( ty ~ (RIP.Ptr RIP.Void -> HsBindgen.Runtime.LibC.CSize -> IO (RIP.Ptr RIP.Void))
         ) => RIP.HasField "unwrapCurl_realloc_callback_Aux" (RIP.Ptr Curl_realloc_callback_Aux) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_realloc_callback_Aux")

instance HasCField.HasCField Curl_realloc_callback_Aux "unwrapCurl_realloc_callback_Aux" where

  type CFieldType Curl_realloc_callback_Aux "unwrapCurl_realloc_callback_Aux" =
    RIP.Ptr RIP.Void -> HsBindgen.Runtime.LibC.CSize -> IO (RIP.Ptr RIP.Void)

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @curl_realloc_callback@

    __defined at:__ @curl\/curl.h 471:17@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_realloc_callback = Curl_realloc_callback
  { unwrapCurl_realloc_callback :: RIP.FunPtr Curl_realloc_callback_Aux
  }
  deriving stock (Eq, RIP.Generic, Ord, Show)
  deriving newtype
    ( RIP.HasFFIType
    , Marshal.ReadRaw
    , Marshal.StaticSize
    , RIP.Storable
    , Marshal.WriteRaw
    )

instance ( ty ~ RIP.FunPtr Curl_realloc_callback_Aux
         ) => RIP.HasField "unwrapCurl_realloc_callback" (RIP.Ptr Curl_realloc_callback) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_realloc_callback")

instance HasCField.HasCField Curl_realloc_callback "unwrapCurl_realloc_callback" where

  type CFieldType Curl_realloc_callback "unwrapCurl_realloc_callback" =
    RIP.FunPtr Curl_realloc_callback_Aux

  offset# = \_ -> \_ -> 0

{-| Auxiliary type used by 'Curl_strdup_callback'

    __C declaration:__ @curl_strdup_callback@

    __defined at:__ @curl\/curl.h 472:17@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_strdup_callback_Aux = Curl_strdup_callback_Aux
  { unwrapCurl_strdup_callback_Aux :: PtrConst.PtrConst RIP.CChar -> IO (RIP.Ptr RIP.CChar)
  }
  deriving stock (RIP.Generic)
  deriving newtype (RIP.HasFFIType)

-- __unique:__ @toCurl_strdup_callback_Aux@
foreign import ccall safe "wrapper" hs_bindgen_78aa2dd59d49c1f3_base ::
     (RIP.Ptr RIP.Void -> IO (RIP.Ptr RIP.Void))
  -> IO (RIP.FunPtr (RIP.Ptr RIP.Void -> IO (RIP.Ptr RIP.Void)))

-- __unique:__ @toCurl_strdup_callback_Aux@
hs_bindgen_78aa2dd59d49c1f3 ::
     Curl_strdup_callback_Aux
  -> IO (RIP.FunPtr Curl_strdup_callback_Aux)
hs_bindgen_78aa2dd59d49c1f3 =
  \fun0 ->
    fmap RIP.castFunPtrFromFFIType (hs_bindgen_78aa2dd59d49c1f3_base (RIP.toFFIType fun0))

-- __unique:__ @fromCurl_strdup_callback_Aux@
foreign import ccall safe "dynamic" hs_bindgen_1c3a938c65cb747d_base ::
     RIP.FunPtr (RIP.Ptr RIP.Void -> IO (RIP.Ptr RIP.Void))
  -> RIP.Ptr RIP.Void -> IO (RIP.Ptr RIP.Void)

-- __unique:__ @fromCurl_strdup_callback_Aux@
hs_bindgen_1c3a938c65cb747d ::
     RIP.FunPtr Curl_strdup_callback_Aux
  -> Curl_strdup_callback_Aux
hs_bindgen_1c3a938c65cb747d =
  \funPtr0 ->
    RIP.fromFFIType (hs_bindgen_1c3a938c65cb747d_base (RIP.castFunPtrToFFIType funPtr0))

instance RIP.ToFunPtr Curl_strdup_callback_Aux where

  toFunPtr = hs_bindgen_78aa2dd59d49c1f3

instance RIP.FromFunPtr Curl_strdup_callback_Aux where

  fromFunPtr = hs_bindgen_1c3a938c65cb747d

instance ( ty ~ (PtrConst.PtrConst RIP.CChar -> IO (RIP.Ptr RIP.CChar))
         ) => RIP.HasField "unwrapCurl_strdup_callback_Aux" (RIP.Ptr Curl_strdup_callback_Aux) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_strdup_callback_Aux")

instance HasCField.HasCField Curl_strdup_callback_Aux "unwrapCurl_strdup_callback_Aux" where

  type CFieldType Curl_strdup_callback_Aux "unwrapCurl_strdup_callback_Aux" =
    PtrConst.PtrConst RIP.CChar -> IO (RIP.Ptr RIP.CChar)

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @curl_strdup_callback@

    __defined at:__ @curl\/curl.h 472:17@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_strdup_callback = Curl_strdup_callback
  { unwrapCurl_strdup_callback :: RIP.FunPtr Curl_strdup_callback_Aux
  }
  deriving stock (Eq, RIP.Generic, Ord, Show)
  deriving newtype
    ( RIP.HasFFIType
    , Marshal.ReadRaw
    , Marshal.StaticSize
    , RIP.Storable
    , Marshal.WriteRaw
    )

instance ( ty ~ RIP.FunPtr Curl_strdup_callback_Aux
         ) => RIP.HasField "unwrapCurl_strdup_callback" (RIP.Ptr Curl_strdup_callback) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_strdup_callback")

instance HasCField.HasCField Curl_strdup_callback "unwrapCurl_strdup_callback" where

  type CFieldType Curl_strdup_callback "unwrapCurl_strdup_callback" =
    RIP.FunPtr Curl_strdup_callback_Aux

  offset# = \_ -> \_ -> 0

{-| Auxiliary type used by 'Curl_calloc_callback'

    __C declaration:__ @curl_calloc_callback@

    __defined at:__ @curl\/curl.h 473:17@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_calloc_callback_Aux = Curl_calloc_callback_Aux
  { unwrapCurl_calloc_callback_Aux :: HsBindgen.Runtime.LibC.CSize -> HsBindgen.Runtime.LibC.CSize -> IO (RIP.Ptr RIP.Void)
  }
  deriving stock (RIP.Generic)
  deriving newtype (RIP.HasFFIType)

-- __unique:__ @toCurl_calloc_callback_Aux@
foreign import ccall safe "wrapper" hs_bindgen_6bc5a2e99b26a23b_base ::
     (RIP.Word64 -> RIP.Word64 -> IO (RIP.Ptr RIP.Void))
  -> IO (RIP.FunPtr (RIP.Word64 -> RIP.Word64 -> IO (RIP.Ptr RIP.Void)))

-- __unique:__ @toCurl_calloc_callback_Aux@
hs_bindgen_6bc5a2e99b26a23b ::
     Curl_calloc_callback_Aux
  -> IO (RIP.FunPtr Curl_calloc_callback_Aux)
hs_bindgen_6bc5a2e99b26a23b =
  \fun0 ->
    fmap RIP.castFunPtrFromFFIType (hs_bindgen_6bc5a2e99b26a23b_base (RIP.toFFIType fun0))

-- __unique:__ @fromCurl_calloc_callback_Aux@
foreign import ccall safe "dynamic" hs_bindgen_107d9d58697433a8_base ::
     RIP.FunPtr (RIP.Word64 -> RIP.Word64 -> IO (RIP.Ptr RIP.Void))
  -> RIP.Word64 -> RIP.Word64 -> IO (RIP.Ptr RIP.Void)

-- __unique:__ @fromCurl_calloc_callback_Aux@
hs_bindgen_107d9d58697433a8 ::
     RIP.FunPtr Curl_calloc_callback_Aux
  -> Curl_calloc_callback_Aux
hs_bindgen_107d9d58697433a8 =
  \funPtr0 ->
    RIP.fromFFIType (hs_bindgen_107d9d58697433a8_base (RIP.castFunPtrToFFIType funPtr0))

instance RIP.ToFunPtr Curl_calloc_callback_Aux where

  toFunPtr = hs_bindgen_6bc5a2e99b26a23b

instance RIP.FromFunPtr Curl_calloc_callback_Aux where

  fromFunPtr = hs_bindgen_107d9d58697433a8

instance ( ty ~ (HsBindgen.Runtime.LibC.CSize -> HsBindgen.Runtime.LibC.CSize -> IO (RIP.Ptr RIP.Void))
         ) => RIP.HasField "unwrapCurl_calloc_callback_Aux" (RIP.Ptr Curl_calloc_callback_Aux) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_calloc_callback_Aux")

instance HasCField.HasCField Curl_calloc_callback_Aux "unwrapCurl_calloc_callback_Aux" where

  type CFieldType Curl_calloc_callback_Aux "unwrapCurl_calloc_callback_Aux" =
    HsBindgen.Runtime.LibC.CSize -> HsBindgen.Runtime.LibC.CSize -> IO (RIP.Ptr RIP.Void)

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @curl_calloc_callback@

    __defined at:__ @curl\/curl.h 473:17@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_calloc_callback = Curl_calloc_callback
  { unwrapCurl_calloc_callback :: RIP.FunPtr Curl_calloc_callback_Aux
  }
  deriving stock (Eq, RIP.Generic, Ord, Show)
  deriving newtype
    ( RIP.HasFFIType
    , Marshal.ReadRaw
    , Marshal.StaticSize
    , RIP.Storable
    , Marshal.WriteRaw
    )

instance ( ty ~ RIP.FunPtr Curl_calloc_callback_Aux
         ) => RIP.HasField "unwrapCurl_calloc_callback" (RIP.Ptr Curl_calloc_callback) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_calloc_callback")

instance HasCField.HasCField Curl_calloc_callback "unwrapCurl_calloc_callback" where

  type CFieldType Curl_calloc_callback "unwrapCurl_calloc_callback" =
    RIP.FunPtr Curl_calloc_callback_Aux

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @enum curl_infotype@

    __defined at:__ @curl\/curl.h 479:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_infotype = Curl_infotype
  { unwrapCurl_infotype :: RIP.CUInt
  }
  deriving stock (Eq, RIP.Generic, Ord)
  deriving newtype (RIP.HasFFIType)

instance Marshal.StaticSize Curl_infotype where

  staticSizeOf = \_ -> (4 :: Int)

  staticAlignment = \_ -> (4 :: Int)

instance Marshal.ReadRaw Curl_infotype where

  readRaw =
    \ptr0 ->
          pure Curl_infotype
      <*> Marshal.readRawByteOff ptr0 (0 :: Int)

instance Marshal.WriteRaw Curl_infotype where

  writeRaw =
    \ptr0 ->
      \s1 ->
        case s1 of
          Curl_infotype unwrapCurl_infotype2 ->
            Marshal.writeRawByteOff ptr0 (0 :: Int) unwrapCurl_infotype2

deriving via Marshal.EquivStorable Curl_infotype instance RIP.Storable Curl_infotype

deriving via RIP.CUInt instance RIP.Prim Curl_infotype

instance CEnum.CEnum Curl_infotype where

  type CEnumZ Curl_infotype = RIP.CUInt

  toCEnum = Curl_infotype

  fromCEnum = RIP.getField @"unwrapCurl_infotype"

  declaredValues =
    \_ ->
      CEnum.declaredValuesFromList [ (0, RIP.singleton "CURLINFO_TEXT")
                                   , (1, RIP.singleton "CURLINFO_HEADER_IN")
                                   , (2, RIP.singleton "CURLINFO_HEADER_OUT")
                                   , (3, RIP.singleton "CURLINFO_DATA_IN")
                                   , (4, RIP.singleton "CURLINFO_DATA_OUT")
                                   , (5, RIP.singleton "CURLINFO_SSL_DATA_IN")
                                   , (6, RIP.singleton "CURLINFO_SSL_DATA_OUT")
                                   , (7, RIP.singleton "CURLINFO_END")
                                   ]

  showsUndeclared =
    CEnum.showsWrappedUndeclared "Curl_infotype"

  readPrecUndeclared =
    CEnum.readPrecWrappedUndeclared "Curl_infotype"

  isDeclared = CEnum.seqIsDeclared

  mkDeclared = CEnum.seqMkDeclared

instance CEnum.SequentialCEnum Curl_infotype where

  minDeclaredValue = CURLINFO_TEXT

  maxDeclaredValue = CURLINFO_END

instance Show Curl_infotype where

  showsPrec = CEnum.shows

instance Read Curl_infotype where

  readPrec = CEnum.readPrec

  readList = RIP.readListDefault

  readListPrec = RIP.readListPrecDefault

instance ( ty ~ RIP.CUInt
         ) => RIP.HasField "unwrapCurl_infotype" (RIP.Ptr Curl_infotype) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_infotype")

instance HasCField.HasCField Curl_infotype "unwrapCurl_infotype" where

  type CFieldType Curl_infotype "unwrapCurl_infotype" =
    RIP.CUInt

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @CURLINFO_TEXT@

    __defined at:__ @curl\/curl.h 480:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_TEXT :: Curl_infotype
pattern CURLINFO_TEXT = Curl_infotype 0

{-| __C declaration:__ @CURLINFO_HEADER_IN@

    __defined at:__ @curl\/curl.h 481:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_HEADER_IN :: Curl_infotype
pattern CURLINFO_HEADER_IN = Curl_infotype 1

{-| __C declaration:__ @CURLINFO_HEADER_OUT@

    __defined at:__ @curl\/curl.h 482:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_HEADER_OUT :: Curl_infotype
pattern CURLINFO_HEADER_OUT = Curl_infotype 2

{-| __C declaration:__ @CURLINFO_DATA_IN@

    __defined at:__ @curl\/curl.h 483:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_DATA_IN :: Curl_infotype
pattern CURLINFO_DATA_IN = Curl_infotype 3

{-| __C declaration:__ @CURLINFO_DATA_OUT@

    __defined at:__ @curl\/curl.h 484:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_DATA_OUT :: Curl_infotype
pattern CURLINFO_DATA_OUT = Curl_infotype 4

{-| __C declaration:__ @CURLINFO_SSL_DATA_IN@

    __defined at:__ @curl\/curl.h 485:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_SSL_DATA_IN :: Curl_infotype
pattern CURLINFO_SSL_DATA_IN = Curl_infotype 5

{-| __C declaration:__ @CURLINFO_SSL_DATA_OUT@

    __defined at:__ @curl\/curl.h 486:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_SSL_DATA_OUT :: Curl_infotype
pattern CURLINFO_SSL_DATA_OUT = Curl_infotype 6

{-| __C declaration:__ @CURLINFO_END@

    __defined at:__ @curl\/curl.h 487:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_END :: Curl_infotype
pattern CURLINFO_END = Curl_infotype 7

{-| __C declaration:__ @macro CURL_PREREQFUNC_OK@

    __defined at:__ @curl\/curl.h 506:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_PREREQFUNC_OK :: RIP.CInt
cURL_PREREQFUNC_OK = (0 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_PREREQFUNC_ABORT@

    __defined at:__ @curl\/curl.h 509:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_PREREQFUNC_ABORT :: RIP.CInt
cURL_PREREQFUNC_ABORT = (1 :: RIP.CInt)

{-| __C declaration:__ @macro CURLE_ALREADY_COMPLETE@

    __defined at:__ @curl\/curl.h 722:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLE_ALREADY_COMPLETE :: RIP.CInt
cURLE_ALREADY_COMPLETE = (99999 :: RIP.CInt)

{-| __C declaration:__ @macro CURLOPT_OBSOLETE40@

    __defined at:__ @curl\/curl.h 734:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLOPT_OBSOLETE40 :: RIP.CInt
cURLOPT_OBSOLETE40 = (9999 :: RIP.CInt)

{-| __C declaration:__ @macro CURLOPT_WRITEINFO@

    __defined at:__ @curl\/curl.h 731:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLOPT_WRITEINFO :: RIP.CInt
cURLOPT_WRITEINFO = cURLOPT_OBSOLETE40

{-| __C declaration:__ @macro CURLOPT_OBSOLETE72@

    __defined at:__ @curl\/curl.h 733:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLOPT_OBSOLETE72 :: RIP.CInt
cURLOPT_OBSOLETE72 = (9999 :: RIP.CInt)

{-| __C declaration:__ @macro CURLOPT_CLOSEPOLICY@

    __defined at:__ @curl\/curl.h 732:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLOPT_CLOSEPOLICY :: RIP.CInt
cURLOPT_CLOSEPOLICY = cURLOPT_OBSOLETE72

{-| __C declaration:__ @enum CURLproxycode@

    __defined at:__ @curl\/curl.h 742:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype CURLproxycode = CURLproxycode
  { unwrapCURLproxycode :: RIP.CUInt
  }
  deriving stock (Eq, RIP.Generic, Ord)
  deriving newtype (RIP.HasFFIType)

instance Marshal.StaticSize CURLproxycode where

  staticSizeOf = \_ -> (4 :: Int)

  staticAlignment = \_ -> (4 :: Int)

instance Marshal.ReadRaw CURLproxycode where

  readRaw =
    \ptr0 ->
          pure CURLproxycode
      <*> Marshal.readRawByteOff ptr0 (0 :: Int)

instance Marshal.WriteRaw CURLproxycode where

  writeRaw =
    \ptr0 ->
      \s1 ->
        case s1 of
          CURLproxycode unwrapCURLproxycode2 ->
            Marshal.writeRawByteOff ptr0 (0 :: Int) unwrapCURLproxycode2

deriving via Marshal.EquivStorable CURLproxycode instance RIP.Storable CURLproxycode

deriving via RIP.CUInt instance RIP.Prim CURLproxycode

instance CEnum.CEnum CURLproxycode where

  type CEnumZ CURLproxycode = RIP.CUInt

  toCEnum = CURLproxycode

  fromCEnum = RIP.getField @"unwrapCURLproxycode"

  declaredValues =
    \_ ->
      CEnum.declaredValuesFromList [ (0, RIP.singleton "CURLPX_OK")
                                   , (1, RIP.singleton "CURLPX_BAD_ADDRESS_TYPE")
                                   , (2, RIP.singleton "CURLPX_BAD_VERSION")
                                   , (3, RIP.singleton "CURLPX_CLOSED")
                                   , (4, RIP.singleton "CURLPX_GSSAPI")
                                   , (5, RIP.singleton "CURLPX_GSSAPI_PERMSG")
                                   , (6, RIP.singleton "CURLPX_GSSAPI_PROTECTION")
                                   , (7, RIP.singleton "CURLPX_IDENTD")
                                   , (8, RIP.singleton "CURLPX_IDENTD_DIFFER")
                                   , (9, RIP.singleton "CURLPX_LONG_HOSTNAME")
                                   , (10, RIP.singleton "CURLPX_LONG_PASSWD")
                                   , (11, RIP.singleton "CURLPX_LONG_USER")
                                   , (12, RIP.singleton "CURLPX_NO_AUTH")
                                   , (13, RIP.singleton "CURLPX_RECV_ADDRESS")
                                   , (14, RIP.singleton "CURLPX_RECV_AUTH")
                                   , (15, RIP.singleton "CURLPX_RECV_CONNECT")
                                   , (16, RIP.singleton "CURLPX_RECV_REQACK")
                                   , (17, RIP.singleton "CURLPX_REPLY_ADDRESS_TYPE_NOT_SUPPORTED")
                                   , (18, RIP.singleton "CURLPX_REPLY_COMMAND_NOT_SUPPORTED")
                                   , (19, RIP.singleton "CURLPX_REPLY_CONNECTION_REFUSED")
                                   , (20, RIP.singleton "CURLPX_REPLY_GENERAL_SERVER_FAILURE")
                                   , (21, RIP.singleton "CURLPX_REPLY_HOST_UNREACHABLE")
                                   , (22, RIP.singleton "CURLPX_REPLY_NETWORK_UNREACHABLE")
                                   , (23, RIP.singleton "CURLPX_REPLY_NOT_ALLOWED")
                                   , (24, RIP.singleton "CURLPX_REPLY_TTL_EXPIRED")
                                   , (25, RIP.singleton "CURLPX_REPLY_UNASSIGNED")
                                   , (26, RIP.singleton "CURLPX_REQUEST_FAILED")
                                   , (27, RIP.singleton "CURLPX_RESOLVE_HOST")
                                   , (28, RIP.singleton "CURLPX_SEND_AUTH")
                                   , (29, RIP.singleton "CURLPX_SEND_CONNECT")
                                   , (30, RIP.singleton "CURLPX_SEND_REQUEST")
                                   , (31, RIP.singleton "CURLPX_UNKNOWN_FAIL")
                                   , (32, RIP.singleton "CURLPX_UNKNOWN_MODE")
                                   , (33, RIP.singleton "CURLPX_USER_REJECTED")
                                   , (34, RIP.singleton "CURLPX_LAST")
                                   ]

  showsUndeclared =
    CEnum.showsWrappedUndeclared "CURLproxycode"

  readPrecUndeclared =
    CEnum.readPrecWrappedUndeclared "CURLproxycode"

  isDeclared = CEnum.seqIsDeclared

  mkDeclared = CEnum.seqMkDeclared

instance CEnum.SequentialCEnum CURLproxycode where

  minDeclaredValue = CURLPX_OK

  maxDeclaredValue = CURLPX_LAST

instance Show CURLproxycode where

  showsPrec = CEnum.shows

instance Read CURLproxycode where

  readPrec = CEnum.readPrec

  readList = RIP.readListDefault

  readListPrec = RIP.readListPrecDefault

instance ( ty ~ RIP.CUInt
         ) => RIP.HasField "unwrapCURLproxycode" (RIP.Ptr CURLproxycode) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCURLproxycode")

instance HasCField.HasCField CURLproxycode "unwrapCURLproxycode" where

  type CFieldType CURLproxycode "unwrapCURLproxycode" =
    RIP.CUInt

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @CURLPX_OK@

    __defined at:__ @curl\/curl.h 743:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLPX_OK :: CURLproxycode
pattern CURLPX_OK = CURLproxycode 0

{-| __C declaration:__ @CURLPX_BAD_ADDRESS_TYPE@

    __defined at:__ @curl\/curl.h 744:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLPX_BAD_ADDRESS_TYPE :: CURLproxycode
pattern CURLPX_BAD_ADDRESS_TYPE = CURLproxycode 1

{-| __C declaration:__ @CURLPX_BAD_VERSION@

    __defined at:__ @curl\/curl.h 745:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLPX_BAD_VERSION :: CURLproxycode
pattern CURLPX_BAD_VERSION = CURLproxycode 2

{-| __C declaration:__ @CURLPX_CLOSED@

    __defined at:__ @curl\/curl.h 746:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLPX_CLOSED :: CURLproxycode
pattern CURLPX_CLOSED = CURLproxycode 3

{-| __C declaration:__ @CURLPX_GSSAPI@

    __defined at:__ @curl\/curl.h 747:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLPX_GSSAPI :: CURLproxycode
pattern CURLPX_GSSAPI = CURLproxycode 4

{-| __C declaration:__ @CURLPX_GSSAPI_PERMSG@

    __defined at:__ @curl\/curl.h 748:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLPX_GSSAPI_PERMSG :: CURLproxycode
pattern CURLPX_GSSAPI_PERMSG = CURLproxycode 5

{-| __C declaration:__ @CURLPX_GSSAPI_PROTECTION@

    __defined at:__ @curl\/curl.h 749:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLPX_GSSAPI_PROTECTION :: CURLproxycode
pattern CURLPX_GSSAPI_PROTECTION = CURLproxycode 6

{-| __C declaration:__ @CURLPX_IDENTD@

    __defined at:__ @curl\/curl.h 750:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLPX_IDENTD :: CURLproxycode
pattern CURLPX_IDENTD = CURLproxycode 7

{-| __C declaration:__ @CURLPX_IDENTD_DIFFER@

    __defined at:__ @curl\/curl.h 751:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLPX_IDENTD_DIFFER :: CURLproxycode
pattern CURLPX_IDENTD_DIFFER = CURLproxycode 8

{-| __C declaration:__ @CURLPX_LONG_HOSTNAME@

    __defined at:__ @curl\/curl.h 752:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLPX_LONG_HOSTNAME :: CURLproxycode
pattern CURLPX_LONG_HOSTNAME = CURLproxycode 9

{-| __C declaration:__ @CURLPX_LONG_PASSWD@

    __defined at:__ @curl\/curl.h 753:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLPX_LONG_PASSWD :: CURLproxycode
pattern CURLPX_LONG_PASSWD = CURLproxycode 10

{-| __C declaration:__ @CURLPX_LONG_USER@

    __defined at:__ @curl\/curl.h 754:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLPX_LONG_USER :: CURLproxycode
pattern CURLPX_LONG_USER = CURLproxycode 11

{-| __C declaration:__ @CURLPX_NO_AUTH@

    __defined at:__ @curl\/curl.h 755:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLPX_NO_AUTH :: CURLproxycode
pattern CURLPX_NO_AUTH = CURLproxycode 12

{-| __C declaration:__ @CURLPX_RECV_ADDRESS@

    __defined at:__ @curl\/curl.h 756:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLPX_RECV_ADDRESS :: CURLproxycode
pattern CURLPX_RECV_ADDRESS = CURLproxycode 13

{-| __C declaration:__ @CURLPX_RECV_AUTH@

    __defined at:__ @curl\/curl.h 757:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLPX_RECV_AUTH :: CURLproxycode
pattern CURLPX_RECV_AUTH = CURLproxycode 14

{-| __C declaration:__ @CURLPX_RECV_CONNECT@

    __defined at:__ @curl\/curl.h 758:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLPX_RECV_CONNECT :: CURLproxycode
pattern CURLPX_RECV_CONNECT = CURLproxycode 15

{-| __C declaration:__ @CURLPX_RECV_REQACK@

    __defined at:__ @curl\/curl.h 759:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLPX_RECV_REQACK :: CURLproxycode
pattern CURLPX_RECV_REQACK = CURLproxycode 16

{-| __C declaration:__ @CURLPX_REPLY_ADDRESS_TYPE_NOT_SUPPORTED@

    __defined at:__ @curl\/curl.h 760:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLPX_REPLY_ADDRESS_TYPE_NOT_SUPPORTED :: CURLproxycode
pattern CURLPX_REPLY_ADDRESS_TYPE_NOT_SUPPORTED = CURLproxycode 17

{-| __C declaration:__ @CURLPX_REPLY_COMMAND_NOT_SUPPORTED@

    __defined at:__ @curl\/curl.h 761:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLPX_REPLY_COMMAND_NOT_SUPPORTED :: CURLproxycode
pattern CURLPX_REPLY_COMMAND_NOT_SUPPORTED = CURLproxycode 18

{-| __C declaration:__ @CURLPX_REPLY_CONNECTION_REFUSED@

    __defined at:__ @curl\/curl.h 762:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLPX_REPLY_CONNECTION_REFUSED :: CURLproxycode
pattern CURLPX_REPLY_CONNECTION_REFUSED = CURLproxycode 19

{-| __C declaration:__ @CURLPX_REPLY_GENERAL_SERVER_FAILURE@

    __defined at:__ @curl\/curl.h 763:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLPX_REPLY_GENERAL_SERVER_FAILURE :: CURLproxycode
pattern CURLPX_REPLY_GENERAL_SERVER_FAILURE = CURLproxycode 20

{-| __C declaration:__ @CURLPX_REPLY_HOST_UNREACHABLE@

    __defined at:__ @curl\/curl.h 764:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLPX_REPLY_HOST_UNREACHABLE :: CURLproxycode
pattern CURLPX_REPLY_HOST_UNREACHABLE = CURLproxycode 21

{-| __C declaration:__ @CURLPX_REPLY_NETWORK_UNREACHABLE@

    __defined at:__ @curl\/curl.h 765:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLPX_REPLY_NETWORK_UNREACHABLE :: CURLproxycode
pattern CURLPX_REPLY_NETWORK_UNREACHABLE = CURLproxycode 22

{-| __C declaration:__ @CURLPX_REPLY_NOT_ALLOWED@

    __defined at:__ @curl\/curl.h 766:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLPX_REPLY_NOT_ALLOWED :: CURLproxycode
pattern CURLPX_REPLY_NOT_ALLOWED = CURLproxycode 23

{-| __C declaration:__ @CURLPX_REPLY_TTL_EXPIRED@

    __defined at:__ @curl\/curl.h 767:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLPX_REPLY_TTL_EXPIRED :: CURLproxycode
pattern CURLPX_REPLY_TTL_EXPIRED = CURLproxycode 24

{-| __C declaration:__ @CURLPX_REPLY_UNASSIGNED@

    __defined at:__ @curl\/curl.h 768:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLPX_REPLY_UNASSIGNED :: CURLproxycode
pattern CURLPX_REPLY_UNASSIGNED = CURLproxycode 25

{-| __C declaration:__ @CURLPX_REQUEST_FAILED@

    __defined at:__ @curl\/curl.h 769:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLPX_REQUEST_FAILED :: CURLproxycode
pattern CURLPX_REQUEST_FAILED = CURLproxycode 26

{-| __C declaration:__ @CURLPX_RESOLVE_HOST@

    __defined at:__ @curl\/curl.h 770:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLPX_RESOLVE_HOST :: CURLproxycode
pattern CURLPX_RESOLVE_HOST = CURLproxycode 27

{-| __C declaration:__ @CURLPX_SEND_AUTH@

    __defined at:__ @curl\/curl.h 771:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLPX_SEND_AUTH :: CURLproxycode
pattern CURLPX_SEND_AUTH = CURLproxycode 28

{-| __C declaration:__ @CURLPX_SEND_CONNECT@

    __defined at:__ @curl\/curl.h 772:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLPX_SEND_CONNECT :: CURLproxycode
pattern CURLPX_SEND_CONNECT = CURLproxycode 29

{-| __C declaration:__ @CURLPX_SEND_REQUEST@

    __defined at:__ @curl\/curl.h 773:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLPX_SEND_REQUEST :: CURLproxycode
pattern CURLPX_SEND_REQUEST = CURLproxycode 30

{-| __C declaration:__ @CURLPX_UNKNOWN_FAIL@

    __defined at:__ @curl\/curl.h 774:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLPX_UNKNOWN_FAIL :: CURLproxycode
pattern CURLPX_UNKNOWN_FAIL = CURLproxycode 31

{-| __C declaration:__ @CURLPX_UNKNOWN_MODE@

    __defined at:__ @curl\/curl.h 775:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLPX_UNKNOWN_MODE :: CURLproxycode
pattern CURLPX_UNKNOWN_MODE = CURLproxycode 32

{-| __C declaration:__ @CURLPX_USER_REJECTED@

    __defined at:__ @curl\/curl.h 776:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLPX_USER_REJECTED :: CURLproxycode
pattern CURLPX_USER_REJECTED = CURLproxycode 33

{-| __C declaration:__ @CURLPX_LAST@

    __defined at:__ @curl\/curl.h 777:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLPX_LAST :: CURLproxycode
pattern CURLPX_LAST = CURLproxycode 34

{-| __C declaration:__ @macro CURLPROXY_HTTP@

    __defined at:__ @curl\/curl.h 790:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLPROXY_HTTP :: RIP.CLong
cURLPROXY_HTTP = (0 :: RIP.CLong)

{-| __C declaration:__ @macro CURLPROXY_HTTP_1_0@

    __defined at:__ @curl\/curl.h 792:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLPROXY_HTTP_1_0 :: RIP.CLong
cURLPROXY_HTTP_1_0 = (1 :: RIP.CLong)

{-| __C declaration:__ @macro CURLPROXY_HTTPS@

    __defined at:__ @curl\/curl.h 794:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLPROXY_HTTPS :: RIP.CLong
cURLPROXY_HTTPS = (2 :: RIP.CLong)

{-| __C declaration:__ @macro CURLPROXY_HTTPS2@

    __defined at:__ @curl\/curl.h 796:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLPROXY_HTTPS2 :: RIP.CLong
cURLPROXY_HTTPS2 = (3 :: RIP.CLong)

{-| __C declaration:__ @macro CURLPROXY_SOCKS4@

    __defined at:__ @curl\/curl.h 798:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLPROXY_SOCKS4 :: RIP.CLong
cURLPROXY_SOCKS4 = (4 :: RIP.CLong)

{-| __C declaration:__ @macro CURLPROXY_SOCKS5@

    __defined at:__ @curl\/curl.h 800:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLPROXY_SOCKS5 :: RIP.CLong
cURLPROXY_SOCKS5 = (5 :: RIP.CLong)

{-| __C declaration:__ @macro CURLPROXY_SOCKS4A@

    __defined at:__ @curl\/curl.h 801:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLPROXY_SOCKS4A :: RIP.CLong
cURLPROXY_SOCKS4A = (6 :: RIP.CLong)

{-| __C declaration:__ @macro CURLPROXY_SOCKS5_HOSTNAME@

    __defined at:__ @curl\/curl.h 802:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLPROXY_SOCKS5_HOSTNAME :: RIP.CLong
cURLPROXY_SOCKS5_HOSTNAME = (7 :: RIP.CLong)

{-| __C declaration:__ @enum curl_proxytype@

    __defined at:__ @curl\/curl.h 806:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_proxytype = Curl_proxytype
  { unwrapCurl_proxytype :: RIP.CUInt
  }
  deriving stock (Eq, RIP.Generic, Ord)
  deriving newtype (RIP.HasFFIType)

instance Marshal.StaticSize Curl_proxytype where

  staticSizeOf = \_ -> (4 :: Int)

  staticAlignment = \_ -> (4 :: Int)

instance Marshal.ReadRaw Curl_proxytype where

  readRaw =
    \ptr0 ->
          pure Curl_proxytype
      <*> Marshal.readRawByteOff ptr0 (0 :: Int)

instance Marshal.WriteRaw Curl_proxytype where

  writeRaw =
    \ptr0 ->
      \s1 ->
        case s1 of
          Curl_proxytype unwrapCurl_proxytype2 ->
            Marshal.writeRawByteOff ptr0 (0 :: Int) unwrapCurl_proxytype2

deriving via Marshal.EquivStorable Curl_proxytype instance RIP.Storable Curl_proxytype

deriving via RIP.CUInt instance RIP.Prim Curl_proxytype

instance CEnum.CEnum Curl_proxytype where

  type CEnumZ Curl_proxytype = RIP.CUInt

  toCEnum = Curl_proxytype

  fromCEnum = RIP.getField @"unwrapCurl_proxytype"

  declaredValues =
    \_ ->
      CEnum.declaredValuesFromList [(8, RIP.singleton "CURLPROXY_LAST")]

  showsUndeclared =
    CEnum.showsWrappedUndeclared "Curl_proxytype"

  readPrecUndeclared =
    CEnum.readPrecWrappedUndeclared "Curl_proxytype"

  isDeclared = CEnum.seqIsDeclared

  mkDeclared = CEnum.seqMkDeclared

instance CEnum.SequentialCEnum Curl_proxytype where

  minDeclaredValue = CURLPROXY_LAST

  maxDeclaredValue = CURLPROXY_LAST

instance Show Curl_proxytype where

  showsPrec = CEnum.shows

instance Read Curl_proxytype where

  readPrec = CEnum.readPrec

  readList = RIP.readListDefault

  readListPrec = RIP.readListPrecDefault

instance ( ty ~ RIP.CUInt
         ) => RIP.HasField "unwrapCurl_proxytype" (RIP.Ptr Curl_proxytype) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_proxytype")

instance HasCField.HasCField Curl_proxytype "unwrapCurl_proxytype" where

  type CFieldType Curl_proxytype "unwrapCurl_proxytype" =
    RIP.CUInt

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @CURLPROXY_LAST@

    __defined at:__ @curl\/curl.h 807:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLPROXY_LAST :: Curl_proxytype
pattern CURLPROXY_LAST = Curl_proxytype 8

{-| __C declaration:__ @macro CURLSSH_AUTH_NONE@

    __defined at:__ @curl\/curl.h 852:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLSSH_AUTH_NONE :: RIP.CLong
cURLSSH_AUTH_NONE = (0 :: RIP.CLong)

{-| __C declaration:__ @macro CURLSSH_AUTH_PUBLICKEY@

    __defined at:__ @curl\/curl.h 853:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLSSH_AUTH_PUBLICKEY :: RIP.CLong
cURLSSH_AUTH_PUBLICKEY =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CLong) (0 :: RIP.CInt)

{-| __C declaration:__ @macro CURLSSH_AUTH_PASSWORD@

    __defined at:__ @curl\/curl.h 854:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLSSH_AUTH_PASSWORD :: RIP.CLong
cURLSSH_AUTH_PASSWORD =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CLong) (1 :: RIP.CInt)

{-| __C declaration:__ @macro CURLSSH_AUTH_HOST@

    __defined at:__ @curl\/curl.h 855:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLSSH_AUTH_HOST :: RIP.CLong
cURLSSH_AUTH_HOST =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CLong) (2 :: RIP.CInt)

{-| __C declaration:__ @macro CURLSSH_AUTH_KEYBOARD@

    __defined at:__ @curl\/curl.h 856:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLSSH_AUTH_KEYBOARD :: RIP.CLong
cURLSSH_AUTH_KEYBOARD =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CLong) (3 :: RIP.CInt)

{-| __C declaration:__ @macro CURLSSH_AUTH_AGENT@

    __defined at:__ @curl\/curl.h 857:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLSSH_AUTH_AGENT :: RIP.CLong
cURLSSH_AUTH_AGENT =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CLong) (4 :: RIP.CInt)

{-| __C declaration:__ @macro CURLSSH_AUTH_GSSAPI@

    __defined at:__ @curl\/curl.h 858:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLSSH_AUTH_GSSAPI :: RIP.CLong
cURLSSH_AUTH_GSSAPI =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CLong) (5 :: RIP.CInt)

{-| __C declaration:__ @macro CURLGSSAPI_DELEGATION_NONE@

    __defined at:__ @curl\/curl.h 861:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLGSSAPI_DELEGATION_NONE :: RIP.CLong
cURLGSSAPI_DELEGATION_NONE = (0 :: RIP.CLong)

{-| __C declaration:__ @macro CURLGSSAPI_DELEGATION_POLICY_FLAG@

    __defined at:__ @curl\/curl.h 862:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLGSSAPI_DELEGATION_POLICY_FLAG :: RIP.CLong
cURLGSSAPI_DELEGATION_POLICY_FLAG =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CLong) (0 :: RIP.CInt)

{-| __C declaration:__ @macro CURLGSSAPI_DELEGATION_FLAG@

    __defined at:__ @curl\/curl.h 863:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLGSSAPI_DELEGATION_FLAG :: RIP.CLong
cURLGSSAPI_DELEGATION_FLAG =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CLong) (1 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_ERROR_SIZE@

    __defined at:__ @curl\/curl.h 865:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_ERROR_SIZE :: RIP.CInt
cURL_ERROR_SIZE = (256 :: RIP.CInt)

{-| __C declaration:__ @enum curl_khtype@

    __defined at:__ @curl\/curl.h 867:6@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_khtype = Curl_khtype
  { unwrapCurl_khtype :: RIP.CUInt
  }
  deriving stock (Eq, RIP.Generic, Ord)
  deriving newtype (RIP.HasFFIType)

instance Marshal.StaticSize Curl_khtype where

  staticSizeOf = \_ -> (4 :: Int)

  staticAlignment = \_ -> (4 :: Int)

instance Marshal.ReadRaw Curl_khtype where

  readRaw =
    \ptr0 ->
          pure Curl_khtype
      <*> Marshal.readRawByteOff ptr0 (0 :: Int)

instance Marshal.WriteRaw Curl_khtype where

  writeRaw =
    \ptr0 ->
      \s1 ->
        case s1 of
          Curl_khtype unwrapCurl_khtype2 ->
            Marshal.writeRawByteOff ptr0 (0 :: Int) unwrapCurl_khtype2

deriving via Marshal.EquivStorable Curl_khtype instance RIP.Storable Curl_khtype

deriving via RIP.CUInt instance RIP.Prim Curl_khtype

instance CEnum.CEnum Curl_khtype where

  type CEnumZ Curl_khtype = RIP.CUInt

  toCEnum = Curl_khtype

  fromCEnum = RIP.getField @"unwrapCurl_khtype"

  declaredValues =
    \_ ->
      CEnum.declaredValuesFromList [ (0, RIP.singleton "CURLKHTYPE_UNKNOWN")
                                   , (1, RIP.singleton "CURLKHTYPE_RSA1")
                                   , (2, RIP.singleton "CURLKHTYPE_RSA")
                                   , (3, RIP.singleton "CURLKHTYPE_DSS")
                                   , (4, RIP.singleton "CURLKHTYPE_ECDSA")
                                   , (5, RIP.singleton "CURLKHTYPE_ED25519")
                                   ]

  showsUndeclared =
    CEnum.showsWrappedUndeclared "Curl_khtype"

  readPrecUndeclared =
    CEnum.readPrecWrappedUndeclared "Curl_khtype"

  isDeclared = CEnum.seqIsDeclared

  mkDeclared = CEnum.seqMkDeclared

instance CEnum.SequentialCEnum Curl_khtype where

  minDeclaredValue = CURLKHTYPE_UNKNOWN

  maxDeclaredValue = CURLKHTYPE_ED25519

instance Show Curl_khtype where

  showsPrec = CEnum.shows

instance Read Curl_khtype where

  readPrec = CEnum.readPrec

  readList = RIP.readListDefault

  readListPrec = RIP.readListPrecDefault

instance ( ty ~ RIP.CUInt
         ) => RIP.HasField "unwrapCurl_khtype" (RIP.Ptr Curl_khtype) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_khtype")

instance HasCField.HasCField Curl_khtype "unwrapCurl_khtype" where

  type CFieldType Curl_khtype "unwrapCurl_khtype" =
    RIP.CUInt

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @CURLKHTYPE_UNKNOWN@

    __defined at:__ @curl\/curl.h 868:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLKHTYPE_UNKNOWN :: Curl_khtype
pattern CURLKHTYPE_UNKNOWN = Curl_khtype 0

{-| __C declaration:__ @CURLKHTYPE_RSA1@

    __defined at:__ @curl\/curl.h 869:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLKHTYPE_RSA1 :: Curl_khtype
pattern CURLKHTYPE_RSA1 = Curl_khtype 1

{-| __C declaration:__ @CURLKHTYPE_RSA@

    __defined at:__ @curl\/curl.h 870:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLKHTYPE_RSA :: Curl_khtype
pattern CURLKHTYPE_RSA = Curl_khtype 2

{-| __C declaration:__ @CURLKHTYPE_DSS@

    __defined at:__ @curl\/curl.h 871:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLKHTYPE_DSS :: Curl_khtype
pattern CURLKHTYPE_DSS = Curl_khtype 3

{-| __C declaration:__ @CURLKHTYPE_ECDSA@

    __defined at:__ @curl\/curl.h 872:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLKHTYPE_ECDSA :: Curl_khtype
pattern CURLKHTYPE_ECDSA = Curl_khtype 4

{-| __C declaration:__ @CURLKHTYPE_ED25519@

    __defined at:__ @curl\/curl.h 873:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLKHTYPE_ED25519 :: Curl_khtype
pattern CURLKHTYPE_ED25519 = Curl_khtype 5

{-| __C declaration:__ @struct curl_khkey@

    __defined at:__ @curl\/curl.h 876:8@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
data Curl_khkey = Curl_khkey
  { curl_khkey_key :: PtrConst.PtrConst RIP.CChar
    {- ^ __C declaration:__ @key@

         __defined at:__ @curl\/curl.h 877:15@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  , curl_khkey_len :: HsBindgen.Runtime.LibC.CSize
    {- ^ __C declaration:__ @len@

         __defined at:__ @curl\/curl.h 879:10@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  , curl_khkey_keytype :: Curl_khtype
    {- ^ __C declaration:__ @keytype@

         __defined at:__ @curl\/curl.h 880:20@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  }
  deriving stock (Eq, RIP.Generic, Show)

instance Marshal.StaticSize Curl_khkey where

  staticSizeOf = \_ -> (24 :: Int)

  staticAlignment = \_ -> (8 :: Int)

instance Marshal.ReadRaw Curl_khkey where

  readRaw =
    \ptr0 ->
          pure Curl_khkey
      <*> HasCField.readRaw (RIP.Proxy @"curl_khkey_key") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_khkey_len") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_khkey_keytype") ptr0

instance Marshal.WriteRaw Curl_khkey where

  writeRaw =
    \ptr0 ->
      \s1 ->
        case s1 of
          Curl_khkey curl_khkey_key2 curl_khkey_len3 curl_khkey_keytype4 ->
               HasCField.writeRaw (RIP.Proxy @"curl_khkey_key") ptr0 curl_khkey_key2
            >> HasCField.writeRaw (RIP.Proxy @"curl_khkey_len") ptr0 curl_khkey_len3
            >> HasCField.writeRaw (RIP.Proxy @"curl_khkey_keytype") ptr0 curl_khkey_keytype4

deriving via Marshal.EquivStorable Curl_khkey instance RIP.Storable Curl_khkey

instance HasCField.HasCField Curl_khkey "curl_khkey_key" where

  type CFieldType Curl_khkey "curl_khkey_key" =
    PtrConst.PtrConst RIP.CChar

  offset# = \_ -> \_ -> 0

instance ( ty ~ PtrConst.PtrConst RIP.CChar
         ) => RIP.HasField "curl_khkey_key" (RIP.Ptr Curl_khkey) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_khkey_key")

instance HasCField.HasCField Curl_khkey "curl_khkey_len" where

  type CFieldType Curl_khkey "curl_khkey_len" =
    HsBindgen.Runtime.LibC.CSize

  offset# = \_ -> \_ -> 8

instance ( ty ~ HsBindgen.Runtime.LibC.CSize
         ) => RIP.HasField "curl_khkey_len" (RIP.Ptr Curl_khkey) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_khkey_len")

instance HasCField.HasCField Curl_khkey "curl_khkey_keytype" where

  type CFieldType Curl_khkey "curl_khkey_keytype" =
    Curl_khtype

  offset# = \_ -> \_ -> 16

instance ( ty ~ Curl_khtype
         ) => RIP.HasField "curl_khkey_keytype" (RIP.Ptr Curl_khkey) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_khkey_keytype")

{-| __C declaration:__ @enum curl_khstat@

    __defined at:__ @curl\/curl.h 885:6@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_khstat = Curl_khstat
  { unwrapCurl_khstat :: RIP.CUInt
  }
  deriving stock (Eq, RIP.Generic, Ord)
  deriving newtype (RIP.HasFFIType)

instance Marshal.StaticSize Curl_khstat where

  staticSizeOf = \_ -> (4 :: Int)

  staticAlignment = \_ -> (4 :: Int)

instance Marshal.ReadRaw Curl_khstat where

  readRaw =
    \ptr0 ->
          pure Curl_khstat
      <*> Marshal.readRawByteOff ptr0 (0 :: Int)

instance Marshal.WriteRaw Curl_khstat where

  writeRaw =
    \ptr0 ->
      \s1 ->
        case s1 of
          Curl_khstat unwrapCurl_khstat2 ->
            Marshal.writeRawByteOff ptr0 (0 :: Int) unwrapCurl_khstat2

deriving via Marshal.EquivStorable Curl_khstat instance RIP.Storable Curl_khstat

deriving via RIP.CUInt instance RIP.Prim Curl_khstat

instance CEnum.CEnum Curl_khstat where

  type CEnumZ Curl_khstat = RIP.CUInt

  toCEnum = Curl_khstat

  fromCEnum = RIP.getField @"unwrapCurl_khstat"

  declaredValues =
    \_ ->
      CEnum.declaredValuesFromList [ (0, RIP.singleton "CURLKHSTAT_FINE_ADD_TO_FILE")
                                   , (1, RIP.singleton "CURLKHSTAT_FINE")
                                   , (2, RIP.singleton "CURLKHSTAT_REJECT")
                                   , (3, RIP.singleton "CURLKHSTAT_DEFER")
                                   , (4, RIP.singleton "CURLKHSTAT_FINE_REPLACE")
                                   , (5, RIP.singleton "CURLKHSTAT_LAST")
                                   ]

  showsUndeclared =
    CEnum.showsWrappedUndeclared "Curl_khstat"

  readPrecUndeclared =
    CEnum.readPrecWrappedUndeclared "Curl_khstat"

  isDeclared = CEnum.seqIsDeclared

  mkDeclared = CEnum.seqMkDeclared

instance CEnum.SequentialCEnum Curl_khstat where

  minDeclaredValue = CURLKHSTAT_FINE_ADD_TO_FILE

  maxDeclaredValue = CURLKHSTAT_LAST

instance Show Curl_khstat where

  showsPrec = CEnum.shows

instance Read Curl_khstat where

  readPrec = CEnum.readPrec

  readList = RIP.readListDefault

  readListPrec = RIP.readListPrecDefault

instance ( ty ~ RIP.CUInt
         ) => RIP.HasField "unwrapCurl_khstat" (RIP.Ptr Curl_khstat) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_khstat")

instance HasCField.HasCField Curl_khstat "unwrapCurl_khstat" where

  type CFieldType Curl_khstat "unwrapCurl_khstat" =
    RIP.CUInt

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @CURLKHSTAT_FINE_ADD_TO_FILE@

    __defined at:__ @curl\/curl.h 886:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLKHSTAT_FINE_ADD_TO_FILE :: Curl_khstat
pattern CURLKHSTAT_FINE_ADD_TO_FILE = Curl_khstat 0

{-| __C declaration:__ @CURLKHSTAT_FINE@

    __defined at:__ @curl\/curl.h 887:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLKHSTAT_FINE :: Curl_khstat
pattern CURLKHSTAT_FINE = Curl_khstat 1

{-| __C declaration:__ @CURLKHSTAT_REJECT@

    __defined at:__ @curl\/curl.h 888:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLKHSTAT_REJECT :: Curl_khstat
pattern CURLKHSTAT_REJECT = Curl_khstat 2

{-| __C declaration:__ @CURLKHSTAT_DEFER@

    __defined at:__ @curl\/curl.h 889:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLKHSTAT_DEFER :: Curl_khstat
pattern CURLKHSTAT_DEFER = Curl_khstat 3

{-| __C declaration:__ @CURLKHSTAT_FINE_REPLACE@

    __defined at:__ @curl\/curl.h 892:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLKHSTAT_FINE_REPLACE :: Curl_khstat
pattern CURLKHSTAT_FINE_REPLACE = Curl_khstat 4

{-| __C declaration:__ @CURLKHSTAT_LAST@

    __defined at:__ @curl\/curl.h 893:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLKHSTAT_LAST :: Curl_khstat
pattern CURLKHSTAT_LAST = Curl_khstat 5

{-| __C declaration:__ @enum curl_khmatch@

    __defined at:__ @curl\/curl.h 897:6@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_khmatch = Curl_khmatch
  { unwrapCurl_khmatch :: RIP.CUInt
  }
  deriving stock (Eq, RIP.Generic, Ord)
  deriving newtype (RIP.HasFFIType)

instance Marshal.StaticSize Curl_khmatch where

  staticSizeOf = \_ -> (4 :: Int)

  staticAlignment = \_ -> (4 :: Int)

instance Marshal.ReadRaw Curl_khmatch where

  readRaw =
    \ptr0 ->
          pure Curl_khmatch
      <*> Marshal.readRawByteOff ptr0 (0 :: Int)

instance Marshal.WriteRaw Curl_khmatch where

  writeRaw =
    \ptr0 ->
      \s1 ->
        case s1 of
          Curl_khmatch unwrapCurl_khmatch2 ->
            Marshal.writeRawByteOff ptr0 (0 :: Int) unwrapCurl_khmatch2

deriving via Marshal.EquivStorable Curl_khmatch instance RIP.Storable Curl_khmatch

deriving via RIP.CUInt instance RIP.Prim Curl_khmatch

instance CEnum.CEnum Curl_khmatch where

  type CEnumZ Curl_khmatch = RIP.CUInt

  toCEnum = Curl_khmatch

  fromCEnum = RIP.getField @"unwrapCurl_khmatch"

  declaredValues =
    \_ ->
      CEnum.declaredValuesFromList [ (0, RIP.singleton "CURLKHMATCH_OK")
                                   , (1, RIP.singleton "CURLKHMATCH_MISMATCH")
                                   , (2, RIP.singleton "CURLKHMATCH_MISSING")
                                   , (3, RIP.singleton "CURLKHMATCH_LAST")
                                   ]

  showsUndeclared =
    CEnum.showsWrappedUndeclared "Curl_khmatch"

  readPrecUndeclared =
    CEnum.readPrecWrappedUndeclared "Curl_khmatch"

  isDeclared = CEnum.seqIsDeclared

  mkDeclared = CEnum.seqMkDeclared

instance CEnum.SequentialCEnum Curl_khmatch where

  minDeclaredValue = CURLKHMATCH_OK

  maxDeclaredValue = CURLKHMATCH_LAST

instance Show Curl_khmatch where

  showsPrec = CEnum.shows

instance Read Curl_khmatch where

  readPrec = CEnum.readPrec

  readList = RIP.readListDefault

  readListPrec = RIP.readListPrecDefault

instance ( ty ~ RIP.CUInt
         ) => RIP.HasField "unwrapCurl_khmatch" (RIP.Ptr Curl_khmatch) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_khmatch")

instance HasCField.HasCField Curl_khmatch "unwrapCurl_khmatch" where

  type CFieldType Curl_khmatch "unwrapCurl_khmatch" =
    RIP.CUInt

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @CURLKHMATCH_OK@

    __defined at:__ @curl\/curl.h 898:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLKHMATCH_OK :: Curl_khmatch
pattern CURLKHMATCH_OK = Curl_khmatch 0

{-| __C declaration:__ @CURLKHMATCH_MISMATCH@

    __defined at:__ @curl\/curl.h 899:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLKHMATCH_MISMATCH :: Curl_khmatch
pattern CURLKHMATCH_MISMATCH = Curl_khmatch 1

{-| __C declaration:__ @CURLKHMATCH_MISSING@

    __defined at:__ @curl\/curl.h 900:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLKHMATCH_MISSING :: Curl_khmatch
pattern CURLKHMATCH_MISSING = Curl_khmatch 2

{-| __C declaration:__ @CURLKHMATCH_LAST@

    __defined at:__ @curl\/curl.h 901:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLKHMATCH_LAST :: Curl_khmatch
pattern CURLKHMATCH_LAST = Curl_khmatch 3

{-| __C declaration:__ @macro CURLUSESSL_NONE@

    __defined at:__ @curl\/curl.h 922:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLUSESSL_NONE :: RIP.CLong
cURLUSESSL_NONE = (0 :: RIP.CLong)

{-| __C declaration:__ @macro CURLUSESSL_TRY@

    __defined at:__ @curl\/curl.h 923:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLUSESSL_TRY :: RIP.CLong
cURLUSESSL_TRY = (1 :: RIP.CLong)

{-| __C declaration:__ @macro CURLUSESSL_CONTROL@

    __defined at:__ @curl\/curl.h 924:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLUSESSL_CONTROL :: RIP.CLong
cURLUSESSL_CONTROL = (2 :: RIP.CLong)

{-| __C declaration:__ @macro CURLUSESSL_ALL@

    __defined at:__ @curl\/curl.h 925:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLUSESSL_ALL :: RIP.CLong
cURLUSESSL_ALL = (3 :: RIP.CLong)

{-| __C declaration:__ @enum curl_usessl@

    __defined at:__ @curl\/curl.h 927:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_usessl = Curl_usessl
  { unwrapCurl_usessl :: RIP.CUInt
  }
  deriving stock (Eq, RIP.Generic, Ord)
  deriving newtype (RIP.HasFFIType)

instance Marshal.StaticSize Curl_usessl where

  staticSizeOf = \_ -> (4 :: Int)

  staticAlignment = \_ -> (4 :: Int)

instance Marshal.ReadRaw Curl_usessl where

  readRaw =
    \ptr0 ->
          pure Curl_usessl
      <*> Marshal.readRawByteOff ptr0 (0 :: Int)

instance Marshal.WriteRaw Curl_usessl where

  writeRaw =
    \ptr0 ->
      \s1 ->
        case s1 of
          Curl_usessl unwrapCurl_usessl2 ->
            Marshal.writeRawByteOff ptr0 (0 :: Int) unwrapCurl_usessl2

deriving via Marshal.EquivStorable Curl_usessl instance RIP.Storable Curl_usessl

deriving via RIP.CUInt instance RIP.Prim Curl_usessl

instance CEnum.CEnum Curl_usessl where

  type CEnumZ Curl_usessl = RIP.CUInt

  toCEnum = Curl_usessl

  fromCEnum = RIP.getField @"unwrapCurl_usessl"

  declaredValues =
    \_ ->
      CEnum.declaredValuesFromList [(4, RIP.singleton "CURLUSESSL_LAST")]

  showsUndeclared =
    CEnum.showsWrappedUndeclared "Curl_usessl"

  readPrecUndeclared =
    CEnum.readPrecWrappedUndeclared "Curl_usessl"

  isDeclared = CEnum.seqIsDeclared

  mkDeclared = CEnum.seqMkDeclared

instance CEnum.SequentialCEnum Curl_usessl where

  minDeclaredValue = CURLUSESSL_LAST

  maxDeclaredValue = CURLUSESSL_LAST

instance Show Curl_usessl where

  showsPrec = CEnum.shows

instance Read Curl_usessl where

  readPrec = CEnum.readPrec

  readList = RIP.readListDefault

  readListPrec = RIP.readListPrecDefault

instance ( ty ~ RIP.CUInt
         ) => RIP.HasField "unwrapCurl_usessl" (RIP.Ptr Curl_usessl) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_usessl")

instance HasCField.HasCField Curl_usessl "unwrapCurl_usessl" where

  type CFieldType Curl_usessl "unwrapCurl_usessl" =
    RIP.CUInt

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @CURLUSESSL_LAST@

    __defined at:__ @curl\/curl.h 928:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLUSESSL_LAST :: Curl_usessl
pattern CURLUSESSL_LAST = Curl_usessl 4

{-| __C declaration:__ @macro CURLSSLOPT_ALLOW_BEAST@

    __defined at:__ @curl\/curl.h 938:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLSSLOPT_ALLOW_BEAST :: RIP.CLong
cURLSSLOPT_ALLOW_BEAST =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CLong) (0 :: RIP.CInt)

{-| __C declaration:__ @macro CURLSSLOPT_NO_REVOKE@

    __defined at:__ @curl\/curl.h 942:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLSSLOPT_NO_REVOKE :: RIP.CLong
cURLSSLOPT_NO_REVOKE =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CLong) (1 :: RIP.CInt)

{-| __C declaration:__ @macro CURLSSLOPT_NO_PARTIALCHAIN@

    __defined at:__ @curl\/curl.h 946:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLSSLOPT_NO_PARTIALCHAIN :: RIP.CLong
cURLSSLOPT_NO_PARTIALCHAIN =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CLong) (2 :: RIP.CInt)

{-| __C declaration:__ @macro CURLSSLOPT_REVOKE_BEST_EFFORT@

    __defined at:__ @curl\/curl.h 951:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLSSLOPT_REVOKE_BEST_EFFORT :: RIP.CLong
cURLSSLOPT_REVOKE_BEST_EFFORT =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CLong) (3 :: RIP.CInt)

{-| __C declaration:__ @macro CURLSSLOPT_NATIVE_CA@

    __defined at:__ @curl\/curl.h 955:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLSSLOPT_NATIVE_CA :: RIP.CLong
cURLSSLOPT_NATIVE_CA =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CLong) (4 :: RIP.CInt)

{-| __C declaration:__ @macro CURLSSLOPT_AUTO_CLIENT_CERT@

    __defined at:__ @curl\/curl.h 959:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLSSLOPT_AUTO_CLIENT_CERT :: RIP.CLong
cURLSSLOPT_AUTO_CLIENT_CERT =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CLong) (5 :: RIP.CInt)

{-| __C declaration:__ @macro CURLSSLOPT_EARLYDATA@

    __defined at:__ @curl\/curl.h 962:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLSSLOPT_EARLYDATA :: RIP.CLong
cURLSSLOPT_EARLYDATA =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CLong) (6 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_HET_DEFAULT@

    __defined at:__ @curl\/curl.h 967:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_HET_DEFAULT :: RIP.CLong
cURL_HET_DEFAULT = (200 :: RIP.CLong)

{-| __C declaration:__ @macro CURL_UPKEEP_INTERVAL_DEFAULT@

    __defined at:__ @curl\/curl.h 970:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_UPKEEP_INTERVAL_DEFAULT :: RIP.CLong
cURL_UPKEEP_INTERVAL_DEFAULT = (60000 :: RIP.CLong)

{-| __C declaration:__ @macro CURLFTPSSL_NONE@

    __defined at:__ @curl\/curl.h 978:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLFTPSSL_NONE :: RIP.CLong
cURLFTPSSL_NONE = cURLUSESSL_NONE

{-| __C declaration:__ @macro CURLFTPSSL_TRY@

    __defined at:__ @curl\/curl.h 979:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLFTPSSL_TRY :: RIP.CLong
cURLFTPSSL_TRY = cURLUSESSL_TRY

{-| __C declaration:__ @macro CURLFTPSSL_CONTROL@

    __defined at:__ @curl\/curl.h 980:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLFTPSSL_CONTROL :: RIP.CLong
cURLFTPSSL_CONTROL = cURLUSESSL_CONTROL

{-| __C declaration:__ @macro CURLFTPSSL_ALL@

    __defined at:__ @curl\/curl.h 981:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLFTPSSL_ALL :: RIP.CLong
cURLFTPSSL_ALL = cURLUSESSL_ALL

{-| __C declaration:__ @macro curl_ftpssl@

    __defined at:__ @curl\/curl.h 983:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_ftpssl = Curl_ftpssl
  { unwrapCurl_ftpssl :: Curl_usessl
  }
  deriving stock (Eq, RIP.Generic, Ord, Read, Show)
  deriving newtype
    ( RIP.HasFFIType
    , RIP.Prim
    , Marshal.ReadRaw
    , Marshal.StaticSize
    , RIP.Storable
    , Marshal.WriteRaw
    )

instance ( ty ~ Curl_usessl
         ) => RIP.HasField "unwrapCurl_ftpssl" (RIP.Ptr Curl_ftpssl) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_ftpssl")

instance HasCField.HasCField Curl_ftpssl "unwrapCurl_ftpssl" where

  type CFieldType Curl_ftpssl "unwrapCurl_ftpssl" =
    Curl_usessl

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @macro CURLFTPSSL_CCC_NONE@

    __defined at:__ @curl\/curl.h 987:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLFTPSSL_CCC_NONE :: RIP.CLong
cURLFTPSSL_CCC_NONE = (0 :: RIP.CLong)

{-| __C declaration:__ @macro CURLFTPSSL_CCC_PASSIVE@

    __defined at:__ @curl\/curl.h 988:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLFTPSSL_CCC_PASSIVE :: RIP.CLong
cURLFTPSSL_CCC_PASSIVE = (1 :: RIP.CLong)

{-| __C declaration:__ @macro CURLFTPSSL_CCC_ACTIVE@

    __defined at:__ @curl\/curl.h 989:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLFTPSSL_CCC_ACTIVE :: RIP.CLong
cURLFTPSSL_CCC_ACTIVE = (2 :: RIP.CLong)

{-| __C declaration:__ @enum curl_ftpccc@

    __defined at:__ @curl\/curl.h 991:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_ftpccc = Curl_ftpccc
  { unwrapCurl_ftpccc :: RIP.CUInt
  }
  deriving stock (Eq, RIP.Generic, Ord)
  deriving newtype (RIP.HasFFIType)

instance Marshal.StaticSize Curl_ftpccc where

  staticSizeOf = \_ -> (4 :: Int)

  staticAlignment = \_ -> (4 :: Int)

instance Marshal.ReadRaw Curl_ftpccc where

  readRaw =
    \ptr0 ->
          pure Curl_ftpccc
      <*> Marshal.readRawByteOff ptr0 (0 :: Int)

instance Marshal.WriteRaw Curl_ftpccc where

  writeRaw =
    \ptr0 ->
      \s1 ->
        case s1 of
          Curl_ftpccc unwrapCurl_ftpccc2 ->
            Marshal.writeRawByteOff ptr0 (0 :: Int) unwrapCurl_ftpccc2

deriving via Marshal.EquivStorable Curl_ftpccc instance RIP.Storable Curl_ftpccc

deriving via RIP.CUInt instance RIP.Prim Curl_ftpccc

instance CEnum.CEnum Curl_ftpccc where

  type CEnumZ Curl_ftpccc = RIP.CUInt

  toCEnum = Curl_ftpccc

  fromCEnum = RIP.getField @"unwrapCurl_ftpccc"

  declaredValues =
    \_ ->
      CEnum.declaredValuesFromList [(3, RIP.singleton "CURLFTPSSL_CCC_LAST")]

  showsUndeclared =
    CEnum.showsWrappedUndeclared "Curl_ftpccc"

  readPrecUndeclared =
    CEnum.readPrecWrappedUndeclared "Curl_ftpccc"

  isDeclared = CEnum.seqIsDeclared

  mkDeclared = CEnum.seqMkDeclared

instance CEnum.SequentialCEnum Curl_ftpccc where

  minDeclaredValue = CURLFTPSSL_CCC_LAST

  maxDeclaredValue = CURLFTPSSL_CCC_LAST

instance Show Curl_ftpccc where

  showsPrec = CEnum.shows

instance Read Curl_ftpccc where

  readPrec = CEnum.readPrec

  readList = RIP.readListDefault

  readListPrec = RIP.readListPrecDefault

instance ( ty ~ RIP.CUInt
         ) => RIP.HasField "unwrapCurl_ftpccc" (RIP.Ptr Curl_ftpccc) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_ftpccc")

instance HasCField.HasCField Curl_ftpccc "unwrapCurl_ftpccc" where

  type CFieldType Curl_ftpccc "unwrapCurl_ftpccc" =
    RIP.CUInt

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @CURLFTPSSL_CCC_LAST@

    __defined at:__ @curl\/curl.h 992:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLFTPSSL_CCC_LAST :: Curl_ftpccc
pattern CURLFTPSSL_CCC_LAST = Curl_ftpccc 3

{-| __C declaration:__ @macro CURLFTPAUTH_DEFAULT@

    __defined at:__ @curl\/curl.h 996:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLFTPAUTH_DEFAULT :: RIP.CLong
cURLFTPAUTH_DEFAULT = (0 :: RIP.CLong)

{-| __C declaration:__ @macro CURLFTPAUTH_SSL@

    __defined at:__ @curl\/curl.h 997:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLFTPAUTH_SSL :: RIP.CLong
cURLFTPAUTH_SSL = (1 :: RIP.CLong)

{-| __C declaration:__ @macro CURLFTPAUTH_TLS@

    __defined at:__ @curl\/curl.h 998:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLFTPAUTH_TLS :: RIP.CLong
cURLFTPAUTH_TLS = (2 :: RIP.CLong)

{-| __C declaration:__ @enum curl_ftpauth@

    __defined at:__ @curl\/curl.h 1000:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_ftpauth = Curl_ftpauth
  { unwrapCurl_ftpauth :: RIP.CUInt
  }
  deriving stock (Eq, RIP.Generic, Ord)
  deriving newtype (RIP.HasFFIType)

instance Marshal.StaticSize Curl_ftpauth where

  staticSizeOf = \_ -> (4 :: Int)

  staticAlignment = \_ -> (4 :: Int)

instance Marshal.ReadRaw Curl_ftpauth where

  readRaw =
    \ptr0 ->
          pure Curl_ftpauth
      <*> Marshal.readRawByteOff ptr0 (0 :: Int)

instance Marshal.WriteRaw Curl_ftpauth where

  writeRaw =
    \ptr0 ->
      \s1 ->
        case s1 of
          Curl_ftpauth unwrapCurl_ftpauth2 ->
            Marshal.writeRawByteOff ptr0 (0 :: Int) unwrapCurl_ftpauth2

deriving via Marshal.EquivStorable Curl_ftpauth instance RIP.Storable Curl_ftpauth

deriving via RIP.CUInt instance RIP.Prim Curl_ftpauth

instance CEnum.CEnum Curl_ftpauth where

  type CEnumZ Curl_ftpauth = RIP.CUInt

  toCEnum = Curl_ftpauth

  fromCEnum = RIP.getField @"unwrapCurl_ftpauth"

  declaredValues =
    \_ ->
      CEnum.declaredValuesFromList [(3, RIP.singleton "CURLFTPAUTH_LAST")]

  showsUndeclared =
    CEnum.showsWrappedUndeclared "Curl_ftpauth"

  readPrecUndeclared =
    CEnum.readPrecWrappedUndeclared "Curl_ftpauth"

  isDeclared = CEnum.seqIsDeclared

  mkDeclared = CEnum.seqMkDeclared

instance CEnum.SequentialCEnum Curl_ftpauth where

  minDeclaredValue = CURLFTPAUTH_LAST

  maxDeclaredValue = CURLFTPAUTH_LAST

instance Show Curl_ftpauth where

  showsPrec = CEnum.shows

instance Read Curl_ftpauth where

  readPrec = CEnum.readPrec

  readList = RIP.readListDefault

  readListPrec = RIP.readListPrecDefault

instance ( ty ~ RIP.CUInt
         ) => RIP.HasField "unwrapCurl_ftpauth" (RIP.Ptr Curl_ftpauth) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_ftpauth")

instance HasCField.HasCField Curl_ftpauth "unwrapCurl_ftpauth" where

  type CFieldType Curl_ftpauth "unwrapCurl_ftpauth" =
    RIP.CUInt

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @CURLFTPAUTH_LAST@

    __defined at:__ @curl\/curl.h 1001:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLFTPAUTH_LAST :: Curl_ftpauth
pattern CURLFTPAUTH_LAST = Curl_ftpauth 3

{-| __C declaration:__ @macro CURLFTP_CREATE_DIR_NONE@

    __defined at:__ @curl\/curl.h 1005:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLFTP_CREATE_DIR_NONE :: RIP.CLong
cURLFTP_CREATE_DIR_NONE = (0 :: RIP.CLong)

{-| __C declaration:__ @macro CURLFTP_CREATE_DIR@

    __defined at:__ @curl\/curl.h 1006:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLFTP_CREATE_DIR :: RIP.CLong
cURLFTP_CREATE_DIR = (1 :: RIP.CLong)

{-| __C declaration:__ @macro CURLFTP_CREATE_DIR_RETRY@

    __defined at:__ @curl\/curl.h 1009:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLFTP_CREATE_DIR_RETRY :: RIP.CLong
cURLFTP_CREATE_DIR_RETRY = (2 :: RIP.CLong)

{-| __C declaration:__ @enum curl_ftpcreatedir@

    __defined at:__ @curl\/curl.h 1012:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_ftpcreatedir = Curl_ftpcreatedir
  { unwrapCurl_ftpcreatedir :: RIP.CUInt
  }
  deriving stock (Eq, RIP.Generic, Ord)
  deriving newtype (RIP.HasFFIType)

instance Marshal.StaticSize Curl_ftpcreatedir where

  staticSizeOf = \_ -> (4 :: Int)

  staticAlignment = \_ -> (4 :: Int)

instance Marshal.ReadRaw Curl_ftpcreatedir where

  readRaw =
    \ptr0 ->
          pure Curl_ftpcreatedir
      <*> Marshal.readRawByteOff ptr0 (0 :: Int)

instance Marshal.WriteRaw Curl_ftpcreatedir where

  writeRaw =
    \ptr0 ->
      \s1 ->
        case s1 of
          Curl_ftpcreatedir unwrapCurl_ftpcreatedir2 ->
            Marshal.writeRawByteOff ptr0 (0 :: Int) unwrapCurl_ftpcreatedir2

deriving via Marshal.EquivStorable Curl_ftpcreatedir instance RIP.Storable Curl_ftpcreatedir

deriving via RIP.CUInt instance RIP.Prim Curl_ftpcreatedir

instance CEnum.CEnum Curl_ftpcreatedir where

  type CEnumZ Curl_ftpcreatedir = RIP.CUInt

  toCEnum = Curl_ftpcreatedir

  fromCEnum = RIP.getField @"unwrapCurl_ftpcreatedir"

  declaredValues =
    \_ ->
      CEnum.declaredValuesFromList [(3, RIP.singleton "CURLFTP_CREATE_DIR_LAST")]

  showsUndeclared =
    CEnum.showsWrappedUndeclared "Curl_ftpcreatedir"

  readPrecUndeclared =
    CEnum.readPrecWrappedUndeclared "Curl_ftpcreatedir"

  isDeclared = CEnum.seqIsDeclared

  mkDeclared = CEnum.seqMkDeclared

instance CEnum.SequentialCEnum Curl_ftpcreatedir where

  minDeclaredValue = CURLFTP_CREATE_DIR_LAST

  maxDeclaredValue = CURLFTP_CREATE_DIR_LAST

instance Show Curl_ftpcreatedir where

  showsPrec = CEnum.shows

instance Read Curl_ftpcreatedir where

  readPrec = CEnum.readPrec

  readList = RIP.readListDefault

  readListPrec = RIP.readListPrecDefault

instance ( ty ~ RIP.CUInt
         ) => RIP.HasField "unwrapCurl_ftpcreatedir" (RIP.Ptr Curl_ftpcreatedir) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_ftpcreatedir")

instance HasCField.HasCField Curl_ftpcreatedir "unwrapCurl_ftpcreatedir" where

  type CFieldType Curl_ftpcreatedir "unwrapCurl_ftpcreatedir" =
    RIP.CUInt

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @CURLFTP_CREATE_DIR_LAST@

    __defined at:__ @curl\/curl.h 1013:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLFTP_CREATE_DIR_LAST :: Curl_ftpcreatedir
pattern CURLFTP_CREATE_DIR_LAST = Curl_ftpcreatedir 3

{-| __C declaration:__ @macro CURLFTPMETHOD_DEFAULT@

    __defined at:__ @curl\/curl.h 1017:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLFTPMETHOD_DEFAULT :: RIP.CLong
cURLFTPMETHOD_DEFAULT = (0 :: RIP.CLong)

{-| __C declaration:__ @macro CURLFTPMETHOD_MULTICWD@

    __defined at:__ @curl\/curl.h 1018:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLFTPMETHOD_MULTICWD :: RIP.CLong
cURLFTPMETHOD_MULTICWD = (1 :: RIP.CLong)

{-| __C declaration:__ @macro CURLFTPMETHOD_NOCWD@

    __defined at:__ @curl\/curl.h 1020:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLFTPMETHOD_NOCWD :: RIP.CLong
cURLFTPMETHOD_NOCWD = (2 :: RIP.CLong)

{-| __C declaration:__ @macro CURLFTPMETHOD_SINGLECWD@

    __defined at:__ @curl\/curl.h 1021:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLFTPMETHOD_SINGLECWD :: RIP.CLong
cURLFTPMETHOD_SINGLECWD = (3 :: RIP.CLong)

{-| __C declaration:__ @enum curl_ftpmethod@

    __defined at:__ @curl\/curl.h 1023:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_ftpmethod = Curl_ftpmethod
  { unwrapCurl_ftpmethod :: RIP.CUInt
  }
  deriving stock (Eq, RIP.Generic, Ord)
  deriving newtype (RIP.HasFFIType)

instance Marshal.StaticSize Curl_ftpmethod where

  staticSizeOf = \_ -> (4 :: Int)

  staticAlignment = \_ -> (4 :: Int)

instance Marshal.ReadRaw Curl_ftpmethod where

  readRaw =
    \ptr0 ->
          pure Curl_ftpmethod
      <*> Marshal.readRawByteOff ptr0 (0 :: Int)

instance Marshal.WriteRaw Curl_ftpmethod where

  writeRaw =
    \ptr0 ->
      \s1 ->
        case s1 of
          Curl_ftpmethod unwrapCurl_ftpmethod2 ->
            Marshal.writeRawByteOff ptr0 (0 :: Int) unwrapCurl_ftpmethod2

deriving via Marshal.EquivStorable Curl_ftpmethod instance RIP.Storable Curl_ftpmethod

deriving via RIP.CUInt instance RIP.Prim Curl_ftpmethod

instance CEnum.CEnum Curl_ftpmethod where

  type CEnumZ Curl_ftpmethod = RIP.CUInt

  toCEnum = Curl_ftpmethod

  fromCEnum = RIP.getField @"unwrapCurl_ftpmethod"

  declaredValues =
    \_ ->
      CEnum.declaredValuesFromList [(4, RIP.singleton "CURLFTPMETHOD_LAST")]

  showsUndeclared =
    CEnum.showsWrappedUndeclared "Curl_ftpmethod"

  readPrecUndeclared =
    CEnum.readPrecWrappedUndeclared "Curl_ftpmethod"

  isDeclared = CEnum.seqIsDeclared

  mkDeclared = CEnum.seqMkDeclared

instance CEnum.SequentialCEnum Curl_ftpmethod where

  minDeclaredValue = CURLFTPMETHOD_LAST

  maxDeclaredValue = CURLFTPMETHOD_LAST

instance Show Curl_ftpmethod where

  showsPrec = CEnum.shows

instance Read Curl_ftpmethod where

  readPrec = CEnum.readPrec

  readList = RIP.readListDefault

  readListPrec = RIP.readListPrecDefault

instance ( ty ~ RIP.CUInt
         ) => RIP.HasField "unwrapCurl_ftpmethod" (RIP.Ptr Curl_ftpmethod) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_ftpmethod")

instance HasCField.HasCField Curl_ftpmethod "unwrapCurl_ftpmethod" where

  type CFieldType Curl_ftpmethod "unwrapCurl_ftpmethod" =
    RIP.CUInt

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @CURLFTPMETHOD_LAST@

    __defined at:__ @curl\/curl.h 1024:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLFTPMETHOD_LAST :: Curl_ftpmethod
pattern CURLFTPMETHOD_LAST = Curl_ftpmethod 4

{-| __C declaration:__ @macro CURLHEADER_UNIFIED@

    __defined at:__ @curl\/curl.h 1028:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLHEADER_UNIFIED :: RIP.CLong
cURLHEADER_UNIFIED = (0 :: RIP.CLong)

{-| __C declaration:__ @macro CURLHEADER_SEPARATE@

    __defined at:__ @curl\/curl.h 1029:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLHEADER_SEPARATE :: RIP.CLong
cURLHEADER_SEPARATE =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CLong) (0 :: RIP.CInt)

{-| __C declaration:__ @macro CURLALTSVC_READONLYFILE@

    __defined at:__ @curl\/curl.h 1032:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLALTSVC_READONLYFILE :: RIP.CLong
cURLALTSVC_READONLYFILE =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CLong) (2 :: RIP.CInt)

{-| __C declaration:__ @macro CURLALTSVC_H1@

    __defined at:__ @curl\/curl.h 1033:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLALTSVC_H1 :: RIP.CLong
cURLALTSVC_H1 =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CLong) (3 :: RIP.CInt)

{-| __C declaration:__ @macro CURLALTSVC_H2@

    __defined at:__ @curl\/curl.h 1034:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLALTSVC_H2 :: RIP.CLong
cURLALTSVC_H2 =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CLong) (4 :: RIP.CInt)

{-| __C declaration:__ @macro CURLALTSVC_H3@

    __defined at:__ @curl\/curl.h 1035:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLALTSVC_H3 :: RIP.CLong
cURLALTSVC_H3 =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CLong) (5 :: RIP.CInt)

{-| __C declaration:__ @macro CURLULFLAG_ANSWERED@

    __defined at:__ @curl\/curl.h 1038:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLULFLAG_ANSWERED :: RIP.CLong
cURLULFLAG_ANSWERED =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CLong) (0 :: RIP.CInt)

{-| __C declaration:__ @macro CURLULFLAG_DELETED@

    __defined at:__ @curl\/curl.h 1039:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLULFLAG_DELETED :: RIP.CLong
cURLULFLAG_DELETED =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CLong) (1 :: RIP.CInt)

{-| __C declaration:__ @macro CURLULFLAG_DRAFT@

    __defined at:__ @curl\/curl.h 1040:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLULFLAG_DRAFT :: RIP.CLong
cURLULFLAG_DRAFT =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CLong) (2 :: RIP.CInt)

{-| __C declaration:__ @macro CURLULFLAG_FLAGGED@

    __defined at:__ @curl\/curl.h 1041:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLULFLAG_FLAGGED :: RIP.CLong
cURLULFLAG_FLAGGED =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CLong) (3 :: RIP.CInt)

{-| __C declaration:__ @macro CURLULFLAG_SEEN@

    __defined at:__ @curl\/curl.h 1042:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLULFLAG_SEEN :: RIP.CLong
cURLULFLAG_SEEN =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CLong) (4 :: RIP.CInt)

{-| __C declaration:__ @struct curl_hstsentry@

    __defined at:__ @curl\/curl.h 1044:8@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
data Curl_hstsentry = Curl_hstsentry
  { curl_hstsentry_name :: RIP.Ptr RIP.CChar
    {- ^ __C declaration:__ @name@

         __defined at:__ @curl\/curl.h 1045:9@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  , curl_hstsentry_namelen :: HsBindgen.Runtime.LibC.CSize
    {- ^ __C declaration:__ @namelen@

         __defined at:__ @curl\/curl.h 1046:10@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  , curl_hstsentry_includeSubDomains :: RIP.CUInt
    {- ^ __C declaration:__ @includeSubDomains@

         __defined at:__ @curl\/curl.h 1047:16@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  , curl_hstsentry_expire :: CA.ConstantArray 18 RIP.CChar
    {- ^ __C declaration:__ @expire@

         __defined at:__ @curl\/curl.h 1048:8@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  }
  deriving stock (Eq, RIP.Generic, Show)

instance Marshal.StaticSize Curl_hstsentry where

  staticSizeOf = \_ -> (40 :: Int)

  staticAlignment = \_ -> (8 :: Int)

instance Marshal.ReadRaw Curl_hstsentry where

  readRaw =
    \ptr0 ->
          pure Curl_hstsentry
      <*> HasCField.readRaw (RIP.Proxy @"curl_hstsentry_name") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_hstsentry_namelen") ptr0
      <*> HasCBitfield.peek (RIP.Proxy @"curl_hstsentry_includeSubDomains") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_hstsentry_expire") ptr0

instance Marshal.WriteRaw Curl_hstsentry where

  writeRaw =
    \ptr0 ->
      \s1 ->
        case s1 of
          Curl_hstsentry
            curl_hstsentry_name2
            curl_hstsentry_namelen3
            curl_hstsentry_includeSubDomains4
            curl_hstsentry_expire5 ->
                 HasCField.writeRaw (RIP.Proxy @"curl_hstsentry_name") ptr0 curl_hstsentry_name2
              >> HasCField.writeRaw (RIP.Proxy @"curl_hstsentry_namelen") ptr0 curl_hstsentry_namelen3
              >> HasCBitfield.poke (RIP.Proxy @"curl_hstsentry_includeSubDomains") ptr0 curl_hstsentry_includeSubDomains4
              >> HasCField.writeRaw (RIP.Proxy @"curl_hstsentry_expire") ptr0 curl_hstsentry_expire5

deriving via Marshal.EquivStorable Curl_hstsentry instance RIP.Storable Curl_hstsentry

instance HasCField.HasCField Curl_hstsentry "curl_hstsentry_name" where

  type CFieldType Curl_hstsentry "curl_hstsentry_name" =
    RIP.Ptr RIP.CChar

  offset# = \_ -> \_ -> 0

instance ( ty ~ RIP.Ptr RIP.CChar
         ) => RIP.HasField "curl_hstsentry_name" (RIP.Ptr Curl_hstsentry) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_hstsentry_name")

instance HasCField.HasCField Curl_hstsentry "curl_hstsentry_namelen" where

  type CFieldType Curl_hstsentry "curl_hstsentry_namelen" =
    HsBindgen.Runtime.LibC.CSize

  offset# = \_ -> \_ -> 8

instance ( ty ~ HsBindgen.Runtime.LibC.CSize
         ) => RIP.HasField "curl_hstsentry_namelen" (RIP.Ptr Curl_hstsentry) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_hstsentry_namelen")

instance HasCBitfield.HasCBitfield Curl_hstsentry "curl_hstsentry_includeSubDomains" where

  type CBitfieldType Curl_hstsentry "curl_hstsentry_includeSubDomains" =
    RIP.CUInt

  bitfieldOffset# = \_ -> \_ -> 128

  bitfieldWidth# = \_ -> \_ -> 1

instance ( ty ~ RIP.CUInt
         ) => RIP.HasField "curl_hstsentry_includeSubDomains" (RIP.Ptr Curl_hstsentry) (BitfieldPtr.BitfieldPtr ty) where

  getField =
    HasCBitfield.toPtr (RIP.Proxy @"curl_hstsentry_includeSubDomains")

instance HasCField.HasCField Curl_hstsentry "curl_hstsentry_expire" where

  type CFieldType Curl_hstsentry "curl_hstsentry_expire" =
    CA.ConstantArray 18 RIP.CChar

  offset# = \_ -> \_ -> 17

instance ( ty ~ CA.ConstantArray 18 RIP.CChar
         ) => RIP.HasField "curl_hstsentry_expire" (RIP.Ptr Curl_hstsentry) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_hstsentry_expire")

{-| __C declaration:__ @struct curl_index@

    __defined at:__ @curl\/curl.h 1051:8@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
data Curl_index = Curl_index
  { curl_index_index :: HsBindgen.Runtime.LibC.CSize
    {- ^ __C declaration:__ @index@

         __defined at:__ @curl\/curl.h 1052:10@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  , curl_index_total :: HsBindgen.Runtime.LibC.CSize
    {- ^ __C declaration:__ @total@

         __defined at:__ @curl\/curl.h 1053:10@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  }
  deriving stock (Eq, RIP.Generic, Show)

instance Marshal.StaticSize Curl_index where

  staticSizeOf = \_ -> (16 :: Int)

  staticAlignment = \_ -> (8 :: Int)

instance Marshal.ReadRaw Curl_index where

  readRaw =
    \ptr0 ->
          pure Curl_index
      <*> HasCField.readRaw (RIP.Proxy @"curl_index_index") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_index_total") ptr0

instance Marshal.WriteRaw Curl_index where

  writeRaw =
    \ptr0 ->
      \s1 ->
        case s1 of
          Curl_index curl_index_index2 curl_index_total3 ->
               HasCField.writeRaw (RIP.Proxy @"curl_index_index") ptr0 curl_index_index2
            >> HasCField.writeRaw (RIP.Proxy @"curl_index_total") ptr0 curl_index_total3

deriving via Marshal.EquivStorable Curl_index instance RIP.Storable Curl_index

instance HasCField.HasCField Curl_index "curl_index_index" where

  type CFieldType Curl_index "curl_index_index" =
    HsBindgen.Runtime.LibC.CSize

  offset# = \_ -> \_ -> 0

instance ( ty ~ HsBindgen.Runtime.LibC.CSize
         ) => RIP.HasField "curl_index_index" (RIP.Ptr Curl_index) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_index_index")

instance HasCField.HasCField Curl_index "curl_index_total" where

  type CFieldType Curl_index "curl_index_total" =
    HsBindgen.Runtime.LibC.CSize

  offset# = \_ -> \_ -> 8

instance ( ty ~ HsBindgen.Runtime.LibC.CSize
         ) => RIP.HasField "curl_index_total" (RIP.Ptr Curl_index) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_index_total")

{-| __C declaration:__ @enum CURLSTScode@

    __defined at:__ @curl\/curl.h 1056:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype CURLSTScode = CURLSTScode
  { unwrapCURLSTScode :: RIP.CUInt
  }
  deriving stock (Eq, RIP.Generic, Ord)
  deriving newtype (RIP.HasFFIType)

instance Marshal.StaticSize CURLSTScode where

  staticSizeOf = \_ -> (4 :: Int)

  staticAlignment = \_ -> (4 :: Int)

instance Marshal.ReadRaw CURLSTScode where

  readRaw =
    \ptr0 ->
          pure CURLSTScode
      <*> Marshal.readRawByteOff ptr0 (0 :: Int)

instance Marshal.WriteRaw CURLSTScode where

  writeRaw =
    \ptr0 ->
      \s1 ->
        case s1 of
          CURLSTScode unwrapCURLSTScode2 ->
            Marshal.writeRawByteOff ptr0 (0 :: Int) unwrapCURLSTScode2

deriving via Marshal.EquivStorable CURLSTScode instance RIP.Storable CURLSTScode

deriving via RIP.CUInt instance RIP.Prim CURLSTScode

instance CEnum.CEnum CURLSTScode where

  type CEnumZ CURLSTScode = RIP.CUInt

  toCEnum = CURLSTScode

  fromCEnum = RIP.getField @"unwrapCURLSTScode"

  declaredValues =
    \_ ->
      CEnum.declaredValuesFromList [ (0, RIP.singleton "CURLSTS_OK")
                                   , (1, RIP.singleton "CURLSTS_DONE")
                                   , (2, RIP.singleton "CURLSTS_FAIL")
                                   ]

  showsUndeclared =
    CEnum.showsWrappedUndeclared "CURLSTScode"

  readPrecUndeclared =
    CEnum.readPrecWrappedUndeclared "CURLSTScode"

  isDeclared = CEnum.seqIsDeclared

  mkDeclared = CEnum.seqMkDeclared

instance CEnum.SequentialCEnum CURLSTScode where

  minDeclaredValue = CURLSTS_OK

  maxDeclaredValue = CURLSTS_FAIL

instance Show CURLSTScode where

  showsPrec = CEnum.shows

instance Read CURLSTScode where

  readPrec = CEnum.readPrec

  readList = RIP.readListDefault

  readListPrec = RIP.readListPrecDefault

instance ( ty ~ RIP.CUInt
         ) => RIP.HasField "unwrapCURLSTScode" (RIP.Ptr CURLSTScode) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCURLSTScode")

instance HasCField.HasCField CURLSTScode "unwrapCURLSTScode" where

  type CFieldType CURLSTScode "unwrapCURLSTScode" =
    RIP.CUInt

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @CURLSTS_OK@

    __defined at:__ @curl\/curl.h 1057:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLSTS_OK :: CURLSTScode
pattern CURLSTS_OK = CURLSTScode 0

{-| __C declaration:__ @CURLSTS_DONE@

    __defined at:__ @curl\/curl.h 1058:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLSTS_DONE :: CURLSTScode
pattern CURLSTS_DONE = CURLSTScode 1

{-| __C declaration:__ @CURLSTS_FAIL@

    __defined at:__ @curl\/curl.h 1059:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLSTS_FAIL :: CURLSTScode
pattern CURLSTS_FAIL = CURLSTScode 2

{-| __C declaration:__ @macro CURLHSTS_ENABLE@

    __defined at:__ @curl\/curl.h 1071:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLHSTS_ENABLE :: RIP.CLong
cURLHSTS_ENABLE =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CLong) (0 :: RIP.CInt)

{-| __C declaration:__ @macro CURLHSTS_READONLYFILE@

    __defined at:__ @curl\/curl.h 1072:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLHSTS_READONLYFILE :: RIP.CLong
cURLHSTS_READONLYFILE =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CLong) (1 :: RIP.CInt)

{-| __C declaration:__ @macro CURLPROTO_HTTP@

    __defined at:__ @curl\/curl.h 1076:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLPROTO_HTTP :: RIP.CLong
cURLPROTO_HTTP =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CLong) (0 :: RIP.CInt)

{-| __C declaration:__ @macro CURLPROTO_HTTPS@

    __defined at:__ @curl\/curl.h 1077:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLPROTO_HTTPS :: RIP.CLong
cURLPROTO_HTTPS =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CLong) (1 :: RIP.CInt)

{-| __C declaration:__ @macro CURLPROTO_FTP@

    __defined at:__ @curl\/curl.h 1078:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLPROTO_FTP :: RIP.CLong
cURLPROTO_FTP =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CLong) (2 :: RIP.CInt)

{-| __C declaration:__ @macro CURLPROTO_FTPS@

    __defined at:__ @curl\/curl.h 1079:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLPROTO_FTPS :: RIP.CLong
cURLPROTO_FTPS =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CLong) (3 :: RIP.CInt)

{-| __C declaration:__ @macro CURLPROTO_SCP@

    __defined at:__ @curl\/curl.h 1080:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLPROTO_SCP :: RIP.CLong
cURLPROTO_SCP =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CLong) (4 :: RIP.CInt)

{-| __C declaration:__ @macro CURLPROTO_SFTP@

    __defined at:__ @curl\/curl.h 1081:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLPROTO_SFTP :: RIP.CLong
cURLPROTO_SFTP =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CLong) (5 :: RIP.CInt)

{-| __C declaration:__ @macro CURLPROTO_TELNET@

    __defined at:__ @curl\/curl.h 1082:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLPROTO_TELNET :: RIP.CLong
cURLPROTO_TELNET =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CLong) (6 :: RIP.CInt)

{-| __C declaration:__ @macro CURLPROTO_LDAP@

    __defined at:__ @curl\/curl.h 1083:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLPROTO_LDAP :: RIP.CLong
cURLPROTO_LDAP =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CLong) (7 :: RIP.CInt)

{-| __C declaration:__ @macro CURLPROTO_LDAPS@

    __defined at:__ @curl\/curl.h 1084:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLPROTO_LDAPS :: RIP.CLong
cURLPROTO_LDAPS =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CLong) (8 :: RIP.CInt)

{-| __C declaration:__ @macro CURLPROTO_DICT@

    __defined at:__ @curl\/curl.h 1085:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLPROTO_DICT :: RIP.CLong
cURLPROTO_DICT =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CLong) (9 :: RIP.CInt)

{-| __C declaration:__ @macro CURLPROTO_FILE@

    __defined at:__ @curl\/curl.h 1086:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLPROTO_FILE :: RIP.CLong
cURLPROTO_FILE =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CLong) (10 :: RIP.CInt)

{-| __C declaration:__ @macro CURLPROTO_TFTP@

    __defined at:__ @curl\/curl.h 1087:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLPROTO_TFTP :: RIP.CLong
cURLPROTO_TFTP =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CLong) (11 :: RIP.CInt)

{-| __C declaration:__ @macro CURLPROTO_IMAP@

    __defined at:__ @curl\/curl.h 1088:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLPROTO_IMAP :: RIP.CLong
cURLPROTO_IMAP =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CLong) (12 :: RIP.CInt)

{-| __C declaration:__ @macro CURLPROTO_IMAPS@

    __defined at:__ @curl\/curl.h 1089:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLPROTO_IMAPS :: RIP.CLong
cURLPROTO_IMAPS =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CLong) (13 :: RIP.CInt)

{-| __C declaration:__ @macro CURLPROTO_POP3@

    __defined at:__ @curl\/curl.h 1090:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLPROTO_POP3 :: RIP.CLong
cURLPROTO_POP3 =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CLong) (14 :: RIP.CInt)

{-| __C declaration:__ @macro CURLPROTO_POP3S@

    __defined at:__ @curl\/curl.h 1091:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLPROTO_POP3S :: RIP.CLong
cURLPROTO_POP3S =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CLong) (15 :: RIP.CInt)

{-| __C declaration:__ @macro CURLPROTO_SMTP@

    __defined at:__ @curl\/curl.h 1092:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLPROTO_SMTP :: RIP.CLong
cURLPROTO_SMTP =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CLong) (16 :: RIP.CInt)

{-| __C declaration:__ @macro CURLPROTO_SMTPS@

    __defined at:__ @curl\/curl.h 1093:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLPROTO_SMTPS :: RIP.CLong
cURLPROTO_SMTPS =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CLong) (17 :: RIP.CInt)

{-| __C declaration:__ @macro CURLPROTO_RTSP@

    __defined at:__ @curl\/curl.h 1094:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLPROTO_RTSP :: RIP.CLong
cURLPROTO_RTSP =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CLong) (18 :: RIP.CInt)

{-| __C declaration:__ @macro CURLPROTO_RTMP@

    __defined at:__ @curl\/curl.h 1095:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLPROTO_RTMP :: RIP.CLong
cURLPROTO_RTMP =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CLong) (19 :: RIP.CInt)

{-| __C declaration:__ @macro CURLPROTO_RTMPT@

    __defined at:__ @curl\/curl.h 1096:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLPROTO_RTMPT :: RIP.CLong
cURLPROTO_RTMPT =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CLong) (20 :: RIP.CInt)

{-| __C declaration:__ @macro CURLPROTO_RTMPE@

    __defined at:__ @curl\/curl.h 1097:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLPROTO_RTMPE :: RIP.CLong
cURLPROTO_RTMPE =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CLong) (21 :: RIP.CInt)

{-| __C declaration:__ @macro CURLPROTO_RTMPTE@

    __defined at:__ @curl\/curl.h 1098:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLPROTO_RTMPTE :: RIP.CLong
cURLPROTO_RTMPTE =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CLong) (22 :: RIP.CInt)

{-| __C declaration:__ @macro CURLPROTO_RTMPS@

    __defined at:__ @curl\/curl.h 1099:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLPROTO_RTMPS :: RIP.CLong
cURLPROTO_RTMPS =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CLong) (23 :: RIP.CInt)

{-| __C declaration:__ @macro CURLPROTO_RTMPTS@

    __defined at:__ @curl\/curl.h 1100:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLPROTO_RTMPTS :: RIP.CLong
cURLPROTO_RTMPTS =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CLong) (24 :: RIP.CInt)

{-| __C declaration:__ @macro CURLPROTO_GOPHER@

    __defined at:__ @curl\/curl.h 1101:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLPROTO_GOPHER :: RIP.CLong
cURLPROTO_GOPHER =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CLong) (25 :: RIP.CInt)

{-| __C declaration:__ @macro CURLPROTO_SMB@

    __defined at:__ @curl\/curl.h 1102:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLPROTO_SMB :: RIP.CLong
cURLPROTO_SMB =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CLong) (26 :: RIP.CInt)

{-| __C declaration:__ @macro CURLPROTO_SMBS@

    __defined at:__ @curl\/curl.h 1103:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLPROTO_SMBS :: RIP.CLong
cURLPROTO_SMBS =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CLong) (27 :: RIP.CInt)

{-| __C declaration:__ @macro CURLPROTO_MQTT@

    __defined at:__ @curl\/curl.h 1104:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLPROTO_MQTT :: RIP.CLong
cURLPROTO_MQTT =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CLong) (28 :: RIP.CInt)

{-| __C declaration:__ @macro CURLPROTO_GOPHERS@

    __defined at:__ @curl\/curl.h 1105:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLPROTO_GOPHERS :: RIP.CLong
cURLPROTO_GOPHERS =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CLong) (29 :: RIP.CInt)

{-| __C declaration:__ @macro CURLOPTTYPE_LONG@

    __defined at:__ @curl\/curl.h 1111:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLOPTTYPE_LONG :: RIP.CInt
cURLOPTTYPE_LONG = (0 :: RIP.CInt)

{-| __C declaration:__ @macro CURLOPTTYPE_FUNCTIONPOINT@

    __defined at:__ @curl\/curl.h 1113:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLOPTTYPE_FUNCTIONPOINT :: RIP.CInt
cURLOPTTYPE_FUNCTIONPOINT = (20000 :: RIP.CInt)

{-| __C declaration:__ @macro CURLOPTTYPE_STRINGPOINT@

    __defined at:__ @curl\/curl.h 1127:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLOPTTYPE_STRINGPOINT :: RIP.CInt
cURLOPTTYPE_STRINGPOINT = cURLOPTTYPE_OBJECTPOINT

{-| __C declaration:__ @macro CURLOPTTYPE_SLISTPOINT@

    __defined at:__ @curl\/curl.h 1130:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLOPTTYPE_SLISTPOINT :: RIP.CInt
cURLOPTTYPE_SLISTPOINT = cURLOPTTYPE_OBJECTPOINT

{-| __C declaration:__ @macro CURLOPTTYPE_CBPOINT@

    __defined at:__ @curl\/curl.h 1133:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLOPTTYPE_CBPOINT :: RIP.CInt
cURLOPTTYPE_CBPOINT = cURLOPTTYPE_OBJECTPOINT

{-| __C declaration:__ @macro CURLOPTTYPE_VALUES@

    __defined at:__ @curl\/curl.h 1136:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLOPTTYPE_VALUES :: RIP.CInt
cURLOPTTYPE_VALUES = cURLOPTTYPE_LONG

{-| __C declaration:__ @macro CURL_IPRESOLVE_WHATEVER@

    __defined at:__ @curl\/curl.h 2299:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_IPRESOLVE_WHATEVER :: RIP.CLong
cURL_IPRESOLVE_WHATEVER = (0 :: RIP.CLong)

{-| __C declaration:__ @macro CURL_IPRESOLVE_V4@

    __defined at:__ @curl\/curl.h 2301:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_IPRESOLVE_V4 :: RIP.CLong
cURL_IPRESOLVE_V4 = (1 :: RIP.CLong)

{-| __C declaration:__ @macro CURL_IPRESOLVE_V6@

    __defined at:__ @curl\/curl.h 2302:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_IPRESOLVE_V6 :: RIP.CLong
cURL_IPRESOLVE_V6 = (2 :: RIP.CLong)

{-| __C declaration:__ @macro CURL_HTTP_VERSION_NONE@

    __defined at:__ @curl\/curl.h 2308:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_HTTP_VERSION_NONE :: RIP.CLong
cURL_HTTP_VERSION_NONE = (0 :: RIP.CLong)

{-| __C declaration:__ @macro CURL_HTTP_VERSION_1_0@

    __defined at:__ @curl\/curl.h 2311:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_HTTP_VERSION_1_0 :: RIP.CLong
cURL_HTTP_VERSION_1_0 = (1 :: RIP.CLong)

{-| __C declaration:__ @macro CURL_HTTP_VERSION_1_1@

    __defined at:__ @curl\/curl.h 2312:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_HTTP_VERSION_1_1 :: RIP.CLong
cURL_HTTP_VERSION_1_1 = (2 :: RIP.CLong)

{-| __C declaration:__ @macro CURL_HTTP_VERSION_2_0@

    __defined at:__ @curl\/curl.h 2313:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_HTTP_VERSION_2_0 :: RIP.CLong
cURL_HTTP_VERSION_2_0 = (3 :: RIP.CLong)

{-| __C declaration:__ @macro CURL_HTTP_VERSION_2TLS@

    __defined at:__ @curl\/curl.h 2314:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_HTTP_VERSION_2TLS :: RIP.CLong
cURL_HTTP_VERSION_2TLS = (4 :: RIP.CLong)

{-| __C declaration:__ @macro CURL_HTTP_VERSION_2_PRIOR_KNOWLEDGE@

    __defined at:__ @curl\/curl.h 2316:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_HTTP_VERSION_2_PRIOR_KNOWLEDGE :: RIP.CLong
cURL_HTTP_VERSION_2_PRIOR_KNOWLEDGE =
  (5 :: RIP.CLong)

{-| __C declaration:__ @macro CURL_HTTP_VERSION_3@

    __defined at:__ @curl\/curl.h 2318:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_HTTP_VERSION_3 :: RIP.CLong
cURL_HTTP_VERSION_3 = (30 :: RIP.CLong)

{-| __C declaration:__ @macro CURL_HTTP_VERSION_3ONLY@

    __defined at:__ @curl\/curl.h 2322:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_HTTP_VERSION_3ONLY :: RIP.CLong
cURL_HTTP_VERSION_3ONLY = (31 :: RIP.CLong)

{-| __C declaration:__ @macro CURL_HTTP_VERSION_LAST@

    __defined at:__ @curl\/curl.h 2325:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_HTTP_VERSION_LAST :: RIP.CLong
cURL_HTTP_VERSION_LAST = (32 :: RIP.CLong)

{-| __C declaration:__ @macro CURL_HTTP_VERSION_2@

    __defined at:__ @curl\/curl.h 2330:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_HTTP_VERSION_2 :: RIP.CLong
cURL_HTTP_VERSION_2 = cURL_HTTP_VERSION_2_0

{-| __C declaration:__ @macro CURL_RTSPREQ_NONE@

    __defined at:__ @curl\/curl.h 2336:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_RTSPREQ_NONE :: RIP.CLong
cURL_RTSPREQ_NONE = (0 :: RIP.CLong)

{-| __C declaration:__ @macro CURL_RTSPREQ_OPTIONS@

    __defined at:__ @curl\/curl.h 2337:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_RTSPREQ_OPTIONS :: RIP.CLong
cURL_RTSPREQ_OPTIONS = (1 :: RIP.CLong)

{-| __C declaration:__ @macro CURL_RTSPREQ_DESCRIBE@

    __defined at:__ @curl\/curl.h 2338:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_RTSPREQ_DESCRIBE :: RIP.CLong
cURL_RTSPREQ_DESCRIBE = (2 :: RIP.CLong)

{-| __C declaration:__ @macro CURL_RTSPREQ_ANNOUNCE@

    __defined at:__ @curl\/curl.h 2339:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_RTSPREQ_ANNOUNCE :: RIP.CLong
cURL_RTSPREQ_ANNOUNCE = (3 :: RIP.CLong)

{-| __C declaration:__ @macro CURL_RTSPREQ_SETUP@

    __defined at:__ @curl\/curl.h 2340:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_RTSPREQ_SETUP :: RIP.CLong
cURL_RTSPREQ_SETUP = (4 :: RIP.CLong)

{-| __C declaration:__ @macro CURL_RTSPREQ_PLAY@

    __defined at:__ @curl\/curl.h 2341:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_RTSPREQ_PLAY :: RIP.CLong
cURL_RTSPREQ_PLAY = (5 :: RIP.CLong)

{-| __C declaration:__ @macro CURL_RTSPREQ_PAUSE@

    __defined at:__ @curl\/curl.h 2342:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_RTSPREQ_PAUSE :: RIP.CLong
cURL_RTSPREQ_PAUSE = (6 :: RIP.CLong)

{-| __C declaration:__ @macro CURL_RTSPREQ_TEARDOWN@

    __defined at:__ @curl\/curl.h 2343:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_RTSPREQ_TEARDOWN :: RIP.CLong
cURL_RTSPREQ_TEARDOWN = (7 :: RIP.CLong)

{-| __C declaration:__ @macro CURL_RTSPREQ_GET_PARAMETER@

    __defined at:__ @curl\/curl.h 2344:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_RTSPREQ_GET_PARAMETER :: RIP.CLong
cURL_RTSPREQ_GET_PARAMETER = (8 :: RIP.CLong)

{-| __C declaration:__ @macro CURL_RTSPREQ_SET_PARAMETER@

    __defined at:__ @curl\/curl.h 2345:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_RTSPREQ_SET_PARAMETER :: RIP.CLong
cURL_RTSPREQ_SET_PARAMETER = (9 :: RIP.CLong)

{-| __C declaration:__ @macro CURL_RTSPREQ_RECORD@

    __defined at:__ @curl\/curl.h 2346:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_RTSPREQ_RECORD :: RIP.CLong
cURL_RTSPREQ_RECORD = (10 :: RIP.CLong)

{-| __C declaration:__ @macro CURL_RTSPREQ_RECEIVE@

    __defined at:__ @curl\/curl.h 2347:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_RTSPREQ_RECEIVE :: RIP.CLong
cURL_RTSPREQ_RECEIVE = (11 :: RIP.CLong)

{-| __C declaration:__ @macro CURL_RTSPREQ_LAST@

    __defined at:__ @curl\/curl.h 2348:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_RTSPREQ_LAST :: RIP.CLong
cURL_RTSPREQ_LAST = (12 :: RIP.CLong)

{-| __C declaration:__ @macro CURL_NETRC_IGNORED@

    __defined at:__ @curl\/curl.h 2351:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_NETRC_IGNORED :: RIP.CLong
cURL_NETRC_IGNORED = (0 :: RIP.CLong)

{-| __C declaration:__ @macro CURL_NETRC_OPTIONAL@

    __defined at:__ @curl\/curl.h 2353:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_NETRC_OPTIONAL :: RIP.CLong
cURL_NETRC_OPTIONAL = (1 :: RIP.CLong)

{-| __C declaration:__ @macro CURL_NETRC_REQUIRED@

    __defined at:__ @curl\/curl.h 2355:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_NETRC_REQUIRED :: RIP.CLong
cURL_NETRC_REQUIRED = (2 :: RIP.CLong)

{-| __C declaration:__ @enum CURL_NETRC_OPTION@

    __defined at:__ @curl\/curl.h 2358:6@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype CURL_NETRC_OPTION = CURL_NETRC_OPTION
  { unwrapCURL_NETRC_OPTION :: RIP.CUInt
  }
  deriving stock (Eq, RIP.Generic, Ord)
  deriving newtype (RIP.HasFFIType)

instance Marshal.StaticSize CURL_NETRC_OPTION where

  staticSizeOf = \_ -> (4 :: Int)

  staticAlignment = \_ -> (4 :: Int)

instance Marshal.ReadRaw CURL_NETRC_OPTION where

  readRaw =
    \ptr0 ->
          pure CURL_NETRC_OPTION
      <*> Marshal.readRawByteOff ptr0 (0 :: Int)

instance Marshal.WriteRaw CURL_NETRC_OPTION where

  writeRaw =
    \ptr0 ->
      \s1 ->
        case s1 of
          CURL_NETRC_OPTION unwrapCURL_NETRC_OPTION2 ->
            Marshal.writeRawByteOff ptr0 (0 :: Int) unwrapCURL_NETRC_OPTION2

deriving via Marshal.EquivStorable CURL_NETRC_OPTION instance RIP.Storable CURL_NETRC_OPTION

deriving via RIP.CUInt instance RIP.Prim CURL_NETRC_OPTION

instance CEnum.CEnum CURL_NETRC_OPTION where

  type CEnumZ CURL_NETRC_OPTION = RIP.CUInt

  toCEnum = CURL_NETRC_OPTION

  fromCEnum = RIP.getField @"unwrapCURL_NETRC_OPTION"

  declaredValues =
    \_ ->
      CEnum.declaredValuesFromList [(3, RIP.singleton "CURL_NETRC_LAST")]

  showsUndeclared =
    CEnum.showsWrappedUndeclared "CURL_NETRC_OPTION"

  readPrecUndeclared =
    CEnum.readPrecWrappedUndeclared "CURL_NETRC_OPTION"

  isDeclared = CEnum.seqIsDeclared

  mkDeclared = CEnum.seqMkDeclared

instance CEnum.SequentialCEnum CURL_NETRC_OPTION where

  minDeclaredValue = CURL_NETRC_LAST

  maxDeclaredValue = CURL_NETRC_LAST

instance Show CURL_NETRC_OPTION where

  showsPrec = CEnum.shows

instance Read CURL_NETRC_OPTION where

  readPrec = CEnum.readPrec

  readList = RIP.readListDefault

  readListPrec = RIP.readListPrecDefault

instance ( ty ~ RIP.CUInt
         ) => RIP.HasField "unwrapCURL_NETRC_OPTION" (RIP.Ptr CURL_NETRC_OPTION) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCURL_NETRC_OPTION")

instance HasCField.HasCField CURL_NETRC_OPTION "unwrapCURL_NETRC_OPTION" where

  type CFieldType CURL_NETRC_OPTION "unwrapCURL_NETRC_OPTION" =
    RIP.CUInt

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @CURL_NETRC_LAST@

    __defined at:__ @curl\/curl.h 2361:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURL_NETRC_LAST :: CURL_NETRC_OPTION
pattern CURL_NETRC_LAST = CURL_NETRC_OPTION 3

{-| __C declaration:__ @macro CURL_SSLVERSION_DEFAULT@

    __defined at:__ @curl\/curl.h 2364:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_SSLVERSION_DEFAULT :: RIP.CLong
cURL_SSLVERSION_DEFAULT = (0 :: RIP.CLong)

{-| __C declaration:__ @macro CURL_SSLVERSION_TLSv1@

    __defined at:__ @curl\/curl.h 2365:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_SSLVERSION_TLSv1 :: RIP.CLong
cURL_SSLVERSION_TLSv1 = (1 :: RIP.CLong)

{-| __C declaration:__ @macro CURL_SSLVERSION_SSLv2@

    __defined at:__ @curl\/curl.h 2366:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_SSLVERSION_SSLv2 :: RIP.CLong
cURL_SSLVERSION_SSLv2 = (2 :: RIP.CLong)

{-| __C declaration:__ @macro CURL_SSLVERSION_SSLv3@

    __defined at:__ @curl\/curl.h 2367:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_SSLVERSION_SSLv3 :: RIP.CLong
cURL_SSLVERSION_SSLv3 = (3 :: RIP.CLong)

{-| __C declaration:__ @macro CURL_SSLVERSION_TLSv1_0@

    __defined at:__ @curl\/curl.h 2368:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_SSLVERSION_TLSv1_0 :: RIP.CLong
cURL_SSLVERSION_TLSv1_0 = (4 :: RIP.CLong)

{-| __C declaration:__ @macro CURL_SSLVERSION_TLSv1_1@

    __defined at:__ @curl\/curl.h 2369:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_SSLVERSION_TLSv1_1 :: RIP.CLong
cURL_SSLVERSION_TLSv1_1 = (5 :: RIP.CLong)

{-| __C declaration:__ @macro CURL_SSLVERSION_TLSv1_2@

    __defined at:__ @curl\/curl.h 2370:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_SSLVERSION_TLSv1_2 :: RIP.CLong
cURL_SSLVERSION_TLSv1_2 = (6 :: RIP.CLong)

{-| __C declaration:__ @macro CURL_SSLVERSION_TLSv1_3@

    __defined at:__ @curl\/curl.h 2371:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_SSLVERSION_TLSv1_3 :: RIP.CLong
cURL_SSLVERSION_TLSv1_3 = (7 :: RIP.CLong)

{-| __C declaration:__ @macro CURL_SSLVERSION_LAST@

    __defined at:__ @curl\/curl.h 2373:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_SSLVERSION_LAST :: RIP.CLong
cURL_SSLVERSION_LAST = (8 :: RIP.CLong)

{-| __C declaration:__ @macro CURL_SSLVERSION_MAX_NONE@

    __defined at:__ @curl\/curl.h 2375:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_SSLVERSION_MAX_NONE :: RIP.CLong
cURL_SSLVERSION_MAX_NONE = (0 :: RIP.CLong)

{-| __C declaration:__ @macro CURL_SSLVERSION_MAX_DEFAULT@

    __defined at:__ @curl\/curl.h 2376:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_SSLVERSION_MAX_DEFAULT :: RIP.CLong
cURL_SSLVERSION_MAX_DEFAULT =
  (C.Expr.HostPlatform.<<) cURL_SSLVERSION_TLSv1 (16 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_SSLVERSION_MAX_TLSv1_0@

    __defined at:__ @curl\/curl.h 2377:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_SSLVERSION_MAX_TLSv1_0 :: RIP.CLong
cURL_SSLVERSION_MAX_TLSv1_0 =
  (C.Expr.HostPlatform.<<) cURL_SSLVERSION_TLSv1_0 (16 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_SSLVERSION_MAX_TLSv1_1@

    __defined at:__ @curl\/curl.h 2378:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_SSLVERSION_MAX_TLSv1_1 :: RIP.CLong
cURL_SSLVERSION_MAX_TLSv1_1 =
  (C.Expr.HostPlatform.<<) cURL_SSLVERSION_TLSv1_1 (16 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_SSLVERSION_MAX_TLSv1_2@

    __defined at:__ @curl\/curl.h 2379:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_SSLVERSION_MAX_TLSv1_2 :: RIP.CLong
cURL_SSLVERSION_MAX_TLSv1_2 =
  (C.Expr.HostPlatform.<<) cURL_SSLVERSION_TLSv1_2 (16 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_SSLVERSION_MAX_TLSv1_3@

    __defined at:__ @curl\/curl.h 2380:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_SSLVERSION_MAX_TLSv1_3 :: RIP.CLong
cURL_SSLVERSION_MAX_TLSv1_3 =
  (C.Expr.HostPlatform.<<) cURL_SSLVERSION_TLSv1_3 (16 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_SSLVERSION_MAX_LAST@

    __defined at:__ @curl\/curl.h 2383:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_SSLVERSION_MAX_LAST :: RIP.CLong
cURL_SSLVERSION_MAX_LAST =
  (C.Expr.HostPlatform.<<) cURL_SSLVERSION_LAST (16 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_TLSAUTH_NONE@

    __defined at:__ @curl\/curl.h 2385:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_TLSAUTH_NONE :: RIP.CLong
cURL_TLSAUTH_NONE = (0 :: RIP.CLong)

{-| __C declaration:__ @macro CURL_TLSAUTH_SRP@

    __defined at:__ @curl\/curl.h 2386:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_TLSAUTH_SRP :: RIP.CLong
cURL_TLSAUTH_SRP = (1 :: RIP.CLong)

{-| __C declaration:__ @enum CURL_TLSAUTH@

    __defined at:__ @curl\/curl.h 2388:6@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype CURL_TLSAUTH = CURL_TLSAUTH
  { unwrapCURL_TLSAUTH :: RIP.CUInt
  }
  deriving stock (Eq, RIP.Generic, Ord)
  deriving newtype (RIP.HasFFIType)

instance Marshal.StaticSize CURL_TLSAUTH where

  staticSizeOf = \_ -> (4 :: Int)

  staticAlignment = \_ -> (4 :: Int)

instance Marshal.ReadRaw CURL_TLSAUTH where

  readRaw =
    \ptr0 ->
          pure CURL_TLSAUTH
      <*> Marshal.readRawByteOff ptr0 (0 :: Int)

instance Marshal.WriteRaw CURL_TLSAUTH where

  writeRaw =
    \ptr0 ->
      \s1 ->
        case s1 of
          CURL_TLSAUTH unwrapCURL_TLSAUTH2 ->
            Marshal.writeRawByteOff ptr0 (0 :: Int) unwrapCURL_TLSAUTH2

deriving via Marshal.EquivStorable CURL_TLSAUTH instance RIP.Storable CURL_TLSAUTH

deriving via RIP.CUInt instance RIP.Prim CURL_TLSAUTH

instance CEnum.CEnum CURL_TLSAUTH where

  type CEnumZ CURL_TLSAUTH = RIP.CUInt

  toCEnum = CURL_TLSAUTH

  fromCEnum = RIP.getField @"unwrapCURL_TLSAUTH"

  declaredValues =
    \_ ->
      CEnum.declaredValuesFromList [(2, RIP.singleton "CURL_TLSAUTH_LAST")]

  showsUndeclared =
    CEnum.showsWrappedUndeclared "CURL_TLSAUTH"

  readPrecUndeclared =
    CEnum.readPrecWrappedUndeclared "CURL_TLSAUTH"

  isDeclared = CEnum.seqIsDeclared

  mkDeclared = CEnum.seqMkDeclared

instance CEnum.SequentialCEnum CURL_TLSAUTH where

  minDeclaredValue = CURL_TLSAUTH_LAST

  maxDeclaredValue = CURL_TLSAUTH_LAST

instance Show CURL_TLSAUTH where

  showsPrec = CEnum.shows

instance Read CURL_TLSAUTH where

  readPrec = CEnum.readPrec

  readList = RIP.readListDefault

  readListPrec = RIP.readListPrecDefault

instance ( ty ~ RIP.CUInt
         ) => RIP.HasField "unwrapCURL_TLSAUTH" (RIP.Ptr CURL_TLSAUTH) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCURL_TLSAUTH")

instance HasCField.HasCField CURL_TLSAUTH "unwrapCURL_TLSAUTH" where

  type CFieldType CURL_TLSAUTH "unwrapCURL_TLSAUTH" =
    RIP.CUInt

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @CURL_TLSAUTH_LAST@

    __defined at:__ @curl\/curl.h 2391:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURL_TLSAUTH_LAST :: CURL_TLSAUTH
pattern CURL_TLSAUTH_LAST = CURL_TLSAUTH 2

{-| __C declaration:__ @macro CURL_REDIR_GET_ALL@

    __defined at:__ @curl\/curl.h 2399:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_REDIR_GET_ALL :: RIP.CLong
cURL_REDIR_GET_ALL = (0 :: RIP.CLong)

{-| __C declaration:__ @macro CURL_REDIR_POST_301@

    __defined at:__ @curl\/curl.h 2400:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_REDIR_POST_301 :: RIP.CLong
cURL_REDIR_POST_301 = (1 :: RIP.CLong)

{-| __C declaration:__ @macro CURL_REDIR_POST_302@

    __defined at:__ @curl\/curl.h 2401:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_REDIR_POST_302 :: RIP.CLong
cURL_REDIR_POST_302 = (2 :: RIP.CLong)

{-| __C declaration:__ @macro CURL_REDIR_POST_303@

    __defined at:__ @curl\/curl.h 2402:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_REDIR_POST_303 :: RIP.CLong
cURL_REDIR_POST_303 = (4 :: RIP.CLong)

{-| __C declaration:__ @macro CURL_REDIR_POST_ALL@

    __defined at:__ @curl\/curl.h 2403:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_REDIR_POST_ALL :: RIP.CLong
cURL_REDIR_POST_ALL =
  (C.Expr.HostPlatform..|.) ((C.Expr.HostPlatform..|.) cURL_REDIR_POST_301 cURL_REDIR_POST_302) cURL_REDIR_POST_303

{-| __C declaration:__ @macro CURL_TIMECOND_NONE@

    __defined at:__ @curl\/curl.h 2406:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_TIMECOND_NONE :: RIP.CLong
cURL_TIMECOND_NONE = (0 :: RIP.CLong)

{-| __C declaration:__ @macro CURL_TIMECOND_IFMODSINCE@

    __defined at:__ @curl\/curl.h 2407:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_TIMECOND_IFMODSINCE :: RIP.CLong
cURL_TIMECOND_IFMODSINCE = (1 :: RIP.CLong)

{-| __C declaration:__ @macro CURL_TIMECOND_IFUNMODSINCE@

    __defined at:__ @curl\/curl.h 2408:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_TIMECOND_IFUNMODSINCE :: RIP.CLong
cURL_TIMECOND_IFUNMODSINCE = (2 :: RIP.CLong)

{-| __C declaration:__ @macro CURL_TIMECOND_LASTMOD@

    __defined at:__ @curl\/curl.h 2409:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_TIMECOND_LASTMOD :: RIP.CLong
cURL_TIMECOND_LASTMOD = (3 :: RIP.CLong)

{-| __C declaration:__ @enum curl_TimeCond@

    __defined at:__ @curl\/curl.h 2411:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_TimeCond = Curl_TimeCond
  { unwrapCurl_TimeCond :: RIP.CUInt
  }
  deriving stock (Eq, RIP.Generic, Ord)
  deriving newtype (RIP.HasFFIType)

instance Marshal.StaticSize Curl_TimeCond where

  staticSizeOf = \_ -> (4 :: Int)

  staticAlignment = \_ -> (4 :: Int)

instance Marshal.ReadRaw Curl_TimeCond where

  readRaw =
    \ptr0 ->
          pure Curl_TimeCond
      <*> Marshal.readRawByteOff ptr0 (0 :: Int)

instance Marshal.WriteRaw Curl_TimeCond where

  writeRaw =
    \ptr0 ->
      \s1 ->
        case s1 of
          Curl_TimeCond unwrapCurl_TimeCond2 ->
            Marshal.writeRawByteOff ptr0 (0 :: Int) unwrapCurl_TimeCond2

deriving via Marshal.EquivStorable Curl_TimeCond instance RIP.Storable Curl_TimeCond

deriving via RIP.CUInt instance RIP.Prim Curl_TimeCond

instance CEnum.CEnum Curl_TimeCond where

  type CEnumZ Curl_TimeCond = RIP.CUInt

  toCEnum = Curl_TimeCond

  fromCEnum = RIP.getField @"unwrapCurl_TimeCond"

  declaredValues =
    \_ ->
      CEnum.declaredValuesFromList [(4, RIP.singleton "CURL_TIMECOND_LAST")]

  showsUndeclared =
    CEnum.showsWrappedUndeclared "Curl_TimeCond"

  readPrecUndeclared =
    CEnum.readPrecWrappedUndeclared "Curl_TimeCond"

  isDeclared = CEnum.seqIsDeclared

  mkDeclared = CEnum.seqMkDeclared

instance CEnum.SequentialCEnum Curl_TimeCond where

  minDeclaredValue = CURL_TIMECOND_LAST

  maxDeclaredValue = CURL_TIMECOND_LAST

instance Show Curl_TimeCond where

  showsPrec = CEnum.shows

instance Read Curl_TimeCond where

  readPrec = CEnum.readPrec

  readList = RIP.readListDefault

  readListPrec = RIP.readListPrecDefault

instance ( ty ~ RIP.CUInt
         ) => RIP.HasField "unwrapCurl_TimeCond" (RIP.Ptr Curl_TimeCond) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_TimeCond")

instance HasCField.HasCField Curl_TimeCond "unwrapCurl_TimeCond" where

  type CFieldType Curl_TimeCond "unwrapCurl_TimeCond" =
    RIP.CUInt

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @CURL_TIMECOND_LAST@

    __defined at:__ @curl\/curl.h 2415:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURL_TIMECOND_LAST :: Curl_TimeCond
pattern CURL_TIMECOND_LAST = Curl_TimeCond 4

{-| __C declaration:__ @struct curl_mime@

    __defined at:__ @curl\/curl.h 2427:16@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
data Curl_mime

{-| __C declaration:__ @struct curl_mimepart@

    __defined at:__ @curl\/curl.h 2428:16@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
data Curl_mimepart

{-| __C declaration:__ @macro CURLMIMEOPT_FORMESCAPE@

    __defined at:__ @curl\/curl.h 2431:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLMIMEOPT_FORMESCAPE :: RIP.CLong
cURLMIMEOPT_FORMESCAPE =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CLong) (0 :: RIP.CInt)

{-| __C declaration:__ @enum CURLformoption@

    __defined at:__ @curl\/curl.h 2554:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype CURLformoption = CURLformoption
  { unwrapCURLformoption :: RIP.CUInt
  }
  deriving stock (Eq, RIP.Generic, Ord)
  deriving newtype (RIP.HasFFIType)

instance Marshal.StaticSize CURLformoption where

  staticSizeOf = \_ -> (4 :: Int)

  staticAlignment = \_ -> (4 :: Int)

instance Marshal.ReadRaw CURLformoption where

  readRaw =
    \ptr0 ->
          pure CURLformoption
      <*> Marshal.readRawByteOff ptr0 (0 :: Int)

instance Marshal.WriteRaw CURLformoption where

  writeRaw =
    \ptr0 ->
      \s1 ->
        case s1 of
          CURLformoption unwrapCURLformoption2 ->
            Marshal.writeRawByteOff ptr0 (0 :: Int) unwrapCURLformoption2

deriving via Marshal.EquivStorable CURLformoption instance RIP.Storable CURLformoption

deriving via RIP.CUInt instance RIP.Prim CURLformoption

instance CEnum.CEnum CURLformoption where

  type CEnumZ CURLformoption = RIP.CUInt

  toCEnum = CURLformoption

  fromCEnum = RIP.getField @"unwrapCURLformoption"

  declaredValues =
    \_ ->
      CEnum.declaredValuesFromList [ (0, RIP.singleton "CURLFORM_NOTHING")
                                   , (1, RIP.singleton "CURLFORM_COPYNAME")
                                   , (2, RIP.singleton "CURLFORM_PTRNAME")
                                   , (3, RIP.singleton "CURLFORM_NAMELENGTH")
                                   , (4, RIP.singleton "CURLFORM_COPYCONTENTS")
                                   , (5, RIP.singleton "CURLFORM_PTRCONTENTS")
                                   , (6, RIP.singleton "CURLFORM_CONTENTSLENGTH")
                                   , (7, RIP.singleton "CURLFORM_FILECONTENT")
                                   , (8, RIP.singleton "CURLFORM_ARRAY")
                                   , (9, RIP.singleton "CURLFORM_OBSOLETE")
                                   , (10, RIP.singleton "CURLFORM_FILE")
                                   , (11, RIP.singleton "CURLFORM_BUFFER")
                                   , (12, RIP.singleton "CURLFORM_BUFFERPTR")
                                   , (13, RIP.singleton "CURLFORM_BUFFERLENGTH")
                                   , (14, RIP.singleton "CURLFORM_CONTENTTYPE")
                                   , (15, RIP.singleton "CURLFORM_CONTENTHEADER")
                                   , (16, RIP.singleton "CURLFORM_FILENAME")
                                   , (17, RIP.singleton "CURLFORM_END")
                                   , (18, RIP.singleton "CURLFORM_OBSOLETE2")
                                   , (19, RIP.singleton "CURLFORM_STREAM")
                                   , (20, RIP.singleton "CURLFORM_CONTENTLEN")
                                   , (21, RIP.singleton "CURLFORM_LASTENTRY")
                                   ]

  showsUndeclared =
    CEnum.showsWrappedUndeclared "CURLformoption"

  readPrecUndeclared =
    CEnum.readPrecWrappedUndeclared "CURLformoption"

  isDeclared = CEnum.seqIsDeclared

  mkDeclared = CEnum.seqMkDeclared

instance CEnum.SequentialCEnum CURLformoption where

  minDeclaredValue = CURLFORM_NOTHING

  maxDeclaredValue = CURLFORM_LASTENTRY

instance Show CURLformoption where

  showsPrec = CEnum.shows

instance Read CURLformoption where

  readPrec = CEnum.readPrec

  readList = RIP.readListDefault

  readListPrec = RIP.readListPrecDefault

instance ( ty ~ RIP.CUInt
         ) => RIP.HasField "unwrapCURLformoption" (RIP.Ptr CURLformoption) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCURLformoption")

instance HasCField.HasCField CURLformoption "unwrapCURLformoption" where

  type CFieldType CURLformoption "unwrapCURLformoption" =
    RIP.CUInt

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @CURLFORM_NOTHING@

    __defined at:__ @curl\/curl.h 2556:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLFORM_NOTHING :: CURLformoption
pattern CURLFORM_NOTHING = CURLformoption 0

{-| __C declaration:__ @CURLFORM_COPYNAME@

    __defined at:__ @curl\/curl.h 2557:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLFORM_COPYNAME :: CURLformoption
pattern CURLFORM_COPYNAME = CURLformoption 1

{-| __C declaration:__ @CURLFORM_PTRNAME@

    __defined at:__ @curl\/curl.h 2558:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLFORM_PTRNAME :: CURLformoption
pattern CURLFORM_PTRNAME = CURLformoption 2

{-| __C declaration:__ @CURLFORM_NAMELENGTH@

    __defined at:__ @curl\/curl.h 2559:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLFORM_NAMELENGTH :: CURLformoption
pattern CURLFORM_NAMELENGTH = CURLformoption 3

{-| __C declaration:__ @CURLFORM_COPYCONTENTS@

    __defined at:__ @curl\/curl.h 2560:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLFORM_COPYCONTENTS :: CURLformoption
pattern CURLFORM_COPYCONTENTS = CURLformoption 4

{-| __C declaration:__ @CURLFORM_PTRCONTENTS@

    __defined at:__ @curl\/curl.h 2561:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLFORM_PTRCONTENTS :: CURLformoption
pattern CURLFORM_PTRCONTENTS = CURLformoption 5

{-| __C declaration:__ @CURLFORM_CONTENTSLENGTH@

    __defined at:__ @curl\/curl.h 2562:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLFORM_CONTENTSLENGTH :: CURLformoption
pattern CURLFORM_CONTENTSLENGTH = CURLformoption 6

{-| __C declaration:__ @CURLFORM_FILECONTENT@

    __defined at:__ @curl\/curl.h 2563:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLFORM_FILECONTENT :: CURLformoption
pattern CURLFORM_FILECONTENT = CURLformoption 7

{-| __C declaration:__ @CURLFORM_ARRAY@

    __defined at:__ @curl\/curl.h 2564:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLFORM_ARRAY :: CURLformoption
pattern CURLFORM_ARRAY = CURLformoption 8

{-| __C declaration:__ @CURLFORM_OBSOLETE@

    __defined at:__ @curl\/curl.h 2565:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLFORM_OBSOLETE :: CURLformoption
pattern CURLFORM_OBSOLETE = CURLformoption 9

{-| __C declaration:__ @CURLFORM_FILE@

    __defined at:__ @curl\/curl.h 2566:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLFORM_FILE :: CURLformoption
pattern CURLFORM_FILE = CURLformoption 10

{-| __C declaration:__ @CURLFORM_BUFFER@

    __defined at:__ @curl\/curl.h 2568:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLFORM_BUFFER :: CURLformoption
pattern CURLFORM_BUFFER = CURLformoption 11

{-| __C declaration:__ @CURLFORM_BUFFERPTR@

    __defined at:__ @curl\/curl.h 2569:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLFORM_BUFFERPTR :: CURLformoption
pattern CURLFORM_BUFFERPTR = CURLformoption 12

{-| __C declaration:__ @CURLFORM_BUFFERLENGTH@

    __defined at:__ @curl\/curl.h 2570:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLFORM_BUFFERLENGTH :: CURLformoption
pattern CURLFORM_BUFFERLENGTH = CURLformoption 13

{-| __C declaration:__ @CURLFORM_CONTENTTYPE@

    __defined at:__ @curl\/curl.h 2572:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLFORM_CONTENTTYPE :: CURLformoption
pattern CURLFORM_CONTENTTYPE = CURLformoption 14

{-| __C declaration:__ @CURLFORM_CONTENTHEADER@

    __defined at:__ @curl\/curl.h 2573:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLFORM_CONTENTHEADER :: CURLformoption
pattern CURLFORM_CONTENTHEADER = CURLformoption 15

{-| __C declaration:__ @CURLFORM_FILENAME@

    __defined at:__ @curl\/curl.h 2574:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLFORM_FILENAME :: CURLformoption
pattern CURLFORM_FILENAME = CURLformoption 16

{-| __C declaration:__ @CURLFORM_END@

    __defined at:__ @curl\/curl.h 2575:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLFORM_END :: CURLformoption
pattern CURLFORM_END = CURLformoption 17

{-| __C declaration:__ @CURLFORM_OBSOLETE2@

    __defined at:__ @curl\/curl.h 2576:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLFORM_OBSOLETE2 :: CURLformoption
pattern CURLFORM_OBSOLETE2 = CURLformoption 18

{-| __C declaration:__ @CURLFORM_STREAM@

    __defined at:__ @curl\/curl.h 2578:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLFORM_STREAM :: CURLformoption
pattern CURLFORM_STREAM = CURLformoption 19

{-| __C declaration:__ @CURLFORM_CONTENTLEN@

    __defined at:__ @curl\/curl.h 2579:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLFORM_CONTENTLEN :: CURLformoption
pattern CURLFORM_CONTENTLEN = CURLformoption 20

{-| __C declaration:__ @CURLFORM_LASTENTRY@

    __defined at:__ @curl\/curl.h 2582:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLFORM_LASTENTRY :: CURLformoption
pattern CURLFORM_LASTENTRY = CURLformoption 21

{-| __C declaration:__ @struct curl_forms@

    __defined at:__ @curl\/curl.h 2586:8@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
data Curl_forms = Curl_forms
  { curl_forms_option :: CURLformoption
    {- ^ __C declaration:__ @option@

         __defined at:__ @curl\/curl.h 2587:18@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  , curl_forms_value :: PtrConst.PtrConst RIP.CChar
    {- ^ __C declaration:__ @value@

         __defined at:__ @curl\/curl.h 2588:19@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  }
  deriving stock (Eq, RIP.Generic, Show)

instance Marshal.StaticSize Curl_forms where

  staticSizeOf = \_ -> (16 :: Int)

  staticAlignment = \_ -> (8 :: Int)

instance Marshal.ReadRaw Curl_forms where

  readRaw =
    \ptr0 ->
          pure Curl_forms
      <*> HasCField.readRaw (RIP.Proxy @"curl_forms_option") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_forms_value") ptr0

instance Marshal.WriteRaw Curl_forms where

  writeRaw =
    \ptr0 ->
      \s1 ->
        case s1 of
          Curl_forms curl_forms_option2 curl_forms_value3 ->
               HasCField.writeRaw (RIP.Proxy @"curl_forms_option") ptr0 curl_forms_option2
            >> HasCField.writeRaw (RIP.Proxy @"curl_forms_value") ptr0 curl_forms_value3

deriving via Marshal.EquivStorable Curl_forms instance RIP.Storable Curl_forms

instance HasCField.HasCField Curl_forms "curl_forms_option" where

  type CFieldType Curl_forms "curl_forms_option" =
    CURLformoption

  offset# = \_ -> \_ -> 0

instance ( ty ~ CURLformoption
         ) => RIP.HasField "curl_forms_option" (RIP.Ptr Curl_forms) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_forms_option")

instance HasCField.HasCField Curl_forms "curl_forms_value" where

  type CFieldType Curl_forms "curl_forms_value" =
    PtrConst.PtrConst RIP.CChar

  offset# = \_ -> \_ -> 8

instance ( ty ~ PtrConst.PtrConst RIP.CChar
         ) => RIP.HasField "curl_forms_value" (RIP.Ptr Curl_forms) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_forms_value")

{-| __C declaration:__ @enum CURLFORMcode@

    __defined at:__ @curl\/curl.h 2607:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype CURLFORMcode = CURLFORMcode
  { unwrapCURLFORMcode :: RIP.CUInt
  }
  deriving stock (Eq, RIP.Generic, Ord)
  deriving newtype (RIP.HasFFIType)

instance Marshal.StaticSize CURLFORMcode where

  staticSizeOf = \_ -> (4 :: Int)

  staticAlignment = \_ -> (4 :: Int)

instance Marshal.ReadRaw CURLFORMcode where

  readRaw =
    \ptr0 ->
          pure CURLFORMcode
      <*> Marshal.readRawByteOff ptr0 (0 :: Int)

instance Marshal.WriteRaw CURLFORMcode where

  writeRaw =
    \ptr0 ->
      \s1 ->
        case s1 of
          CURLFORMcode unwrapCURLFORMcode2 ->
            Marshal.writeRawByteOff ptr0 (0 :: Int) unwrapCURLFORMcode2

deriving via Marshal.EquivStorable CURLFORMcode instance RIP.Storable CURLFORMcode

deriving via RIP.CUInt instance RIP.Prim CURLFORMcode

instance CEnum.CEnum CURLFORMcode where

  type CEnumZ CURLFORMcode = RIP.CUInt

  toCEnum = CURLFORMcode

  fromCEnum = RIP.getField @"unwrapCURLFORMcode"

  declaredValues =
    \_ ->
      CEnum.declaredValuesFromList [ (0, RIP.singleton "CURL_FORMADD_OK")
                                   , (1, RIP.singleton "CURL_FORMADD_MEMORY")
                                   , (2, RIP.singleton "CURL_FORMADD_OPTION_TWICE")
                                   , (3, RIP.singleton "CURL_FORMADD_NULL")
                                   , (4, RIP.singleton "CURL_FORMADD_UNKNOWN_OPTION")
                                   , (5, RIP.singleton "CURL_FORMADD_INCOMPLETE")
                                   , (6, RIP.singleton "CURL_FORMADD_ILLEGAL_ARRAY")
                                   , (7, RIP.singleton "CURL_FORMADD_DISABLED")
                                   , (8, RIP.singleton "CURL_FORMADD_LAST")
                                   ]

  showsUndeclared =
    CEnum.showsWrappedUndeclared "CURLFORMcode"

  readPrecUndeclared =
    CEnum.readPrecWrappedUndeclared "CURLFORMcode"

  isDeclared = CEnum.seqIsDeclared

  mkDeclared = CEnum.seqMkDeclared

instance CEnum.SequentialCEnum CURLFORMcode where

  minDeclaredValue = CURL_FORMADD_OK

  maxDeclaredValue = CURL_FORMADD_LAST

instance Show CURLFORMcode where

  showsPrec = CEnum.shows

instance Read CURLFORMcode where

  readPrec = CEnum.readPrec

  readList = RIP.readListDefault

  readListPrec = RIP.readListPrecDefault

instance ( ty ~ RIP.CUInt
         ) => RIP.HasField "unwrapCURLFORMcode" (RIP.Ptr CURLFORMcode) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCURLFORMcode")

instance HasCField.HasCField CURLFORMcode "unwrapCURLFORMcode" where

  type CFieldType CURLFORMcode "unwrapCURLFORMcode" =
    RIP.CUInt

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @CURL_FORMADD_OK@

    __defined at:__ @curl\/curl.h 2608:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURL_FORMADD_OK :: CURLFORMcode
pattern CURL_FORMADD_OK = CURLFORMcode 0

{-| __C declaration:__ @CURL_FORMADD_MEMORY@

    __defined at:__ @curl\/curl.h 2610:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURL_FORMADD_MEMORY :: CURLFORMcode
pattern CURL_FORMADD_MEMORY = CURLFORMcode 1

{-| __C declaration:__ @CURL_FORMADD_OPTION_TWICE@

    __defined at:__ @curl\/curl.h 2611:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURL_FORMADD_OPTION_TWICE :: CURLFORMcode
pattern CURL_FORMADD_OPTION_TWICE = CURLFORMcode 2

{-| __C declaration:__ @CURL_FORMADD_NULL@

    __defined at:__ @curl\/curl.h 2612:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURL_FORMADD_NULL :: CURLFORMcode
pattern CURL_FORMADD_NULL = CURLFORMcode 3

{-| __C declaration:__ @CURL_FORMADD_UNKNOWN_OPTION@

    __defined at:__ @curl\/curl.h 2613:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURL_FORMADD_UNKNOWN_OPTION :: CURLFORMcode
pattern CURL_FORMADD_UNKNOWN_OPTION = CURLFORMcode 4

{-| __C declaration:__ @CURL_FORMADD_INCOMPLETE@

    __defined at:__ @curl\/curl.h 2614:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURL_FORMADD_INCOMPLETE :: CURLFORMcode
pattern CURL_FORMADD_INCOMPLETE = CURLFORMcode 5

{-| __C declaration:__ @CURL_FORMADD_ILLEGAL_ARRAY@

    __defined at:__ @curl\/curl.h 2615:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURL_FORMADD_ILLEGAL_ARRAY :: CURLFORMcode
pattern CURL_FORMADD_ILLEGAL_ARRAY = CURLFORMcode 6

{-| __C declaration:__ @CURL_FORMADD_DISABLED@

    __defined at:__ @curl\/curl.h 2617:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURL_FORMADD_DISABLED :: CURLFORMcode
pattern CURL_FORMADD_DISABLED = CURLFORMcode 7

{-| __C declaration:__ @CURL_FORMADD_LAST@

    __defined at:__ @curl\/curl.h 2619:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURL_FORMADD_LAST :: CURLFORMcode
pattern CURL_FORMADD_LAST = CURLFORMcode 8

{-| Auxiliary type used by 'Curl_formget_callback'

    __C declaration:__ @curl_formget_callback@

    __defined at:__ @curl\/curl.h 2644:18@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_formget_callback_Aux = Curl_formget_callback_Aux
  { unwrapCurl_formget_callback_Aux :: RIP.Ptr RIP.Void -> PtrConst.PtrConst RIP.CChar -> HsBindgen.Runtime.LibC.CSize -> IO HsBindgen.Runtime.LibC.CSize
  }
  deriving stock (RIP.Generic)
  deriving newtype (RIP.HasFFIType)

-- __unique:__ @toCurl_formget_callback_Aux@
foreign import ccall safe "wrapper" hs_bindgen_7b354c4e5e019149_base ::
     (RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> RIP.Word64 -> IO RIP.Word64)
  -> IO (RIP.FunPtr (RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> RIP.Word64 -> IO RIP.Word64))

-- __unique:__ @toCurl_formget_callback_Aux@
hs_bindgen_7b354c4e5e019149 ::
     Curl_formget_callback_Aux
  -> IO (RIP.FunPtr Curl_formget_callback_Aux)
hs_bindgen_7b354c4e5e019149 =
  \fun0 ->
    fmap RIP.castFunPtrFromFFIType (hs_bindgen_7b354c4e5e019149_base (RIP.toFFIType fun0))

-- __unique:__ @fromCurl_formget_callback_Aux@
foreign import ccall safe "dynamic" hs_bindgen_73fb960233360c06_base ::
     RIP.FunPtr (RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> RIP.Word64 -> IO RIP.Word64)
  -> RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> RIP.Word64 -> IO RIP.Word64

-- __unique:__ @fromCurl_formget_callback_Aux@
hs_bindgen_73fb960233360c06 ::
     RIP.FunPtr Curl_formget_callback_Aux
  -> Curl_formget_callback_Aux
hs_bindgen_73fb960233360c06 =
  \funPtr0 ->
    RIP.fromFFIType (hs_bindgen_73fb960233360c06_base (RIP.castFunPtrToFFIType funPtr0))

instance RIP.ToFunPtr Curl_formget_callback_Aux where

  toFunPtr = hs_bindgen_7b354c4e5e019149

instance RIP.FromFunPtr Curl_formget_callback_Aux where

  fromFunPtr = hs_bindgen_73fb960233360c06

instance ( ty ~ (RIP.Ptr RIP.Void -> PtrConst.PtrConst RIP.CChar -> HsBindgen.Runtime.LibC.CSize -> IO HsBindgen.Runtime.LibC.CSize)
         ) => RIP.HasField "unwrapCurl_formget_callback_Aux" (RIP.Ptr Curl_formget_callback_Aux) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_formget_callback_Aux")

instance HasCField.HasCField Curl_formget_callback_Aux "unwrapCurl_formget_callback_Aux" where

  type CFieldType Curl_formget_callback_Aux "unwrapCurl_formget_callback_Aux" =
    RIP.Ptr RIP.Void -> PtrConst.PtrConst RIP.CChar -> HsBindgen.Runtime.LibC.CSize -> IO HsBindgen.Runtime.LibC.CSize

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @curl_formget_callback@

    __defined at:__ @curl\/curl.h 2644:18@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_formget_callback = Curl_formget_callback
  { unwrapCurl_formget_callback :: RIP.FunPtr Curl_formget_callback_Aux
  }
  deriving stock (Eq, RIP.Generic, Ord, Show)
  deriving newtype
    ( RIP.HasFFIType
    , Marshal.ReadRaw
    , Marshal.StaticSize
    , RIP.Storable
    , Marshal.WriteRaw
    )

instance ( ty ~ RIP.FunPtr Curl_formget_callback_Aux
         ) => RIP.HasField "unwrapCurl_formget_callback" (RIP.Ptr Curl_formget_callback) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_formget_callback")

instance HasCField.HasCField Curl_formget_callback "unwrapCurl_formget_callback" where

  type CFieldType Curl_formget_callback "unwrapCurl_formget_callback" =
    RIP.FunPtr Curl_formget_callback_Aux

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @struct curl_slist@

    __defined at:__ @curl\/curl.h 2793:8@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
data Curl_slist = Curl_slist
  { curl_slist_data :: RIP.Ptr RIP.CChar
    {- ^ __C declaration:__ @data@

         __defined at:__ @curl\/curl.h 2794:9@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  , curl_slist_next :: RIP.Ptr Curl_slist
    {- ^ __C declaration:__ @next@

         __defined at:__ @curl\/curl.h 2795:22@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  }
  deriving stock (Eq, RIP.Generic, Show)

instance Marshal.StaticSize Curl_slist where

  staticSizeOf = \_ -> (16 :: Int)

  staticAlignment = \_ -> (8 :: Int)

instance Marshal.ReadRaw Curl_slist where

  readRaw =
    \ptr0 ->
          pure Curl_slist
      <*> HasCField.readRaw (RIP.Proxy @"curl_slist_data") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_slist_next") ptr0

instance Marshal.WriteRaw Curl_slist where

  writeRaw =
    \ptr0 ->
      \s1 ->
        case s1 of
          Curl_slist curl_slist_data2 curl_slist_next3 ->
               HasCField.writeRaw (RIP.Proxy @"curl_slist_data") ptr0 curl_slist_data2
            >> HasCField.writeRaw (RIP.Proxy @"curl_slist_next") ptr0 curl_slist_next3

deriving via Marshal.EquivStorable Curl_slist instance RIP.Storable Curl_slist

instance HasCField.HasCField Curl_slist "curl_slist_data" where

  type CFieldType Curl_slist "curl_slist_data" =
    RIP.Ptr RIP.CChar

  offset# = \_ -> \_ -> 0

instance ( ty ~ RIP.Ptr RIP.CChar
         ) => RIP.HasField "curl_slist_data" (RIP.Ptr Curl_slist) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_slist_data")

instance HasCField.HasCField Curl_slist "curl_slist_next" where

  type CFieldType Curl_slist "curl_slist_next" =
    RIP.Ptr Curl_slist

  offset# = \_ -> \_ -> 8

instance ( ty ~ RIP.Ptr Curl_slist
         ) => RIP.HasField "curl_slist_next" (RIP.Ptr Curl_slist) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_slist_next")

{-| __C declaration:__ @struct curl_ssl_backend@

    __defined at:__ @curl\/curl.h 2824:8@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
data Curl_ssl_backend = Curl_ssl_backend
  { curl_ssl_backend_id :: Curl_sslbackend
    {- ^ __C declaration:__ @id@

         __defined at:__ @curl\/curl.h 2825:19@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  , curl_ssl_backend_name :: PtrConst.PtrConst RIP.CChar
    {- ^ __C declaration:__ @name@

         __defined at:__ @curl\/curl.h 2826:15@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  }
  deriving stock (Eq, RIP.Generic, Show)

instance Marshal.StaticSize Curl_ssl_backend where

  staticSizeOf = \_ -> (16 :: Int)

  staticAlignment = \_ -> (8 :: Int)

instance Marshal.ReadRaw Curl_ssl_backend where

  readRaw =
    \ptr0 ->
          pure Curl_ssl_backend
      <*> HasCField.readRaw (RIP.Proxy @"curl_ssl_backend_id") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_ssl_backend_name") ptr0

instance Marshal.WriteRaw Curl_ssl_backend where

  writeRaw =
    \ptr0 ->
      \s1 ->
        case s1 of
          Curl_ssl_backend curl_ssl_backend_id2 curl_ssl_backend_name3 ->
               HasCField.writeRaw (RIP.Proxy @"curl_ssl_backend_id") ptr0 curl_ssl_backend_id2
            >> HasCField.writeRaw (RIP.Proxy @"curl_ssl_backend_name") ptr0 curl_ssl_backend_name3

deriving via Marshal.EquivStorable Curl_ssl_backend instance RIP.Storable Curl_ssl_backend

instance HasCField.HasCField Curl_ssl_backend "curl_ssl_backend_id" where

  type CFieldType Curl_ssl_backend "curl_ssl_backend_id" =
    Curl_sslbackend

  offset# = \_ -> \_ -> 0

instance ( ty ~ Curl_sslbackend
         ) => RIP.HasField "curl_ssl_backend_id" (RIP.Ptr Curl_ssl_backend) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_ssl_backend_id")

instance HasCField.HasCField Curl_ssl_backend "curl_ssl_backend_name" where

  type CFieldType Curl_ssl_backend "curl_ssl_backend_name" =
    PtrConst.PtrConst RIP.CChar

  offset# = \_ -> \_ -> 8

instance ( ty ~ PtrConst.PtrConst RIP.CChar
         ) => RIP.HasField "curl_ssl_backend_name" (RIP.Ptr Curl_ssl_backend) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_ssl_backend_name")

{-| __C declaration:__ @enum CURLsslset@

    __defined at:__ @curl\/curl.h 2830:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype CURLsslset = CURLsslset
  { unwrapCURLsslset :: RIP.CUInt
  }
  deriving stock (Eq, RIP.Generic, Ord)
  deriving newtype (RIP.HasFFIType)

instance Marshal.StaticSize CURLsslset where

  staticSizeOf = \_ -> (4 :: Int)

  staticAlignment = \_ -> (4 :: Int)

instance Marshal.ReadRaw CURLsslset where

  readRaw =
    \ptr0 ->
          pure CURLsslset
      <*> Marshal.readRawByteOff ptr0 (0 :: Int)

instance Marshal.WriteRaw CURLsslset where

  writeRaw =
    \ptr0 ->
      \s1 ->
        case s1 of
          CURLsslset unwrapCURLsslset2 ->
            Marshal.writeRawByteOff ptr0 (0 :: Int) unwrapCURLsslset2

deriving via Marshal.EquivStorable CURLsslset instance RIP.Storable CURLsslset

deriving via RIP.CUInt instance RIP.Prim CURLsslset

instance CEnum.CEnum CURLsslset where

  type CEnumZ CURLsslset = RIP.CUInt

  toCEnum = CURLsslset

  fromCEnum = RIP.getField @"unwrapCURLsslset"

  declaredValues =
    \_ ->
      CEnum.declaredValuesFromList [ (0, RIP.singleton "CURLSSLSET_OK")
                                   , (1, RIP.singleton "CURLSSLSET_UNKNOWN_BACKEND")
                                   , (2, RIP.singleton "CURLSSLSET_TOO_LATE")
                                   , (3, RIP.singleton "CURLSSLSET_NO_BACKENDS")
                                   ]

  showsUndeclared =
    CEnum.showsWrappedUndeclared "CURLsslset"

  readPrecUndeclared =
    CEnum.readPrecWrappedUndeclared "CURLsslset"

  isDeclared = CEnum.seqIsDeclared

  mkDeclared = CEnum.seqMkDeclared

instance CEnum.SequentialCEnum CURLsslset where

  minDeclaredValue = CURLSSLSET_OK

  maxDeclaredValue = CURLSSLSET_NO_BACKENDS

instance Show CURLsslset where

  showsPrec = CEnum.shows

instance Read CURLsslset where

  readPrec = CEnum.readPrec

  readList = RIP.readListDefault

  readListPrec = RIP.readListPrecDefault

instance ( ty ~ RIP.CUInt
         ) => RIP.HasField "unwrapCURLsslset" (RIP.Ptr CURLsslset) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCURLsslset")

instance HasCField.HasCField CURLsslset "unwrapCURLsslset" where

  type CFieldType CURLsslset "unwrapCURLsslset" =
    RIP.CUInt

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @CURLSSLSET_OK@

    __defined at:__ @curl\/curl.h 2831:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLSSLSET_OK :: CURLsslset
pattern CURLSSLSET_OK = CURLsslset 0

{-| __C declaration:__ @CURLSSLSET_UNKNOWN_BACKEND@

    __defined at:__ @curl\/curl.h 2832:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLSSLSET_UNKNOWN_BACKEND :: CURLsslset
pattern CURLSSLSET_UNKNOWN_BACKEND = CURLsslset 1

{-| __C declaration:__ @CURLSSLSET_TOO_LATE@

    __defined at:__ @curl\/curl.h 2833:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLSSLSET_TOO_LATE :: CURLsslset
pattern CURLSSLSET_TOO_LATE = CURLsslset 2

{-| __C declaration:__ @CURLSSLSET_NO_BACKENDS@

    __defined at:__ @curl\/curl.h 2834:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLSSLSET_NO_BACKENDS :: CURLsslset
pattern CURLSSLSET_NO_BACKENDS = CURLsslset 3

{-| __C declaration:__ @struct curl_certinfo@

    __defined at:__ @curl\/curl.h 2873:8@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
data Curl_certinfo = Curl_certinfo
  { curl_certinfo_num_of_certs :: RIP.CInt
    {- ^ __C declaration:__ @num_of_certs@

         __defined at:__ @curl\/curl.h 2874:7@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  , curl_certinfo_certinfo :: RIP.Ptr (RIP.Ptr Curl_slist)
    {- ^ __C declaration:__ @certinfo@

         __defined at:__ @curl\/curl.h 2875:23@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  }
  deriving stock (Eq, RIP.Generic, Show)

instance Marshal.StaticSize Curl_certinfo where

  staticSizeOf = \_ -> (16 :: Int)

  staticAlignment = \_ -> (8 :: Int)

instance Marshal.ReadRaw Curl_certinfo where

  readRaw =
    \ptr0 ->
          pure Curl_certinfo
      <*> HasCField.readRaw (RIP.Proxy @"curl_certinfo_num_of_certs") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_certinfo_certinfo") ptr0

instance Marshal.WriteRaw Curl_certinfo where

  writeRaw =
    \ptr0 ->
      \s1 ->
        case s1 of
          Curl_certinfo curl_certinfo_num_of_certs2 curl_certinfo_certinfo3 ->
               HasCField.writeRaw (RIP.Proxy @"curl_certinfo_num_of_certs") ptr0 curl_certinfo_num_of_certs2
            >> HasCField.writeRaw (RIP.Proxy @"curl_certinfo_certinfo") ptr0 curl_certinfo_certinfo3

deriving via Marshal.EquivStorable Curl_certinfo instance RIP.Storable Curl_certinfo

instance HasCField.HasCField Curl_certinfo "curl_certinfo_num_of_certs" where

  type CFieldType Curl_certinfo "curl_certinfo_num_of_certs" =
    RIP.CInt

  offset# = \_ -> \_ -> 0

instance ( ty ~ RIP.CInt
         ) => RIP.HasField "curl_certinfo_num_of_certs" (RIP.Ptr Curl_certinfo) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_certinfo_num_of_certs")

instance HasCField.HasCField Curl_certinfo "curl_certinfo_certinfo" where

  type CFieldType Curl_certinfo "curl_certinfo_certinfo" =
    RIP.Ptr (RIP.Ptr Curl_slist)

  offset# = \_ -> \_ -> 8

instance ( ty ~ RIP.Ptr (RIP.Ptr Curl_slist)
         ) => RIP.HasField "curl_certinfo_certinfo" (RIP.Ptr Curl_certinfo) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_certinfo_certinfo")

{-| __C declaration:__ @struct curl_tlssessioninfo@

    __defined at:__ @curl\/curl.h 2884:8@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
data Curl_tlssessioninfo = Curl_tlssessioninfo
  { curl_tlssessioninfo_backend :: Curl_sslbackend
    {- ^ __C declaration:__ @backend@

         __defined at:__ @curl\/curl.h 2885:19@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  , curl_tlssessioninfo_internals :: RIP.Ptr RIP.Void
    {- ^ __C declaration:__ @internals@

         __defined at:__ @curl\/curl.h 2886:9@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  }
  deriving stock (Eq, RIP.Generic, Show)

instance Marshal.StaticSize Curl_tlssessioninfo where

  staticSizeOf = \_ -> (16 :: Int)

  staticAlignment = \_ -> (8 :: Int)

instance Marshal.ReadRaw Curl_tlssessioninfo where

  readRaw =
    \ptr0 ->
          pure Curl_tlssessioninfo
      <*> HasCField.readRaw (RIP.Proxy @"curl_tlssessioninfo_backend") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_tlssessioninfo_internals") ptr0

instance Marshal.WriteRaw Curl_tlssessioninfo where

  writeRaw =
    \ptr0 ->
      \s1 ->
        case s1 of
          Curl_tlssessioninfo
            curl_tlssessioninfo_backend2
            curl_tlssessioninfo_internals3 ->
                 HasCField.writeRaw (RIP.Proxy @"curl_tlssessioninfo_backend") ptr0 curl_tlssessioninfo_backend2
              >> HasCField.writeRaw (RIP.Proxy @"curl_tlssessioninfo_internals") ptr0 curl_tlssessioninfo_internals3

deriving via Marshal.EquivStorable Curl_tlssessioninfo instance RIP.Storable Curl_tlssessioninfo

instance HasCField.HasCField Curl_tlssessioninfo "curl_tlssessioninfo_backend" where

  type CFieldType Curl_tlssessioninfo "curl_tlssessioninfo_backend" =
    Curl_sslbackend

  offset# = \_ -> \_ -> 0

instance ( ty ~ Curl_sslbackend
         ) => RIP.HasField "curl_tlssessioninfo_backend" (RIP.Ptr Curl_tlssessioninfo) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_tlssessioninfo_backend")

instance HasCField.HasCField Curl_tlssessioninfo "curl_tlssessioninfo_internals" where

  type CFieldType Curl_tlssessioninfo "curl_tlssessioninfo_internals" =
    RIP.Ptr RIP.Void

  offset# = \_ -> \_ -> 8

instance ( ty ~ RIP.Ptr RIP.Void
         ) => RIP.HasField "curl_tlssessioninfo_internals" (RIP.Ptr Curl_tlssessioninfo) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_tlssessioninfo_internals")

{-| __C declaration:__ @macro CURLINFO_PTR@

    __defined at:__ @curl\/curl.h 2893:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLINFO_PTR :: RIP.CInt
cURLINFO_PTR = (4194304 :: RIP.CInt)

{-| __C declaration:__ @macro CURLINFO_MASK@

    __defined at:__ @curl\/curl.h 2896:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLINFO_MASK :: RIP.CInt
cURLINFO_MASK = (1048575 :: RIP.CInt)

{-| __C declaration:__ @macro CURLINFO_TYPEMASK@

    __defined at:__ @curl\/curl.h 2897:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLINFO_TYPEMASK :: RIP.CInt
cURLINFO_TYPEMASK = (15728640 :: RIP.CInt)

{-| __C declaration:__ @enum CURLINFO@

    __defined at:__ @curl\/curl.h 2899:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype CURLINFO = CURLINFO
  { unwrapCURLINFO :: RIP.CUInt
  }
  deriving stock (Eq, RIP.Generic, Ord)
  deriving newtype (RIP.HasFFIType)

instance Marshal.StaticSize CURLINFO where

  staticSizeOf = \_ -> (4 :: Int)

  staticAlignment = \_ -> (4 :: Int)

instance Marshal.ReadRaw CURLINFO where

  readRaw =
    \ptr0 ->
          pure CURLINFO
      <*> Marshal.readRawByteOff ptr0 (0 :: Int)

instance Marshal.WriteRaw CURLINFO where

  writeRaw =
    \ptr0 ->
      \s1 ->
        case s1 of
          CURLINFO unwrapCURLINFO2 ->
            Marshal.writeRawByteOff ptr0 (0 :: Int) unwrapCURLINFO2

deriving via Marshal.EquivStorable CURLINFO instance RIP.Storable CURLINFO

deriving via RIP.CUInt instance RIP.Prim CURLINFO

instance CEnum.CEnum CURLINFO where

  type CEnumZ CURLINFO = RIP.CUInt

  toCEnum = CURLINFO

  fromCEnum = RIP.getField @"unwrapCURLINFO"

  declaredValues =
    \_ ->
      CEnum.declaredValuesFromList [ (0, RIP.singleton "CURLINFO_NONE")
                                   , (70, RIP.singleton "CURLINFO_LASTONE")
                                   , (1048577, RIP.singleton "CURLINFO_EFFECTIVE_URL")
                                   , (1048594, RIP.singleton "CURLINFO_CONTENT_TYPE")
                                   , (1048597, RIP.singleton "CURLINFO_PRIVATE")
                                   , (1048606, RIP.singleton "CURLINFO_FTP_ENTRY_PATH")
                                   , (1048607, RIP.singleton "CURLINFO_REDIRECT_URL")
                                   , (1048608, RIP.singleton "CURLINFO_PRIMARY_IP")
                                   , (1048612, RIP.singleton "CURLINFO_RTSP_SESSION_ID")
                                   , (1048617, RIP.singleton "CURLINFO_LOCAL_IP")
                                   , (1048625, RIP.singleton "CURLINFO_SCHEME")
                                   , (1048634, RIP.singleton "CURLINFO_EFFECTIVE_METHOD")
                                   , (1048636, RIP.singleton "CURLINFO_REFERER")
                                   , (1048637, RIP.singleton "CURLINFO_CAINFO")
                                   , (1048638, RIP.singleton "CURLINFO_CAPATH")
                                   , (2097154, RIP.singleton "CURLINFO_RESPONSE_CODE")
                                   , (2097163, RIP.singleton "CURLINFO_HEADER_SIZE")
                                   , (2097164, RIP.singleton "CURLINFO_REQUEST_SIZE")
                                   , (2097165, RIP.singleton "CURLINFO_SSL_VERIFYRESULT")
                                   , (2097166, RIP.singleton "CURLINFO_FILETIME")
                                   , (2097172, RIP.singleton "CURLINFO_REDIRECT_COUNT")
                                   , (2097174, RIP.singleton "CURLINFO_HTTP_CONNECTCODE")
                                   , (2097175, RIP.singleton "CURLINFO_HTTPAUTH_AVAIL")
                                   , (2097176, RIP.singleton "CURLINFO_PROXYAUTH_AVAIL")
                                   , (2097177, RIP.singleton "CURLINFO_OS_ERRNO")
                                   , (2097178, RIP.singleton "CURLINFO_NUM_CONNECTS")
                                   , (2097181, RIP.singleton "CURLINFO_LASTSOCKET")
                                   , (2097187, RIP.singleton "CURLINFO_CONDITION_UNMET")
                                   , (2097189, RIP.singleton "CURLINFO_RTSP_CLIENT_CSEQ")
                                   , (2097190, RIP.singleton "CURLINFO_RTSP_SERVER_CSEQ")
                                   , (2097191, RIP.singleton "CURLINFO_RTSP_CSEQ_RECV")
                                   , (2097192, RIP.singleton "CURLINFO_PRIMARY_PORT")
                                   , (2097194, RIP.singleton "CURLINFO_LOCAL_PORT")
                                   , (2097198, RIP.singleton "CURLINFO_HTTP_VERSION")
                                   , (2097199, RIP.singleton "CURLINFO_PROXY_SSL_VERIFYRESULT")
                                   , (2097200, RIP.singleton "CURLINFO_PROTOCOL")
                                   , (2097211, RIP.singleton "CURLINFO_PROXY_ERROR")
                                   , (2097218, RIP.singleton "CURLINFO_USED_PROXY")
                                   , (2097221, RIP.singleton "CURLINFO_HTTPAUTH_USED")
                                   , (2097222, RIP.singleton "CURLINFO_PROXYAUTH_USED")
                                   , (3145731, RIP.singleton "CURLINFO_TOTAL_TIME")
                                   , (3145732, RIP.singleton "CURLINFO_NAMELOOKUP_TIME")
                                   , (3145733, RIP.singleton "CURLINFO_CONNECT_TIME")
                                   , (3145734, RIP.singleton "CURLINFO_PRETRANSFER_TIME")
                                   , (3145735, RIP.singleton "CURLINFO_SIZE_UPLOAD")
                                   , (3145736, RIP.singleton "CURLINFO_SIZE_DOWNLOAD")
                                   , (3145737, RIP.singleton "CURLINFO_SPEED_DOWNLOAD")
                                   , (3145738, RIP.singleton "CURLINFO_SPEED_UPLOAD")
                                   , (3145743, RIP.singleton "CURLINFO_CONTENT_LENGTH_DOWNLOAD")
                                   , (3145744, RIP.singleton "CURLINFO_CONTENT_LENGTH_UPLOAD")
                                   , (3145745, RIP.singleton "CURLINFO_STARTTRANSFER_TIME")
                                   , (3145747, RIP.singleton "CURLINFO_REDIRECT_TIME")
                                   , (3145761, RIP.singleton "CURLINFO_APPCONNECT_TIME")
                                   , (4194331, RIP.singleton "CURLINFO_SSL_ENGINES")
                                   , (4194332, RIP.singleton "CURLINFO_COOKIELIST")
                                   , (4194338, RIP.singleton "CURLINFO_CERTINFO")
                                   , (4194347, RIP.singleton "CURLINFO_TLS_SESSION")
                                   , (4194349, RIP.singleton "CURLINFO_TLS_SSL_PTR")
                                   , (5242924, RIP.singleton "CURLINFO_ACTIVESOCKET")
                                   , (6291463, RIP.singleton "CURLINFO_SIZE_UPLOAD_T")
                                   , (6291464, RIP.singleton "CURLINFO_SIZE_DOWNLOAD_T")
                                   , (6291465, RIP.singleton "CURLINFO_SPEED_DOWNLOAD_T")
                                   , (6291466, RIP.singleton "CURLINFO_SPEED_UPLOAD_T")
                                   , (6291470, RIP.singleton "CURLINFO_FILETIME_T")
                                   , (6291471, RIP.singleton "CURLINFO_CONTENT_LENGTH_DOWNLOAD_T")
                                   , (6291472, RIP.singleton "CURLINFO_CONTENT_LENGTH_UPLOAD_T")
                                   , (6291506, RIP.singleton "CURLINFO_TOTAL_TIME_T")
                                   , (6291507, RIP.singleton "CURLINFO_NAMELOOKUP_TIME_T")
                                   , (6291508, RIP.singleton "CURLINFO_CONNECT_TIME_T")
                                   , (6291509, RIP.singleton "CURLINFO_PRETRANSFER_TIME_T")
                                   , (6291510, RIP.singleton "CURLINFO_STARTTRANSFER_TIME_T")
                                   , (6291511, RIP.singleton "CURLINFO_REDIRECT_TIME_T")
                                   , (6291512, RIP.singleton "CURLINFO_APPCONNECT_TIME_T")
                                   , (6291513, RIP.singleton "CURLINFO_RETRY_AFTER")
                                   , (6291519, RIP.singleton "CURLINFO_XFER_ID")
                                   , (6291520, RIP.singleton "CURLINFO_CONN_ID")
                                   , (6291521, RIP.singleton "CURLINFO_QUEUE_TIME_T")
                                   , (6291523, RIP.singleton "CURLINFO_POSTTRANSFER_TIME_T")
                                   , (6291524, RIP.singleton "CURLINFO_EARLYDATA_SENT_T")
                                   ]

  showsUndeclared =
    CEnum.showsWrappedUndeclared "CURLINFO"

  readPrecUndeclared =
    CEnum.readPrecWrappedUndeclared "CURLINFO"

instance Show CURLINFO where

  showsPrec = CEnum.shows

instance Read CURLINFO where

  readPrec = CEnum.readPrec

  readList = RIP.readListDefault

  readListPrec = RIP.readListPrecDefault

instance ( ty ~ RIP.CUInt
         ) => RIP.HasField "unwrapCURLINFO" (RIP.Ptr CURLINFO) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCURLINFO")

instance HasCField.HasCField CURLINFO "unwrapCURLINFO" where

  type CFieldType CURLINFO "unwrapCURLINFO" = RIP.CUInt

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @CURLINFO_NONE@

    __defined at:__ @curl\/curl.h 2900:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_NONE :: CURLINFO
pattern CURLINFO_NONE = CURLINFO 0

{-| __C declaration:__ @CURLINFO_EFFECTIVE_URL@

    __defined at:__ @curl\/curl.h 2901:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_EFFECTIVE_URL :: CURLINFO
pattern CURLINFO_EFFECTIVE_URL = CURLINFO 1048577

{-| __C declaration:__ @CURLINFO_RESPONSE_CODE@

    __defined at:__ @curl\/curl.h 2902:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_RESPONSE_CODE :: CURLINFO
pattern CURLINFO_RESPONSE_CODE = CURLINFO 2097154

{-| __C declaration:__ @CURLINFO_TOTAL_TIME@

    __defined at:__ @curl\/curl.h 2903:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_TOTAL_TIME :: CURLINFO
pattern CURLINFO_TOTAL_TIME = CURLINFO 3145731

{-| __C declaration:__ @CURLINFO_NAMELOOKUP_TIME@

    __defined at:__ @curl\/curl.h 2904:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_NAMELOOKUP_TIME :: CURLINFO
pattern CURLINFO_NAMELOOKUP_TIME = CURLINFO 3145732

{-| __C declaration:__ @CURLINFO_CONNECT_TIME@

    __defined at:__ @curl\/curl.h 2905:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_CONNECT_TIME :: CURLINFO
pattern CURLINFO_CONNECT_TIME = CURLINFO 3145733

{-| __C declaration:__ @CURLINFO_PRETRANSFER_TIME@

    __defined at:__ @curl\/curl.h 2906:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_PRETRANSFER_TIME :: CURLINFO
pattern CURLINFO_PRETRANSFER_TIME = CURLINFO 3145734

{-| __C declaration:__ @CURLINFO_SIZE_UPLOAD@

    __defined at:__ @curl\/curl.h 2907:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_SIZE_UPLOAD :: CURLINFO
pattern CURLINFO_SIZE_UPLOAD = CURLINFO 3145735

{-| __C declaration:__ @CURLINFO_SIZE_UPLOAD_T@

    __defined at:__ @curl\/curl.h 2909:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_SIZE_UPLOAD_T :: CURLINFO
pattern CURLINFO_SIZE_UPLOAD_T = CURLINFO 6291463

{-| __C declaration:__ @CURLINFO_SIZE_DOWNLOAD@

    __defined at:__ @curl\/curl.h 2910:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_SIZE_DOWNLOAD :: CURLINFO
pattern CURLINFO_SIZE_DOWNLOAD = CURLINFO 3145736

{-| __C declaration:__ @CURLINFO_SIZE_DOWNLOAD_T@

    __defined at:__ @curl\/curl.h 2913:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_SIZE_DOWNLOAD_T :: CURLINFO
pattern CURLINFO_SIZE_DOWNLOAD_T = CURLINFO 6291464

{-| __C declaration:__ @CURLINFO_SPEED_DOWNLOAD@

    __defined at:__ @curl\/curl.h 2914:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_SPEED_DOWNLOAD :: CURLINFO
pattern CURLINFO_SPEED_DOWNLOAD = CURLINFO 3145737

{-| __C declaration:__ @CURLINFO_SPEED_DOWNLOAD_T@

    __defined at:__ @curl\/curl.h 2917:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_SPEED_DOWNLOAD_T :: CURLINFO
pattern CURLINFO_SPEED_DOWNLOAD_T = CURLINFO 6291465

{-| __C declaration:__ @CURLINFO_SPEED_UPLOAD@

    __defined at:__ @curl\/curl.h 2918:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_SPEED_UPLOAD :: CURLINFO
pattern CURLINFO_SPEED_UPLOAD = CURLINFO 3145738

{-| __C declaration:__ @CURLINFO_SPEED_UPLOAD_T@

    __defined at:__ @curl\/curl.h 2921:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_SPEED_UPLOAD_T :: CURLINFO
pattern CURLINFO_SPEED_UPLOAD_T = CURLINFO 6291466

{-| __C declaration:__ @CURLINFO_HEADER_SIZE@

    __defined at:__ @curl\/curl.h 2922:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_HEADER_SIZE :: CURLINFO
pattern CURLINFO_HEADER_SIZE = CURLINFO 2097163

{-| __C declaration:__ @CURLINFO_REQUEST_SIZE@

    __defined at:__ @curl\/curl.h 2923:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_REQUEST_SIZE :: CURLINFO
pattern CURLINFO_REQUEST_SIZE = CURLINFO 2097164

{-| __C declaration:__ @CURLINFO_SSL_VERIFYRESULT@

    __defined at:__ @curl\/curl.h 2924:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_SSL_VERIFYRESULT :: CURLINFO
pattern CURLINFO_SSL_VERIFYRESULT = CURLINFO 2097165

{-| __C declaration:__ @CURLINFO_FILETIME@

    __defined at:__ @curl\/curl.h 2925:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_FILETIME :: CURLINFO
pattern CURLINFO_FILETIME = CURLINFO 2097166

{-| __C declaration:__ @CURLINFO_FILETIME_T@

    __defined at:__ @curl\/curl.h 2926:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_FILETIME_T :: CURLINFO
pattern CURLINFO_FILETIME_T = CURLINFO 6291470

{-| __C declaration:__ @CURLINFO_CONTENT_LENGTH_DOWNLOAD@

    __defined at:__ @curl\/curl.h 2927:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_CONTENT_LENGTH_DOWNLOAD :: CURLINFO
pattern CURLINFO_CONTENT_LENGTH_DOWNLOAD = CURLINFO 3145743

{-| __C declaration:__ @CURLINFO_CONTENT_LENGTH_DOWNLOAD_T@

    __defined at:__ @curl\/curl.h 2931:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_CONTENT_LENGTH_DOWNLOAD_T :: CURLINFO
pattern CURLINFO_CONTENT_LENGTH_DOWNLOAD_T = CURLINFO 6291471

{-| __C declaration:__ @CURLINFO_CONTENT_LENGTH_UPLOAD@

    __defined at:__ @curl\/curl.h 2932:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_CONTENT_LENGTH_UPLOAD :: CURLINFO
pattern CURLINFO_CONTENT_LENGTH_UPLOAD = CURLINFO 3145744

{-| __C declaration:__ @CURLINFO_CONTENT_LENGTH_UPLOAD_T@

    __defined at:__ @curl\/curl.h 2936:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_CONTENT_LENGTH_UPLOAD_T :: CURLINFO
pattern CURLINFO_CONTENT_LENGTH_UPLOAD_T = CURLINFO 6291472

{-| __C declaration:__ @CURLINFO_STARTTRANSFER_TIME@

    __defined at:__ @curl\/curl.h 2937:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_STARTTRANSFER_TIME :: CURLINFO
pattern CURLINFO_STARTTRANSFER_TIME = CURLINFO 3145745

{-| __C declaration:__ @CURLINFO_CONTENT_TYPE@

    __defined at:__ @curl\/curl.h 2938:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_CONTENT_TYPE :: CURLINFO
pattern CURLINFO_CONTENT_TYPE = CURLINFO 1048594

{-| __C declaration:__ @CURLINFO_REDIRECT_TIME@

    __defined at:__ @curl\/curl.h 2939:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_REDIRECT_TIME :: CURLINFO
pattern CURLINFO_REDIRECT_TIME = CURLINFO 3145747

{-| __C declaration:__ @CURLINFO_REDIRECT_COUNT@

    __defined at:__ @curl\/curl.h 2940:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_REDIRECT_COUNT :: CURLINFO
pattern CURLINFO_REDIRECT_COUNT = CURLINFO 2097172

{-| __C declaration:__ @CURLINFO_PRIVATE@

    __defined at:__ @curl\/curl.h 2941:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_PRIVATE :: CURLINFO
pattern CURLINFO_PRIVATE = CURLINFO 1048597

{-| __C declaration:__ @CURLINFO_HTTP_CONNECTCODE@

    __defined at:__ @curl\/curl.h 2942:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_HTTP_CONNECTCODE :: CURLINFO
pattern CURLINFO_HTTP_CONNECTCODE = CURLINFO 2097174

{-| __C declaration:__ @CURLINFO_HTTPAUTH_AVAIL@

    __defined at:__ @curl\/curl.h 2943:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_HTTPAUTH_AVAIL :: CURLINFO
pattern CURLINFO_HTTPAUTH_AVAIL = CURLINFO 2097175

{-| __C declaration:__ @CURLINFO_PROXYAUTH_AVAIL@

    __defined at:__ @curl\/curl.h 2944:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_PROXYAUTH_AVAIL :: CURLINFO
pattern CURLINFO_PROXYAUTH_AVAIL = CURLINFO 2097176

{-| __C declaration:__ @CURLINFO_OS_ERRNO@

    __defined at:__ @curl\/curl.h 2945:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_OS_ERRNO :: CURLINFO
pattern CURLINFO_OS_ERRNO = CURLINFO 2097177

{-| __C declaration:__ @CURLINFO_NUM_CONNECTS@

    __defined at:__ @curl\/curl.h 2946:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_NUM_CONNECTS :: CURLINFO
pattern CURLINFO_NUM_CONNECTS = CURLINFO 2097178

{-| __C declaration:__ @CURLINFO_SSL_ENGINES@

    __defined at:__ @curl\/curl.h 2947:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_SSL_ENGINES :: CURLINFO
pattern CURLINFO_SSL_ENGINES = CURLINFO 4194331

{-| __C declaration:__ @CURLINFO_COOKIELIST@

    __defined at:__ @curl\/curl.h 2948:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_COOKIELIST :: CURLINFO
pattern CURLINFO_COOKIELIST = CURLINFO 4194332

{-| __C declaration:__ @CURLINFO_LASTSOCKET@

    __defined at:__ @curl\/curl.h 2949:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_LASTSOCKET :: CURLINFO
pattern CURLINFO_LASTSOCKET = CURLINFO 2097181

{-| __C declaration:__ @CURLINFO_FTP_ENTRY_PATH@

    __defined at:__ @curl\/curl.h 2951:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_FTP_ENTRY_PATH :: CURLINFO
pattern CURLINFO_FTP_ENTRY_PATH = CURLINFO 1048606

{-| __C declaration:__ @CURLINFO_REDIRECT_URL@

    __defined at:__ @curl\/curl.h 2952:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_REDIRECT_URL :: CURLINFO
pattern CURLINFO_REDIRECT_URL = CURLINFO 1048607

{-| __C declaration:__ @CURLINFO_PRIMARY_IP@

    __defined at:__ @curl\/curl.h 2953:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_PRIMARY_IP :: CURLINFO
pattern CURLINFO_PRIMARY_IP = CURLINFO 1048608

{-| __C declaration:__ @CURLINFO_APPCONNECT_TIME@

    __defined at:__ @curl\/curl.h 2954:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_APPCONNECT_TIME :: CURLINFO
pattern CURLINFO_APPCONNECT_TIME = CURLINFO 3145761

{-| __C declaration:__ @CURLINFO_CERTINFO@

    __defined at:__ @curl\/curl.h 2955:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_CERTINFO :: CURLINFO
pattern CURLINFO_CERTINFO = CURLINFO 4194338

{-| __C declaration:__ @CURLINFO_CONDITION_UNMET@

    __defined at:__ @curl\/curl.h 2956:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_CONDITION_UNMET :: CURLINFO
pattern CURLINFO_CONDITION_UNMET = CURLINFO 2097187

{-| __C declaration:__ @CURLINFO_RTSP_SESSION_ID@

    __defined at:__ @curl\/curl.h 2957:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_RTSP_SESSION_ID :: CURLINFO
pattern CURLINFO_RTSP_SESSION_ID = CURLINFO 1048612

{-| __C declaration:__ @CURLINFO_RTSP_CLIENT_CSEQ@

    __defined at:__ @curl\/curl.h 2958:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_RTSP_CLIENT_CSEQ :: CURLINFO
pattern CURLINFO_RTSP_CLIENT_CSEQ = CURLINFO 2097189

{-| __C declaration:__ @CURLINFO_RTSP_SERVER_CSEQ@

    __defined at:__ @curl\/curl.h 2959:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_RTSP_SERVER_CSEQ :: CURLINFO
pattern CURLINFO_RTSP_SERVER_CSEQ = CURLINFO 2097190

{-| __C declaration:__ @CURLINFO_RTSP_CSEQ_RECV@

    __defined at:__ @curl\/curl.h 2960:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_RTSP_CSEQ_RECV :: CURLINFO
pattern CURLINFO_RTSP_CSEQ_RECV = CURLINFO 2097191

{-| __C declaration:__ @CURLINFO_PRIMARY_PORT@

    __defined at:__ @curl\/curl.h 2961:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_PRIMARY_PORT :: CURLINFO
pattern CURLINFO_PRIMARY_PORT = CURLINFO 2097192

{-| __C declaration:__ @CURLINFO_LOCAL_IP@

    __defined at:__ @curl\/curl.h 2962:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_LOCAL_IP :: CURLINFO
pattern CURLINFO_LOCAL_IP = CURLINFO 1048617

{-| __C declaration:__ @CURLINFO_LOCAL_PORT@

    __defined at:__ @curl\/curl.h 2963:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_LOCAL_PORT :: CURLINFO
pattern CURLINFO_LOCAL_PORT = CURLINFO 2097194

{-| __C declaration:__ @CURLINFO_TLS_SESSION@

    __defined at:__ @curl\/curl.h 2964:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_TLS_SESSION :: CURLINFO
pattern CURLINFO_TLS_SESSION = CURLINFO 4194347

{-| __C declaration:__ @CURLINFO_ACTIVESOCKET@

    __defined at:__ @curl\/curl.h 2966:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_ACTIVESOCKET :: CURLINFO
pattern CURLINFO_ACTIVESOCKET = CURLINFO 5242924

{-| __C declaration:__ @CURLINFO_TLS_SSL_PTR@

    __defined at:__ @curl\/curl.h 2967:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_TLS_SSL_PTR :: CURLINFO
pattern CURLINFO_TLS_SSL_PTR = CURLINFO 4194349

{-| __C declaration:__ @CURLINFO_HTTP_VERSION@

    __defined at:__ @curl\/curl.h 2968:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_HTTP_VERSION :: CURLINFO
pattern CURLINFO_HTTP_VERSION = CURLINFO 2097198

{-| __C declaration:__ @CURLINFO_PROXY_SSL_VERIFYRESULT@

    __defined at:__ @curl\/curl.h 2969:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_PROXY_SSL_VERIFYRESULT :: CURLINFO
pattern CURLINFO_PROXY_SSL_VERIFYRESULT = CURLINFO 2097199

{-| __C declaration:__ @CURLINFO_PROTOCOL@

    __defined at:__ @curl\/curl.h 2970:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_PROTOCOL :: CURLINFO
pattern CURLINFO_PROTOCOL = CURLINFO 2097200

{-| __C declaration:__ @CURLINFO_SCHEME@

    __defined at:__ @curl\/curl.h 2972:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_SCHEME :: CURLINFO
pattern CURLINFO_SCHEME = CURLINFO 1048625

{-| __C declaration:__ @CURLINFO_TOTAL_TIME_T@

    __defined at:__ @curl\/curl.h 2973:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_TOTAL_TIME_T :: CURLINFO
pattern CURLINFO_TOTAL_TIME_T = CURLINFO 6291506

{-| __C declaration:__ @CURLINFO_NAMELOOKUP_TIME_T@

    __defined at:__ @curl\/curl.h 2974:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_NAMELOOKUP_TIME_T :: CURLINFO
pattern CURLINFO_NAMELOOKUP_TIME_T = CURLINFO 6291507

{-| __C declaration:__ @CURLINFO_CONNECT_TIME_T@

    __defined at:__ @curl\/curl.h 2975:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_CONNECT_TIME_T :: CURLINFO
pattern CURLINFO_CONNECT_TIME_T = CURLINFO 6291508

{-| __C declaration:__ @CURLINFO_PRETRANSFER_TIME_T@

    __defined at:__ @curl\/curl.h 2976:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_PRETRANSFER_TIME_T :: CURLINFO
pattern CURLINFO_PRETRANSFER_TIME_T = CURLINFO 6291509

{-| __C declaration:__ @CURLINFO_STARTTRANSFER_TIME_T@

    __defined at:__ @curl\/curl.h 2977:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_STARTTRANSFER_TIME_T :: CURLINFO
pattern CURLINFO_STARTTRANSFER_TIME_T = CURLINFO 6291510

{-| __C declaration:__ @CURLINFO_REDIRECT_TIME_T@

    __defined at:__ @curl\/curl.h 2978:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_REDIRECT_TIME_T :: CURLINFO
pattern CURLINFO_REDIRECT_TIME_T = CURLINFO 6291511

{-| __C declaration:__ @CURLINFO_APPCONNECT_TIME_T@

    __defined at:__ @curl\/curl.h 2979:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_APPCONNECT_TIME_T :: CURLINFO
pattern CURLINFO_APPCONNECT_TIME_T = CURLINFO 6291512

{-| __C declaration:__ @CURLINFO_RETRY_AFTER@

    __defined at:__ @curl\/curl.h 2980:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_RETRY_AFTER :: CURLINFO
pattern CURLINFO_RETRY_AFTER = CURLINFO 6291513

{-| __C declaration:__ @CURLINFO_EFFECTIVE_METHOD@

    __defined at:__ @curl\/curl.h 2981:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_EFFECTIVE_METHOD :: CURLINFO
pattern CURLINFO_EFFECTIVE_METHOD = CURLINFO 1048634

{-| __C declaration:__ @CURLINFO_PROXY_ERROR@

    __defined at:__ @curl\/curl.h 2982:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_PROXY_ERROR :: CURLINFO
pattern CURLINFO_PROXY_ERROR = CURLINFO 2097211

{-| __C declaration:__ @CURLINFO_REFERER@

    __defined at:__ @curl\/curl.h 2983:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_REFERER :: CURLINFO
pattern CURLINFO_REFERER = CURLINFO 1048636

{-| __C declaration:__ @CURLINFO_CAINFO@

    __defined at:__ @curl\/curl.h 2984:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_CAINFO :: CURLINFO
pattern CURLINFO_CAINFO = CURLINFO 1048637

{-| __C declaration:__ @CURLINFO_CAPATH@

    __defined at:__ @curl\/curl.h 2985:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_CAPATH :: CURLINFO
pattern CURLINFO_CAPATH = CURLINFO 1048638

{-| __C declaration:__ @CURLINFO_XFER_ID@

    __defined at:__ @curl\/curl.h 2986:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_XFER_ID :: CURLINFO
pattern CURLINFO_XFER_ID = CURLINFO 6291519

{-| __C declaration:__ @CURLINFO_CONN_ID@

    __defined at:__ @curl\/curl.h 2987:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_CONN_ID :: CURLINFO
pattern CURLINFO_CONN_ID = CURLINFO 6291520

{-| __C declaration:__ @CURLINFO_QUEUE_TIME_T@

    __defined at:__ @curl\/curl.h 2988:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_QUEUE_TIME_T :: CURLINFO
pattern CURLINFO_QUEUE_TIME_T = CURLINFO 6291521

{-| __C declaration:__ @CURLINFO_USED_PROXY@

    __defined at:__ @curl\/curl.h 2989:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_USED_PROXY :: CURLINFO
pattern CURLINFO_USED_PROXY = CURLINFO 2097218

{-| __C declaration:__ @CURLINFO_POSTTRANSFER_TIME_T@

    __defined at:__ @curl\/curl.h 2990:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_POSTTRANSFER_TIME_T :: CURLINFO
pattern CURLINFO_POSTTRANSFER_TIME_T = CURLINFO 6291523

{-| __C declaration:__ @CURLINFO_EARLYDATA_SENT_T@

    __defined at:__ @curl\/curl.h 2991:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_EARLYDATA_SENT_T :: CURLINFO
pattern CURLINFO_EARLYDATA_SENT_T = CURLINFO 6291524

{-| __C declaration:__ @CURLINFO_HTTPAUTH_USED@

    __defined at:__ @curl\/curl.h 2992:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_HTTPAUTH_USED :: CURLINFO
pattern CURLINFO_HTTPAUTH_USED = CURLINFO 2097221

{-| __C declaration:__ @CURLINFO_PROXYAUTH_USED@

    __defined at:__ @curl\/curl.h 2993:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_PROXYAUTH_USED :: CURLINFO
pattern CURLINFO_PROXYAUTH_USED = CURLINFO 2097222

{-| __C declaration:__ @CURLINFO_LASTONE@

    __defined at:__ @curl\/curl.h 2994:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLINFO_LASTONE :: CURLINFO
pattern CURLINFO_LASTONE = CURLINFO 70

{-| __C declaration:__ @enum curl_closepolicy@

    __defined at:__ @curl\/curl.h 3001:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_closepolicy = Curl_closepolicy
  { unwrapCurl_closepolicy :: RIP.CUInt
  }
  deriving stock (Eq, RIP.Generic, Ord)
  deriving newtype (RIP.HasFFIType)

instance Marshal.StaticSize Curl_closepolicy where

  staticSizeOf = \_ -> (4 :: Int)

  staticAlignment = \_ -> (4 :: Int)

instance Marshal.ReadRaw Curl_closepolicy where

  readRaw =
    \ptr0 ->
          pure Curl_closepolicy
      <*> Marshal.readRawByteOff ptr0 (0 :: Int)

instance Marshal.WriteRaw Curl_closepolicy where

  writeRaw =
    \ptr0 ->
      \s1 ->
        case s1 of
          Curl_closepolicy unwrapCurl_closepolicy2 ->
            Marshal.writeRawByteOff ptr0 (0 :: Int) unwrapCurl_closepolicy2

deriving via Marshal.EquivStorable Curl_closepolicy instance RIP.Storable Curl_closepolicy

deriving via RIP.CUInt instance RIP.Prim Curl_closepolicy

instance CEnum.CEnum Curl_closepolicy where

  type CEnumZ Curl_closepolicy = RIP.CUInt

  toCEnum = Curl_closepolicy

  fromCEnum = RIP.getField @"unwrapCurl_closepolicy"

  declaredValues =
    \_ ->
      CEnum.declaredValuesFromList [ (0, RIP.singleton "CURLCLOSEPOLICY_NONE")
                                   , (1, RIP.singleton "CURLCLOSEPOLICY_OLDEST")
                                   , (2, RIP.singleton "CURLCLOSEPOLICY_LEAST_RECENTLY_USED")
                                   , (3, RIP.singleton "CURLCLOSEPOLICY_LEAST_TRAFFIC")
                                   , (4, RIP.singleton "CURLCLOSEPOLICY_SLOWEST")
                                   , (5, RIP.singleton "CURLCLOSEPOLICY_CALLBACK")
                                   , (6, RIP.singleton "CURLCLOSEPOLICY_LAST")
                                   ]

  showsUndeclared =
    CEnum.showsWrappedUndeclared "Curl_closepolicy"

  readPrecUndeclared =
    CEnum.readPrecWrappedUndeclared "Curl_closepolicy"

  isDeclared = CEnum.seqIsDeclared

  mkDeclared = CEnum.seqMkDeclared

instance CEnum.SequentialCEnum Curl_closepolicy where

  minDeclaredValue = CURLCLOSEPOLICY_NONE

  maxDeclaredValue = CURLCLOSEPOLICY_LAST

instance Show Curl_closepolicy where

  showsPrec = CEnum.shows

instance Read Curl_closepolicy where

  readPrec = CEnum.readPrec

  readList = RIP.readListDefault

  readListPrec = RIP.readListPrecDefault

instance ( ty ~ RIP.CUInt
         ) => RIP.HasField "unwrapCurl_closepolicy" (RIP.Ptr Curl_closepolicy) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_closepolicy")

instance HasCField.HasCField Curl_closepolicy "unwrapCurl_closepolicy" where

  type CFieldType Curl_closepolicy "unwrapCurl_closepolicy" =
    RIP.CUInt

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @CURLCLOSEPOLICY_NONE@

    __defined at:__ @curl\/curl.h 3002:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLCLOSEPOLICY_NONE :: Curl_closepolicy
pattern CURLCLOSEPOLICY_NONE = Curl_closepolicy 0

{-| __C declaration:__ @CURLCLOSEPOLICY_OLDEST@

    __defined at:__ @curl\/curl.h 3004:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLCLOSEPOLICY_OLDEST :: Curl_closepolicy
pattern CURLCLOSEPOLICY_OLDEST = Curl_closepolicy 1

{-| __C declaration:__ @CURLCLOSEPOLICY_LEAST_RECENTLY_USED@

    __defined at:__ @curl\/curl.h 3005:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLCLOSEPOLICY_LEAST_RECENTLY_USED :: Curl_closepolicy
pattern CURLCLOSEPOLICY_LEAST_RECENTLY_USED = Curl_closepolicy 2

{-| __C declaration:__ @CURLCLOSEPOLICY_LEAST_TRAFFIC@

    __defined at:__ @curl\/curl.h 3006:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLCLOSEPOLICY_LEAST_TRAFFIC :: Curl_closepolicy
pattern CURLCLOSEPOLICY_LEAST_TRAFFIC = Curl_closepolicy 3

{-| __C declaration:__ @CURLCLOSEPOLICY_SLOWEST@

    __defined at:__ @curl\/curl.h 3007:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLCLOSEPOLICY_SLOWEST :: Curl_closepolicy
pattern CURLCLOSEPOLICY_SLOWEST = Curl_closepolicy 4

{-| __C declaration:__ @CURLCLOSEPOLICY_CALLBACK@

    __defined at:__ @curl\/curl.h 3008:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLCLOSEPOLICY_CALLBACK :: Curl_closepolicy
pattern CURLCLOSEPOLICY_CALLBACK = Curl_closepolicy 5

{-| __C declaration:__ @CURLCLOSEPOLICY_LAST@

    __defined at:__ @curl\/curl.h 3010:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLCLOSEPOLICY_LAST :: Curl_closepolicy
pattern CURLCLOSEPOLICY_LAST = Curl_closepolicy 6

{-| __C declaration:__ @macro CURL_GLOBAL_SSL@

    __defined at:__ @curl\/curl.h 3013:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_GLOBAL_SSL :: RIP.CInt
cURL_GLOBAL_SSL =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CInt) (0 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_GLOBAL_WIN32@

    __defined at:__ @curl\/curl.h 3014:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_GLOBAL_WIN32 :: RIP.CInt
cURL_GLOBAL_WIN32 =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CInt) (1 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_GLOBAL_ALL@

    __defined at:__ @curl\/curl.h 3015:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_GLOBAL_ALL :: RIP.CInt
cURL_GLOBAL_ALL =
  (C.Expr.HostPlatform..|.) cURL_GLOBAL_SSL cURL_GLOBAL_WIN32

{-| __C declaration:__ @macro CURL_GLOBAL_NOTHING@

    __defined at:__ @curl\/curl.h 3016:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_GLOBAL_NOTHING :: RIP.CInt
cURL_GLOBAL_NOTHING = (0 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_GLOBAL_DEFAULT@

    __defined at:__ @curl\/curl.h 3017:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_GLOBAL_DEFAULT :: RIP.CInt
cURL_GLOBAL_DEFAULT = cURL_GLOBAL_ALL

{-| __C declaration:__ @macro CURL_GLOBAL_ACK_EINTR@

    __defined at:__ @curl\/curl.h 3018:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_GLOBAL_ACK_EINTR :: RIP.CInt
cURL_GLOBAL_ACK_EINTR =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CInt) (2 :: RIP.CInt)

{-| Setup defines, protos etc for the sharing stuff.

    __C declaration:__ @enum curl_lock_data@

    __defined at:__ @curl\/curl.h 3025:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_lock_data = Curl_lock_data
  { unwrapCurl_lock_data :: RIP.CUInt
  }
  deriving stock (Eq, RIP.Generic, Ord)
  deriving newtype (RIP.HasFFIType)

instance Marshal.StaticSize Curl_lock_data where

  staticSizeOf = \_ -> (4 :: Int)

  staticAlignment = \_ -> (4 :: Int)

instance Marshal.ReadRaw Curl_lock_data where

  readRaw =
    \ptr0 ->
          pure Curl_lock_data
      <*> Marshal.readRawByteOff ptr0 (0 :: Int)

instance Marshal.WriteRaw Curl_lock_data where

  writeRaw =
    \ptr0 ->
      \s1 ->
        case s1 of
          Curl_lock_data unwrapCurl_lock_data2 ->
            Marshal.writeRawByteOff ptr0 (0 :: Int) unwrapCurl_lock_data2

deriving via Marshal.EquivStorable Curl_lock_data instance RIP.Storable Curl_lock_data

deriving via RIP.CUInt instance RIP.Prim Curl_lock_data

instance CEnum.CEnum Curl_lock_data where

  type CEnumZ Curl_lock_data = RIP.CUInt

  toCEnum = Curl_lock_data

  fromCEnum = RIP.getField @"unwrapCurl_lock_data"

  declaredValues =
    \_ ->
      CEnum.declaredValuesFromList [ (0, RIP.singleton "CURL_LOCK_DATA_NONE")
                                   , (1, RIP.singleton "CURL_LOCK_DATA_SHARE")
                                   , (2, RIP.singleton "CURL_LOCK_DATA_COOKIE")
                                   , (3, RIP.singleton "CURL_LOCK_DATA_DNS")
                                   , (4, RIP.singleton "CURL_LOCK_DATA_SSL_SESSION")
                                   , (5, RIP.singleton "CURL_LOCK_DATA_CONNECT")
                                   , (6, RIP.singleton "CURL_LOCK_DATA_PSL")
                                   , (7, RIP.singleton "CURL_LOCK_DATA_HSTS")
                                   , (8, RIP.singleton "CURL_LOCK_DATA_LAST")
                                   ]

  showsUndeclared =
    CEnum.showsWrappedUndeclared "Curl_lock_data"

  readPrecUndeclared =
    CEnum.readPrecWrappedUndeclared "Curl_lock_data"

  isDeclared = CEnum.seqIsDeclared

  mkDeclared = CEnum.seqMkDeclared

instance CEnum.SequentialCEnum Curl_lock_data where

  minDeclaredValue = CURL_LOCK_DATA_NONE

  maxDeclaredValue = CURL_LOCK_DATA_LAST

instance Show Curl_lock_data where

  showsPrec = CEnum.shows

instance Read Curl_lock_data where

  readPrec = CEnum.readPrec

  readList = RIP.readListDefault

  readListPrec = RIP.readListPrecDefault

instance ( ty ~ RIP.CUInt
         ) => RIP.HasField "unwrapCurl_lock_data" (RIP.Ptr Curl_lock_data) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_lock_data")

instance HasCField.HasCField Curl_lock_data "unwrapCurl_lock_data" where

  type CFieldType Curl_lock_data "unwrapCurl_lock_data" =
    RIP.CUInt

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @CURL_LOCK_DATA_NONE@

    __defined at:__ @curl\/curl.h 3026:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURL_LOCK_DATA_NONE :: Curl_lock_data
pattern CURL_LOCK_DATA_NONE = Curl_lock_data 0

{-| __C declaration:__ @CURL_LOCK_DATA_SHARE@

    __defined at:__ @curl\/curl.h 3030:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURL_LOCK_DATA_SHARE :: Curl_lock_data
pattern CURL_LOCK_DATA_SHARE = Curl_lock_data 1

{-| __C declaration:__ @CURL_LOCK_DATA_COOKIE@

    __defined at:__ @curl\/curl.h 3031:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURL_LOCK_DATA_COOKIE :: Curl_lock_data
pattern CURL_LOCK_DATA_COOKIE = Curl_lock_data 2

{-| __C declaration:__ @CURL_LOCK_DATA_DNS@

    __defined at:__ @curl\/curl.h 3032:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURL_LOCK_DATA_DNS :: Curl_lock_data
pattern CURL_LOCK_DATA_DNS = Curl_lock_data 3

{-| __C declaration:__ @CURL_LOCK_DATA_SSL_SESSION@

    __defined at:__ @curl\/curl.h 3033:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURL_LOCK_DATA_SSL_SESSION :: Curl_lock_data
pattern CURL_LOCK_DATA_SSL_SESSION = Curl_lock_data 4

{-| __C declaration:__ @CURL_LOCK_DATA_CONNECT@

    __defined at:__ @curl\/curl.h 3034:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURL_LOCK_DATA_CONNECT :: Curl_lock_data
pattern CURL_LOCK_DATA_CONNECT = Curl_lock_data 5

{-| __C declaration:__ @CURL_LOCK_DATA_PSL@

    __defined at:__ @curl\/curl.h 3035:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURL_LOCK_DATA_PSL :: Curl_lock_data
pattern CURL_LOCK_DATA_PSL = Curl_lock_data 6

{-| __C declaration:__ @CURL_LOCK_DATA_HSTS@

    __defined at:__ @curl\/curl.h 3036:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURL_LOCK_DATA_HSTS :: Curl_lock_data
pattern CURL_LOCK_DATA_HSTS = Curl_lock_data 7

{-| __C declaration:__ @CURL_LOCK_DATA_LAST@

    __defined at:__ @curl\/curl.h 3037:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURL_LOCK_DATA_LAST :: Curl_lock_data
pattern CURL_LOCK_DATA_LAST = Curl_lock_data 8

{-| __C declaration:__ @enum curl_lock_access@

    __defined at:__ @curl\/curl.h 3041:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_lock_access = Curl_lock_access
  { unwrapCurl_lock_access :: RIP.CUInt
  }
  deriving stock (Eq, RIP.Generic, Ord)
  deriving newtype (RIP.HasFFIType)

instance Marshal.StaticSize Curl_lock_access where

  staticSizeOf = \_ -> (4 :: Int)

  staticAlignment = \_ -> (4 :: Int)

instance Marshal.ReadRaw Curl_lock_access where

  readRaw =
    \ptr0 ->
          pure Curl_lock_access
      <*> Marshal.readRawByteOff ptr0 (0 :: Int)

instance Marshal.WriteRaw Curl_lock_access where

  writeRaw =
    \ptr0 ->
      \s1 ->
        case s1 of
          Curl_lock_access unwrapCurl_lock_access2 ->
            Marshal.writeRawByteOff ptr0 (0 :: Int) unwrapCurl_lock_access2

deriving via Marshal.EquivStorable Curl_lock_access instance RIP.Storable Curl_lock_access

deriving via RIP.CUInt instance RIP.Prim Curl_lock_access

instance CEnum.CEnum Curl_lock_access where

  type CEnumZ Curl_lock_access = RIP.CUInt

  toCEnum = Curl_lock_access

  fromCEnum = RIP.getField @"unwrapCurl_lock_access"

  declaredValues =
    \_ ->
      CEnum.declaredValuesFromList [ (0, RIP.singleton "CURL_LOCK_ACCESS_NONE")
                                   , (1, RIP.singleton "CURL_LOCK_ACCESS_SHARED")
                                   , (2, RIP.singleton "CURL_LOCK_ACCESS_SINGLE")
                                   , (3, RIP.singleton "CURL_LOCK_ACCESS_LAST")
                                   ]

  showsUndeclared =
    CEnum.showsWrappedUndeclared "Curl_lock_access"

  readPrecUndeclared =
    CEnum.readPrecWrappedUndeclared "Curl_lock_access"

  isDeclared = CEnum.seqIsDeclared

  mkDeclared = CEnum.seqMkDeclared

instance CEnum.SequentialCEnum Curl_lock_access where

  minDeclaredValue = CURL_LOCK_ACCESS_NONE

  maxDeclaredValue = CURL_LOCK_ACCESS_LAST

instance Show Curl_lock_access where

  showsPrec = CEnum.shows

instance Read Curl_lock_access where

  readPrec = CEnum.readPrec

  readList = RIP.readListDefault

  readListPrec = RIP.readListPrecDefault

instance ( ty ~ RIP.CUInt
         ) => RIP.HasField "unwrapCurl_lock_access" (RIP.Ptr Curl_lock_access) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_lock_access")

instance HasCField.HasCField Curl_lock_access "unwrapCurl_lock_access" where

  type CFieldType Curl_lock_access "unwrapCurl_lock_access" =
    RIP.CUInt

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @CURL_LOCK_ACCESS_NONE@

    __defined at:__ @curl\/curl.h 3042:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURL_LOCK_ACCESS_NONE :: Curl_lock_access
pattern CURL_LOCK_ACCESS_NONE = Curl_lock_access 0

{-| __C declaration:__ @CURL_LOCK_ACCESS_SHARED@

    __defined at:__ @curl\/curl.h 3043:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURL_LOCK_ACCESS_SHARED :: Curl_lock_access
pattern CURL_LOCK_ACCESS_SHARED = Curl_lock_access 1

{-| __C declaration:__ @CURL_LOCK_ACCESS_SINGLE@

    __defined at:__ @curl\/curl.h 3044:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURL_LOCK_ACCESS_SINGLE :: Curl_lock_access
pattern CURL_LOCK_ACCESS_SINGLE = Curl_lock_access 2

{-| __C declaration:__ @CURL_LOCK_ACCESS_LAST@

    __defined at:__ @curl\/curl.h 3045:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURL_LOCK_ACCESS_LAST :: Curl_lock_access
pattern CURL_LOCK_ACCESS_LAST = Curl_lock_access 3

{-| Auxiliary type used by 'Curl_lock_function'

    __C declaration:__ @curl_lock_function@

    __defined at:__ @curl\/curl.h 3048:16@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_lock_function_Aux = Curl_lock_function_Aux
  { unwrapCurl_lock_function_Aux :: RIP.Ptr CURL -> Curl_lock_data -> Curl_lock_access -> RIP.Ptr RIP.Void -> IO ()
  }
  deriving stock (RIP.Generic)
  deriving newtype (RIP.HasFFIType)

-- __unique:__ @toCurl_lock_function_Aux@
foreign import ccall safe "wrapper" hs_bindgen_1290f8cdd069ace3_base ::
     (RIP.Ptr RIP.Void -> RIP.Word32 -> RIP.Word32 -> RIP.Ptr RIP.Void -> IO ())
  -> IO (RIP.FunPtr (RIP.Ptr RIP.Void -> RIP.Word32 -> RIP.Word32 -> RIP.Ptr RIP.Void -> IO ()))

-- __unique:__ @toCurl_lock_function_Aux@
hs_bindgen_1290f8cdd069ace3 ::
     Curl_lock_function_Aux
  -> IO (RIP.FunPtr Curl_lock_function_Aux)
hs_bindgen_1290f8cdd069ace3 =
  \fun0 ->
    fmap RIP.castFunPtrFromFFIType (hs_bindgen_1290f8cdd069ace3_base (RIP.toFFIType fun0))

-- __unique:__ @fromCurl_lock_function_Aux@
foreign import ccall safe "dynamic" hs_bindgen_96b6bf5da6d26f2e_base ::
     RIP.FunPtr (RIP.Ptr RIP.Void -> RIP.Word32 -> RIP.Word32 -> RIP.Ptr RIP.Void -> IO ())
  -> RIP.Ptr RIP.Void -> RIP.Word32 -> RIP.Word32 -> RIP.Ptr RIP.Void -> IO ()

-- __unique:__ @fromCurl_lock_function_Aux@
hs_bindgen_96b6bf5da6d26f2e ::
     RIP.FunPtr Curl_lock_function_Aux
  -> Curl_lock_function_Aux
hs_bindgen_96b6bf5da6d26f2e =
  \funPtr0 ->
    RIP.fromFFIType (hs_bindgen_96b6bf5da6d26f2e_base (RIP.castFunPtrToFFIType funPtr0))

instance RIP.ToFunPtr Curl_lock_function_Aux where

  toFunPtr = hs_bindgen_1290f8cdd069ace3

instance RIP.FromFunPtr Curl_lock_function_Aux where

  fromFunPtr = hs_bindgen_96b6bf5da6d26f2e

instance ( ty ~ (RIP.Ptr CURL -> Curl_lock_data -> Curl_lock_access -> RIP.Ptr RIP.Void -> IO ())
         ) => RIP.HasField "unwrapCurl_lock_function_Aux" (RIP.Ptr Curl_lock_function_Aux) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_lock_function_Aux")

instance HasCField.HasCField Curl_lock_function_Aux "unwrapCurl_lock_function_Aux" where

  type CFieldType Curl_lock_function_Aux "unwrapCurl_lock_function_Aux" =
    RIP.Ptr CURL -> Curl_lock_data -> Curl_lock_access -> RIP.Ptr RIP.Void -> IO ()

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @curl_lock_function@

    __defined at:__ @curl\/curl.h 3048:16@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_lock_function = Curl_lock_function
  { unwrapCurl_lock_function :: RIP.FunPtr Curl_lock_function_Aux
  }
  deriving stock (Eq, RIP.Generic, Ord, Show)
  deriving newtype
    ( RIP.HasFFIType
    , Marshal.ReadRaw
    , Marshal.StaticSize
    , RIP.Storable
    , Marshal.WriteRaw
    )

instance ( ty ~ RIP.FunPtr Curl_lock_function_Aux
         ) => RIP.HasField "unwrapCurl_lock_function" (RIP.Ptr Curl_lock_function) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_lock_function")

instance HasCField.HasCField Curl_lock_function "unwrapCurl_lock_function" where

  type CFieldType Curl_lock_function "unwrapCurl_lock_function" =
    RIP.FunPtr Curl_lock_function_Aux

  offset# = \_ -> \_ -> 0

{-| Auxiliary type used by 'Curl_unlock_function'

    __C declaration:__ @curl_unlock_function@

    __defined at:__ @curl\/curl.h 3052:16@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_unlock_function_Aux = Curl_unlock_function_Aux
  { unwrapCurl_unlock_function_Aux :: RIP.Ptr CURL -> Curl_lock_data -> RIP.Ptr RIP.Void -> IO ()
  }
  deriving stock (RIP.Generic)
  deriving newtype (RIP.HasFFIType)

-- __unique:__ @toCurl_unlock_function_Aux@
foreign import ccall safe "wrapper" hs_bindgen_04e10e7c3d1420a0_base ::
     (RIP.Ptr RIP.Void -> RIP.Word32 -> RIP.Ptr RIP.Void -> IO ())
  -> IO (RIP.FunPtr (RIP.Ptr RIP.Void -> RIP.Word32 -> RIP.Ptr RIP.Void -> IO ()))

-- __unique:__ @toCurl_unlock_function_Aux@
hs_bindgen_04e10e7c3d1420a0 ::
     Curl_unlock_function_Aux
  -> IO (RIP.FunPtr Curl_unlock_function_Aux)
hs_bindgen_04e10e7c3d1420a0 =
  \fun0 ->
    fmap RIP.castFunPtrFromFFIType (hs_bindgen_04e10e7c3d1420a0_base (RIP.toFFIType fun0))

-- __unique:__ @fromCurl_unlock_function_Aux@
foreign import ccall safe "dynamic" hs_bindgen_31689ca2f2c85768_base ::
     RIP.FunPtr (RIP.Ptr RIP.Void -> RIP.Word32 -> RIP.Ptr RIP.Void -> IO ())
  -> RIP.Ptr RIP.Void -> RIP.Word32 -> RIP.Ptr RIP.Void -> IO ()

-- __unique:__ @fromCurl_unlock_function_Aux@
hs_bindgen_31689ca2f2c85768 ::
     RIP.FunPtr Curl_unlock_function_Aux
  -> Curl_unlock_function_Aux
hs_bindgen_31689ca2f2c85768 =
  \funPtr0 ->
    RIP.fromFFIType (hs_bindgen_31689ca2f2c85768_base (RIP.castFunPtrToFFIType funPtr0))

instance RIP.ToFunPtr Curl_unlock_function_Aux where

  toFunPtr = hs_bindgen_04e10e7c3d1420a0

instance RIP.FromFunPtr Curl_unlock_function_Aux where

  fromFunPtr = hs_bindgen_31689ca2f2c85768

instance ( ty ~ (RIP.Ptr CURL -> Curl_lock_data -> RIP.Ptr RIP.Void -> IO ())
         ) => RIP.HasField "unwrapCurl_unlock_function_Aux" (RIP.Ptr Curl_unlock_function_Aux) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_unlock_function_Aux")

instance HasCField.HasCField Curl_unlock_function_Aux "unwrapCurl_unlock_function_Aux" where

  type CFieldType Curl_unlock_function_Aux "unwrapCurl_unlock_function_Aux" =
    RIP.Ptr CURL -> Curl_lock_data -> RIP.Ptr RIP.Void -> IO ()

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @curl_unlock_function@

    __defined at:__ @curl\/curl.h 3052:16@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_unlock_function = Curl_unlock_function
  { unwrapCurl_unlock_function :: RIP.FunPtr Curl_unlock_function_Aux
  }
  deriving stock (Eq, RIP.Generic, Ord, Show)
  deriving newtype
    ( RIP.HasFFIType
    , Marshal.ReadRaw
    , Marshal.StaticSize
    , RIP.Storable
    , Marshal.WriteRaw
    )

instance ( ty ~ RIP.FunPtr Curl_unlock_function_Aux
         ) => RIP.HasField "unwrapCurl_unlock_function" (RIP.Ptr Curl_unlock_function) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_unlock_function")

instance HasCField.HasCField Curl_unlock_function "unwrapCurl_unlock_function" where

  type CFieldType Curl_unlock_function "unwrapCurl_unlock_function" =
    RIP.FunPtr Curl_unlock_function_Aux

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @enum CURLSHcode@

    __defined at:__ @curl\/curl.h 3056:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype CURLSHcode = CURLSHcode
  { unwrapCURLSHcode :: RIP.CUInt
  }
  deriving stock (Eq, RIP.Generic, Ord)
  deriving newtype (RIP.HasFFIType)

instance Marshal.StaticSize CURLSHcode where

  staticSizeOf = \_ -> (4 :: Int)

  staticAlignment = \_ -> (4 :: Int)

instance Marshal.ReadRaw CURLSHcode where

  readRaw =
    \ptr0 ->
          pure CURLSHcode
      <*> Marshal.readRawByteOff ptr0 (0 :: Int)

instance Marshal.WriteRaw CURLSHcode where

  writeRaw =
    \ptr0 ->
      \s1 ->
        case s1 of
          CURLSHcode unwrapCURLSHcode2 ->
            Marshal.writeRawByteOff ptr0 (0 :: Int) unwrapCURLSHcode2

deriving via Marshal.EquivStorable CURLSHcode instance RIP.Storable CURLSHcode

deriving via RIP.CUInt instance RIP.Prim CURLSHcode

instance CEnum.CEnum CURLSHcode where

  type CEnumZ CURLSHcode = RIP.CUInt

  toCEnum = CURLSHcode

  fromCEnum = RIP.getField @"unwrapCURLSHcode"

  declaredValues =
    \_ ->
      CEnum.declaredValuesFromList [ (0, RIP.singleton "CURLSHE_OK")
                                   , (1, RIP.singleton "CURLSHE_BAD_OPTION")
                                   , (2, RIP.singleton "CURLSHE_IN_USE")
                                   , (3, RIP.singleton "CURLSHE_INVALID")
                                   , (4, RIP.singleton "CURLSHE_NOMEM")
                                   , (5, RIP.singleton "CURLSHE_NOT_BUILT_IN")
                                   , (6, RIP.singleton "CURLSHE_LAST")
                                   ]

  showsUndeclared =
    CEnum.showsWrappedUndeclared "CURLSHcode"

  readPrecUndeclared =
    CEnum.readPrecWrappedUndeclared "CURLSHcode"

  isDeclared = CEnum.seqIsDeclared

  mkDeclared = CEnum.seqMkDeclared

instance CEnum.SequentialCEnum CURLSHcode where

  minDeclaredValue = CURLSHE_OK

  maxDeclaredValue = CURLSHE_LAST

instance Show CURLSHcode where

  showsPrec = CEnum.shows

instance Read CURLSHcode where

  readPrec = CEnum.readPrec

  readList = RIP.readListDefault

  readListPrec = RIP.readListPrecDefault

instance ( ty ~ RIP.CUInt
         ) => RIP.HasField "unwrapCURLSHcode" (RIP.Ptr CURLSHcode) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCURLSHcode")

instance HasCField.HasCField CURLSHcode "unwrapCURLSHcode" where

  type CFieldType CURLSHcode "unwrapCURLSHcode" =
    RIP.CUInt

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @CURLSHE_OK@

    __defined at:__ @curl\/curl.h 3057:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLSHE_OK :: CURLSHcode
pattern CURLSHE_OK = CURLSHcode 0

{-| __C declaration:__ @CURLSHE_BAD_OPTION@

    __defined at:__ @curl\/curl.h 3058:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLSHE_BAD_OPTION :: CURLSHcode
pattern CURLSHE_BAD_OPTION = CURLSHcode 1

{-| __C declaration:__ @CURLSHE_IN_USE@

    __defined at:__ @curl\/curl.h 3059:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLSHE_IN_USE :: CURLSHcode
pattern CURLSHE_IN_USE = CURLSHcode 2

{-| __C declaration:__ @CURLSHE_INVALID@

    __defined at:__ @curl\/curl.h 3060:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLSHE_INVALID :: CURLSHcode
pattern CURLSHE_INVALID = CURLSHcode 3

{-| __C declaration:__ @CURLSHE_NOMEM@

    __defined at:__ @curl\/curl.h 3061:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLSHE_NOMEM :: CURLSHcode
pattern CURLSHE_NOMEM = CURLSHcode 4

{-| __C declaration:__ @CURLSHE_NOT_BUILT_IN@

    __defined at:__ @curl\/curl.h 3062:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLSHE_NOT_BUILT_IN :: CURLSHcode
pattern CURLSHE_NOT_BUILT_IN = CURLSHcode 5

{-| __C declaration:__ @CURLSHE_LAST@

    __defined at:__ @curl\/curl.h 3063:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLSHE_LAST :: CURLSHcode
pattern CURLSHE_LAST = CURLSHcode 6

{-| __C declaration:__ @enum CURLSHoption@

    __defined at:__ @curl\/curl.h 3066:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype CURLSHoption = CURLSHoption
  { unwrapCURLSHoption :: RIP.CUInt
  }
  deriving stock (Eq, RIP.Generic, Ord)
  deriving newtype (RIP.HasFFIType)

instance Marshal.StaticSize CURLSHoption where

  staticSizeOf = \_ -> (4 :: Int)

  staticAlignment = \_ -> (4 :: Int)

instance Marshal.ReadRaw CURLSHoption where

  readRaw =
    \ptr0 ->
          pure CURLSHoption
      <*> Marshal.readRawByteOff ptr0 (0 :: Int)

instance Marshal.WriteRaw CURLSHoption where

  writeRaw =
    \ptr0 ->
      \s1 ->
        case s1 of
          CURLSHoption unwrapCURLSHoption2 ->
            Marshal.writeRawByteOff ptr0 (0 :: Int) unwrapCURLSHoption2

deriving via Marshal.EquivStorable CURLSHoption instance RIP.Storable CURLSHoption

deriving via RIP.CUInt instance RIP.Prim CURLSHoption

instance CEnum.CEnum CURLSHoption where

  type CEnumZ CURLSHoption = RIP.CUInt

  toCEnum = CURLSHoption

  fromCEnum = RIP.getField @"unwrapCURLSHoption"

  declaredValues =
    \_ ->
      CEnum.declaredValuesFromList [ (0, RIP.singleton "CURLSHOPT_NONE")
                                   , (1, RIP.singleton "CURLSHOPT_SHARE")
                                   , (2, RIP.singleton "CURLSHOPT_UNSHARE")
                                   , (3, RIP.singleton "CURLSHOPT_LOCKFUNC")
                                   , (4, RIP.singleton "CURLSHOPT_UNLOCKFUNC")
                                   , (5, RIP.singleton "CURLSHOPT_USERDATA")
                                   , (6, RIP.singleton "CURLSHOPT_LAST")
                                   ]

  showsUndeclared =
    CEnum.showsWrappedUndeclared "CURLSHoption"

  readPrecUndeclared =
    CEnum.readPrecWrappedUndeclared "CURLSHoption"

  isDeclared = CEnum.seqIsDeclared

  mkDeclared = CEnum.seqMkDeclared

instance CEnum.SequentialCEnum CURLSHoption where

  minDeclaredValue = CURLSHOPT_NONE

  maxDeclaredValue = CURLSHOPT_LAST

instance Show CURLSHoption where

  showsPrec = CEnum.shows

instance Read CURLSHoption where

  readPrec = CEnum.readPrec

  readList = RIP.readListDefault

  readListPrec = RIP.readListPrecDefault

instance ( ty ~ RIP.CUInt
         ) => RIP.HasField "unwrapCURLSHoption" (RIP.Ptr CURLSHoption) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCURLSHoption")

instance HasCField.HasCField CURLSHoption "unwrapCURLSHoption" where

  type CFieldType CURLSHoption "unwrapCURLSHoption" =
    RIP.CUInt

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @CURLSHOPT_NONE@

    __defined at:__ @curl\/curl.h 3067:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLSHOPT_NONE :: CURLSHoption
pattern CURLSHOPT_NONE = CURLSHoption 0

{-| __C declaration:__ @CURLSHOPT_SHARE@

    __defined at:__ @curl\/curl.h 3068:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLSHOPT_SHARE :: CURLSHoption
pattern CURLSHOPT_SHARE = CURLSHoption 1

{-| __C declaration:__ @CURLSHOPT_UNSHARE@

    __defined at:__ @curl\/curl.h 3069:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLSHOPT_UNSHARE :: CURLSHoption
pattern CURLSHOPT_UNSHARE = CURLSHoption 2

{-| __C declaration:__ @CURLSHOPT_LOCKFUNC@

    __defined at:__ @curl\/curl.h 3070:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLSHOPT_LOCKFUNC :: CURLSHoption
pattern CURLSHOPT_LOCKFUNC = CURLSHoption 3

{-| __C declaration:__ @CURLSHOPT_UNLOCKFUNC@

    __defined at:__ @curl\/curl.h 3071:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLSHOPT_UNLOCKFUNC :: CURLSHoption
pattern CURLSHOPT_UNLOCKFUNC = CURLSHoption 4

{-| __C declaration:__ @CURLSHOPT_USERDATA@

    __defined at:__ @curl\/curl.h 3072:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLSHOPT_USERDATA :: CURLSHoption
pattern CURLSHOPT_USERDATA = CURLSHoption 5

{-| __C declaration:__ @CURLSHOPT_LAST@

    __defined at:__ @curl\/curl.h 3074:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLSHOPT_LAST :: CURLSHoption
pattern CURLSHOPT_LAST = CURLSHoption 6

{-| Structures for querying information about the curl library at runtime.

    __C declaration:__ @enum CURLversion@

    __defined at:__ @curl\/curl.h 3086:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype CURLversion = CURLversion
  { unwrapCURLversion :: RIP.CUInt
  }
  deriving stock (Eq, RIP.Generic, Ord)
  deriving newtype (RIP.HasFFIType)

instance Marshal.StaticSize CURLversion where

  staticSizeOf = \_ -> (4 :: Int)

  staticAlignment = \_ -> (4 :: Int)

instance Marshal.ReadRaw CURLversion where

  readRaw =
    \ptr0 ->
          pure CURLversion
      <*> Marshal.readRawByteOff ptr0 (0 :: Int)

instance Marshal.WriteRaw CURLversion where

  writeRaw =
    \ptr0 ->
      \s1 ->
        case s1 of
          CURLversion unwrapCURLversion2 ->
            Marshal.writeRawByteOff ptr0 (0 :: Int) unwrapCURLversion2

deriving via Marshal.EquivStorable CURLversion instance RIP.Storable CURLversion

deriving via RIP.CUInt instance RIP.Prim CURLversion

instance CEnum.CEnum CURLversion where

  type CEnumZ CURLversion = RIP.CUInt

  toCEnum = CURLversion

  fromCEnum = RIP.getField @"unwrapCURLversion"

  declaredValues =
    \_ ->
      CEnum.declaredValuesFromList [ (0, RIP.singleton "CURLVERSION_FIRST")
                                   , (1, RIP.singleton "CURLVERSION_SECOND")
                                   , (2, RIP.singleton "CURLVERSION_THIRD")
                                   , (3, RIP.singleton "CURLVERSION_FOURTH")
                                   , (4, RIP.singleton "CURLVERSION_FIFTH")
                                   , (5, RIP.singleton "CURLVERSION_SIXTH")
                                   , (6, RIP.singleton "CURLVERSION_SEVENTH")
                                   , (7, RIP.singleton "CURLVERSION_EIGHTH")
                                   , (8, RIP.singleton "CURLVERSION_NINTH")
                                   , (9, RIP.singleton "CURLVERSION_TENTH")
                                   , (10, RIP.singleton "CURLVERSION_ELEVENTH")
                                   , (11, RIP.singleton "CURLVERSION_TWELFTH")
                                   , (12, RIP.singleton "CURLVERSION_LAST")
                                   ]

  showsUndeclared =
    CEnum.showsWrappedUndeclared "CURLversion"

  readPrecUndeclared =
    CEnum.readPrecWrappedUndeclared "CURLversion"

  isDeclared = CEnum.seqIsDeclared

  mkDeclared = CEnum.seqMkDeclared

instance CEnum.SequentialCEnum CURLversion where

  minDeclaredValue = CURLVERSION_FIRST

  maxDeclaredValue = CURLVERSION_LAST

instance Show CURLversion where

  showsPrec = CEnum.shows

instance Read CURLversion where

  readPrec = CEnum.readPrec

  readList = RIP.readListDefault

  readListPrec = RIP.readListPrecDefault

instance ( ty ~ RIP.CUInt
         ) => RIP.HasField "unwrapCURLversion" (RIP.Ptr CURLversion) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCURLversion")

instance HasCField.HasCField CURLversion "unwrapCURLversion" where

  type CFieldType CURLversion "unwrapCURLversion" =
    RIP.CUInt

  offset# = \_ -> \_ -> 0

{-| __C declaration:__ @CURLVERSION_FIRST@

    __defined at:__ @curl\/curl.h 3087:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLVERSION_FIRST :: CURLversion
pattern CURLVERSION_FIRST = CURLversion 0

{-| __C declaration:__ @CURLVERSION_SECOND@

    __defined at:__ @curl\/curl.h 3088:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLVERSION_SECOND :: CURLversion
pattern CURLVERSION_SECOND = CURLversion 1

{-| __C declaration:__ @CURLVERSION_THIRD@

    __defined at:__ @curl\/curl.h 3089:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLVERSION_THIRD :: CURLversion
pattern CURLVERSION_THIRD = CURLversion 2

{-| __C declaration:__ @CURLVERSION_FOURTH@

    __defined at:__ @curl\/curl.h 3090:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLVERSION_FOURTH :: CURLversion
pattern CURLVERSION_FOURTH = CURLversion 3

{-| __C declaration:__ @CURLVERSION_FIFTH@

    __defined at:__ @curl\/curl.h 3091:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLVERSION_FIFTH :: CURLversion
pattern CURLVERSION_FIFTH = CURLversion 4

{-| __C declaration:__ @CURLVERSION_SIXTH@

    __defined at:__ @curl\/curl.h 3092:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLVERSION_SIXTH :: CURLversion
pattern CURLVERSION_SIXTH = CURLversion 5

{-| __C declaration:__ @CURLVERSION_SEVENTH@

    __defined at:__ @curl\/curl.h 3093:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLVERSION_SEVENTH :: CURLversion
pattern CURLVERSION_SEVENTH = CURLversion 6

{-| __C declaration:__ @CURLVERSION_EIGHTH@

    __defined at:__ @curl\/curl.h 3094:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLVERSION_EIGHTH :: CURLversion
pattern CURLVERSION_EIGHTH = CURLversion 7

{-| __C declaration:__ @CURLVERSION_NINTH@

    __defined at:__ @curl\/curl.h 3095:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLVERSION_NINTH :: CURLversion
pattern CURLVERSION_NINTH = CURLversion 8

{-| __C declaration:__ @CURLVERSION_TENTH@

    __defined at:__ @curl\/curl.h 3096:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLVERSION_TENTH :: CURLversion
pattern CURLVERSION_TENTH = CURLversion 9

{-| __C declaration:__ @CURLVERSION_ELEVENTH@

    __defined at:__ @curl\/curl.h 3097:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLVERSION_ELEVENTH :: CURLversion
pattern CURLVERSION_ELEVENTH = CURLversion 10

{-| __C declaration:__ @CURLVERSION_TWELFTH@

    __defined at:__ @curl\/curl.h 3098:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLVERSION_TWELFTH :: CURLversion
pattern CURLVERSION_TWELFTH = CURLversion 11

{-| __C declaration:__ @CURLVERSION_LAST@

    __defined at:__ @curl\/curl.h 3099:3@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
pattern CURLVERSION_LAST :: CURLversion
pattern CURLVERSION_LAST = CURLversion 12

{-| __C declaration:__ @struct curl_version_info_data@

    __defined at:__ @curl\/curl.h 3108:8@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
data Curl_version_info_data = Curl_version_info_data
  { curl_version_info_data_age :: CURLversion
    {- ^ __C declaration:__ @age@

         __defined at:__ @curl\/curl.h 3109:15@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  , curl_version_info_data_version :: PtrConst.PtrConst RIP.CChar
    {- ^ __C declaration:__ @version@

         __defined at:__ @curl\/curl.h 3110:15@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  , curl_version_info_data_version_num :: RIP.CUInt
    {- ^ __C declaration:__ @version_num@

         __defined at:__ @curl\/curl.h 3111:16@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  , curl_version_info_data_host :: PtrConst.PtrConst RIP.CChar
    {- ^ __C declaration:__ @host@

         __defined at:__ @curl\/curl.h 3112:15@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  , curl_version_info_data_features :: RIP.CInt
    {- ^ __C declaration:__ @features@

         __defined at:__ @curl\/curl.h 3113:7@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  , curl_version_info_data_ssl_version :: PtrConst.PtrConst RIP.CChar
    {- ^ __C declaration:__ @ssl_version@

         __defined at:__ @curl\/curl.h 3114:15@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  , curl_version_info_data_ssl_version_num :: RIP.CLong
    {- ^ __C declaration:__ @ssl_version_num@

         __defined at:__ @curl\/curl.h 3115:8@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  , curl_version_info_data_libz_version :: PtrConst.PtrConst RIP.CChar
    {- ^ __C declaration:__ @libz_version@

         __defined at:__ @curl\/curl.h 3116:15@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  , curl_version_info_data_protocols :: PtrConst.PtrConst (PtrConst.PtrConst RIP.CChar)
    {- ^ __C declaration:__ @protocols@

         __defined at:__ @curl\/curl.h 3118:23@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  , curl_version_info_data_ares :: PtrConst.PtrConst RIP.CChar
    {- ^ __C declaration:__ @ares@

         __defined at:__ @curl\/curl.h 3121:15@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  , curl_version_info_data_ares_num :: RIP.CInt
    {- ^ __C declaration:__ @ares_num@

         __defined at:__ @curl\/curl.h 3122:7@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  , curl_version_info_data_libidn :: PtrConst.PtrConst RIP.CChar
    {- ^ __C declaration:__ @libidn@

         __defined at:__ @curl\/curl.h 3125:15@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  , curl_version_info_data_iconv_ver_num :: RIP.CInt
    {- ^ __C declaration:__ @iconv_ver_num@

         __defined at:__ @curl\/curl.h 3130:7@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  , curl_version_info_data_libssh_version :: PtrConst.PtrConst RIP.CChar
    {- ^ __C declaration:__ @libssh_version@

         __defined at:__ @curl\/curl.h 3132:15@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  , curl_version_info_data_brotli_ver_num :: RIP.CUInt
    {- ^ __C declaration:__ @brotli_ver_num@

         __defined at:__ @curl\/curl.h 3135:16@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  , curl_version_info_data_brotli_version :: PtrConst.PtrConst RIP.CChar
    {- ^ __C declaration:__ @brotli_version@

         __defined at:__ @curl\/curl.h 3137:15@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  , curl_version_info_data_nghttp2_ver_num :: RIP.CUInt
    {- ^ __C declaration:__ @nghttp2_ver_num@

         __defined at:__ @curl\/curl.h 3140:16@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  , curl_version_info_data_nghttp2_version :: PtrConst.PtrConst RIP.CChar
    {- ^ __C declaration:__ @nghttp2_version@

         __defined at:__ @curl\/curl.h 3142:15@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  , curl_version_info_data_quic_version :: PtrConst.PtrConst RIP.CChar
    {- ^ __C declaration:__ @quic_version@

         __defined at:__ @curl\/curl.h 3143:15@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  , curl_version_info_data_cainfo :: PtrConst.PtrConst RIP.CChar
    {- ^ __C declaration:__ @cainfo@

         __defined at:__ @curl\/curl.h 3147:15@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  , curl_version_info_data_capath :: PtrConst.PtrConst RIP.CChar
    {- ^ __C declaration:__ @capath@

         __defined at:__ @curl\/curl.h 3149:15@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  , curl_version_info_data_zstd_ver_num :: RIP.CUInt
    {- ^ __C declaration:__ @zstd_ver_num@

         __defined at:__ @curl\/curl.h 3153:16@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  , curl_version_info_data_zstd_version :: PtrConst.PtrConst RIP.CChar
    {- ^ __C declaration:__ @zstd_version@

         __defined at:__ @curl\/curl.h 3155:15@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  , curl_version_info_data_hyper_version :: PtrConst.PtrConst RIP.CChar
    {- ^ __C declaration:__ @hyper_version@

         __defined at:__ @curl\/curl.h 3158:15@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  , curl_version_info_data_gsasl_version :: PtrConst.PtrConst RIP.CChar
    {- ^ __C declaration:__ @gsasl_version@

         __defined at:__ @curl\/curl.h 3161:15@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  , curl_version_info_data_feature_names :: PtrConst.PtrConst (PtrConst.PtrConst RIP.CChar)
    {- ^ __C declaration:__ @feature_names@

         __defined at:__ @curl\/curl.h 3165:23@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  , curl_version_info_data_rtmp_version :: PtrConst.PtrConst RIP.CChar
    {- ^ __C declaration:__ @rtmp_version@

         __defined at:__ @curl\/curl.h 3168:15@

         __exported by:__ @curl\/curl.h@, @curl\/curl.h@
    -}
  }
  deriving stock (Eq, RIP.Generic, Show)

instance Marshal.StaticSize Curl_version_info_data where

  staticSizeOf = \_ -> (216 :: Int)

  staticAlignment = \_ -> (8 :: Int)

instance Marshal.ReadRaw Curl_version_info_data where

  readRaw =
    \ptr0 ->
          pure Curl_version_info_data
      <*> HasCField.readRaw (RIP.Proxy @"curl_version_info_data_age") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_version_info_data_version") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_version_info_data_version_num") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_version_info_data_host") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_version_info_data_features") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_version_info_data_ssl_version") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_version_info_data_ssl_version_num") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_version_info_data_libz_version") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_version_info_data_protocols") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_version_info_data_ares") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_version_info_data_ares_num") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_version_info_data_libidn") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_version_info_data_iconv_ver_num") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_version_info_data_libssh_version") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_version_info_data_brotli_ver_num") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_version_info_data_brotli_version") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_version_info_data_nghttp2_ver_num") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_version_info_data_nghttp2_version") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_version_info_data_quic_version") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_version_info_data_cainfo") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_version_info_data_capath") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_version_info_data_zstd_ver_num") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_version_info_data_zstd_version") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_version_info_data_hyper_version") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_version_info_data_gsasl_version") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_version_info_data_feature_names") ptr0
      <*> HasCField.readRaw (RIP.Proxy @"curl_version_info_data_rtmp_version") ptr0

instance Marshal.WriteRaw Curl_version_info_data where

  writeRaw =
    \ptr0 ->
      \s1 ->
        case s1 of
          Curl_version_info_data
            curl_version_info_data_age2
            curl_version_info_data_version3
            curl_version_info_data_version_num4
            curl_version_info_data_host5
            curl_version_info_data_features6
            curl_version_info_data_ssl_version7
            curl_version_info_data_ssl_version_num8
            curl_version_info_data_libz_version9
            curl_version_info_data_protocols10
            curl_version_info_data_ares11
            curl_version_info_data_ares_num12
            curl_version_info_data_libidn13
            curl_version_info_data_iconv_ver_num14
            curl_version_info_data_libssh_version15
            curl_version_info_data_brotli_ver_num16
            curl_version_info_data_brotli_version17
            curl_version_info_data_nghttp2_ver_num18
            curl_version_info_data_nghttp2_version19
            curl_version_info_data_quic_version20
            curl_version_info_data_cainfo21
            curl_version_info_data_capath22
            curl_version_info_data_zstd_ver_num23
            curl_version_info_data_zstd_version24
            curl_version_info_data_hyper_version25
            curl_version_info_data_gsasl_version26
            curl_version_info_data_feature_names27
            curl_version_info_data_rtmp_version28 ->
                 HasCField.writeRaw (RIP.Proxy @"curl_version_info_data_age") ptr0 curl_version_info_data_age2
              >> HasCField.writeRaw (RIP.Proxy @"curl_version_info_data_version") ptr0 curl_version_info_data_version3
              >> HasCField.writeRaw (RIP.Proxy @"curl_version_info_data_version_num") ptr0 curl_version_info_data_version_num4
              >> HasCField.writeRaw (RIP.Proxy @"curl_version_info_data_host") ptr0 curl_version_info_data_host5
              >> HasCField.writeRaw (RIP.Proxy @"curl_version_info_data_features") ptr0 curl_version_info_data_features6
              >> HasCField.writeRaw (RIP.Proxy @"curl_version_info_data_ssl_version") ptr0 curl_version_info_data_ssl_version7
              >> HasCField.writeRaw (RIP.Proxy @"curl_version_info_data_ssl_version_num") ptr0 curl_version_info_data_ssl_version_num8
              >> HasCField.writeRaw (RIP.Proxy @"curl_version_info_data_libz_version") ptr0 curl_version_info_data_libz_version9
              >> HasCField.writeRaw (RIP.Proxy @"curl_version_info_data_protocols") ptr0 curl_version_info_data_protocols10
              >> HasCField.writeRaw (RIP.Proxy @"curl_version_info_data_ares") ptr0 curl_version_info_data_ares11
              >> HasCField.writeRaw (RIP.Proxy @"curl_version_info_data_ares_num") ptr0 curl_version_info_data_ares_num12
              >> HasCField.writeRaw (RIP.Proxy @"curl_version_info_data_libidn") ptr0 curl_version_info_data_libidn13
              >> HasCField.writeRaw (RIP.Proxy @"curl_version_info_data_iconv_ver_num") ptr0 curl_version_info_data_iconv_ver_num14
              >> HasCField.writeRaw (RIP.Proxy @"curl_version_info_data_libssh_version") ptr0 curl_version_info_data_libssh_version15
              >> HasCField.writeRaw (RIP.Proxy @"curl_version_info_data_brotli_ver_num") ptr0 curl_version_info_data_brotli_ver_num16
              >> HasCField.writeRaw (RIP.Proxy @"curl_version_info_data_brotli_version") ptr0 curl_version_info_data_brotli_version17
              >> HasCField.writeRaw (RIP.Proxy @"curl_version_info_data_nghttp2_ver_num") ptr0 curl_version_info_data_nghttp2_ver_num18
              >> HasCField.writeRaw (RIP.Proxy @"curl_version_info_data_nghttp2_version") ptr0 curl_version_info_data_nghttp2_version19
              >> HasCField.writeRaw (RIP.Proxy @"curl_version_info_data_quic_version") ptr0 curl_version_info_data_quic_version20
              >> HasCField.writeRaw (RIP.Proxy @"curl_version_info_data_cainfo") ptr0 curl_version_info_data_cainfo21
              >> HasCField.writeRaw (RIP.Proxy @"curl_version_info_data_capath") ptr0 curl_version_info_data_capath22
              >> HasCField.writeRaw (RIP.Proxy @"curl_version_info_data_zstd_ver_num") ptr0 curl_version_info_data_zstd_ver_num23
              >> HasCField.writeRaw (RIP.Proxy @"curl_version_info_data_zstd_version") ptr0 curl_version_info_data_zstd_version24
              >> HasCField.writeRaw (RIP.Proxy @"curl_version_info_data_hyper_version") ptr0 curl_version_info_data_hyper_version25
              >> HasCField.writeRaw (RIP.Proxy @"curl_version_info_data_gsasl_version") ptr0 curl_version_info_data_gsasl_version26
              >> HasCField.writeRaw (RIP.Proxy @"curl_version_info_data_feature_names") ptr0 curl_version_info_data_feature_names27
              >> HasCField.writeRaw (RIP.Proxy @"curl_version_info_data_rtmp_version") ptr0 curl_version_info_data_rtmp_version28

deriving via Marshal.EquivStorable Curl_version_info_data instance RIP.Storable Curl_version_info_data

instance HasCField.HasCField Curl_version_info_data "curl_version_info_data_age" where

  type CFieldType Curl_version_info_data "curl_version_info_data_age" =
    CURLversion

  offset# = \_ -> \_ -> 0

instance ( ty ~ CURLversion
         ) => RIP.HasField "curl_version_info_data_age" (RIP.Ptr Curl_version_info_data) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_version_info_data_age")

instance HasCField.HasCField Curl_version_info_data "curl_version_info_data_version" where

  type CFieldType Curl_version_info_data "curl_version_info_data_version" =
    PtrConst.PtrConst RIP.CChar

  offset# = \_ -> \_ -> 8

instance ( ty ~ PtrConst.PtrConst RIP.CChar
         ) => RIP.HasField "curl_version_info_data_version" (RIP.Ptr Curl_version_info_data) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_version_info_data_version")

instance HasCField.HasCField Curl_version_info_data "curl_version_info_data_version_num" where

  type CFieldType Curl_version_info_data "curl_version_info_data_version_num" =
    RIP.CUInt

  offset# = \_ -> \_ -> 16

instance ( ty ~ RIP.CUInt
         ) => RIP.HasField "curl_version_info_data_version_num" (RIP.Ptr Curl_version_info_data) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_version_info_data_version_num")

instance HasCField.HasCField Curl_version_info_data "curl_version_info_data_host" where

  type CFieldType Curl_version_info_data "curl_version_info_data_host" =
    PtrConst.PtrConst RIP.CChar

  offset# = \_ -> \_ -> 24

instance ( ty ~ PtrConst.PtrConst RIP.CChar
         ) => RIP.HasField "curl_version_info_data_host" (RIP.Ptr Curl_version_info_data) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_version_info_data_host")

instance HasCField.HasCField Curl_version_info_data "curl_version_info_data_features" where

  type CFieldType Curl_version_info_data "curl_version_info_data_features" =
    RIP.CInt

  offset# = \_ -> \_ -> 32

instance ( ty ~ RIP.CInt
         ) => RIP.HasField "curl_version_info_data_features" (RIP.Ptr Curl_version_info_data) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_version_info_data_features")

instance HasCField.HasCField Curl_version_info_data "curl_version_info_data_ssl_version" where

  type CFieldType Curl_version_info_data "curl_version_info_data_ssl_version" =
    PtrConst.PtrConst RIP.CChar

  offset# = \_ -> \_ -> 40

instance ( ty ~ PtrConst.PtrConst RIP.CChar
         ) => RIP.HasField "curl_version_info_data_ssl_version" (RIP.Ptr Curl_version_info_data) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_version_info_data_ssl_version")

instance HasCField.HasCField Curl_version_info_data "curl_version_info_data_ssl_version_num" where

  type CFieldType Curl_version_info_data "curl_version_info_data_ssl_version_num" =
    RIP.CLong

  offset# = \_ -> \_ -> 48

instance ( ty ~ RIP.CLong
         ) => RIP.HasField "curl_version_info_data_ssl_version_num" (RIP.Ptr Curl_version_info_data) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_version_info_data_ssl_version_num")

instance HasCField.HasCField Curl_version_info_data "curl_version_info_data_libz_version" where

  type CFieldType Curl_version_info_data "curl_version_info_data_libz_version" =
    PtrConst.PtrConst RIP.CChar

  offset# = \_ -> \_ -> 56

instance ( ty ~ PtrConst.PtrConst RIP.CChar
         ) => RIP.HasField "curl_version_info_data_libz_version" (RIP.Ptr Curl_version_info_data) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_version_info_data_libz_version")

instance HasCField.HasCField Curl_version_info_data "curl_version_info_data_protocols" where

  type CFieldType Curl_version_info_data "curl_version_info_data_protocols" =
    PtrConst.PtrConst (PtrConst.PtrConst RIP.CChar)

  offset# = \_ -> \_ -> 64

instance ( ty ~ PtrConst.PtrConst (PtrConst.PtrConst RIP.CChar)
         ) => RIP.HasField "curl_version_info_data_protocols" (RIP.Ptr Curl_version_info_data) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_version_info_data_protocols")

instance HasCField.HasCField Curl_version_info_data "curl_version_info_data_ares" where

  type CFieldType Curl_version_info_data "curl_version_info_data_ares" =
    PtrConst.PtrConst RIP.CChar

  offset# = \_ -> \_ -> 72

instance ( ty ~ PtrConst.PtrConst RIP.CChar
         ) => RIP.HasField "curl_version_info_data_ares" (RIP.Ptr Curl_version_info_data) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_version_info_data_ares")

instance HasCField.HasCField Curl_version_info_data "curl_version_info_data_ares_num" where

  type CFieldType Curl_version_info_data "curl_version_info_data_ares_num" =
    RIP.CInt

  offset# = \_ -> \_ -> 80

instance ( ty ~ RIP.CInt
         ) => RIP.HasField "curl_version_info_data_ares_num" (RIP.Ptr Curl_version_info_data) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_version_info_data_ares_num")

instance HasCField.HasCField Curl_version_info_data "curl_version_info_data_libidn" where

  type CFieldType Curl_version_info_data "curl_version_info_data_libidn" =
    PtrConst.PtrConst RIP.CChar

  offset# = \_ -> \_ -> 88

instance ( ty ~ PtrConst.PtrConst RIP.CChar
         ) => RIP.HasField "curl_version_info_data_libidn" (RIP.Ptr Curl_version_info_data) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_version_info_data_libidn")

instance HasCField.HasCField Curl_version_info_data "curl_version_info_data_iconv_ver_num" where

  type CFieldType Curl_version_info_data "curl_version_info_data_iconv_ver_num" =
    RIP.CInt

  offset# = \_ -> \_ -> 96

instance ( ty ~ RIP.CInt
         ) => RIP.HasField "curl_version_info_data_iconv_ver_num" (RIP.Ptr Curl_version_info_data) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_version_info_data_iconv_ver_num")

instance HasCField.HasCField Curl_version_info_data "curl_version_info_data_libssh_version" where

  type CFieldType Curl_version_info_data "curl_version_info_data_libssh_version" =
    PtrConst.PtrConst RIP.CChar

  offset# = \_ -> \_ -> 104

instance ( ty ~ PtrConst.PtrConst RIP.CChar
         ) => RIP.HasField "curl_version_info_data_libssh_version" (RIP.Ptr Curl_version_info_data) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_version_info_data_libssh_version")

instance HasCField.HasCField Curl_version_info_data "curl_version_info_data_brotli_ver_num" where

  type CFieldType Curl_version_info_data "curl_version_info_data_brotli_ver_num" =
    RIP.CUInt

  offset# = \_ -> \_ -> 112

instance ( ty ~ RIP.CUInt
         ) => RIP.HasField "curl_version_info_data_brotli_ver_num" (RIP.Ptr Curl_version_info_data) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_version_info_data_brotli_ver_num")

instance HasCField.HasCField Curl_version_info_data "curl_version_info_data_brotli_version" where

  type CFieldType Curl_version_info_data "curl_version_info_data_brotli_version" =
    PtrConst.PtrConst RIP.CChar

  offset# = \_ -> \_ -> 120

instance ( ty ~ PtrConst.PtrConst RIP.CChar
         ) => RIP.HasField "curl_version_info_data_brotli_version" (RIP.Ptr Curl_version_info_data) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_version_info_data_brotli_version")

instance HasCField.HasCField Curl_version_info_data "curl_version_info_data_nghttp2_ver_num" where

  type CFieldType Curl_version_info_data "curl_version_info_data_nghttp2_ver_num" =
    RIP.CUInt

  offset# = \_ -> \_ -> 128

instance ( ty ~ RIP.CUInt
         ) => RIP.HasField "curl_version_info_data_nghttp2_ver_num" (RIP.Ptr Curl_version_info_data) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_version_info_data_nghttp2_ver_num")

instance HasCField.HasCField Curl_version_info_data "curl_version_info_data_nghttp2_version" where

  type CFieldType Curl_version_info_data "curl_version_info_data_nghttp2_version" =
    PtrConst.PtrConst RIP.CChar

  offset# = \_ -> \_ -> 136

instance ( ty ~ PtrConst.PtrConst RIP.CChar
         ) => RIP.HasField "curl_version_info_data_nghttp2_version" (RIP.Ptr Curl_version_info_data) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_version_info_data_nghttp2_version")

instance HasCField.HasCField Curl_version_info_data "curl_version_info_data_quic_version" where

  type CFieldType Curl_version_info_data "curl_version_info_data_quic_version" =
    PtrConst.PtrConst RIP.CChar

  offset# = \_ -> \_ -> 144

instance ( ty ~ PtrConst.PtrConst RIP.CChar
         ) => RIP.HasField "curl_version_info_data_quic_version" (RIP.Ptr Curl_version_info_data) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_version_info_data_quic_version")

instance HasCField.HasCField Curl_version_info_data "curl_version_info_data_cainfo" where

  type CFieldType Curl_version_info_data "curl_version_info_data_cainfo" =
    PtrConst.PtrConst RIP.CChar

  offset# = \_ -> \_ -> 152

instance ( ty ~ PtrConst.PtrConst RIP.CChar
         ) => RIP.HasField "curl_version_info_data_cainfo" (RIP.Ptr Curl_version_info_data) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_version_info_data_cainfo")

instance HasCField.HasCField Curl_version_info_data "curl_version_info_data_capath" where

  type CFieldType Curl_version_info_data "curl_version_info_data_capath" =
    PtrConst.PtrConst RIP.CChar

  offset# = \_ -> \_ -> 160

instance ( ty ~ PtrConst.PtrConst RIP.CChar
         ) => RIP.HasField "curl_version_info_data_capath" (RIP.Ptr Curl_version_info_data) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_version_info_data_capath")

instance HasCField.HasCField Curl_version_info_data "curl_version_info_data_zstd_ver_num" where

  type CFieldType Curl_version_info_data "curl_version_info_data_zstd_ver_num" =
    RIP.CUInt

  offset# = \_ -> \_ -> 168

instance ( ty ~ RIP.CUInt
         ) => RIP.HasField "curl_version_info_data_zstd_ver_num" (RIP.Ptr Curl_version_info_data) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_version_info_data_zstd_ver_num")

instance HasCField.HasCField Curl_version_info_data "curl_version_info_data_zstd_version" where

  type CFieldType Curl_version_info_data "curl_version_info_data_zstd_version" =
    PtrConst.PtrConst RIP.CChar

  offset# = \_ -> \_ -> 176

instance ( ty ~ PtrConst.PtrConst RIP.CChar
         ) => RIP.HasField "curl_version_info_data_zstd_version" (RIP.Ptr Curl_version_info_data) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_version_info_data_zstd_version")

instance HasCField.HasCField Curl_version_info_data "curl_version_info_data_hyper_version" where

  type CFieldType Curl_version_info_data "curl_version_info_data_hyper_version" =
    PtrConst.PtrConst RIP.CChar

  offset# = \_ -> \_ -> 184

instance ( ty ~ PtrConst.PtrConst RIP.CChar
         ) => RIP.HasField "curl_version_info_data_hyper_version" (RIP.Ptr Curl_version_info_data) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_version_info_data_hyper_version")

instance HasCField.HasCField Curl_version_info_data "curl_version_info_data_gsasl_version" where

  type CFieldType Curl_version_info_data "curl_version_info_data_gsasl_version" =
    PtrConst.PtrConst RIP.CChar

  offset# = \_ -> \_ -> 192

instance ( ty ~ PtrConst.PtrConst RIP.CChar
         ) => RIP.HasField "curl_version_info_data_gsasl_version" (RIP.Ptr Curl_version_info_data) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_version_info_data_gsasl_version")

instance HasCField.HasCField Curl_version_info_data "curl_version_info_data_feature_names" where

  type CFieldType Curl_version_info_data "curl_version_info_data_feature_names" =
    PtrConst.PtrConst (PtrConst.PtrConst RIP.CChar)

  offset# = \_ -> \_ -> 200

instance ( ty ~ PtrConst.PtrConst (PtrConst.PtrConst RIP.CChar)
         ) => RIP.HasField "curl_version_info_data_feature_names" (RIP.Ptr Curl_version_info_data) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_version_info_data_feature_names")

instance HasCField.HasCField Curl_version_info_data "curl_version_info_data_rtmp_version" where

  type CFieldType Curl_version_info_data "curl_version_info_data_rtmp_version" =
    PtrConst.PtrConst RIP.CChar

  offset# = \_ -> \_ -> 208

instance ( ty ~ PtrConst.PtrConst RIP.CChar
         ) => RIP.HasField "curl_version_info_data_rtmp_version" (RIP.Ptr Curl_version_info_data) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"curl_version_info_data_rtmp_version")

{-| __C declaration:__ @macro CURL_VERSION_IPV6@

    __defined at:__ @curl\/curl.h 3172:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_VERSION_IPV6 :: RIP.CInt
cURL_VERSION_IPV6 =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CInt) (0 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_VERSION_KERBEROS4@

    __defined at:__ @curl\/curl.h 3173:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_VERSION_KERBEROS4 :: RIP.CInt
cURL_VERSION_KERBEROS4 =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CInt) (1 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_VERSION_SSL@

    __defined at:__ @curl\/curl.h 3175:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_VERSION_SSL :: RIP.CInt
cURL_VERSION_SSL =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CInt) (2 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_VERSION_LIBZ@

    __defined at:__ @curl\/curl.h 3176:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_VERSION_LIBZ :: RIP.CInt
cURL_VERSION_LIBZ =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CInt) (3 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_VERSION_NTLM@

    __defined at:__ @curl\/curl.h 3177:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_VERSION_NTLM :: RIP.CInt
cURL_VERSION_NTLM =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CInt) (4 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_VERSION_GSSNEGOTIATE@

    __defined at:__ @curl\/curl.h 3178:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_VERSION_GSSNEGOTIATE :: RIP.CInt
cURL_VERSION_GSSNEGOTIATE =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CInt) (5 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_VERSION_DEBUG@

    __defined at:__ @curl\/curl.h 3180:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_VERSION_DEBUG :: RIP.CInt
cURL_VERSION_DEBUG =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CInt) (6 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_VERSION_ASYNCHDNS@

    __defined at:__ @curl\/curl.h 3181:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_VERSION_ASYNCHDNS :: RIP.CInt
cURL_VERSION_ASYNCHDNS =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CInt) (7 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_VERSION_SPNEGO@

    __defined at:__ @curl\/curl.h 3182:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_VERSION_SPNEGO :: RIP.CInt
cURL_VERSION_SPNEGO =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CInt) (8 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_VERSION_LARGEFILE@

    __defined at:__ @curl\/curl.h 3183:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_VERSION_LARGEFILE :: RIP.CInt
cURL_VERSION_LARGEFILE =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CInt) (9 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_VERSION_IDN@

    __defined at:__ @curl\/curl.h 3184:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_VERSION_IDN :: RIP.CInt
cURL_VERSION_IDN =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CInt) (10 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_VERSION_SSPI@

    __defined at:__ @curl\/curl.h 3186:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_VERSION_SSPI :: RIP.CInt
cURL_VERSION_SSPI =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CInt) (11 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_VERSION_CONV@

    __defined at:__ @curl\/curl.h 3187:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_VERSION_CONV :: RIP.CInt
cURL_VERSION_CONV =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CInt) (12 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_VERSION_CURLDEBUG@

    __defined at:__ @curl\/curl.h 3188:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_VERSION_CURLDEBUG :: RIP.CInt
cURL_VERSION_CURLDEBUG =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CInt) (13 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_VERSION_TLSAUTH_SRP@

    __defined at:__ @curl\/curl.h 3190:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_VERSION_TLSAUTH_SRP :: RIP.CInt
cURL_VERSION_TLSAUTH_SRP =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CInt) (14 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_VERSION_NTLM_WB@

    __defined at:__ @curl\/curl.h 3191:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_VERSION_NTLM_WB :: RIP.CInt
cURL_VERSION_NTLM_WB =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CInt) (15 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_VERSION_HTTP2@

    __defined at:__ @curl\/curl.h 3193:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_VERSION_HTTP2 :: RIP.CInt
cURL_VERSION_HTTP2 =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CInt) (16 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_VERSION_GSSAPI@

    __defined at:__ @curl\/curl.h 3194:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_VERSION_GSSAPI :: RIP.CInt
cURL_VERSION_GSSAPI =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CInt) (17 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_VERSION_KERBEROS5@

    __defined at:__ @curl\/curl.h 3195:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_VERSION_KERBEROS5 :: RIP.CInt
cURL_VERSION_KERBEROS5 =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CInt) (18 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_VERSION_UNIX_SOCKETS@

    __defined at:__ @curl\/curl.h 3196:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_VERSION_UNIX_SOCKETS :: RIP.CInt
cURL_VERSION_UNIX_SOCKETS =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CInt) (19 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_VERSION_PSL@

    __defined at:__ @curl\/curl.h 3197:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_VERSION_PSL :: RIP.CInt
cURL_VERSION_PSL =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CInt) (20 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_VERSION_HTTPS_PROXY@

    __defined at:__ @curl\/curl.h 3199:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_VERSION_HTTPS_PROXY :: RIP.CInt
cURL_VERSION_HTTPS_PROXY =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CInt) (21 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_VERSION_MULTI_SSL@

    __defined at:__ @curl\/curl.h 3200:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_VERSION_MULTI_SSL :: RIP.CInt
cURL_VERSION_MULTI_SSL =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CInt) (22 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_VERSION_BROTLI@

    __defined at:__ @curl\/curl.h 3201:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_VERSION_BROTLI :: RIP.CInt
cURL_VERSION_BROTLI =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CInt) (23 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_VERSION_ALTSVC@

    __defined at:__ @curl\/curl.h 3202:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_VERSION_ALTSVC :: RIP.CInt
cURL_VERSION_ALTSVC =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CInt) (24 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_VERSION_HTTP3@

    __defined at:__ @curl\/curl.h 3203:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_VERSION_HTTP3 :: RIP.CInt
cURL_VERSION_HTTP3 =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CInt) (25 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_VERSION_ZSTD@

    __defined at:__ @curl\/curl.h 3204:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_VERSION_ZSTD :: RIP.CInt
cURL_VERSION_ZSTD =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CInt) (26 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_VERSION_UNICODE@

    __defined at:__ @curl\/curl.h 3205:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_VERSION_UNICODE :: RIP.CInt
cURL_VERSION_UNICODE =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CInt) (27 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_VERSION_HSTS@

    __defined at:__ @curl\/curl.h 3206:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_VERSION_HSTS :: RIP.CInt
cURL_VERSION_HSTS =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CInt) (28 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_VERSION_GSASL@

    __defined at:__ @curl\/curl.h 3207:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_VERSION_GSASL :: RIP.CInt
cURL_VERSION_GSASL =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CInt) (29 :: RIP.CInt)

{-| __C declaration:__ @macro CURL_VERSION_THREADSAFE@

    __defined at:__ @curl\/curl.h 3208:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURL_VERSION_THREADSAFE :: RIP.CInt
cURL_VERSION_THREADSAFE =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CInt) (30 :: RIP.CInt)

{-| __C declaration:__ @macro CURLPAUSE_RECV@

    __defined at:__ @curl\/curl.h 3253:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLPAUSE_RECV :: RIP.CInt
cURLPAUSE_RECV =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CInt) (0 :: RIP.CInt)

{-| __C declaration:__ @macro CURLPAUSE_RECV_CONT@

    __defined at:__ @curl\/curl.h 3254:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLPAUSE_RECV_CONT :: RIP.CInt
cURLPAUSE_RECV_CONT = (0 :: RIP.CInt)

{-| __C declaration:__ @macro CURLPAUSE_SEND@

    __defined at:__ @curl\/curl.h 3256:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLPAUSE_SEND :: RIP.CInt
cURLPAUSE_SEND =
  (C.Expr.HostPlatform.<<) (1 :: RIP.CInt) (2 :: RIP.CInt)

{-| __C declaration:__ @macro CURLPAUSE_SEND_CONT@

    __defined at:__ @curl\/curl.h 3257:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLPAUSE_SEND_CONT :: RIP.CInt
cURLPAUSE_SEND_CONT = (0 :: RIP.CInt)

{-| __C declaration:__ @macro CURLPAUSE_ALL@

    __defined at:__ @curl\/curl.h 3259:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLPAUSE_ALL :: RIP.CInt
cURLPAUSE_ALL =
  (C.Expr.HostPlatform..|.) cURLPAUSE_RECV cURLPAUSE_SEND

{-| __C declaration:__ @macro CURLPAUSE_CONT@

    __defined at:__ @curl\/curl.h 3260:9@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
cURLPAUSE_CONT :: RIP.CInt
cURLPAUSE_CONT =
  (C.Expr.HostPlatform..|.) cURLPAUSE_RECV_CONT cURLPAUSE_SEND_CONT

{-| __C declaration:__ @curl_ssls_export_cb@

    __defined at:__ @curl\/curl.h 3279:18@

    __exported by:__ @curl\/curl.h@, @curl\/curl.h@
-}
newtype Curl_ssls_export_cb = Curl_ssls_export_cb
  { unwrapCurl_ssls_export_cb :: RIP.Ptr CURL -> RIP.Ptr RIP.Void -> PtrConst.PtrConst RIP.CChar -> PtrConst.PtrConst RIP.CUChar -> HsBindgen.Runtime.LibC.CSize -> PtrConst.PtrConst RIP.CUChar -> HsBindgen.Runtime.LibC.CSize -> Curl_off_t -> RIP.CInt -> PtrConst.PtrConst RIP.CChar -> HsBindgen.Runtime.LibC.CSize -> IO CURLcode
  }
  deriving stock (RIP.Generic)
  deriving newtype (RIP.HasFFIType)

-- __unique:__ @toCurl_ssls_export_cb@
foreign import ccall safe "wrapper" hs_bindgen_f4e8af10721c4cec_base ::
     (RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> RIP.Word64 -> RIP.Ptr RIP.Void -> RIP.Word64 -> RIP.Int64 -> RIP.Int32 -> RIP.Ptr RIP.Void -> RIP.Word64 -> IO RIP.Word32)
  -> IO (RIP.FunPtr (RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> RIP.Word64 -> RIP.Ptr RIP.Void -> RIP.Word64 -> RIP.Int64 -> RIP.Int32 -> RIP.Ptr RIP.Void -> RIP.Word64 -> IO RIP.Word32))

-- __unique:__ @toCurl_ssls_export_cb@
hs_bindgen_f4e8af10721c4cec ::
     Curl_ssls_export_cb
  -> IO (RIP.FunPtr Curl_ssls_export_cb)
hs_bindgen_f4e8af10721c4cec =
  \fun0 ->
    fmap RIP.castFunPtrFromFFIType (hs_bindgen_f4e8af10721c4cec_base (RIP.toFFIType fun0))

-- __unique:__ @fromCurl_ssls_export_cb@
foreign import ccall safe "dynamic" hs_bindgen_d5add383c7781abd_base ::
     RIP.FunPtr (RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> RIP.Word64 -> RIP.Ptr RIP.Void -> RIP.Word64 -> RIP.Int64 -> RIP.Int32 -> RIP.Ptr RIP.Void -> RIP.Word64 -> IO RIP.Word32)
  -> RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> RIP.Ptr RIP.Void -> RIP.Word64 -> RIP.Ptr RIP.Void -> RIP.Word64 -> RIP.Int64 -> RIP.Int32 -> RIP.Ptr RIP.Void -> RIP.Word64 -> IO RIP.Word32

-- __unique:__ @fromCurl_ssls_export_cb@
hs_bindgen_d5add383c7781abd ::
     RIP.FunPtr Curl_ssls_export_cb
  -> Curl_ssls_export_cb
hs_bindgen_d5add383c7781abd =
  \funPtr0 ->
    RIP.fromFFIType (hs_bindgen_d5add383c7781abd_base (RIP.castFunPtrToFFIType funPtr0))

instance RIP.ToFunPtr Curl_ssls_export_cb where

  toFunPtr = hs_bindgen_f4e8af10721c4cec

instance RIP.FromFunPtr Curl_ssls_export_cb where

  fromFunPtr = hs_bindgen_d5add383c7781abd

instance ( ty ~ (RIP.Ptr CURL -> RIP.Ptr RIP.Void -> PtrConst.PtrConst RIP.CChar -> PtrConst.PtrConst RIP.CUChar -> HsBindgen.Runtime.LibC.CSize -> PtrConst.PtrConst RIP.CUChar -> HsBindgen.Runtime.LibC.CSize -> Curl_off_t -> RIP.CInt -> PtrConst.PtrConst RIP.CChar -> HsBindgen.Runtime.LibC.CSize -> IO CURLcode)
         ) => RIP.HasField "unwrapCurl_ssls_export_cb" (RIP.Ptr Curl_ssls_export_cb) (RIP.Ptr ty) where

  getField =
    HasCField.fromPtr (RIP.Proxy @"unwrapCurl_ssls_export_cb")

instance HasCField.HasCField Curl_ssls_export_cb "unwrapCurl_ssls_export_cb" where

  type CFieldType Curl_ssls_export_cb "unwrapCurl_ssls_export_cb" =
    RIP.Ptr CURL -> RIP.Ptr RIP.Void -> PtrConst.PtrConst RIP.CChar -> PtrConst.PtrConst RIP.CUChar -> HsBindgen.Runtime.LibC.CSize -> PtrConst.PtrConst RIP.CUChar -> HsBindgen.Runtime.LibC.CSize -> Curl_off_t -> RIP.CInt -> PtrConst.PtrConst RIP.CChar -> HsBindgen.Runtime.LibC.CSize -> IO CURLcode

  offset# = \_ -> \_ -> 0
