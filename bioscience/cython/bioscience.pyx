#!python
#cython: language_level=3

from opencog.atomspace import regenerate_types
from opencog.atomspace import add_node, add_link


cdef extern :
    void bioscience_types_init()


bioscience_types_init()
types = regenerate_types() 

include "bioscience/types/bioscience_types.pyx"
