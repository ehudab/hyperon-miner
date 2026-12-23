!(import! &self ../eq-prob-petta)
!(import! &self ../../common-utils)
!(import! &db ../../../../data/ugly_man_sodaDrinker)

;;;;;;;;;;;;;;;
;; value-count
;;;;;;;;;;;;;;;

;; A single predicate counts the distinct values of its selected variable.
!(assertEqual
   (value-count (Inheritance $x human) $x &db)
   20
)

!(assertEqual
   (value-count (Inheritance $x man) $x &db)
   10
)

!(assertEqual
   (value-count (Inheritance $x woman) $x &db)
   10
)

;; The selected variable may occur in a different position.
!(assertEqual
   (value-count (Inheritance Allen $y) $y &db)
   4
)

;; A conjunction with one shared variable narrows the result to its overlap.
!(assertEqual
   (value-count (, (Inheritance $x man) (Inheritance $x human)) $x &db)
   10
)

!(assertEqual
   (value-count (, (Inheritance $x ugly) (Inheritance $x sodaDrinker)) $x &db)
   5
)

;; An independent variable does not change the values counted for $x.
!(assertEqual
   (value-count (, (Inheritance $y man) (Inheritance $x human)) $x &db)
   20
)

;; Counting the other variable in the same block gives the other domain.
!(assertEqual
   (value-count (, (Inheritance $y man) (Inheritance $x human)) $y &db)
   10
)

;; Two independent predicates still produce a Cartesian product, but
;; value-count returns unique values rather than match multiplicity.
!(assertEqual
   (value-count (, (Inheritance $x ugly) (Inheritance $y sodaDrinker)) $x &db)
   10
)

;; A fixed value leaves exactly one possible value for a variable.
!(assertEqual
   (value-count (, (Inheritance Allen $x) (Inheritance Allen man)) $x &db)
   1
)

;; Repeating a clause must not duplicate the selected value.
!(assertEqual
   (value-count (, (Inheritance $x man) (Inheritance $x man)) $x &db)
   10
)

;; A variable constrained by two different predicates counts their overlap.
!(assertEqual
   (value-count (, (Inheritance $x man) (Inheritance $x sodaDrinker)) $x &db)
   5
)
