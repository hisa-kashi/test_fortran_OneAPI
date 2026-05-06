cmake_minimum_required(VERSION 3.15)

set(CMAKE_Fortran_COMPILER "ifx")

enable_language(Fortran)

project(MyFortranProject LANGUAGES Fortran)

# gdb-oneapi は DWARF 形式を必要とするため、ifx の Debug フラグを上書き
# デフォルトの /debug:full (PDB) の代わりに -g (DWARF) を使用する
set(CMAKE_Fortran_FLAGS_DEBUG "/Od /debug:full /Zi" CACHE STRING "" FORCE)

file(GLOB APP_SOURCES CONFIGURE_DEPENDS
	"${CMAKE_CURRENT_SOURCE_DIR}/src/*.f90"
)

add_executable(app ${APP_SOURCES})

set_target_properties(app PROPERTIES
	RUNTIME_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}/bin"
)