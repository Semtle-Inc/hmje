#ifndef HMJE_PLATFORM_TEST_H
#define HMJE_PLATFORM_TEST_H
#include <stdlib.h>
#if defined(HMJE_PLATFORM_TEST_BUILD) && HMJE_PLATFORM_TEST_BUILD
#define hmje_test_getenv(name) getenv(name)
#else
#define hmje_test_getenv(name) ((const char *)0)
#endif
#endif
