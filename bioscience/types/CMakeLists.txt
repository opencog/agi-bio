
OPENCOG_ADD_ATOM_TYPES(atom_types.script
	atom_types.h
	atom_types.definitions
	atom_types.inheritance
	bioscience_types.scm
	bioscience_types.pyx
)
ADD_CUSTOM_TARGET(bioscience_atom_types DEPENDS atom_types.h)

# Copy the generated scheme types file into the build directory,
# mirroring the install path, so that bioscience.scm's
# load-from-path of "opencog/bioscience/types/bioscience_types.scm"
# also works when running from the build tree, not just after install.
ADD_CUSTOM_COMMAND(TARGET bioscience_atom_types POST_BUILD
	COMMAND ${CMAKE_COMMAND} -E make_directory
		${GUILE_BIN_DIR}/opencog/bioscience/types
	COMMAND ${CMAKE_COMMAND} -E copy_if_different
		${CMAKE_CURRENT_BINARY_DIR}/bioscience_types.scm
		${GUILE_BIN_DIR}/opencog/bioscience/types/bioscience_types.scm
)

# The atom_types.h file is written to the build directory
INCLUDE_DIRECTORIES(${CMAKE_BINARY_DIR})

ADD_LIBRARY (bioscience-types SHARED
	BioScienceTypes.cc
)

# Without this, parallel make will race and crap up the generated files.
ADD_DEPENDENCIES(bioscience-types bioscience_atom_types)

# Link against the atomspace libraries, so that the base types this
# library's types inherit from (e.g. ORDERED_LINK) are resolved when
# this library is loaded at runtime. Note: the old
# ${ATOMSPACE_atomtypes_LIBRARY} variable is no longer provided by
# the AtomSpace config, which now exports link targets instead.
TARGET_LINK_LIBRARIES(bioscience-types
	${ATOMSPACE_LIBRARIES}
)

INSTALL (TARGETS bioscience-types
	LIBRARY DESTINATION "lib${LIB_DIR_SUFFIX}/opencog"
)

ADD_GUILE_EXTENSION(SCM_CONFIG bioscience-types "opencog-ext-path-bio")

INSTALL (FILES
	${CMAKE_CURRENT_BINARY_DIR}/atom_types.h
	DESTINATION "include/opencog/bioscience/types"
)

INSTALL (FILES
	${CMAKE_CURRENT_BINARY_DIR}/bioscience_types.scm
	DESTINATION "${GUILE_SITE_DIR}/opencog/bioscience/types"
)
