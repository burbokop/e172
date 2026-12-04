# Generates a C++ source embedding a binary file, for toolchains without GNU
# `ld -r -b binary` (MSVC). Defines the same `_binary_<SYMBOL>_start/_end`
# names `ld` would, as pointers (see e172_load_resource in
# src/utility/resource.h).
#
# Usage: cmake -DINPUT=<file> -DOUTPUT=<file.cpp> -DSYMBOL=<name> -P embed_resource.cmake

file(READ "${INPUT}" HEX_CONTENT HEX)
file(SIZE "${INPUT}" SIZE)
string(REGEX REPLACE "([0-9a-f][0-9a-f])" "0x\\1," BYTES "${HEX_CONTENT}")
# Wrap lines to keep the generated source readable for the compiler.
string(REGEX REPLACE "(0x..,0x..,0x..,0x..,0x..,0x..,0x..,0x..,0x..,0x..,0x..,0x..,0x..,0x..,0x..,0x..,)" "\\1\n" BYTES "${BYTES}")

file(WRITE "${OUTPUT}"
"// Generated from ${INPUT} by embed_resource.cmake. Do not edit.
#include <cstdint>

namespace {
// Trailing zero keeps the array non-empty for zero-sized files.
const std::uint8_t data[] = {
${BYTES}0x00};
} // namespace

extern const std::uint8_t *const _binary_${SYMBOL}_start = data;
extern const std::uint8_t *const _binary_${SYMBOL}_end = data + ${SIZE};
")
