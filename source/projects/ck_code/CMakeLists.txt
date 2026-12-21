# ck_code: editor for [chuck~] on mxcode.
# Links neither ChucK nor MSP: it emits addcode, replacecode and remove messages.
file(GLOB CK_CODE_TESTS CONFIGURE_DEPENDS ${CMAKE_CURRENT_SOURCE_DIR}/tests/*_test.cpp)
mxcode_add_external(
    SOURCES ck_code.cpp
    CORE_SOURCES ck_syntax.cpp shreds.cpp
    GRAMMARS ${CMAKE_CURRENT_SOURCE_DIR}/../../thirdparty/tree-sitter-chuck/src
    TESTS ${CK_CODE_TESTS})
# chuck-max's Makefile and CI run build/<config>/ck_code_tests.
set_target_properties(ck_code_tests PROPERTIES RUNTIME_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR})
