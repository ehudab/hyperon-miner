;; Helpers for mining nested datasets with newMiner.

;; How deeply an expression is nested. A symbol or variable is 0.
(= (nest-count $expr)
   (if (== (get-metatype $expr) Expression)
       (+ 1 (max-nest (cdr-atom $expr)))
       0))

(= (max-nest $items)
   (if (== $items ())
       0
       (let* ((($head $tail) (decons-atom $items))
              ($a (nest-count $head))
              ($b (max-nest $tail)))
             (max $a $b))))

;; The shape of a fact: keep every head, open every other value into a new variable.
(= (open-item $item)
   (if (== (get-metatype $item) Expression)
       (let* ((($head $args) (decons-atom $item))
              ($opened (open-items $args)))
             (cons-atom $head $opened))
       $fresh))

;; The shape of a fact: keep every head, open every other value into a new variable.
;; open-item over a list of arguments.
(= (open-items $items)
   (if (== $items ())
       ()
       (let* ((($head $tail) (decons-atom $items))
              ($first (open-item $head))
              ($rest (open-items $tail)))
             (cons-atom $first $rest))))

;; Keep a shape only if it is not already in the list (ignoring variable names).
(= (add-shape $shape $shapes)
   (if (our_alpha_member $shape $shapes) $shapes (cons-atom $shape $shapes)))

;; All different shapes found in the dataset.
(= (nested-shapes $db)
   (let $facts (collapse (get-atoms $db))
        (foldl-atom $facts () $acc $fact (add-shape (open-item $fact) $acc))))

;; Specialize one shape with newMiner's own specializer, if it has enough support.
(= (mine-shape $db $ms $shape $found)
   (let ($support $enough) (sup-evalCustom3 $db (, $shape) $ms)
        (if $enough
            (mainSpecializer ($support (, $shape)) $db $ms (cons-atom (, $shape) $found))
            $found)))

(= (nested-miner $db $ms)
   (let $shapes (nested-shapes $db)
        (foldl-atom $shapes () $acc $shape (mine-shape $db $ms $shape $acc))))
