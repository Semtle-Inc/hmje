/* 호스트 오류 번호는 L1에서만 해석한다. 반환은 정규 오류의 양수 크기다.
 * syscall은 음수로, 비동기 완료의 별도 status 필드는 양수로 전달한다. */
#ifndef HMJE_PLATFORM_ERROR_H
#define HMJE_PLATFORM_ERROR_H
#include "hmje_platform_contract.h"
#include <errno.h>
static inline int hmje_platform_errno(int error) {
    if (error == 0) return 0;
#ifdef EPERM
    if (error == EPERM) return ERR_OPERATION_NOT_PERMITTED;
#endif
#ifdef ENOENT
    if (error == ENOENT) return ERR_NOT_FOUND;
#endif
#ifdef ESRCH
    if (error == ESRCH) return ERR_NO_PROCESS;
#endif
#ifdef EINTR
    if (error == EINTR) return ERR_INTERRUPTED;
#endif
#ifdef EIO
    if (error == EIO) return ERR_IO;
#endif
#ifdef ENXIO
    if (error == ENXIO) return ERR_NO_DEVICE_ADDRESS;
#endif
#ifdef E2BIG
    if (error == E2BIG) return ERR_TOO_BIG;
#endif
#ifdef ENOEXEC
    if (error == ENOEXEC) return ERR_EXEC_FORMAT;
#endif
#ifdef EBADF
    if (error == EBADF) return ERR_BAD_FD;
#endif
#ifdef ECHILD
    if (error == ECHILD) return ERR_NO_CHILD;
#endif
#ifdef EAGAIN
    if (error == EAGAIN) return ERR_AGAIN;
#endif
#ifdef ENOMEM
    if (error == ENOMEM) return ERR_NO_MEMORY;
#endif
#ifdef EACCES
    if (error == EACCES) return ERR_PERMISSION;
#endif
#ifdef EFAULT
    if (error == EFAULT) return ERR_BAD_ADDRESS;
#endif
#ifdef ENOTBLK
    if (error == ENOTBLK) return ERR_NATIVE_ENOTBLK;
#endif
#ifdef EBUSY
    if (error == EBUSY) return ERR_BUSY;
#endif
#ifdef EEXIST
    if (error == EEXIST) return ERR_ALREADY_EXISTS;
#endif
#ifdef EXDEV
    if (error == EXDEV) return ERR_NATIVE_EXDEV;
#endif
#ifdef ENODEV
    if (error == ENODEV) return ERR_NATIVE_ENODEV;
#endif
#ifdef ENOTDIR
    if (error == ENOTDIR) return ERR_NOT_DIRECTORY;
#endif
#ifdef EISDIR
    if (error == EISDIR) return ERR_IS_DIRECTORY;
#endif
#ifdef EINVAL
    if (error == EINVAL) return ERR_INVALID_ARGUMENT;
#endif
#ifdef ENFILE
    if (error == ENFILE) return ERR_TOO_MANY_FILES;
#endif
#ifdef EMFILE
    if (error == EMFILE) return ERR_TOO_MANY_FILES;
#endif
#ifdef ENOTTY
    if (error == ENOTTY) return ERR_NATIVE_ENOTTY;
#endif
#ifdef ETXTBSY
    if (error == ETXTBSY) return ERR_NATIVE_ETXTBSY;
#endif
#ifdef EFBIG
    if (error == EFBIG) return ERR_FILE_TOO_LARGE;
#endif
#ifdef ENOSPC
    if (error == ENOSPC) return ERR_NO_SPACE;
#endif
#ifdef ESPIPE
    if (error == ESPIPE) return ERR_ILLEGAL_SEEK;
#endif
#ifdef EROFS
    if (error == EROFS) return ERR_READ_ONLY;
#endif
#ifdef EMLINK
    if (error == EMLINK) return ERR_TOO_MANY_LINKS;
#endif
#ifdef EPIPE
    if (error == EPIPE) return ERR_BROKEN_PIPE;
#endif
#ifdef EDOM
    if (error == EDOM) return ERR_DOMAIN;
#endif
#ifdef ERANGE
    if (error == ERANGE) return ERR_RANGE;
#endif
#ifdef EDEADLK
    if (error == EDEADLK) return ERR_DEADLOCK;
#endif
#ifdef ENAMETOOLONG
    if (error == ENAMETOOLONG) return ERR_NAME_TOO_LONG;
#endif
#ifdef ENOLCK
    if (error == ENOLCK) return ERR_NO_LOCKS;
#endif
#ifdef ENOSYS
    if (error == ENOSYS) return ERR_BAD_SYSCALL;
#endif
#ifdef ENOTEMPTY
    if (error == ENOTEMPTY) return ERR_NOT_EMPTY;
#endif
#ifdef ELOOP
    if (error == ELOOP) return ERR_LOOP;
#endif
#ifdef EWOULDBLOCK
    if (error == EWOULDBLOCK) return ERR_NATIVE_EWOULDBLOCK;
#endif
#ifdef ENOMSG
    if (error == ENOMSG) return ERR_NATIVE_ENOMSG;
#endif
#ifdef EIDRM
    if (error == EIDRM) return ERR_NATIVE_EIDRM;
#endif
#ifdef ECHRNG
    if (error == ECHRNG) return ERR_NATIVE_ECHRNG;
#endif
#ifdef EL2NSYNC
    if (error == EL2NSYNC) return ERR_NATIVE_EL2NSYNC;
#endif
#ifdef EL3HLT
    if (error == EL3HLT) return ERR_NATIVE_EL3HLT;
#endif
#ifdef EL3RST
    if (error == EL3RST) return ERR_NATIVE_EL3RST;
#endif
#ifdef ELNRNG
    if (error == ELNRNG) return ERR_NATIVE_ELNRNG;
#endif
#ifdef EUNATCH
    if (error == EUNATCH) return ERR_NATIVE_EUNATCH;
#endif
#ifdef ENOCSI
    if (error == ENOCSI) return ERR_NATIVE_ENOCSI;
#endif
#ifdef EL2HLT
    if (error == EL2HLT) return ERR_NATIVE_EL2HLT;
#endif
#ifdef EBADE
    if (error == EBADE) return ERR_NATIVE_EBADE;
#endif
#ifdef EBADR
    if (error == EBADR) return ERR_NATIVE_EBADR;
#endif
#ifdef EXFULL
    if (error == EXFULL) return ERR_NATIVE_EXFULL;
#endif
#ifdef ENOANO
    if (error == ENOANO) return ERR_NATIVE_ENOANO;
#endif
#ifdef EBADRQC
    if (error == EBADRQC) return ERR_NATIVE_EBADRQC;
#endif
#ifdef EBADSLT
    if (error == EBADSLT) return ERR_NATIVE_EBADSLT;
#endif
#ifdef EDEADLOCK
    if (error == EDEADLOCK) return ERR_NATIVE_EDEADLOCK;
#endif
#ifdef EBFONT
    if (error == EBFONT) return ERR_NATIVE_EBFONT;
#endif
#ifdef ENOSTR
    if (error == ENOSTR) return ERR_NATIVE_ENOSTR;
#endif
#ifdef ENODATA
    if (error == ENODATA) return ERR_NATIVE_ENODATA;
#endif
#ifdef ETIME
    if (error == ETIME) return ERR_NATIVE_ETIME;
#endif
#ifdef ENOSR
    if (error == ENOSR) return ERR_NATIVE_ENOSR;
#endif
#ifdef ENONET
    if (error == ENONET) return ERR_NATIVE_ENONET;
#endif
#ifdef ENOPKG
    if (error == ENOPKG) return ERR_NATIVE_ENOPKG;
#endif
#ifdef EREMOTE
    if (error == EREMOTE) return ERR_NATIVE_EREMOTE;
#endif
#ifdef ENOLINK
    if (error == ENOLINK) return ERR_NATIVE_ENOLINK;
#endif
#ifdef EADV
    if (error == EADV) return ERR_NATIVE_EADV;
#endif
#ifdef ESRMNT
    if (error == ESRMNT) return ERR_NATIVE_ESRMNT;
#endif
#ifdef ECOMM
    if (error == ECOMM) return ERR_NATIVE_ECOMM;
#endif
#ifdef EPROTO
    if (error == EPROTO) return ERR_NATIVE_EPROTO;
#endif
#ifdef EMULTIHOP
    if (error == EMULTIHOP) return ERR_NATIVE_EMULTIHOP;
#endif
#ifdef EDOTDOT
    if (error == EDOTDOT) return ERR_NATIVE_EDOTDOT;
#endif
#ifdef EBADMSG
    if (error == EBADMSG) return ERR_NATIVE_EBADMSG;
#endif
#ifdef EOVERFLOW
    if (error == EOVERFLOW) return ERR_OVERFLOW;
#endif
#ifdef ENOTUNIQ
    if (error == ENOTUNIQ) return ERR_NATIVE_ENOTUNIQ;
#endif
#ifdef EBADFD
    if (error == EBADFD) return ERR_NATIVE_EBADFD;
#endif
#ifdef EREMCHG
    if (error == EREMCHG) return ERR_NATIVE_EREMCHG;
#endif
#ifdef ELIBACC
    if (error == ELIBACC) return ERR_NATIVE_ELIBACC;
#endif
#ifdef ELIBBAD
    if (error == ELIBBAD) return ERR_NATIVE_ELIBBAD;
#endif
#ifdef ELIBSCN
    if (error == ELIBSCN) return ERR_NATIVE_ELIBSCN;
#endif
#ifdef ELIBMAX
    if (error == ELIBMAX) return ERR_NATIVE_ELIBMAX;
#endif
#ifdef ELIBEXEC
    if (error == ELIBEXEC) return ERR_NATIVE_ELIBEXEC;
#endif
#ifdef EILSEQ
    if (error == EILSEQ) return ERR_ILLEGAL_SEQUENCE;
#endif
#ifdef ERESTART
    if (error == ERESTART) return ERR_NATIVE_ERESTART;
#endif
#ifdef ESTRPIPE
    if (error == ESTRPIPE) return ERR_NATIVE_ESTRPIPE;
#endif
#ifdef EUSERS
    if (error == EUSERS) return ERR_NATIVE_EUSERS;
#endif
#ifdef ENOTSOCK
    if (error == ENOTSOCK) return ERR_NATIVE_ENOTSOCK;
#endif
#ifdef EDESTADDRREQ
    if (error == EDESTADDRREQ) return ERR_NATIVE_EDESTADDRREQ;
#endif
#ifdef EMSGSIZE
    if (error == EMSGSIZE) return ERR_NATIVE_EMSGSIZE;
#endif
#ifdef EPROTOTYPE
    if (error == EPROTOTYPE) return ERR_NATIVE_EPROTOTYPE;
#endif
#ifdef ENOPROTOOPT
    if (error == ENOPROTOOPT) return ERR_NATIVE_ENOPROTOOPT;
#endif
#ifdef EPROTONOSUPPORT
    if (error == EPROTONOSUPPORT) return ERR_NATIVE_EPROTONOSUPPORT;
#endif
#ifdef ESOCKTNOSUPPORT
    if (error == ESOCKTNOSUPPORT) return ERR_NATIVE_ESOCKTNOSUPPORT;
#endif
#ifdef EOPNOTSUPP
    if (error == EOPNOTSUPP) return ERR_BAD_SYSCALL;
#endif
#ifdef EPFNOSUPPORT
    if (error == EPFNOSUPPORT) return ERR_NATIVE_EPFNOSUPPORT;
#endif
#ifdef EAFNOSUPPORT
    if (error == EAFNOSUPPORT) return ERR_SOCKET_AF_NOT_SUPPORTED;
#endif
#ifdef EADDRINUSE
    if (error == EADDRINUSE) return ERR_SOCKET_ADDRESS_IN_USE;
#endif
#ifdef EADDRNOTAVAIL
    if (error == EADDRNOTAVAIL) return ERR_SOCKET_ADDRESS_NOT_AVAILABLE;
#endif
#ifdef ENETDOWN
    if (error == ENETDOWN) return ERR_NATIVE_ENETDOWN;
#endif
#ifdef ENETUNREACH
    if (error == ENETUNREACH) return ERR_SOCKET_NETWORK_UNREACHABLE;
#endif
#ifdef ENETRESET
    if (error == ENETRESET) return ERR_NATIVE_ENETRESET;
#endif
#ifdef ECONNABORTED
    if (error == ECONNABORTED) return ERR_SOCKET_CONNECTION_ABORTED;
#endif
#ifdef ECONNRESET
    if (error == ECONNRESET) return ERR_SOCKET_RESET;
#endif
#ifdef ENOBUFS
    if (error == ENOBUFS) return ERR_SOCKET_NO_BUFFER;
#endif
#ifdef EISCONN
    if (error == EISCONN) return ERR_NATIVE_EISCONN;
#endif
#ifdef ENOTCONN
    if (error == ENOTCONN) return ERR_SOCKET_NOT_CONNECTED;
#endif
#ifdef ESHUTDOWN
    if (error == ESHUTDOWN) return ERR_SOCKET_SHUTDOWN;
#endif
#ifdef ETOOMANYREFS
    if (error == ETOOMANYREFS) return ERR_NATIVE_ETOOMANYREFS;
#endif
#ifdef ETIMEDOUT
    if (error == ETIMEDOUT) return ERR_SOCKET_TIMEOUT;
#endif
#ifdef ECONNREFUSED
    if (error == ECONNREFUSED) return ERR_SOCKET_CONN_REFUSED;
#endif
#ifdef EHOSTDOWN
    if (error == EHOSTDOWN) return ERR_NATIVE_EHOSTDOWN;
#endif
#ifdef EHOSTUNREACH
    if (error == EHOSTUNREACH) return ERR_NATIVE_EHOSTUNREACH;
#endif
#ifdef EALREADY
    if (error == EALREADY) return ERR_NATIVE_EALREADY;
#endif
#ifdef EINPROGRESS
    if (error == EINPROGRESS) return ERR_SOCKET_IN_PROGRESS;
#endif
#ifdef ESTALE
    if (error == ESTALE) return ERR_NATIVE_ESTALE;
#endif
#ifdef EUCLEAN
    if (error == EUCLEAN) return ERR_NATIVE_EUCLEAN;
#endif
#ifdef ENOTNAM
    if (error == ENOTNAM) return ERR_NATIVE_ENOTNAM;
#endif
#ifdef ENAVAIL
    if (error == ENAVAIL) return ERR_NATIVE_ENAVAIL;
#endif
#ifdef EISNAM
    if (error == EISNAM) return ERR_NATIVE_EISNAM;
#endif
#ifdef EREMOTEIO
    if (error == EREMOTEIO) return ERR_NATIVE_EREMOTEIO;
#endif
#ifdef EDQUOT
    if (error == EDQUOT) return ERR_NATIVE_EDQUOT;
#endif
#ifdef ENOMEDIUM
    if (error == ENOMEDIUM) return ERR_NATIVE_ENOMEDIUM;
#endif
#ifdef EMEDIUMTYPE
    if (error == EMEDIUMTYPE) return ERR_NATIVE_EMEDIUMTYPE;
#endif
#ifdef ECANCELED
    if (error == ECANCELED) return ERR_CANCELED;
#endif
#ifdef ENOKEY
    if (error == ENOKEY) return ERR_NATIVE_ENOKEY;
#endif
#ifdef EKEYEXPIRED
    if (error == EKEYEXPIRED) return ERR_NATIVE_EKEYEXPIRED;
#endif
#ifdef EKEYREVOKED
    if (error == EKEYREVOKED) return ERR_NATIVE_EKEYREVOKED;
#endif
#ifdef EKEYREJECTED
    if (error == EKEYREJECTED) return ERR_NATIVE_EKEYREJECTED;
#endif
#ifdef EOWNERDEAD
    if (error == EOWNERDEAD) return ERR_NATIVE_EOWNERDEAD;
#endif
#ifdef ENOTRECOVERABLE
    if (error == ENOTRECOVERABLE) return ERR_NATIVE_ENOTRECOVERABLE;
#endif
#ifdef ERFKILL
    if (error == ERFKILL) return ERR_NATIVE_ERFKILL;
#endif
#ifdef EHWPOISON
    if (error == EHWPOISON) return ERR_NATIVE_EHWPOISON;
#endif
#ifdef ENOTSUP
    if (error == ENOTSUP) return ERR_BAD_SYSCALL;
#endif
    return ERR_IO;
}
#ifdef _WIN32
#include <windows.h>
static inline int hmje_platform_win32_error(DWORD error) {
    switch (error) {
    case ERROR_SUCCESS: return 0;
    case ERROR_FILE_NOT_FOUND: case ERROR_PATH_NOT_FOUND: return ERR_NOT_FOUND;
    case ERROR_OPERATION_ABORTED: return ERR_CANCELED;
    case ERROR_INVALID_HANDLE: return ERR_BAD_FD;
    case ERROR_NOT_ENOUGH_MEMORY: case ERROR_OUTOFMEMORY: return ERR_NO_MEMORY;
    case ERROR_ACCESS_DENIED: case ERROR_PRIVILEGE_NOT_HELD: return ERR_PERMISSION;
    case ERROR_LOCK_VIOLATION: case ERROR_SHARING_VIOLATION: case ERROR_IO_PENDING: return ERR_BUSY;
    case ERROR_FILE_EXISTS: case ERROR_ALREADY_EXISTS: return ERR_ALREADY_EXISTS;
    case ERROR_DIRECTORY: return ERR_NOT_DIRECTORY;
    case ERROR_INVALID_PARAMETER: case ERROR_INVALID_NAME: case ERROR_BAD_PATHNAME: return ERR_INVALID_ARGUMENT;
    case ERROR_TOO_MANY_OPEN_FILES: return ERR_TOO_MANY_FILES;
    case ERROR_DISK_FULL: case ERROR_HANDLE_DISK_FULL: return ERR_NO_SPACE;
    case ERROR_WRITE_PROTECT: return ERR_READ_ONLY;
    case ERROR_FILENAME_EXCED_RANGE: return ERR_NAME_TOO_LONG;
    case ERROR_NOT_SUPPORTED: case ERROR_CALL_NOT_IMPLEMENTED: case ERROR_INVALID_FUNCTION: return ERR_BAD_SYSCALL;
    case ERROR_TIMEOUT: case WAIT_TIMEOUT: return ERR_SOCKET_TIMEOUT;
    default: return ERR_IO;
    }
}
#endif
#endif
