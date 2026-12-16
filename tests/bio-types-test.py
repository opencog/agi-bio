#!/usr/bin/env python3
#
# bio-types-test.py
#
# Unit test for the bioscience atom types in Python.
#

import unittest

# Import the AtomSpace, and set the thread atomspace to use.
from opencog.atomspace import AtomSpace
from opencog.atomspace import set_thread_atomspace

# Import all of the bioscience atom types.
from bioscience import *


class BioTypesTest(unittest.TestCase):

    def setUp(self):
        self.spa = AtomSpace()
        set_thread_atomspace(self.spa)

    def tearDown(self):
        pass

    def test_create_gene(self):
        """Test creating a gene node"""
        tp53 = GeneNode('TP53')
        self.assertIsNotNone(tp53)
        self.assertEqual(tp53.type_name, 'GeneNode')

    def test_create_molecule(self):
        """Test creating a molecule node"""
        aspirin = MoleculeNode('aspirin')
        self.assertIsNotNone(aspirin)
        self.assertEqual(aspirin.type_name, 'MoleculeNode')

    def test_create_rna(self):
        """Test creating an RNA node (a molecule subtype)"""
        refseq = RefseqNode('NM_000546')
        self.assertIsNotNone(refseq)
        self.assertEqual(refseq.type_name, 'RefseqNode')

    def test_create_link(self):
        """Test creating a bio link type"""
        quant = QuantitativePredicateLink(
            GeneNode('TP53'), MolecularFunctionNode('kinase activity'))
        self.assertIsNotNone(quant)
        self.assertEqual(quant.type_name, 'QuantitativePredicateLink')


if __name__ == '__main__':
    unittest.main()
