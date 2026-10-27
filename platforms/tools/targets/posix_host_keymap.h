#ifndef HMJE_POSIX_HOST_KEYMAP_H
#define HMJE_POSIX_HOST_KEYMAP_H

/* AppKit virtual positions -> common set-1 key names. Text stays in the IME.
 * Keypad/navigation and left/right control share their common command name. */
static inline unsigned short hmje_posix_normalize_key_code(unsigned short key_code) {
    static const unsigned char set1[128] = {
        [0] = 30,
        [1] = 31,
        [2] = 32,
        [3] = 33,
        [4] = 35,
        [5] = 34,
        [6] = 44,
        [7] = 45,
        [8] = 46,
        [9] = 47,
        [11] = 48,
        [12] = 16,
        [13] = 17,
        [14] = 18,
        [15] = 19,
        [16] = 21,
        [17] = 20,
        [18] = 2,
        [19] = 3,
        [20] = 4,
        [21] = 5,
        [22] = 7,
        [23] = 6,
        [24] = 13,
        [25] = 10,
        [26] = 8,
        [27] = 12,
        [28] = 9,
        [29] = 11,
        [30] = 27,
        [31] = 24,
        [32] = 22,
        [33] = 26,
        [34] = 23,
        [35] = 25,
        [36] = 28,
        [37] = 38,
        [38] = 36,
        [39] = 40,
        [40] = 37,
        [41] = 39,
        [42] = 43,
        [43] = 51,
        [44] = 53,
        [45] = 49,
        [46] = 50,
        [47] = 52,
        [48] = 15,
        [49] = 57,
        [50] = 41,
        [51] = 14,
        [53] = 1,
        [54] = 91,
        [55] = 91,
        [56] = 42,
        [57] = 58,
        [58] = 56,
        [59] = 29,
        [60] = 54,
        [61] = 56,
        [62] = 29,
        [65] = 83,
        [67] = 55,
        [69] = 78,
        [71] = 69,
        [75] = 53,
        [76] = 28,
        [78] = 74,
        [81] = 13,
        [82] = 82,
        [83] = 79,
        [84] = 80,
        [85] = 81,
        [86] = 75,
        [87] = 76,
        [88] = 77,
        [89] = 71,
        [91] = 72,
        [92] = 73,
        [96] = 63,
        [97] = 64,
        [98] = 65,
        [99] = 61,
        [100] = 66,
        [101] = 67,
        [103] = 87,
        [109] = 68,
        [111] = 88,
        [114] = 82,
        [115] = 71,
        [116] = 73,
        [117] = 83,
        [118] = 62,
        [119] = 79,
        [120] = 60,
        [121] = 81,
        [122] = 59,
        [123] = 75,
        [124] = 77,
        [125] = 80,
        [126] = 72,
    };
    return key_code < 128 ? set1[key_code] : 0;
}

/* Command shortcuts are identified by the letter the user sees on an ASCII
 * layout. Non-Latin input sources (2-Set Korean reports Cmd+Z as "ㅋ" in
 * charactersIgnoringModifiers) fall back to the physical ANSI position, the
 * same way AppKit key equivalents keep working under those sources. Latin
 * layouts such as Dvorak keep their own letters. Returns 0 when there is no
 * letter. */
static inline char hmje_posix_shortcut_letter(unsigned short key_code, unsigned int ignoring_first) {
    if (ignoring_first >= 'A' && ignoring_first <= 'Z') return (char)(ignoring_first - 'A' + 'a');
    if (ignoring_first >= 'a' && ignoring_first <= 'z') return (char)ignoring_first;
    if (ignoring_first != 0 && ignoring_first < 128) return 0; /* digits, punctuation */
    static const char ansi[51] = {
        'a', 's', 'd', 'f', 'h', 'g', 'z', 'x', 'c', 'v', 0, 'b', 'q', 'w', 'e', 'r',
        'y', 't', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'o',
        'u', 0, 'i', 'p', 0, 'l', 'j', 0, 'k', 0, 0, 0, 0, 'n', 'm', 0,
        0, 0, 0,
    };
    return key_code < sizeof ansi ? ansi[key_code] : 0;
}

#endif
