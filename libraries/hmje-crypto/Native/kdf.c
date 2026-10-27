#include "crypto.h"
#include <stdlib.h>
#include <string.h>
#if defined(__APPLE__)
#include <CommonCrypto/CommonKeyDerivation.h>
#include <CommonCrypto/CommonCryptoError.h>
#elif defined(_WIN32)
#include <windows.h>
#include <bcrypt.h>
#elif defined(__linux__) && !defined(__ANDROID__)
#include <openssl/kdf.h>
#include <openssl/core_names.h>
#include <openssl/params.h>
#endif

int64_t hmje_crypto_pbkdf2_sha256(const void *password, int64_t password_length,
                                  const void *salt, int64_t salt_length,
                                  int64_t rounds, void *output, int64_t capacity, int64_t length) {
    if (password_length > HMJE_CRYPTO_KDF_MAX || salt_length > HMJE_CRYPTO_KDF_MAX ||
        !crypto_span(password, password_length) || !crypto_span(salt, salt_length) ||
        rounds < 1 || (uint64_t)rounds > UINT32_MAX || length < 1 ||
        length > HMJE_CRYPTO_KDF_MAX || capacity < 0) return CRYPTO_INVALID;
    if (capacity < length) return CRYPTO_CAPACITY;
    if (!crypto_span(output, capacity) ||
        crypto_overlap(output, (size_t)length, password, (size_t)password_length) ||
        crypto_overlap(output, (size_t)length, salt, (size_t)salt_length)) return CRYPTO_INVALID;
#if defined(__APPLE__) || defined(_WIN32) || (defined(__linux__) && !defined(__ANDROID__))
    unsigned char *temporary = malloc((size_t)length);
    if (!temporary) return CRYPTO_INTERNAL;
    const unsigned char empty = 0;
    if (!password) password = &empty;
    if (!salt) salt = &empty;
    int result = CRYPTO_INTERNAL;
#if defined(__APPLE__)
    if (CCKeyDerivationPBKDF(kCCPBKDF2, password, (size_t)password_length, salt,
            (size_t)salt_length, kCCPRFHmacAlgSHA256, (unsigned)rounds, temporary,
            (size_t)length) == kCCSuccess) result = CRYPTO_OK;
#elif defined(_WIN32)
    BCRYPT_ALG_HANDLE provider = NULL;
    if (BCryptOpenAlgorithmProvider(&provider, BCRYPT_SHA256_ALGORITHM,
                                    MS_PRIMITIVE_PROVIDER, BCRYPT_ALG_HANDLE_HMAC_FLAG) >= 0) {
        if (BCryptDeriveKeyPBKDF2(provider, (PUCHAR)password, (ULONG)password_length,
                (PUCHAR)salt, (ULONG)salt_length, (ULONGLONG)rounds, temporary,
                (ULONG)length, 0) >= 0) result = CRYPTO_OK;
        BCryptCloseAlgorithmProvider(provider, 0);
    }
#else
    /* EVP_KDF takes uint64 iterations: preserve the ABI's UINT32_MAX range. */
    uint64_t iterations = (uint64_t)rounds;
    int pkcs5 = 1;
    OSSL_PARAM params[] = {
        OSSL_PARAM_construct_octet_string(OSSL_KDF_PARAM_PASSWORD, (void *)password, (size_t)password_length),
        OSSL_PARAM_construct_octet_string(OSSL_KDF_PARAM_SALT, (void *)salt, (size_t)salt_length),
        OSSL_PARAM_construct_uint64(OSSL_KDF_PARAM_ITER, &iterations),
        OSSL_PARAM_construct_utf8_string(OSSL_KDF_PARAM_DIGEST, "SHA256", 0),
        OSSL_PARAM_construct_int(OSSL_KDF_PARAM_PKCS5, &pkcs5),
        OSSL_PARAM_construct_end()
    };
    EVP_KDF *provider = EVP_KDF_fetch(NULL, "PBKDF2", NULL);
    EVP_KDF_CTX *ctx = provider ? EVP_KDF_CTX_new(provider) : NULL;
    if (ctx && EVP_KDF_derive(ctx, temporary, (size_t)length, params) > 0) result = CRYPTO_OK;
    EVP_KDF_CTX_free(ctx); EVP_KDF_free(provider);
#endif
    if (result == CRYPTO_OK) memcpy(output, temporary, (size_t)length);
    hmje_crypto_wipe(temporary, (size_t)length);
    free(temporary);
    return result;
#else
    return CRYPTO_UNSUPPORTED;
#endif
}
