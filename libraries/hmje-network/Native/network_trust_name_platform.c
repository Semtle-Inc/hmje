#include <stdint.h>

/*
 * macOS·iOS·Linux·Windows의 hmje_network_verify_server_trust는 OS 신뢰 평가에서
 * 체인과 서버 이름을 함께 확인하고 0을 돌려준다(Apple SecPolicyCreateSSL,
 * OpenSSL X509_VERIFY_PARAM_set1_host, Windows CERT_CHAIN_POLICY_SSL). 그래서 HMJE는
 * 이 플랫폼들에서 이 함수를 부르지 않는다. 링크를 위해서만 두고, 불리면 실패로 닫는다.
 */
int64_t hmje_network_server_name_extension(
    int64_t certificate_address,
    int64_t certificate_length,
    int64_t output_address,
    int64_t output_capacity
) {
    (void)certificate_address;
    (void)certificate_length;
    (void)output_address;
    (void)output_capacity;
    return -1;
}
