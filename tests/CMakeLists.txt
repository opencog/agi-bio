#
# Unit tests for the bioscience atom types.
#

INCLUDE(AddCxxtest)

# The generated atom type headers are written to the build directory.
INCLUDE_DIRECTORIES(${CMAKE_BINARY_DIR})

# C++ test: checks that the atom types are registered with the
# NameServer, and that atoms of those types can be created.
ADD_CXXTEST(BioTypesUTest)
TARGET_LINK_LIBRARIES(BioTypesUTest
	-Wl,--no-as-needed
	bioscience-types
	-Wl,--as-needed)

# Scheme test: loads the (opencog bioscience) module from the build
# tree and creates atoms of the bioscience types.
IF (HAVE_GUILE)
	ADD_GUILE_TEST(BioTypesSchemeTest bio-types-test.scm)
ENDIF (HAVE_GUILE)
