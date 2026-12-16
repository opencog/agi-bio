CYTHON_ADD_MODULE_PYX(bioscience
       bioscience-types 
)

INCLUDE_DIRECTORIES(
        ${Python3_INCLUDE_DIRS}
        ${CMAKE_CURRENT_SOURCE_DIR}
        ${CMAKE_CURRENT_BINARY_DIR}
)

ADD_LIBRARY(bioscience
	SHARED
        bioscience.cpp
)

# Tell Cython-generated code to use C linkage for extern declarations
# since bioscience_types_init is declared with extern "C" in the source.
TARGET_COMPILE_DEFINITIONS(bioscience PRIVATE
	CYTHON_EXTERN_C=extern\ \"C\"
)

# Use --no-as-needed to force linking bioscience-types, even though the
# symbol is only referenced via cython extern, not direct C++ code.
TARGET_LINK_LIBRARIES(bioscience
	-Wl,--no-as-needed
	bioscience-types
	-Wl,--as-needed
	${ATOMSPACE_LIBRARIES}
	${Python3_LIBRARIES}
)

SET_TARGET_PROPERTIES(bioscience PROPERTIES
        PREFIX ""
        OUTPUT_NAME bioscience)

### install the modules ###
INSTALL(TARGETS
        bioscience
        DESTINATION "${PYTHON_DEST}")


