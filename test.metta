;  (= (get-conjuncts $cnj) (
;     if (==  $cnj (, $ncnj $ptrn))
;    ( let $result (get-conjuncts $ncnj) (cons-atom $ptrn $result)) 
;     ($cnj)
; ))
;  (= (get-conjuncts $cnj) (
;     if (==  $cnj (, $ncnj $ptrn))
;    (let* (
;         ((, $ncnj $ptrn) $cnj)
;         ($result (get-conjuncts $ncnj))
;         )
;         (cons-atom $ptrn $result)
;     ) 
;     ($cnj)
; ))

(= (get-conjuncts $cnj)
   (case (let ($h $ncnj $ptrn) $cnj
              (if (== $h ,) $cnj))
     ((Empty $cnj)
      ((, $ncnj $ptrn) ( let $result (get-conjuncts $ncnj) (cons-atom $ptrn $result))))))

!(== (, $ncnj $ptrn) (, ($_1 $_2 N3933) ($_1 $_2 N3933)))

!(get-conjuncts (, ($_1 $_2 N3933) ($_1 $_2 N3933)))

