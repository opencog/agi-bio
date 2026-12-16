#! /usr/bin/env guile
-s
!#
;
; bio-types-test.scm
;
; Unit test for the bioscience atom types in Scheme.
;
(use-modules (opencog))
(use-modules (opencog bioscience))
(use-modules (opencog test-runner))
(use-modules (srfi srfi-1))

(opencog-test-runner)

(define tname "bio-types-test")
(test-begin tname)

; Test 1: Create a gene node
(test-assert "Create GeneNode"
	(not (nil? (GeneNode "TP53"))))

; Test 2: Verify the atom has the correct type
(test-assert "GeneNode has correct type"
	(equal? (cog-type (GeneNode "TP53")) 'GeneNode))

; Test 3: Create nodes of other bio types
(test-assert "Create MoleculeNode"
	(not (nil? (MoleculeNode "aspirin"))))

(test-assert "MoleculeNode has correct type"
	(equal? (cog-type (MoleculeNode "aspirin")) 'MoleculeNode))

(test-assert "Create RefseqNode"
	(not (nil? (RefseqNode "NM_000546"))))

(test-assert "RefseqNode has correct type"
	(equal? (cog-type (RefseqNode "NM_000546")) 'RefseqNode))

; Test 4: Create a link of a bio link type
(test-assert "Create QuantitativePredicateLink"
	(not (nil?
		(QuantitativePredicateLink
			(GeneNode "TP53")
			(MolecularFunctionNode "kinase activity")))))

(test-assert "QuantitativePredicateLink has correct type"
	(equal? (cog-type
		(QuantitativePredicateLink
			(GeneNode "TP53")
			(MolecularFunctionNode "kinase activity")))
		'QuantitativePredicateLink))

(test-end tname)
(opencog-test-end)
