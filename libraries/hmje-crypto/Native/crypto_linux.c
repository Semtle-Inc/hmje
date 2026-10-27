#include "crypto.h"
#include <openssl/evp.h>
#include <openssl/core_names.h>
#include <openssl/param_build.h>
#include <openssl/bn.h>
#include <string.h>

/* OpenSSL 3 provider import. Full public/pairwise validation is explicit;
 * fromdata alone does not prove that public65 belongs to scalar32. */
static EVP_PKEY *import_key(const unsigned char *p, int private_key) {
    EVP_PKEY *key = NULL;
    EVP_PKEY_CTX *ctx = EVP_PKEY_CTX_new_from_name(NULL, "EC", NULL);
    OSSL_PARAM_BLD *builder = OSSL_PARAM_BLD_new();
    OSSL_PARAM *params = NULL;
    BIGNUM *scalar = private_key ? BN_bin2bn(p + 65, 32, NULL) : NULL;
    if (!ctx || !builder || (private_key && !scalar)) goto done;
    if (!OSSL_PARAM_BLD_push_utf8_string(builder, OSSL_PKEY_PARAM_GROUP_NAME, "prime256v1", 0) ||
        !OSSL_PARAM_BLD_push_octet_string(builder, OSSL_PKEY_PARAM_PUB_KEY, p, 65) ||
        (private_key && !OSSL_PARAM_BLD_push_BN(builder, OSSL_PKEY_PARAM_PRIV_KEY, scalar))) goto done;
    params = OSSL_PARAM_BLD_to_param(builder);
    if (!params || EVP_PKEY_fromdata_init(ctx) <= 0 ||
        EVP_PKEY_fromdata(ctx, &key, private_key ? EVP_PKEY_KEYPAIR : EVP_PKEY_PUBLIC_KEY, params) <= 0) {
        EVP_PKEY_free(key); key = NULL;
    }
    if (key) {
        EVP_PKEY_CTX *check = EVP_PKEY_CTX_new(key, NULL);
        int valid = check && EVP_PKEY_public_check(check) == 1 &&
            (!private_key || (EVP_PKEY_private_check(check) == 1 && EVP_PKEY_pairwise_check(check) == 1));
        EVP_PKEY_CTX_free(check);
        if (!valid) { EVP_PKEY_free(key); key = NULL; }
    }
done:
    if (params) {
        OSSL_PARAM *secret = OSSL_PARAM_locate(params, OSSL_PKEY_PARAM_PRIV_KEY);
        if (secret) hmje_crypto_wipe(secret->data, secret->data_size);
    }
    OSSL_PARAM_free(params); OSSL_PARAM_BLD_free(builder);
    BN_clear_free(scalar); EVP_PKEY_CTX_free(ctx);
    return key;
}
int64_t hmje_crypto_p256_public(const void *p, int64_t n) {
    if (!crypto_public_format(p, n)) return CRYPTO_INVALID;
    EVP_PKEY *key = import_key(p, 0);
    int result = key ? CRYPTO_OK : CRYPTO_KEY_INVALID;
    EVP_PKEY_free(key); return result;
}
int64_t hmje_crypto_p256_pair(const void *p, int64_t n) {
    if (!crypto_private_format(p, n)) return CRYPTO_INVALID;
    EVP_PKEY *key = import_key(p, 1);
    int result = key ? CRYPTO_OK : CRYPTO_KEY_INVALID;
    EVP_PKEY_free(key); return result;
}
int64_t hmje_crypto_p256_generate(void *out, int64_t cap) {
    int result = crypto_generate_args(out, cap);
    if (result) return result;
    result = CRYPTO_INTERNAL;
    unsigned char temporary[97] = {0};
    size_t length = 0;
    BIGNUM *scalar = NULL;
    EVP_PKEY_CTX *ctx = EVP_PKEY_CTX_new_from_name(NULL, "EC", NULL);
    EVP_PKEY *key = NULL;
    if (ctx && EVP_PKEY_keygen_init(ctx) > 0 &&
        EVP_PKEY_CTX_set_group_name(ctx, "prime256v1") > 0 && EVP_PKEY_generate(ctx, &key) > 0 &&
        EVP_PKEY_get_octet_string_param(key, OSSL_PKEY_PARAM_PUB_KEY, temporary, 65, &length) > 0 && length == 65 &&
        EVP_PKEY_get_bn_param(key, OSSL_PKEY_PARAM_PRIV_KEY, &scalar) > 0 &&
        BN_bn2binpad(scalar, temporary + 65, 32) == 32 &&
        hmje_crypto_p256_pair(temporary, 97) == CRYPTO_OK) {
        memcpy(out, temporary, 97); result = CRYPTO_OK;
    }
    hmje_crypto_wipe(temporary, sizeof(temporary)); BN_clear_free(scalar);
    EVP_PKEY_free(key); EVP_PKEY_CTX_free(ctx); return result;
}
int64_t hmje_crypto_p256_agree(const void *p, int64_t n, const void *q, int64_t m, void *out, int64_t cap) {
    int result = crypto_agree_args(p, n, q, m, out, cap);
    if (result) return result;
    EVP_PKEY *key = import_key(p, 1), *peer = import_key(q, 0);
    EVP_PKEY_CTX *ctx = key ? EVP_PKEY_CTX_new(key, NULL) : NULL;
    unsigned char temporary[32] = {0}; size_t length = sizeof(temporary);
    result = CRYPTO_KEY_INVALID;
    if (key && peer) {
        result = CRYPTO_INTERNAL;
        if (ctx && EVP_PKEY_derive_init(ctx) > 0 && EVP_PKEY_derive_set_peer(ctx, peer) > 0 &&
            EVP_PKEY_derive(ctx, temporary, &length) > 0 && length == 32) {
            memcpy(out, temporary, 32); result = CRYPTO_OK;
        }
    }
    hmje_crypto_wipe(temporary, sizeof(temporary)); EVP_PKEY_CTX_free(ctx);
    EVP_PKEY_free(key); EVP_PKEY_free(peer); return result;
}
