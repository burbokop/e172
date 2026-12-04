// Copyright 2023 Borys Boiko

#pragma once

#include "buffer.h"

namespace e172 {

/**
 * Load resource packed by `ld` (or by cmake/embed_resource.cmake on MSVC)
 * @note use it outside of any namespace
 */
#ifdef _MSC_VER
#define e172_load_resource(x)                                                                                          \
    ([]() {                                                                                                            \
        extern const e172::Byte *const _binary_##x##_start, *const _binary_##x##_end;                                  \
        return e172::ByteRange(_binary_##x##_start, _binary_##x##_end);                                                \
    })()
#else
#define e172_load_resource(x)                                                                                          \
    ([]() {                                                                                                            \
        extern const e172::Byte _binary_##x##_start[], _binary_##x##_end[];                                            \
        return e172::ByteRange(_binary_##x##_start, _binary_##x##_end);                                                \
    })()
#endif

} // namespace e172
