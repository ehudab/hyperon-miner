[33m--> metta runnable  -->
[36m!(import! &self "../../utils/surp-utils/boost_petta.py")
[33m-->  prolog goal  -->[35m 
:- findall(A,
           'import!'('&self', "../../utils/surp-utils/boost_petta.py", A),
           _).
[33m^^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta runnable  -->
[36m!(import! &self ../../utils/common-utils)
[33m-->  prolog goal  -->[35m 
:- findall(A, 'import!'('&self', '../../utils/common-utils', A), _).
[33m^^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (unify $space $pattern $then $else)
   (if (is-space $space)
       (let $temp (cut)
            (case (match $space $pattern $pattern)
                  (($pattern $then)
                   (Empty $else)))) (empty)))
[33m--> prolog clause -->
[32munify(A, B, C, D, E) :-
    'is-space'(A, F),
    (   F==true
    ->  true,
        !,
        (   match(A, B, B, B),
            (   true
            ->  E=C
            )
        ;   \+ match(A, B, B, B),
            E=D
        )
    ;   empty(E)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (unify $a $b $then $else)
   (if (= $a $b)
       (eval $then) 
       (eval $else)))
[33m--> prolog clause -->
[32munify(A, B, C, D, E) :-
    =(A, B, F),
    (   F==true
    ->  eval(C, E)
    ;   eval(D, E)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (assertEqual $A $B)
   (test $A $B))
[33m--> prolog clause -->
[32massertEqual(A, B, C) :-
    findall(A, true, D),
    (   D=[E]
    ->  true
    ;   E=D
    ),
    test(E, B, C).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (migrateAtoms $FromSpace $ToSpace $Pattern)
   (match &self $Pattern ((add-atom $ToSpace $Pattern) 
                          (remove-atom $FromSpace $Pattern))))
[33m--> prolog clause -->
[32mmigrateAtoms(A, B, C, D) :-
    match('&self', C, D, D),
    'add-atom'(B, C, E),
    'remove-atom'(A, C, F),
    reduce([E, F], D).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(checkPat $x) (let $type (get-metatype $x) (if (not (== $type Expression)) False (and  ( > (size-atom $x) 1) (let $head (car-atom $x) (== (get-metatype $head) Symbol))) ) ))
[33m--> prolog clause -->
[32mcheckPat(A, B) :-
    C=D,
    'get-metatype'(A, D),
    ==(C, 'Expression', E),
    not(E, F),
    (   F==true
    ->  B=false
    ;   'size-atom'(A, G),
        >(G, 1, H),
        I=J,
        'car-atom'(A, J),
        'get-metatype'(I, K),
        ==(K, 'Symbol', L),
        and(H, L, B)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (get-conjuncts $cnj) (
    if (=  (, $ncnj $ptrn) $cnj)
   ( let $result (get-conjuncts $ncnj) (cons-atom $ptrn $result)) 
    ($cnj)
))
[33m--> prolog clause -->
[32m'get-conjuncts'(A, B) :-
    =([',', C, D], A, E),
    (   E==true
    ->  F=G,
        'get-conjuncts'(C, G),
        'cons-atom'(D, F, B)
    ;   reduce([A], B)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (get_variables_for_tree $pattern)
    (if (== $pattern ())
        ()
        (if (== (get-metatype $pattern) Variable)
            ($pattern)
            (if (== (get-metatype $pattern) Expression)
                (let ($head $tail) (decons-atom $pattern)
                    (let* (
                            ($headvar (if (== (get-metatype $head) Expression)
                                            (get_variables_for_tree $head)
                                            (if (== (get-metatype $head) Variable)
                                                ($head)
                                                ())))
                            ($tailvar (get_variables_for_tree $tail))
                        )
                        (union-atom $headvar $tailvar)
                    )
                )
                ()
            )
        )
    )
)
[33m--> prolog clause -->
[32mget_variables_for_tree(A, B) :-
    ==(A, [], C),
    (   C==true
    ->  B=[]
    ;   'get-metatype'(A, D),
        ==(D, 'Variable', E),
        (   E==true
        ->  reduce([A], B)
        ;   'get-metatype'(A, F),
            ==(F, 'Expression', G),
            (   G==true
            ->  H=I,
                reduce([J, K], H),
                'decons-atom'(A, I),
                L=M,
                'get-metatype'(J, N),
                ==(N, 'Expression', O),
                (   O==true
                ->  get_variables_for_tree(J, M)
                ;   'get-metatype'(J, P),
                    ==(P, 'Variable', Q),
                    (   Q==true
                    ->  reduce([J], M)
                    ;   M=[]
                    )
                ),
                R=S,
                get_variables_for_tree(K, S),
                'union-atom'(L, R, B)
            ;   B=[]
            )
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (does_exist $var $list_vars)
    (if (== $list_vars ())
        False
        (if (== $var (car-atom $list_vars))
            True
            (does_exist $var (cdr-atom $list_vars)))
    )
)
[33m--> prolog clause -->
[32mdoes_exist(A, B, C) :-
    ==(B, [], D),
    (   D==true
    ->  C=false
    ;   'car-atom'(B, E),
        ==(A, E, F),
        (   F==true
        ->  C=true
        ;   'cdr-atom'(B, G),
            does_exist(A, G, C)
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(n_conjuncts_new $pattern) (
   let ($head $tail) (decons-atom $pattern) (
    if (== $head ,) (eval (tuple-count $tail)) 1)
))
[33m--> prolog clause -->
[32mn_conjuncts_new(A, B) :-
    C=D,
    reduce([E, F], C),
    'decons-atom'(A, D),
    ==(E, ',', G),
    (   G==true
    ->  eval(['tuple-count', F], B)
    ;   B=1
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (flatten-inner $cnj) (
  let $flatten (eval (reverse-list (get-conjuncts $cnj))  )
  (cons-atom , $flatten)  
))
[33m--> prolog clause -->
[32m'flatten-inner'(A, B) :-
    C=D,
    eval(['reverse-list', ['get-conjuncts', A]], D),
    'cons-atom'(',', C, B).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (get-clauses $element)
    (let $link (car-atom $element)
        (if (== $link ,)
            (cdr-atom $element)
            $element)))
[33m--> prolog clause -->
[32m'get-clauses'(A, B) :-
    C=D,
    'car-atom'(A, D),
    ==(C, ',', E),
    (   E==true
    ->  'cdr-atom'(A, B)
    ;   B=A
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (add-atom-nodup $space $atom)
   (case (match $space $atom $atom)
     (($atom ())
      (Empty (add-atom $space $atom)))))
[33m--> prolog clause -->
[32m'add-atom-nodup'(A, B, C) :-
    (   match(A, B, B, B),
        (   true
        ->  C=[]
        )
    ;   \+ match(A, B, B, B),
        'add-atom'(A, B, C)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(conjunct-pattern $blks $db) (
let* ( ($pattern (cons-atom , $blks)) ($dummy (add-atom $db $pattern))) $pattern
))
[33m--> prolog clause -->
[32m'conjunct-pattern'(A, B, C) :-
    C=D,
    'cons-atom'(',', A, D),
    true,
    'add-atom'(B, C, _).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (pow-py $base $power) (pow-math $base $power))
[33m--> prolog clause -->
[32m'pow-py'(A, B, C) :-
    'pow-math'(A, B, C).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (// $a $b) (/ (* 1.0 $a) $b))
[33m--> prolog clause -->
[32m//(A, B, C) :-
    *(1.0, A, D),
    /(D, B, C).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (concatTuple $xs $ys)
    (if (== $xs ())
        $ys
        (let* ( (($head $tail) (decons-atom $xs))
                ($tailNew (concatTuple $tail $ys)))
                 (cons-atom $head $tailNew))  ))
[33m--> prolog clause -->
[32mconcatTuple(A, B, C) :-
    ==(A, [], D),
    (   D==true
    ->  C=B
    ;   E=F,
        reduce([G, H], E),
        'decons-atom'(A, F),
        I=J,
        concatTuple(H, B, J),
        'cons-atom'(G, I, C)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(remove-parenthesis $x) (
   if (== (get-metatype $x) Expression)
      (if (== (size-atom $x) 1) (remove-parenthesis (car-atom $x))  $x )
      ($x)
))
[33m--> prolog clause -->
[32m'remove-parenthesis'(A, B) :-
    'get-metatype'(A, C),
    ==(C, 'Expression', D),
    (   D==true
    ->  'size-atom'(A, E),
        ==(E, 1, F),
        (   F==true
        ->  'car-atom'(A, G),
            'remove-parenthesis'(G, B)
        ;   B=A
        )
    ;   reduce([A], B)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(checkInter $var $acc) 
   (if (== $acc ())
        False
        (if (== $var (car-atom $acc))
            True
            (checkInter  (cdr-atom $acc) $var))
    )
)
[33m--> prolog clause -->
[32mcheckInter(A, B, C) :-
    ==(B, [], D),
    (   D==true
    ->  C=false
    ;   'car-atom'(B, E),
        ==(A, E, F),
        (   F==true
        ->  C=true
        ;   'cdr-atom'(B, G),
            checkInter(G, A, C)
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (get-variables $pattern $acc)
    (if (== $pattern ())
        $acc 
        (let* ( 
                ($head (car-atom $pattern)) 
                ($tail (cdr-atom $pattern))) 

            (if (== (get-metatype $head) Expression)
                (get-variables $tail
                    (get-variables $head $acc)) 
                (if (and (== (get-metatype $head) Variable)
                         (== (checkInter $head $acc) false)) 
                    (get-variables $tail
                        (union-atom $acc ($head))) 
                    (get-variables $tail $acc))))))
[33m--> prolog clause -->
[32m'get-variables'(A, B, C) :-
    ==(A, [], D),
    (   D==true
    ->  C=B
    ;   E=F,
        'car-atom'(A, F),
        G=H,
        'cdr-atom'(A, H),
        'get-metatype'(E, I),
        ==(I, 'Expression', J),
        (   J==true
        ->  'get-variables'(E, B, K),
            'get-variables'(G, K, C)
        ;   'get-metatype'(E, L),
            ==(L, 'Variable', M),
            checkInter(E, B, N),
            ==(N, false, O),
            and(M, O, P),
            (   P==true
            ->  reduce([E], Q),
                'union-atom'(B, Q, R),
                'get-variables'(G, R, C)
            ;   'get-variables'(G, B, C)
            )
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (get-variables $pattern) 
    (get-variables $pattern ())
)
[33m--> prolog clause -->
[32m'get-variables'(A, B) :-
    'get-variables'(A, [], B).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(is-symbol $var) 
   (== (get-metatype $var) Symbol)
)
[33m--> prolog clause -->
[32m'is-symbol'(A, B) :-
    'get-metatype'(A, C),
    ==(C, 'Symbol', B).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(is-variable $var) 
   (== (get-metatype $var) Variable)
)
[33m--> prolog clause -->
[32m'is-variable'(A, B) :-
    'get-metatype'(A, C),
    ==(C, 'Variable', B).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(is-expression $var) 
  (== (get-metatype $var) Expression)
)
[33m--> prolog clause -->
[32m'is-expression'(A, B) :-
    'get-metatype'(A, C),
    ==(C, 'Expression', B).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(reverse-list ()) ())
[33m--> prolog clause -->
[32m'reverse-list'([], []).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(reverse-list $subparts)(
      let ($head $tail) (decons-atom $subparts) (push-back $head (reverse-list $tail))
))
[33m--> prolog clause -->
[32m'reverse-list'(A, B) :-
    C=D,
    reduce([E, F], C),
    'decons-atom'(A, D),
    'reverse-list'(F, G),
    'push-back'(E, G, B).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(remove-element $element ())())
[33m--> prolog clause -->
[32m'remove-element'(_, [], []).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(remove-element $element $list) (
    let ($head $tail) (decons-atom $list) (
        if (== $element $head) (remove-element $element $tail) (
            let $dummy (remove-element $element $tail) (cons-atom $head $dummy)))))
[33m--> prolog clause -->
[32m'remove-element'(A, B, C) :-
    D=E,
    reduce([F, G], D),
    'decons-atom'(B, E),
    ==(A, F, H),
    (   H==true
    ->  'remove-element'(A, G, C)
    ;   I=J,
        'remove-element'(A, G, J),
        'cons-atom'(F, I, C)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(append-list $atom ()) ($atom))
[33m--> prolog clause -->
[32m'append-list'(A, [], B) :-
    reduce([A], B).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(append-list $atom $list) (
    let* (
        (($head $tail) (decons-atom $list))
        ($dummy (append-list $head $tail))
    ) 
     (cons-atom $atom $dummy)))
[33m--> prolog clause -->
[32m'append-list'(A, B, C) :-
    D=E,
    reduce([F, G], D),
    'decons-atom'(B, E),
    H=I,
    'append-list'(F, G, I),
    'cons-atom'(A, H, C).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(append-list-v2 $atom ()) ($atom))
[33m--> prolog clause -->
[32m'append-list-v2'(A, [], B) :-
    reduce([A], B).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(append-list-v2 $atom $list) (
    let* (
        (($head $tail) (decons-atom $list))
        ($dummy ((append-list $head $tail)))
    ) 
     (cons-atom $atom $dummy)))
[33m--> prolog clause -->
[32m'append-list-v2'(A, B, C) :-
    D=E,
    reduce([F, G], D),
    'decons-atom'(B, E),
    H=I,
    'append-list'(F, G, J),
    reduce([J], I),
    'cons-atom'(A, H, C).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(push-back $atom ()) ($atom))
[33m--> prolog clause -->
[32m'push-back'(A, [], B) :-
    reduce([A], B).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(push-back $atom $list) (
    let* ((($head $tail) (decons-atom $list))
        ($dummy (push-back $atom $tail))) 
     (cons-atom $head $dummy)))
[33m--> prolog clause -->
[32m'push-back'(A, B, C) :-
    D=E,
    reduce([F, G], D),
    'decons-atom'(B, E),
    H=I,
    'push-back'(A, G, I),
    'cons-atom'(F, H, C).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(insert () $res) $res)
[33m--> prolog clause -->
[32minsert([], A, A).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(insert $subparts $res)(
      let ($head $tail) (decons-atom $subparts) (let $temp (push-back $head $res) (insert $tail $temp))))
[33m--> prolog clause -->
[32minsert(A, B, C) :-
    D=E,
    reduce([F, G], D),
    'decons-atom'(A, E),
    H=I,
    'push-back'(F, B, I),
    insert(G, H, C).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(is-present $atom ()) False)
[33m--> prolog clause -->
[32m'is-present'(_, [], false).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(is-present $atom $list) (
    if (is-expression $list) (
    let* ((($head $tail) (decons-atom $list))) (
        if (== $atom $head) True  (or (is-present $atom $head) (is-present $atom $tail))
    )) (if (== $atom $list) True False)))
[33m--> prolog clause -->
[32m'is-present'(A, B, C) :-
    'is-expression'(B, D),
    (   D==true
    ->  E=F,
        reduce([G, H], E),
        'decons-atom'(B, F),
        ==(A, G, I),
        (   I==true
        ->  C=true
        ;   'is-present'(A, G, J),
            'is-present'(A, H, K),
            or(J, K, C)
        )
    ;   ==(A, B, L),
        (   L==true
        ->  C=true
        ;   C=false
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(is-valid () $partion) True)
[33m--> prolog clause -->
[32m'is-valid'([], _, true).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(is-valid $clous $partion)(
    let ($head $tail) (decons-atom $clous)  (and (is-present $head $partion) (is-valid $tail $partion)) ))
[33m--> prolog clause -->
[32m'is-valid'(A, B, C) :-
    D=E,
    reduce([F, G], D),
    'decons-atom'(A, E),
    'is-present'(F, B, H),
    'is-valid'(G, B, I),
    and(H, I, C).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (comp $main_head $list)(map-atom $list $x ($x $main_head)))
[33m--> prolog clause -->
[32mcomp(A, B, C) :-
    maplist([D, E]>>(reduce([D, A], F), (number(F)->E is F;E=F)),
            B,
            C).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (get-clouses $pattern)(let $clouses (_get-clouses $pattern) (cons-atom , $clouses)))
[33m--> prolog clause -->
[32m'get-clouses'(A, B) :-
    C=D,
    '_get-clouses'(A, D),
    'cons-atom'(',', C, B).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (_get-clouses $pattern)(
    if (== () $pattern) () (
        let* (
            (($h $t) (decons-atom $pattern))
            ($l (if (== (get-metatype $h) Expression)
                    (_get-clouses $h)
                    (if (== , $h) () ($h))))
            ($r (_get-clouses $t))
        ) (union-atom $l $r)
    )
))
[33m--> prolog clause -->
[32m'_get-clouses'(A, B) :-
    ==([], A, C),
    (   C==true
    ->  B=[]
    ;   D=E,
        reduce([F, G], D),
        'decons-atom'(A, E),
        H=I,
        'get-metatype'(F, J),
        ==(J, 'Expression', K),
        (   K==true
        ->  '_get-clouses'(F, I)
        ;   ==(',', F, L),
            (   L==true
            ->  I=[]
            ;   reduce([F], I)
            )
        ),
        M=N,
        '_get-clouses'(G, N),
        'union-atom'(H, M, B)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(find_max_helper $num_list $max) (
    if (== $num_list ()) $max (
        let* ((($head $tail)(decons-atom $num_list))
            ($dummy (find_max_helper $tail (if (> $head $max) $head $max)))) 
            $dummy  )))
[33m--> prolog clause -->
[32mfind_max_helper(A, B, C) :-
    ==(A, [], D),
    (   D==true
    ->  C=B
    ;   E=F,
        reduce([G, H], E),
        'decons-atom'(A, F),
        C=I,
        >(G, B, J),
        (   J==true
        ->  K=G
        ;   K=B
        ),
        find_max_helper(H, K, I)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(max $list) (find_max_helper $list (car-atom $list)))
[33m--> prolog clause -->
[32mmax(A, B) :-
    'car-atom'(A, C),
    find_max_helper(A, C, B).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(find_min_helper $num_list $min) (
    if (== $num_list ()) $min (
        let* ((($head $tail)(decons-atom $num_list))
            ($dummy (find_min_helper $tail (if (< $head $min) $head $min)))) 
            $dummy  )))
[33m--> prolog clause -->
[32mfind_min_helper(A, B, C) :-
    ==(A, [], D),
    (   D==true
    ->  C=B
    ;   E=F,
        reduce([G, H], E),
        'decons-atom'(A, F),
        C=I,
        <(G, B, J),
        (   J==true
        ->  K=G
        ;   K=B
        ),
        find_min_helper(H, K, I)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(min $list) (find_min_helper $list (car-atom $list)))
[33m--> prolog clause -->
[32mmin(A, B) :-
    'car-atom'(A, C),
    find_min_helper(A, C, B).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(get-cnj-clouses $pattern) (
  let ($head $tail) (decons-atom $pattern)  (if (== $head ,) $tail $pattern)
))
[33m--> prolog clause -->
[32m'get-cnj-clouses'(A, B) :-
    C=D,
    reduce([E, F], C),
    'decons-atom'(A, D),
    ==(E, ',', G),
    (   G==true
    ->  B=F
    ;   B=A
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(min-max $list) ((min $list) (max $list)))
[33m--> prolog clause -->
[32m'min-max'(A, B) :-
    min(A, C),
    max(A, D),
    reduce([C, D], B).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(var-appers $var ()) ())
[33m--> prolog clause -->
[32m'var-appers'(_, [], []).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(var-appers $var $blk) (
     let* ((($head $tail) (decons-atom $blk))
           ($is_present (let $temp (collapse (is-present $var $head))  (car-atom $temp)) )
           )
           (if $is_present  (let $dummy (var-appers $var $tail) (cons-atom $var $dummy)) (var-appers $var $tail))
           ))
[33m--> prolog clause -->
[32m'var-appers'(A, B, C) :-
    D=E,
    reduce([F, G], D),
    'decons-atom'(B, E),
    H=I,
    J=K,
    findall(L, 'is-present'(A, F, L), K),
    'car-atom'(J, I),
    (   H==true
    ->  M=N,
        'var-appers'(A, G, N),
        'cons-atom'(A, M, C)
    ;   'var-appers'(A, G, C)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (fromNumber $n) (if (<= $n 0) Z (S (fromNumber (- $n 1)))))
[33m--> prolog clause -->
[32mfromNumber(A, B) :-
    <=(A, 0, C),
    (   C==true
    ->  B='Z'
    ;   B=['S', D],
        -(A, 1, E),
        fromNumber(E, D)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (fromNat Z) 0)
[33m--> prolog clause -->
[32mfromNat('Z', 0).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (fromNat (S $k)) (+ 1 (fromNat $k)))
[33m--> prolog clause -->
[32mfromNat(['S', A], B) :-
    fromNat(A, C),
    +(1, C, B).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (is-pattern-et $expr) (not (is-symbol $expr))

)
[33m--> prolog clause -->
[32m'is-pattern-et'(A, B) :-
    'is-symbol'(A, C),
    not(C, B).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (tuple-count $atom) (size-atom $atom))
[33m--> prolog clause -->
[32m'tuple-count'(A, B) :-
    'size-atom'(A, B).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (sum $list) (foldl-atom $list 0 $acc $x (+ $acc $x)))
[33m--> prolog clause -->
[32msum(A, B) :-
    foldl([C, D, E]>>(+(D, C, F), (number(F)->E is F;E=F)),
          A,
          0,
          B).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (avrg-tuple $tuple)
        (// (sum $tuple) (size-atom $tuple))
)
[33m--> prolog clause -->
[32m'avrg-tuple'(A, B) :-
    sum(A, C),
    'size-atom'(A, D),
    //(C, D, B).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (counter $db $ptrn)
    (let $result (collapse (match $db $ptrn $ptrn))
         (tuple-count $result)
    )
)
[33m--> prolog clause -->
[32mcounter(A, B, C) :-
    D=E,
    findall(B, match(A, B, B, B), E),
    'tuple-count'(D, C).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (count $pattern $db)
    (let* ( ($dptrn (Debruijn2var $pattern (Cons $Xvar (Cons $Yvar Nil))))
            ($result (collapse (match $db $dptrn $dptrn))))
        (tuple-count $result)))
[33m--> prolog clause -->
[32mcount(A, B, C) :-
    D=['Debruijn2var', A, ['Cons', _, ['Cons', _, 'Nil']]],
    E=F,
    findall(D, match(B, D, D, D), F),
    'tuple-count'(E, C).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (sup-eval $db $pattern $ms)
    (let $sup (counter $db $pattern)
        (if (>= $sup $ms) True False)
    )
)
[33m--> prolog clause -->
[32m'sup-eval'(A, B, C, D) :-
    E=F,
    counter(A, B, F),
    >=(E, C, G),
    (   G==true
    ->  D=true
    ;   D=false
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (sup-num $db $pattern)
    (let $sup (counter $db $pattern)
        $sup
    )
)
[33m--> prolog clause -->
[32m'sup-num'(A, B, C) :-
    C=D,
    counter(A, B, D).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (sup-num-special $db $pattern)
    (let $sup (tuple-count (collapse (match $db $x (let $pattern $x $pattern)) )) 
        $sup
    )
)
[33m--> prolog clause -->
[32m'sup-num-special'(A, B, C) :-
    C=D,
    findall(B,
            ( match(A, E, B, B),
              B=E
            ),
            F),
    'tuple-count'(F, D).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (cog-tv? $EXP)
    (if (== (match &self (stv $value $mean $conf) True) True)
        True
        False
    )
)
[33m--> prolog clause -->
[32m'cog-tv?'(_, A) :-
    match('&self', [stv, _, _, _], true, true),
    ==(true, true, B),
    (   B==true
    ->  A=true
    ;   A=false
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (has-type $x Nil) False)
[33m--> prolog clause -->
[32m'has-type'(_, 'Nil', false).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (has-type $x $y) (== $x (car-atom $y)))
[33m--> prolog clause -->
[32m'has-type'(A, B, C) :-
    'car-atom'(B, D),
    ==(A, D, C).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (get-arity Nil ) 0 )
[33m--> prolog clause -->
[32m'get-arity'('Nil', 0).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (get-arity $pattern)
    (- (tuple-count $pattern) 1) )
[33m--> prolog clause -->
[32m'get-arity'(A, B) :-
    'tuple-count'(A, C),
    -(C, 1, B).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (n_conjuncts Nil) 0)
[33m--> prolog clause -->
[32mn_conjuncts('Nil', 0).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (n_conjuncts $pattern) (
        if (not (is-pattern-et $pattern))
        0
 (let $che (has-type , $pattern) (if $che (get-arity $pattern) 1)))
            
        )
[33m--> prolog clause -->
[32mn_conjuncts(A, B) :-
    'is-pattern-et'(A, C),
    not(C, D),
    (   D==true
    ->  B=0
    ;   E=F,
        'has-type'(',', A, F),
        (   E==true
        ->  'get-arity'(A, B)
        ;   B=1
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (substitute $pattern $sub)
   (if (== $pattern ())
       (() $sub)        (let* (
               ($head (if (== (get-metatype $pattern) Variable) (car-atom ($pattern)) (car-atom $pattern)))
               ($tail (if (== (get-metatype $pattern) Variable) (cdr-atom ($pattern)) (cdr-atom $pattern)))
                              (($newhead $after-head-subs)
                  (if (== (get-metatype $head) Variable)
                      (if (== $sub ())
                          ($head $sub)                           ((car-atom $sub) (cdr-atom $sub)))
                      (if (== (get-metatype $head) Expression)
                                                    (substitute $head $sub)
                                                    ($head $sub))
                  )
               )

               (($newtail $remaining)
                  (substitute $tail $after-head-subs))
             )
         ((cons-atom $newhead $newtail) $remaining)
       )
   )
)
[33m--> prolog clause -->
[32msubstitute(A, B, C) :-
    ==(A, [], D),
    (   D==true
    ->  C=[[], B]
    ;   E=F,
        'get-metatype'(A, G),
        ==(G, 'Variable', H),
        (   H==true
        ->  reduce([A], I),
            'car-atom'(I, F)
        ;   'car-atom'(A, F)
        ),
        J=K,
        'get-metatype'(A, L),
        ==(L, 'Variable', M),
        (   M==true
        ->  reduce([A], N),
            'cdr-atom'(N, K)
        ;   'cdr-atom'(A, K)
        ),
        O=P,
        reduce([Q, R], O),
        'get-metatype'(E, S),
        ==(S, 'Variable', T),
        (   T==true
        ->  ==(B, [], U),
            (   U==true
            ->  reduce([E, B], P)
            ;   'car-atom'(B, V),
                'cdr-atom'(B, W),
                reduce([V, W], P)
            )
        ;   'get-metatype'(E, X),
            ==(X, 'Expression', Y),
            (   Y==true
            ->  substitute(E, B, P)
            ;   reduce([E, B], P)
            )
        ),
        Z=A1,
        reduce([B1, C1], Z),
        substitute(J, R, A1),
        'cons-atom'(Q, B1, D1),
        reduce([D1, C1], C)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (db_size $db)
     (tuple-count (collapse (get-atoms $db)))
    
)
[33m--> prolog clause -->
[32mdb_size(A, B) :-
    findall(C, 'get-atoms'(A, C), D),
    'tuple-count'(D, B).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (abs $x)
    (if (>= $x 0)
        $x
        (* $x -1)
    )
)
[33m--> prolog clause -->
[32mabs(A, B) :-
    >=(A, 0, C),
    (   C==true
    ->  B=A
    ;   *(A, -1, B)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (equals-to-zero $x) (== $x 0))
[33m--> prolog clause -->
[32m'equals-to-zero'(A, B) :-
    ==(A, 0, B).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (classify_integer_position $x)
    (if (> $x 0)
        ("Greater than zero")
        (case (equals-to-zero $x)
            (
                (False "Less than zero")
                (True "Equal to zero")))))
[33m--> prolog clause -->
[32mclassify_integer_position(A, B) :-
    >(A, 0, C),
    (   C==true
    ->  B=["Greater than zero"]
    ;   'equals-to-zero'(A, D),
        (   D=false
        ->  B="Less than zero"
        ;   D=true
        ->  B="Equal to zero"
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (pow $a $b)
    (case (classify_integer_position $b)
        (
            ("Equal to zero" 1)
            ("Less than zero" (// 1 (pow $a (abs $b))))
            ($_ (* $a (pow $a (- $b 1))))
        )
)
)
[33m--> prolog clause -->
[32mpow(A, B, C) :-
    classify_integer_position(B, D),
    (   D="Equal to zero"
    ->  C=1
    ;   D="Less than zero"
    ->  abs(B, E),
        pow(A, E, F),
        //(1, F, C)
    ;   true
    ->  -(B, 1, G),
        pow(A, G, H),
        *(A, H, C)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (universe-count $pattern $db)
    (pow-math (db_size $db) (n_conjuncts $pattern))

)
[33m--> prolog clause -->
[32m'universe-count'(A, B, C) :-
    db_size(B, D),
    n_conjuncts(A, E),
    'pow-math'(D, E, C).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (is_more_abstract ($link1 $x1 $y1) ($link2 $x2 $y2))
    (if (== $link1 $link2)
        (if
            (and
                (or
                                         (== $x1 $x2)
                    (and
                        (== (get-metatype $x1) Variable)
                        (== (get-metatype $x2) Symbol)))
                (or
                                         (== $y1 $y2)
                    (and
                        (== (get-metatype $y1) Variable)
                        (== (get-metatype $y2) Symbol))))
            True
            False )
        False
    )
)
[33m--> prolog clause -->
[32mis_more_abstract([A, B, C],
                      [D, E, F],
                      G) :-
    ==(A, D, H),
    (   H==true
    ->  ==(B, E, I),
        'get-metatype'(B, J),
        ==(J, 'Variable', K),
        'get-metatype'(E, L),
        ==(L, 'Symbol', M),
        and(K, M, N),
        or(I, N, O),
        ==(C, F, P),
        'get-metatype'(C, Q),
        ==(Q, 'Variable', R),
        'get-metatype'(F, S),
        ==(S, 'Symbol', T),
        and(R, T, U),
        or(P, U, V),
        and(O, V, W),
        (   W==true
        ->  G=true
        ;   G=false
        )
    ;   G=false
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (is_more_abstract_in_list $clause $clauses)
    (if (== $clauses ())         False
        (if (and (not (== $clause (car-atom $clauses))) (is_more_abstract $clause (car-atom $clauses)))             True
            (is_more_abstract_in_list $clause (cdr-atom $clauses))         ))
)
[33m--> prolog clause -->
[32mis_more_abstract_in_list(A, B, C) :-
    ==(B, [], D),
    (   D==true
    ->  C=false
    ;   'car-atom'(B, E),
        ==(A, E, F),
        not(F, G),
        'car-atom'(B, H),
        is_more_abstract(A, H, I),
        and(G, I, J),
        (   J==true
        ->  C=true
        ;   'cdr-atom'(B, K),
            is_more_abstract_in_list(A, K, C)
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (remove_abstract_clauses $clauses $original_clauses)
    (if (== $clauses ())
        ()
        (let* (
                ($clause (car-atom $clauses))
                ($is_abstract (is_more_abstract_in_list $clause $original_clauses))             )
                 (if $is_abstract
            (remove_abstract_clauses (cdr-atom $clauses) $original_clauses)             ($clause (remove_abstract_clauses (cdr-atom $clauses) $original_clauses))         )))
)
[33m--> prolog clause -->
[32mremove_abstract_clauses(A, B, C) :-
    ==(A, [], D),
    (   D==true
    ->  C=[]
    ;   E=F,
        'car-atom'(A, F),
        G=H,
        is_more_abstract_in_list(E, B, H),
        (   G==true
        ->  'cdr-atom'(A, I),
            remove_abstract_clauses(I, B, C)
        ;   'cdr-atom'(A, J),
            remove_abstract_clauses(J, B, K),
            reduce([E, K], C)
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (remove_abstract_clauses_initial $clauses)
    (remove_abstract_clauses $clauses $clauses) )
[33m--> prolog clause -->
[32mremove_abstract_clauses_initial(A, B) :-
    remove_abstract_clauses(A, A, B).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (get_variables $exp) (
   if (and (== (get-metatype $exp) Expression) (not (== $exp ())))(
      let* (
         (($h $t) (decons-atom $exp))
         ($x (if (== (get-metatype  $h) Variable) ($h) (if (== (get-metatype $h) Expression) (get_variables $h) ())))
         ($y (get_variables $t))
      ) (union-atom $x $y)
   ) (if (== (get-metatype  $exp) Variable) ($exp) ())
))
[33m--> prolog clause -->
[32mget_variables(A, B) :-
    'get-metatype'(A, C),
    ==(C, 'Expression', D),
    ==(A, [], E),
    not(E, F),
    and(D, F, G),
    (   G==true
    ->  H=I,
        reduce([J, K], H),
        'decons-atom'(A, I),
        L=M,
        'get-metatype'(J, N),
        ==(N, 'Variable', O),
        (   O==true
        ->  reduce([J], M)
        ;   'get-metatype'(J, P),
            ==(P, 'Expression', Q),
            (   Q==true
            ->  get_variables(J, M)
            ;   M=[]
            )
        ),
        R=S,
        get_variables(K, S),
        'union-atom'(L, R, B)
    ;   'get-metatype'(A, T),
        ==(T, 'Variable', U),
        (   U==true
        ->  reduce([A], B)
        ;   B=[]
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (is_variable_in_list $variable $list)
    (if (== $list ())
        False         (if (== $variable (car-atom $list))
            True             (is_variable_in_list $variable (cdr-atom $list))         )
)
)
[33m--> prolog clause -->
[32mis_variable_in_list(A, B, C) :-
    ==(B, [], D),
    (   D==true
    ->  C=false
    ;   'car-atom'(B, E),
        ==(A, E, F),
        (   F==true
        ->  C=true
        ;   'cdr-atom'(B, G),
            is_variable_in_list(A, G, C)
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (is_variable_joint_with_clauses $variable $clauses)
    (if (== $clauses ())
        False         (let* (
                ($clause_vars (let $temp (car-atom $clauses) (get_variables $temp)))             )
                 (if (is_variable_in_list $variable $clause_vars)             True             (is_variable_joint_with_clauses $variable (cdr-atom $clauses))         )
)
))
[33m--> prolog clause -->
[32mis_variable_joint_with_clauses(A, B, C) :-
    ==(B, [], D),
    (   D==true
    ->  C=false
    ;   E=F,
        G=H,
        'car-atom'(B, H),
        get_variables(G, F),
        is_variable_in_list(A, E, I),
        (   I==true
        ->  C=true
        ;   'cdr-atom'(B, J),
            is_variable_joint_with_clauses(A, J, C)
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (are_all_variables_joint $variables $clauses)
   (if (== $variables ())
       True
       (let ($h $t) (decons-atom $variables)
           (and
                (not (== () (find_common $h $clauses)))
                (are_all_variables_joint $t $clauses)
          )
       )
   )
)
[33m--> prolog clause -->
[32mare_all_variables_joint(A, B, C) :-
    ==(A, [], D),
    (   D==true
    ->  C=true
    ;   E=F,
        reduce([G, H], E),
        'decons-atom'(A, F),
        find_common(G, B, I),
        ==([], I, J),
        not(J, K),
        are_all_variables_joint(H, B, L),
        and(K, L, C)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (find_common $el $list) (collapse (_find_common $el (superpose $list))))
[33m--> prolog clause -->
[32mfind_common(A, B, C) :-
    findall(D,
            ( superpose(B, E),
              '_find_common'(A, E, D)
            ),
            C).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (_find_common $el $clause) (if (== () (intersection-atom ($el) $clause)) (empty) $el))
[33m--> prolog clause -->
[32m'_find_common'(A, B, C) :-
    reduce([A], D),
    'intersection-atom'(D, B, E),
    ==([], E, F),
    (   F==true
    ->  empty(C)
    ;   C=A
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (has_only_joint_variables $clause $clauses)
    (let* (
            ($clause_vars (get_variables $clause))         )
         (are_all_variables_joint $clause_vars $clauses)
)
)
[33m--> prolog clause -->
[32mhas_only_joint_variables(A, B, C) :-
    D=E,
    get_variables(A, E),
    are_all_variables_joint(D, B, C).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(: remove_redundant_clauses (-> (List Clause) (List Clause)))
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (remove_redundant_clauses $clauses)
    (if (== $clauses ())
        ()
        (let* (
            ($clause (car-atom $clauses))
            ($rest (cdr-atom $clauses))
        )
            (setInsert $clause (remove_redundant_clauses $rest))
        )
    )
)
[33m--> prolog clause -->
[32mremove_redundant_clauses(A, B) :-
    ==(A, [], C),
    (   C==true
    ->  B=[]
    ;   D=E,
        'car-atom'(A, E),
        F=G,
        'cdr-atom'(A, G),
        (   'get-type'(F, ['List', 'Clause'])
        *-> true
        ;   'get-metatype'(F, ['List', 'Clause'])
        ),
        remove_redundant_clauses(F, H),
        (   'get-type'(H, ['List', 'Clause'])
        *-> true
        ;   'get-metatype'(H, ['List', 'Clause'])
        ),
        setInsert(D, H, B)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(: setInsert (-> $_0 (List $_0) (List $_0)))
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (setInsert $item $list)
    (if (== $list ())
        ( $item ())
        (let* (
            ($head (car-atom $list))
            ($tail (cdr-atom $list))
        )
            (if (== $item $head)
                ( $head $tail)
                ( $head (setInsert $item $tail))
            )
        )
    )
)
[33m--> prolog clause -->
[32msetInsert(A, B, C) :-
    ==(B, [], D),
    (   D==true
    ->  reduce([A, []], C)
    ;   E=F,
        'car-atom'(B, F),
        G=H,
        'cdr-atom'(B, H),
        ==(A, E, I),
        (   I==true
        ->  reduce([E, G], C)
        ;   (   'get-type'(A, J)
            *-> true
            ;   'get-metatype'(A, J)
            ),
            (   'get-type'(G, ['List', J])
            *-> true
            ;   'get-metatype'(G, ['List', J])
            ),
            setInsert(A, G, K),
            (   'get-type'(K, ['List', J])
            *-> true
            ;   'get-metatype'(K, ['List', J])
            ),
            reduce([E, K], C)
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (list_to_tuple Nil) ())
[33m--> prolog clause -->
[32mlist_to_tuple('Nil', []).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (list_to_tuple (Cons $head $tail)) (
  let $temp (list_to_tuple $tail) (cons-atom $head $temp)
))
[33m--> prolog clause -->
[32mlist_to_tuple(['Cons', A, B], C) :-
    D=E,
    list_to_tuple(B, E),
    'cons-atom'(A, D, C).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(tuple_to_list ()) Nil)
[33m--> prolog clause -->
[32mtuple_to_list([], 'Nil').
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(tuple_to_list $list)( 
  let ($head $tail) (decons-atom $list) (
    if (== $head ,) (tuple_to_list $tail)
    (Cons $head (tuple_to_list $tail)))
))
[33m--> prolog clause -->
[32mtuple_to_list(A, B) :-
    C=D,
    reduce([E, F], C),
    'decons-atom'(A, D),
    ==(E, ',', G),
    (   G==true
    ->  tuple_to_list(F, B)
    ;   B=['Cons', E, H],
        tuple_to_list(F, H)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (is_subclause $el $expr) (
    let $res (collapse (_is_subclause $el $expr)) (not (== (intersection-atom (True) $res) ()))
))
[33m--> prolog clause -->
[32mis_subclause(A, B, C) :-
    D=E,
    findall(F, '_is_subclause'(A, B, F), E),
    'intersection-atom'([true], D, G),
    ==(G, [], H),
    not(H, C).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (_is_subclause $el $expr) (
   if (== $el $expr) True
      (if (not (== (get-metatype $expr) Expression)) False
          (_is_subclause $el (superpose $expr))
      )
))
[33m--> prolog clause -->
[32m'_is_subclause'(A, B, C) :-
    ==(A, B, D),
    (   D==true
    ->  C=true
    ;   'get-metatype'(B, E),
        ==(E, 'Expression', F),
        not(F, G),
        (   G==true
        ->  C=false
        ;   superpose(B, H),
            '_is_subclause'(A, H, C)
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (remove_current $current_clause $original_expr)
    (if (== $original_expr ())
        ()
        (let* (
                ($head (car-atom $original_expr))
                ($tail (cdr-atom $original_expr)))
            (if (== $head $current_clause)
                (remove_current $current_clause $tail)
                (concatTuple ($head) (remove_current $current_clause $tail))))
    )
)
[33m--> prolog clause -->
[32mremove_current(A, B, C) :-
    ==(B, [], D),
    (   D==true
    ->  C=[]
    ;   E=F,
        'car-atom'(B, F),
        G=H,
        'cdr-atom'(B, H),
        ==(E, A, I),
        (   I==true
        ->  remove_current(A, G, C)
        ;   reduce([E], J),
            remove_current(A, G, K),
            concatTuple(J, K, C)
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (remove_redundant_subclauses $exp)
    (remove_redundant_subclauses_helper $exp $exp)
)
[33m--> prolog clause -->
[32mremove_redundant_subclauses(A, B) :-
    remove_redundant_subclauses_helper(A, A, B).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (remove_redundant_subclauses_helper $expr $original_expr)
    (if (== $expr ())
        ()
        (let* (
                ($current_clause (car-atom $expr))
                ($remaining_expr (cdr-atom $expr))
                ($ori_exp_without_current (remove_current $current_clause $original_expr)))
            (if (is_subclause $current_clause $ori_exp_without_current)
                (remove_redundant_subclauses_helper $remaining_expr $original_expr)
                (concatTuple ($current_clause ) (remove_redundant_subclauses_helper $remaining_expr $original_expr))))
    )
)
[33m--> prolog clause -->
[32mremove_redundant_subclauses_helper(A, B, C) :-
    ==(A, [], D),
    (   D==true
    ->  C=[]
    ;   E=F,
        'car-atom'(A, F),
        G=H,
        'cdr-atom'(A, H),
        I=J,
        remove_current(E, B, J),
        is_subclause(E, I, K),
        (   K==true
        ->  remove_redundant_subclauses_helper(G, B, C)
        ;   reduce([E], L),
            remove_redundant_subclauses_helper(G, B, M),
            concatTuple(L, M, C)
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (is_pat_more_abstract $l_pat $r_pat $relative_var)
    (if (== (car-atom $l_pat) ,)
        (if (== (car-atom $r_pat) ,)
            (process_input_for_check (cdr-atom $l_pat) (cdr-atom $r_pat) $relative_var)
            (process_input_for_check (cdr-atom $l_pat) ($r_pat) $relative_var))
        (if (== (car-atom $r_pat) ,)
            (process_input_for_check ($l_pat) (cdr-atom $r_pat) $relative_var)
            (process_input_for_check ($l_pat) ($r_pat) $relative_var))
    )
)
[33m--> prolog clause -->
[32mis_pat_more_abstract(A, B, C, D) :-
    'car-atom'(A, E),
    ==(E, ',', F),
    (   F==true
    ->  'car-atom'(B, G),
        ==(G, ',', H),
        (   H==true
        ->  'cdr-atom'(A, I),
            'cdr-atom'(B, J),
            process_input_for_check(I, J, C, D)
        ;   'cdr-atom'(A, K),
            reduce([B], L),
            process_input_for_check(K, L, C, D)
        )
    ;   'car-atom'(B, M),
        ==(M, ',', N),
        (   N==true
        ->  reduce([A], O),
            'cdr-atom'(B, P),
            process_input_for_check(O, P, C, D)
        ;   reduce([A], Q),
            reduce([B], R),
            process_input_for_check(Q, R, C, D)
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (process_input_for_check $l_pat $r_pat $relative_var)
    (if (== $l_pat ())
        False
        (check_pattern_match (car-atom $l_pat) $r_pat $relative_var $l_pat $r_pat)
    )
)
[33m--> prolog clause -->
[32mprocess_input_for_check(A, B, C, D) :-
    ==(A, [], E),
    (   E==true
    ->  D=false
    ;   'car-atom'(A, F),
        check_pattern_match(F, B, C, A, B, D)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (check_pattern_match $l_pat $r_pat $relative_var $ori_l_pat $ori_r_pat)
    (if (== $r_pat ())
        (process_input_for_check (cdr-atom $ori_l_pat) $ori_r_pat $relative_var)
        (if (is_more_abstract $l_pat  (car-atom $r_pat) $relative_var)
            True
            (check_pattern_match $l_pat (cdr-atom $r_pat) $relative_var $ori_l_pat $ori_r_pat))
    )
)
[33m--> prolog clause -->
[32mcheck_pattern_match(A, B, C, D, E, F) :-
    ==(B, [], G),
    (   G==true
    ->  'cdr-atom'(D, H),
        process_input_for_check(H, E, C, F)
    ;   'car-atom'(B, _),
        throw_function_overapplication(is_more_abstract, 3),
        (   _==true
        ->  F=true
        ;   'cdr-atom'(B, I),
            check_pattern_match(A,
                                I,
                                C,
                                D,
                                E,
                                F)
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (support $pattern $db) (
    let $patterns (get-clouses $pattern) 
    
    (if (== $patterns ())
        1
        (let* (
                ($head (car-atom $patterns))
                ($tail (cdr-atom $patterns))
                ($sup (sup $head $db))

            )
            (* $sup (support $tail $db))
        )
    )
      
)
)
[33m--> prolog clause -->
[32msupport(A, B, C) :-
    D=E,
    'get-clouses'(A, E),
    ==(D, [], F),
    (   F==true
    ->  C=1
    ;   G=H,
        'car-atom'(D, H),
        I=J,
        'cdr-atom'(D, J),
        K=[sup, G, B],
        support(I, B, L),
        *(K, L, C)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m( = (add-conjunct $pattern)
    (if (== $pattern ()) 
        () 
        (let $front-link (car-atom $pattern) 
            (if (== $front-link ,) 
            $pattern 
            (cons-atom , $pattern)
            )
        )
    )
)
[33m--> prolog clause -->
[32m'add-conjunct'(A, B) :-
    ==(A, [], C),
    (   C==true
    ->  B=[]
    ;   D=E,
        'car-atom'(A, E),
        ==(D, ',', F),
        (   F==true
        ->  B=A
        ;   'cons-atom'(',', A, B)
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (concat-atom $list1 $list2)
    (if (== $list1 ())
        $list2
        (let* (
                ($head (car-atom $list1))
                ($tail (concat-atom (cdr-atom $list1) $list2)))
            (cons-atom $head $tail))))
[33m--> prolog clause -->
[32m'concat-atom'(A, B, C) :-
    ==(A, [], D),
    (   D==true
    ->  C=B
    ;   E=F,
        'car-atom'(A, F),
        G=H,
        'cdr-atom'(A, I),
        'concat-atom'(I, B, H),
        'cons-atom'(E, G, C)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(beta_mean $alpha $beta) (
   let $result  (// $alpha (+ $alpha $beta)) (mean $result)
))
[33m--> prolog clause -->
[32mbeta_mean(A, B, [mean, C]) :-
    C=D,
    +(A, B, E),
    //(A, E, D).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(min-of-two $num1 $num2)(
    if (< $num1 $num2) $num1 $num2
))
[33m--> prolog clause -->
[32m'min-of-two'(A, B, C) :-
    <(A, B, D),
    (   D==true
    ->  C=A
    ;   C=B
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(max-of-two $num1 $num2)(
    if (> $num1 $num2) $num1 $num2
))
[33m--> prolog clause -->
[32m'max-of-two'(A, B, C) :-
    >(A, B, D),
    (   D==true
    ->  C=A
    ;   C=B
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (member-atom $elem $lst)
   (if (== $lst ())
       False
       (let $head (car-atom $lst)
         (let $tail (cdr-atom $lst)
           (if (== $elem $head)
               True
               (member-atom $elem $tail)
           )
         )
       )
   )
)
[33m--> prolog clause -->
[32m'member-atom'(A, B, C) :-
    ==(B, [], D),
    (   D==true
    ->  C=false
    ;   E=F,
        'car-atom'(B, F),
        G=H,
        'cdr-atom'(B, H),
        ==(A, E, I),
        (   I==true
        ->  C=true
        ;   'member-atom'(A, G, C)
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (set-intersection $set2 $set1)
   (if (== $set1 ())
       ()
       (let $head (car-atom $set1)
         (let $tail (cdr-atom $set1)
           (if (member-atom $head $set2)
               (cons-atom $head (set-intersection $set2 $tail))
               (set-intersection $set2 $tail)
           )
         )
       )
   )
)
[33m--> prolog clause -->
[32m'set-intersection'(A, B, C) :-
    ==(B, [], D),
    (   D==true
    ->  C=[]
    ;   E=F,
        'car-atom'(B, F),
        G=H,
        'cdr-atom'(B, H),
        'member-atom'(E, A, I),
        (   I==true
        ->  'set-intersection'(A, G, J),
            'cons-atom'(E, J, C)
        ;   'set-intersection'(A, G, C)
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta runnable  -->
[36m!(import! &self ../../utils/index_to_var)
[33m-->  prolog goal  -->[35m 
:- findall(A, 'import!'('&self', '../../utils/index_to_var', A), _).
[33m^^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(: Nat Type)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(: Z Nat)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(: S (-> Nat Nat))
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (debruijn2num Z) 0)
[33m--> prolog clause -->
[32mdebruijn2num('Z', 0).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (debruijn2num (S $k)) (+ 1 (debruijn2num $k)))
[33m--> prolog clause -->
[32mdebruijn2num(['S', A], B) :-
    debruijn2num(A, C),
    +(1, C, B).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (fromNum $n) (if (<= $n 0) Z (S (fromNum (- $n 1)))))
[33m--> prolog clause -->
[32mfromNum(A, B) :-
    <=(A, 0, C),
    (   C==true
    ->  B='Z'
    ;   B=['S', D],
        -(A, 1, E),
        fromNum(E, D)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (make_var) $x)
[33m--> prolog clause -->
[32mmake_var(_).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (find_val $history $val)
    (if (== $history ())
        ()
        (let* (
                (($head $value) (car-atom $history))
                ($tail (cdr-atom $history))
            )
            (if (== $head $val)
                $value
                (find_val $tail $val)
            )
        )
    )
)
[33m--> prolog clause -->
[32mfind_val(A, B, C) :-
    ==(A, [], D),
    (   D==true
    ->  C=[]
    ;   E=F,
        reduce([G, H], E),
        'car-atom'(A, F),
        I=J,
        'cdr-atom'(A, J),
        ==(G, B, K),
        (   K==true
        ->  C=H
        ;   find_val(I, B, C)
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (replacev $pattern)
    (if (== $pattern ())
        ()
    (let* (
       ($result (eval (deb2var $pattern ())))
       (($varpat $list) $result)
       )
       $varpat
    ))
)
[33m--> prolog clause -->
[32mreplacev(A, B) :-
    ==(A, [], C),
    (   C==true
    ->  B=[]
    ;   D=E,
        eval([deb2var, A, []], E),
        F=D,
        reduce([B, _], F)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (deb2var $pattern $history)
    (if (== $pattern ())
        (() $history)
        (let* (
        ($head (car-atom $pattern))
        ($tail (cdr-atom $pattern))
        ($history_val (find_val $history $head))
        ($newhead  (if (== (get-type $head) Nat) 
                        (if (== $history_val ())
                          (let $newvar (make_var) ($newvar (union-atom (($head $newvar)) $history)))
                          ($history_val $history)
                        ) 
                        (if (and (not (== (get-type $head) Nat)) (== (get-metatype $head) Expression))
                          (deb2var $head $history)
                          ($head $history)
                        )
                    ))
        (($var $new_history) $newhead)
        ($newtail (deb2var $tail $new_history))
        (($rest $final_history) $newtail)
    )
        ((cons-atom $var $rest) $final_history)
        )
    )
)
[33m--> prolog clause -->
[32mdeb2var(A, B, C) :-
    ==(A, [], D),
    (   D==true
    ->  C=[[], B]
    ;   E=F,
        'car-atom'(A, F),
        G=H,
        'cdr-atom'(A, H),
        I=J,
        find_val(B, E, J),
        K=L,
        'get-type'(E, M),
        ==(M, 'Nat', N),
        (   N==true
        ->  ==(I, [], O),
            (   O==true
            ->  P=Q,
                make_var(Q),
                reduce([E, P], R),
                reduce([R], S),
                'union-atom'(S, B, T),
                reduce([P, T], L)
            ;   reduce([I, B], L)
            )
        ;   'get-type'(E, U),
            ==(U, 'Nat', V),
            not(V, W),
            'get-metatype'(E, X),
            ==(X, 'Expression', Y),
            and(W, Y, Z),
            (   Z==true
            ->  deb2var(E, B, L)
            ;   reduce([E, B], L)
            )
        ),
        A1=K,
        reduce([B1, C1], A1),
        D1=E1,
        deb2var(G, C1, E1),
        F1=D1,
        reduce([G1, H1], F1),
        'cons-atom'(B1, G1, I1),
        reduce([I1, H1], C)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (num2deb $pattern)
    (map-atom $pattern $x (if (== (get-type $x) Number) (fromNum $x) (if (and (not (== (get-type $x) Number)) (== (get-metatype $x) Expression)) (num2deb $x) $x)))
)
[33m--> prolog clause -->
[32mnum2deb(A, B) :-
    maplist([C, D]>>((('get-type'(C, E), ==(E, 'Number', F)), (F==true->fromNum(C, G);('get-type'(C, H), ==(H, 'Number', I), not(I, J), 'get-metatype'(C, K), ==(K, 'Expression', L), and(J, L, M)), (M==true->num2deb(C, G);G=C))), (number(G)->D is G;D=G)),
            A,
            B).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (replace $pattern)
    (if (== $pattern ())
        ()
    (let* (
       ($result (eval (var2num $pattern 0 ())))
       (($numpat $index $list) $result)
       ($deb (num2deb $numpat))
       )
       $deb
    ))
)
[33m--> prolog clause -->
[32mreplace(A, B) :-
    ==(A, [], C),
    (   C==true
    ->  B=[]
    ;   D=E,
        eval([var2num, A, 0, []], E),
        F=D,
        reduce([G, _, _], F),
        B=H,
        num2deb(G, H)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (check $list $var)
   (if (== $list ())
        False
        (if (== $var (car-atom $list))
            True
            (check (cdr-atom $list) $var))
    )
)
[33m--> prolog clause -->
[32mcheck(A, B, C) :-
    ==(A, [], D),
    (   D==true
    ->  C=false
    ;   'car-atom'(A, E),
        ==(B, E, F),
        (   F==true
        ->  C=true
        ;   'cdr-atom'(A, G),
            check(G, B, C)
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (find_index $list $var $index)
    (if (== $list ())
        ()
        (let* (
        ($head (car-atom $list))
        ($tail (cdr-atom $list))
        ($res (if (== $head $var) $index (find_index $tail $var (+ $index 1))))
    )
    $res
    )
    )
)
[33m--> prolog clause -->
[32mfind_index(A, B, C, D) :-
    ==(A, [], E),
    (   E==true
    ->  D=[]
    ;   F=G,
        'car-atom'(A, G),
        H=I,
        'cdr-atom'(A, I),
        D=J,
        ==(F, B, K),
        (   K==true
        ->  J=C
        ;   +(C, 1, L),
            find_index(H, B, L, J)
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (var2num $pattern $index $list)
    (if (== $pattern ())
        (() $index $list)
        (let* (
            ($head (car-atom $pattern))
            ($tail (cdr-atom $pattern))    
            ($is_var (==  (get-metatype $head) Variable))
            ($is_expr (==  (get-metatype $head) Expression))
            ($check (check $list $head))
            ($processed_head_and_index (eval (if $is_expr
                                        (var2num $head $index $list)                                         (if $is_var
                                            (if $check
                                                ((find_index $list $head 0) $index $list)                                                 ($index (+ $index 1) (union-atom $list ($head)))                                               )
                                            ($head $index $list)                                         )
                                    )))

            (($res_head $new_index $new_list) $processed_head_and_index)            
            ($processed_tail_and_index (var2num $tail $new_index $new_list))             (($res_tail $final_index $final_list) $processed_tail_and_index)

        )
        ((cons-atom $res_head $res_tail) $final_index $final_list)
        )
    )
)
[33m--> prolog clause -->
[32mvar2num(A, B, C, D) :-
    ==(A, [], E),
    (   E==true
    ->  D=[[], B, C]
    ;   F=G,
        'car-atom'(A, G),
        H=I,
        'cdr-atom'(A, I),
        J=K,
        'get-metatype'(F, L),
        ==(L, 'Variable', K),
        M=N,
        'get-metatype'(F, O),
        ==(O, 'Expression', N),
        P=Q,
        check(C, F, Q),
        R=S,
        eval([ if,
               M,
               [var2num, F, B, C],
               [ if,
                 J,
                 [ if,
                   P,
                   [[find_index, C, F, 0], B, C],
                   [B, [+, B, 1], ['union-atom', C, [F]]]
                 ],
                 [F, B, C]
               ]
             ],
             S),
        T=R,
        reduce([U, V, W], T),
        X=Y,
        var2num(H, V, W, Y),
        Z=X,
        reduce([A1, B1, C1], Z),
        'cons-atom'(U, A1, D1),
        reduce([D1, B1, C1], D)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta runnable  -->
[36m!(import! &self  ../../utils/constants)
[33m-->  prolog goal  -->[35m 
:- findall(A, 'import!'('&self', '../../utils/constants', A), _).
[33m^^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(: prior-alpha (-> Number))
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (prior-alpha) 1.0)
[33m--> prolog clause -->
[32m'prior-alpha'(1.0).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(: prior-beta (-> Number))
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (prior-beta) 1.0)
[33m--> prolog clause -->
[32m'prior-beta'(1.0).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(: default_k (-> Number))
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (default_k) 800.0)
[33m--> prolog clause -->
[32mdefault_k(800.0).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(: lookahead (-> Number))
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (lookahead) 1.0)
[33m--> prolog clause -->
[32mlookahead(1.0).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(: max-count (-> Number))
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (max-count) 1e9)
[33m--> prolog clause -->
[32m'max-count'(1.0e+09).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta runnable  -->
[36m!(import! &self  ../../utils/TruthValue)
[33m-->  prolog goal  -->[35m 
:- findall(A, 'import!'('&self', '../../utils/TruthValue', A), _).
[33m^^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(: count->confidence (-> Number Number))
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (count->confidence $cnt) (// $cnt (+ $cnt (lookahead))))
[33m--> prolog clause -->
[32m'count->confidence'(A, B) :-
    lookahead(C),
    (   'get-type'(C, 'Number')
    *-> true
    ;   'get-metatype'(C, 'Number')
    ),
    +(A, C, D),
    //(A, D, B).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(: confidence->count (-> Number Number))
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(confidence->count $conf) (
    let* (
       ( $cf (min $conf 0.9999998))
       ( $count (// (* (default_k) $cf) (- 1.0 $cf)))

    )
      $count
))
[33m--> prolog clause -->
[32m'confidence->count'(A, B) :-
    C=D,
    min(A, 0.9999998, D),
    B=E,
    default_k(F),
    (   'get-type'(F, 'Number')
    *-> true
    ;   'get-metatype'(F, 'Number')
    ),
    *(F, C, G),
    -(1.0, C, H),
    //(G, H, E).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta runnable  -->
[36m!(import! &self ../../utils/surp-utils/partition-metta)
[33m-->  prolog goal  -->[35m 
:- findall(A,
           'import!'('&self', '../../utils/surp-utils/partition-metta', A),
           _).
[33m^^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(all-in $lst $used)
(let $inter (set-intersection $lst $used) (if (== (size-atom $inter) (size-atom $lst)) True False))

)
[33m--> prolog clause -->
[32m'all-in'(A, B, C) :-
    D=E,
    'set-intersection'(A, B, E),
    'size-atom'(D, F),
    'size-atom'(A, G),
    ==(F, G, H),
    (   H==true
    ->  C=true
    ;   C=false
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (powerset $lst)
  (if (== $lst ())
     (())                                   (let* (
       (($head $tail) (decons-atom $lst))
       ($ps-tail   (powerset $tail))        ($with-head (prepend-to-each $head $ps-tail))       )
      (union-atom $ps-tail $with-head)      )
  )
)
[33m--> prolog clause -->
[32mpowerset(A, B) :-
    ==(A, [], C),
    (   C==true
    ->  B=[[]]
    ;   D=E,
        reduce([F, G], D),
        'decons-atom'(A, E),
        H=I,
        powerset(G, I),
        J=K,
        'prepend-to-each'(F, H, K),
        'union-atom'(H, J, B)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (prepend-to-each $elem $subsets)
  (if (== $subsets ())
     ()
     (let ($first $rest) (decons-atom $subsets)
      (cons-atom (cons-atom $elem $first)
              (prepend-to-each $elem $rest))
     )
  )
)
[33m--> prolog clause -->
[32m'prepend-to-each'(A, B, C) :-
    ==(B, [], D),
    (   D==true
    ->  C=[]
    ;   E=F,
        reduce([G, H], E),
        'decons-atom'(B, F),
        'cons-atom'(A, G, I),
        'prepend-to-each'(A, H, J),
        'cons-atom'(I, J, C)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (powerset-without-empty $list)
  (if (== $list ())
      ()
      (let $head (car-atom $list)
        (let $tail (cdr-atom $list)
          (let $tail-powerset (powerset-without-empty $tail)
            (if (== $tail-powerset ())
                (cons-atom (cons-atom $head ()) ())
                (combine-powersets $head $tail-powerset $tail-powerset)
            )
          )
        )
      )
  )
)
[33m--> prolog clause -->
[32m'powerset-without-empty'(A, B) :-
    ==(A, [], C),
    (   C==true
    ->  B=[]
    ;   D=E,
        'car-atom'(A, E),
        F=G,
        'cdr-atom'(A, G),
        H=I,
        'powerset-without-empty'(F, I),
        ==(H, [], J),
        (   J==true
        ->  'cons-atom'(D, [], K),
            'cons-atom'(K, [], B)
        ;   'combine-powersets'(D, H, H, B)
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (combine-powersets $elem $remaining $original)
  (if (== $remaining ())
      $original
      (let $first (car-atom $remaining)
        (let $rest (cdr-atom $remaining)
          (let $new-subset (cons-atom $elem $first)
            (cons-atom $new-subset 
              (combine-powersets $elem $rest $original)
            )
          )
        )
      )
  )
)
[33m--> prolog clause -->
[32m'combine-powersets'(A, B, C, D) :-
    ==(B, [], E),
    (   E==true
    ->  D=C
    ;   F=G,
        'car-atom'(B, G),
        H=I,
        'cdr-atom'(B, I),
        J=K,
        'cons-atom'(A, F, K),
        'combine-powersets'(A, H, C, L),
        'cons-atom'(J, L, D)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(any-in $lst $used)(let $inter (set-intersection $lst $used) (if (== (size-atom $inter) 0) False True)))
[33m--> prolog clause -->
[32m'any-in'(A, B, C) :-
    D=E,
    'set-intersection'(A, B, E),
    'size-atom'(D, F),
    ==(F, 0, G),
    (   G==true
    ->  C=false
    ;   C=true
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (valid-subset $subset $original)
   (and (not (== $subset ()))
        (not (== $subset $original))))
[33m--> prolog clause -->
[32m'valid-subset'(A, B, C) :-
    ==(A, [], D),
    not(D, E),
    ==(A, B, F),
    not(F, G),
    and(E, G, C).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (partitions-collect $subsets $original $current $used)
   (if (== $subsets ())
       ()
       (let ($subset $rest) (decons-atom $subsets)   
         (if (and (valid-subset $subset $original)
                  (not (any-in $subset $used)))                  (let* (
                    ($first (partitions-helper $subsets $original (cons-atom $subset $current) (union-atom $used $subset)))
                      ($second (partitions-collect $rest $original $current $used)))
                        (union-atom $first $second))
             (partitions-collect $rest $original $current $used)))))
[33m--> prolog clause -->
[32m'partitions-collect'(A, B, C, D, E) :-
    ==(A, [], F),
    (   F==true
    ->  E=[]
    ;   G=H,
        reduce([I, J], G),
        'decons-atom'(A, H),
        'valid-subset'(I, B, K),
        'any-in'(I, D, L),
        not(L, M),
        and(K, M, N),
        (   N==true
        ->  O=P,
            'cons-atom'(I, C, Q),
            'union-atom'(D, I, R),
            'partitions-helper'(A, B, Q, R, P),
            S=T,
            'partitions-collect'(J, B, C, D, T),
            'union-atom'(O, S, E)
        ;   'partitions-collect'(J, B, C, D, E)
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (partitions-helper $subsets $original $current $used)
   (if (all-in $original $used)
       ($current)
       (partitions-collect (cdr-atom $subsets) $original $current $used))
       

       
       )
[33m--> prolog clause -->
[32m'partitions-helper'(A, B, C, D, E) :-
    'all-in'(B, D, F),
    (   F==true
    ->  reduce([C], E)
    ;   'cdr-atom'(A, G),
        'partitions-collect'(G, B, C, D, E)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (partitions $subsets $original)
   (partitions-collect $subsets $original () ()))
[33m--> prolog clause -->
[32mpartitions(A, B, C) :-
    'partitions-collect'(A, B, [], [], C).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(:partitions (-> list_of_patterns partitions))
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (partitions $original)
   (let $first-element (car-atom $original)
     (if (== $first-element ,)
         (partitions (powerset (cdr-atom $original))
                      (cdr-atom $original))
         (partitions (powerset $original)
                     $original)
      )
   )
)
[33m--> prolog clause -->
[32mpartitions(A, B) :-
    C=D,
    'car-atom'(A, D),
    ==(C, ',', E),
    (   E==true
    ->  'cdr-atom'(A, F),
        powerset(F, G),
        'cdr-atom'(A, H),
        partitions(G, H, B)
    ;   powerset(A, I),
        partitions(I, A, B)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (partitions-wout-pattern $original) (
   let $partions (partitions $original)  (exclude-item ($original) $partions)
))
[33m--> prolog clause -->
[32m'partitions-wout-pattern'(A, B) :-
    C=D,
    partitions(A, D),
    reduce([A], E),
    'exclude-item'(E, C, B).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (partitions-with-pattern $original)
   (let $first-element (car-atom $original)
     (if (== $first-element ,)
         (let* (
            ($tail (cdr-atom $original))
            ($part-1 (partitions (powerset $tail) $tail))
            ) 
            (cons-atom ($tail) $part-1)
         )
         (let $part-2 (partitions (powerset $original)
                     $original) (cons-atom ($original) $part-2))))
)
[33m--> prolog clause -->
[32m'partitions-with-pattern'(A, B) :-
    C=D,
    'car-atom'(A, D),
    ==(C, ',', E),
    (   E==true
    ->  F=G,
        'cdr-atom'(A, G),
        H=I,
        powerset(F, J),
        partitions(J, F, I),
        reduce([F], K),
        'cons-atom'(K, H, B)
    ;   L=M,
        powerset(A, N),
        partitions(N, A, M),
        reduce([A], O),
        'cons-atom'(O, L, B)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta runnable  -->
[36m!( collapse (intersection-atom ((Inheritance $x man )) ((Inheritance $y man))))
[33m-->  prolog goal  -->[35m 
:- findall(A,
           findall(B,
                   'intersection-atom'([['Inheritance', _, man]],
                                       [['Inheritance', _, man]],
                                       B),
                   A),
           _).
[33m^^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta runnable  -->
[36m!(import! &self  ../../utils/surp-utils/binomialMetta)
[33m-->  prolog goal  -->[35m 
:- findall(A,
           'import!'('&self', '../../utils/surp-utils/binomialMetta', A),
           _).
[33m^^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (calculate_binomial_helper $n $k $result)
    (if (or (> $k $n ) (< $k 0))
        0
        (if (or (== $k 0) (== $k $n))
            1
            (let*
                (
                    ($temp (/ $n (- $n $k)))
                    ($newResult  (* $temp (calculate_binomial_helper (- $n 1) $k $temp)))
                )
                $newResult
            )
        )
    )
)
[33m--> prolog clause -->
[32mcalculate_binomial_helper(A, B, _, C) :-
    >(B, A, D),
    <(B, 0, E),
    or(D, E, F),
    (   F==true
    ->  C=0
    ;   ==(B, 0, G),
        ==(B, A, H),
        or(G, H, I),
        (   I==true
        ->  C=1
        ;   J=K,
            -(A, B, L),
            /(A, L, K),
            C=M,
            -(A, 1, N),
            calculate_binomial_helper(N, B, J, O),
            *(J, O, M)
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (calculate_binomial $n $k) (calculate_binomial_helper (max-atom ($n)) (max-atom ($k)) 1))
[33m--> prolog clause -->
[32mcalculate_binomial(A, B, C) :-
    reduce([A], D),
    'max-atom'(D, E),
    reduce([B], F),
    'max-atom'(F, G),
    calculate_binomial_helper(E, G, 1, C).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(cal_binomial $n $k) (calculate_binomial $n $k))
[33m--> prolog clause -->
[32mcal_binomial(A, B, C) :-
    calculate_binomial(A, B, C).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta runnable  -->
[36m!(import! &self ../../utils/surp-utils/beta-dist)
[33m-->  prolog goal  -->[35m 
:- findall(A,
           'import!'('&self', '../../utils/surp-utils/beta-dist', A),
           _).
[33m^^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(beta_mean $alpha $beta) (
   let $result  (// $alpha (+ $alpha $beta)) (mean $result)
))
[33m--> prolog clause -->
[32mbeta_mean(A, B, [mean, C]) :-
    C=D,
    +(A, B, E),
    //(A, E, D).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(beta_var $alpha $beta) (
    let* (
        ($a (* $alpha $beta))
        ($b (* (+ $alpha $beta) (+ $alpha $beta)))
        ($c (+ $alpha (+ $beta 1) ))
        ($var (// $a (* $b $c)))

    )
        (variance $var)
))
[33m--> prolog clause -->
[32mbeta_var(A, B, [variance, C]) :-
    D=E,
    *(A, B, E),
    F=G,
    +(A, B, H),
    +(A, B, I),
    *(H, I, G),
    J=K,
    +(B, 1, L),
    +(A, L, K),
    C=M,
    *(F, J, N),
    //(D, N, M).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(mean_accumulater $tv_list $pre_value)(
   if (== $tv_list ()) $pre_value (
       let* (
           ($head (car-atom $tv_list))           ($tail (cdr-atom $tv_list))
           ($mean_value (get_beta_mean_var $head mean))            ($accumulate (+ $mean_value $pre_value))
           ($dummy (mean_accumulater $tail $accumulate))
       )
            $dummy
   )
))
[33m--> prolog clause -->
[32mmean_accumulater(A, B, C) :-
    ==(A, [], D),
    (   D==true
    ->  C=B
    ;   E=F,
        'car-atom'(A, F),
        G=H,
        'cdr-atom'(A, H),
        I=J,
        get_beta_mean_var(E, mean, J),
        K=L,
        +(I, B, L),
        C=M,
        mean_accumulater(G, K, M)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(var_accumulater $tv_list $pre_value $mean)(
    if (== $tv_list ()) $pre_value (
        let* (
            ($head (car-atom $tv_list))           ($tail (cdr-atom $tv_list))
           ($mean_value_i (get_beta_mean_var $head mean))
           ($variance (get_beta_mean_var $head var))
           ($diff (- $mean_value_i $mean))
           ($relative_var (+ $variance (* $diff $diff)))
           ($rel_var_sum (+ $relative_var $pre_value))
           ($dummy (var_accumulater $tail $rel_var_sum $mean))
        )
           $dummy
    )
))
[33m--> prolog clause -->
[32mvar_accumulater(A, B, C, D) :-
    ==(A, [], E),
    (   E==true
    ->  D=B
    ;   F=G,
        'car-atom'(A, G),
        H=I,
        'cdr-atom'(A, I),
        J=K,
        get_beta_mean_var(F, mean, K),
        L=M,
        get_beta_mean_var(F, var, M),
        N=O,
        -(J, C, O),
        P=Q,
        *(N, N, R),
        +(L, R, Q),
        S=T,
        +(P, B, T),
        D=U,
        var_accumulater(H, S, C, U)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(get_tv_mean $tv) (
    let*(
        ($tail (cdr-atom $tv))
        ($mean (car-atom $tail))
    )
    $mean
))
[33m--> prolog clause -->
[32mget_tv_mean(A, B) :-
    C=D,
    'cdr-atom'(A, D),
    B=E,
    'car-atom'(C, E).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(get_tv_conf $tv) (
    let*(
        ($tail (cdr-atom $tv))
        ($temp (cdr-atom $tail))
        ($conf (car-atom $temp))
    )
    $conf))
[33m--> prolog clause -->
[32mget_tv_conf(A, B) :-
    C=D,
    'cdr-atom'(A, D),
    E=F,
    'cdr-atom'(C, F),
    B=G,
    'car-atom'(E, G).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (find_alpha $mean $variance)
   (let* (
       ($one_minus_mean (- 1 $mean))
       ($mean_prod (* $mean $one_minus_mean))
       ($mean_prod_div_var (// $mean_prod $variance))
       ($mean_prod_div_var_minus1 (- $mean_prod_div_var 1))
       ($result (* $mean $mean_prod_div_var_minus1))
   )
   $result
   )
)
[33m--> prolog clause -->
[32mfind_alpha(A, B, C) :-
    D=E,
    -(1, A, E),
    F=G,
    *(A, D, G),
    H=I,
    //(F, B, I),
    J=K,
    -(H, 1, K),
    C=L,
    *(A, J, L).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (find_beta $mean $variance)
   (let* (
       ($one_minus_mean (- 1 $mean))
       ($mean_prod (* $mean $one_minus_mean))
       ($mean_prod_div_var (// $mean_prod $variance))
       ($mean_prod_div_var_minus1 (- $mean_prod_div_var 1))
       ($result (* $one_minus_mean $mean_prod_div_var_minus1))
   )
   $result
   )
)
[33m--> prolog clause -->
[32mfind_beta(A, B, C) :-
    D=E,
    -(1, A, E),
    F=G,
    *(A, D, G),
    H=I,
    //(F, B, I),
    J=K,
    -(H, 1, K),
    C=L,
    *(D, J, L).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(mk_stv $mean $variance) (
   let* (
     ($alpha (find_alpha $mean $variance))
     ($beta (find_beta $mean $variance))
     ($count-ch (let* (
                    ($sum_ab (+ $alpha $beta))
                    ($sum_priors (+ (prior-alpha) (prior-beta)))
                    ($count2 (- $sum_ab $sum_priors))
         )
     $count2))
     ($count (max $count-ch 0.1))
     ($confidence (// $count (+ $count (default_k))))
     ($mode  (
    if (and (> $alpha 1) (> $beta 1)) (
                // (- $alpha 1) (+ $alpha (- $beta 2))       ) (
        if (and (<= $alpha 1) (> $beta 1)) 0 (

            if (and (< $alpha 1) (== $beta 1)) 1 
            (
                if (and (< $alpha 1) (< $beta 1)) $mean 1
            )
        )
    ))))

    ($mode $confidence)
   
))
[33m--> prolog clause -->
[32mmk_stv(A, B, C) :-
    D=E,
    find_alpha(A, B, E),
    F=G,
    find_beta(A, B, G),
    H=I,
    J=K,
    +(D, F, K),
    L=M,
    'prior-alpha'(N),
    (   'get-type'(N, 'Number')
    *-> true
    ;   'get-metatype'(N, 'Number')
    ),
    'prior-beta'(O),
    (   'get-type'(O, 'Number')
    *-> true
    ;   'get-metatype'(O, 'Number')
    ),
    +(N, O, M),
    I=P,
    -(J, L, P),
    Q=R,
    max(H, 0.1, R),
    S=T,
    default_k(U),
    (   'get-type'(U, 'Number')
    *-> true
    ;   'get-metatype'(U, 'Number')
    ),
    +(Q, U, V),
    //(Q, V, T),
    W=X,
    >(D, 1, Y),
    >(F, 1, Z),
    and(Y, Z, A1),
    (   A1==true
    ->  -(D, 1, B1),
        -(F, 2, C1),
        +(D, C1, D1),
        //(B1, D1, X)
    ;   <=(D, 1, E1),
        >(F, 1, F1),
        and(E1, F1, G1),
        (   G1==true
        ->  X=0
        ;   <(D, 1, H1),
            ==(F, 1, I1),
            and(H1, I1, J1),
            (   J1==true
            ->  X=1
            ;   <(D, 1, K1),
                <(F, 1, L1),
                and(K1, L1, M1),
                (   M1==true
                ->  X=A
                ;   X=1
                )
            )
        )
    ),
    reduce([W, S], C).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(mk_distribution $tv) (
    let* (
         (($label $tv_mean $tv_conf) $tv)
         ($count (confidence->count $tv_conf))
         ($pos_count (* $tv_mean $count))
         ($alpha (+ (prior-alpha) $pos_count) )
         ($beta (+ (prior-beta) (- $count $pos_count ))) 
         ($_beta_dist (_beta_distribution $alpha $beta))

    )
       $_beta_dist        
))
[33m--> prolog clause -->
[32mmk_distribution(A, B) :-
    C=A,
    reduce([_, D, E], C),
    F=G,
    (   'get-type'(E, 'Number')
    *-> true
    ;   'get-metatype'(E, 'Number')
    ),
    'confidence->count'(E, G),
    (   'get-type'(G, 'Number')
    *-> true
    ;   'get-metatype'(G, 'Number')
    ),
    H=I,
    *(D, F, I),
    J=K,
    'prior-alpha'(L),
    (   'get-type'(L, 'Number')
    *-> true
    ;   'get-metatype'(L, 'Number')
    ),
    +(L, H, K),
    M=N,
    'prior-beta'(O),
    (   'get-type'(O, 'Number')
    *-> true
    ;   'get-metatype'(O, 'Number')
    ),
    -(F, H, P),
    +(O, P, N),
    B=Q,
    '_beta_distribution'(J, M, Q).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(_beta_distribution $alpha $beta)(
     let*(
        ($beta_mean (beta_mean $alpha $beta))
        ($beta_variance (beta_var $alpha $beta))
     )
     (Beta $beta_mean $beta_variance)
))
[33m--> prolog clause -->
[32m'_beta_distribution'(A, B, ['Beta', C, D]) :-
    C=E,
    beta_mean(A, B, E),
    D=F,
    beta_var(A, B, F).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(mk_distribution_list $patten_list)
     (collapse (mk_distribution (superpose $patten_list)))
         
)
[33m--> prolog clause -->
[32mmk_distribution_list(A, B) :-
    findall(C,
            ( superpose(A, D),
              mk_distribution(D, C)
            ),
            B).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(get_beta_mean_var $beta $key)(
    let (Beta (mean $mean) (variance $variance )) $beta (
        if (== $key mean) $mean $variance
      )))
[33m--> prolog clause -->
[32mget_beta_mean_var(['Beta', [mean, A], [variance, B]],
                       C,
                       D) :-
    ==(C, mean, E),
    (   E==true
    ->  D=A
    ;   D=B
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta runnable  -->
[36m!(import! &self  ../../utils/surp-utils/surp-utils)
[33m-->  prolog goal  -->[35m 
:- findall(A,
           'import!'('&self', '../../utils/surp-utils/surp-utils', A),
           _).
[33m^^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(add-subpatterns $partition $space)
    (collapse (mk-body (superpose $partition)))
      
)
[33m--> prolog clause -->
[32m'add-subpatterns'(A, _, B) :-
    findall(['mk-body', C], superpose(A, C), B).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(get-subpatterns $pattern $space) (
    let $parts (partitions_without_pattern (get-clouses $pattern))
         (add-subpatterns $parts $space )) )
[33m--> prolog clause -->
[32m'get-subpatterns'(A, B, C) :-
    D=[partitions_without_pattern, E],
    'get-clouses'(A, E),
    'add-subpatterns'(D, B, C).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(mk-unique ()) ())
[33m--> prolog clause -->
[32m'mk-unique'([], []).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(mk-unique $vars) (
    let ($head $tail) (decons-atom $vars) (let $dummy (mk-unique (remove-element $head $vars)) (cons-atom $head $dummy))))
[33m--> prolog clause -->
[32m'mk-unique'(A, B) :-
    C=D,
    reduce([E, _], C),
    'decons-atom'(A, D),
    F=G,
    'remove-element'(E, A, H),
    'mk-unique'(H, G),
    'cons-atom'(E, F, B).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(get-unique-vars $pattern)(
    let $vars (get-variables $pattern) (mk-unique $vars) 
))
[33m--> prolog clause -->
[32m'get-unique-vars'(A, B) :-
    C=D,
    'get-variables'(A, D),
    'mk-unique'(C, B).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(joint-variables-init $pattern $partion)(
      let $vars (get-unique-vars $pattern) (
        joint-variables $vars $partion   
      )
))
[33m--> prolog clause -->
[32m'joint-variables-init'(A, B, ['joint-variables', C, B]) :-
    C=D,
    'get-unique-vars'(A, D).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(emp_tv_mem $pattern_list $db) (
    if (== $pattern_list ()) () (
        let* (  
              (($head $tail) (decons-atom $pattern_list))
              ($new_head (remove-parenthesis $head))               ($topOfNewHead (car-atom $new_head))                                                   ($emp_value (eval (
                if  (is-expr $topOfNewHead)  
                        (chain (cons-atom , $new_head) $ptrn (emp-tv $ptrn $db))                        (emp-tv $new_head $db) )))
              ($old (emp_tv_mem $tail $db))
        )  
            (cons-atom  $emp_value $old)
    )
 ))
[33m--> prolog clause -->
[32memp_tv_mem(A, B, C) :-
    ==(A, [], D),
    (   D==true
    ->  C=[]
    ;   E=F,
        reduce([G, H], E),
        'decons-atom'(A, F),
        I=J,
        'remove-parenthesis'(G, J),
        K=L,
        'car-atom'(I, L),
        M=N,
        eval([ if,
               ['is-expr', K],
               [ chain,
                 ['cons-atom', ',', I],
                 O,
                 ['emp-tv', O, B]
               ],
               ['emp-tv', I, B]
             ],
             N),
        P=Q,
        emp_tv_mem(H, B, Q),
        'cons-atom'(M, P, C)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(avrg_tv $tv) (
    let* (
        ($tv_list (mk_distribution_list $tv))
        ($size (tuple-count $tv_list))
        ($mean (let $sum (mean_accumulater $tv_list 0) (// $sum $size)))
        ($re_variance (let $var_sum  (var_accumulater $tv_list 0 $mean) (// $var_sum $size)))
        ($finalAnswer (mk_stv $mean $re_variance))
    )
    $finalAnswer
))
[33m--> prolog clause -->
[32mavrg_tv(A, B) :-
    C=D,
    mk_distribution_list(A, D),
    E=F,
    'tuple-count'(C, F),
    G=H,
    I=J,
    mean_accumulater(C, 0, J),
    //(I, E, H),
    K=L,
    M=N,
    var_accumulater(C, 0, G, N),
    //(M, E, L),
    B=O,
    mk_stv(G, K, O).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(is_equivalent ($link1 $x1 $y1) ($link2 $x2 $y2) $var) (
    if (== $link1 $link2) (or (and (== $x1 $x2) (== $x2 $var)) (and (== $y1 $y2) (== $y2 $var))) False ) 
)
[33m--> prolog clause -->
[32mis_equivalent([A, B, C],
                   [D, E, F],
                   G,
                   H) :-
    ==(A, D, I),
    (   I==true
    ->  ==(B, E, J),
        ==(E, G, K),
        and(J, K, L),
        ==(C, F, M),
        ==(F, G, N),
        and(M, N, O),
        or(L, O, H)
    ;   H=false
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(is_equivalent ($link1 $x1) ($link2 $x2) $var) (
  if (== $link1 $link2) (and (== $x1 $x2) (== $x2 $var)) False
))
[33m--> prolog clause -->
[32mis_equivalent([A, B], [C, D], E, F) :-
    ==(A, C, G),
    (   G==true
    ->  ==(B, D, H),
        ==(D, E, I),
        and(H, I, F)
    ;   F=false
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(dst_from_interval $emin $emax $emp) (
  if (< $emax $emp) (- $emp $emax) (if (< $emp $emin ) (- $emin $emp) 0.0)
))
[33m--> prolog clause -->
[32mdst_from_interval(A, B, C, D) :-
    <(B, C, E),
    (   E==true
    ->  -(C, B, D)
    ;   <(C, A, F),
        (   F==true
        ->  -(A, C, D)
        ;   D=0.0
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta runnable  -->
[36m!(import! &self ../../utils/surp-utils/IIsurp_utils)
[33m-->  prolog goal  -->[35m 
:- findall(A,
           'import!'('&self', '../../utils/surp-utils/IIsurp_utils', A),
           _).
[33m^^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(cart-helper-set $n $x $acc) (collapse (cart-helper-set_ $n $x $acc)))
[33m--> prolog clause -->
[32m'cart-helper-set'(A, B, C, D) :-
    findall(E, 'cart-helper-set_'(A, B, C, E), D).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(cart-helper-set_ $n $x $acc) 
  (if (> $n 0)

  (let* (
  ($num (superpose $x))
    
  ($new (cons-atom $num $acc))
  
  )
    (cart-helper-set_ (- $n 1) $x $new)
  )

  $acc
  )

)
[33m--> prolog clause -->
[32m'cart-helper-set_'(A, B, C, D) :-
    >(A, 0, E),
    (   E==true
    ->  F=G,
        superpose(B, G),
        H=I,
        'cons-atom'(F, C, I),
        -(A, 1, J),
        'cart-helper-set_'(J, B, H, D)
    ;   D=C
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (cart-helper $lst $acc $db ) (collapse (cart-helper_ $lst $acc $db)))
[33m--> prolog clause -->
[32m'cart-helper'(A, B, C, D) :-
    findall(E, 'cart-helper_'(A, B, C, E), D).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(cart-helper_ $lstofsubpatterns  $acc $db) (if (not (== $lstofsubpatterns ()))

(let* (
  (($head $tail) (decons-atom $lstofsubpatterns))

(($subpat-fir $subcons) $head)
(($link $a $b) $subpat-fir)

($subcon-el (superpose $subcons))
($new (cons-atom  ($link $a $subcon-el) $acc)))
(cart-helper_ $tail $new $db)
)

$acc
))
[33m--> prolog clause -->
[32m'cart-helper_'(A, B, C, D) :-
    ==(A, [], E),
    not(E, F),
    (   F==true
    ->  G=H,
        reduce([I, J], G),
        'decons-atom'(A, H),
        K=I,
        reduce([L, M], K),
        N=L,
        reduce([O, P, _], N),
        Q=R,
        superpose(M, R),
        S=T,
        reduce([O, P, Q], U),
        'cons-atom'(U, B, T),
        'cart-helper_'(J, S, C, D)
    ;   D=B
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (get-conc-prob-for-sub $conc-b $db $total_count)

(let* (
  (($link $a $conc) $conc-b)
  ($coh (coherence $conc $db $link))
 



)
$coh


)



)
[33m--> prolog clause -->
[32m'get-conc-prob-for-sub'(A, B, _, C) :-
    D=A,
    reduce([E, _, F], D),
    C=G,
    coherence(F, B, E, G).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (rmvEl-iisurp $tar $list)
(collapse (let* (($el (superpose $list)) (($link $var $conc) $el) (($link2 $var2 $conc2) $tar)) (if (and (== $link $link2) (== $conc $conc2)) (empty) $el)))


)
[33m--> prolog clause -->
[32m'rmvEl-iisurp'(A, B, C) :-
    findall(D,
            ( E=F,
              superpose(B, F),
              G=E,
              reduce([H, _, I], G),
              J=A,
              reduce([K, _, L], J),
              ==(H, K, M),
              ==(I, L, N),
              and(M, N, O),
              (   O==true
              ->  empty(D)
              ;   D=E
              )
            ),
            C).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (sup-num-iisurp $db $pattern)
    (let $sup (counter-iisurp $db $pattern)
        $sup
    )
)
[33m--> prolog clause -->
[32m'sup-num-iisurp'(A, B, C) :-
    C=D,
    'counter-iisurp'(A, B, D).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (counter-iisurp $db $ptrn)
    (let $result (collapse (match $db $ptrn $ptrn))
         (tuple-count-iisurp $result)
    )
)
[33m--> prolog clause -->
[32m'counter-iisurp'(A, B, C) :-
    D=E,
    findall(B, match(A, B, B, B), E),
    'tuple-count-iisurp'(D, C).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (tuple-count-iisurp $atom) (size-atom $atom))
[33m--> prolog clause -->
[32m'tuple-count-iisurp'(A, B) :-
    'size-atom'(A, B).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(handle-list-interval $x $acc )
(if (== $x ()) $acc
(let* 
((($head $tail) (decons-atom $x))
($new (union-atom $head $acc))
)
(handle-list-interval $tail $new)


)

)
)
[33m--> prolog clause -->
[32m'handle-list-interval'(A, B, C) :-
    ==(A, [], D),
    (   D==true
    ->  C=B
    ;   E=F,
        reduce([G, H], E),
        'decons-atom'(A, F),
        I=J,
        'union-atom'(G, B, J),
        'handle-list-interval'(H, I, C)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(calcom ($Ins1 $Ins2) $db $link)
(if (== $Ins1 $Ins2) (empty) (let* (
  ($fconcs (collapse (match $db ($link $Ins1 $cons1) $cons1)))
  ($scons (collapse (match $db ($link $Ins2 $cons2) $cons2)))
  ($inter (intersection-atom $fconcs $scons))
  ($inter-len (size-atom $inter))
  ($avglen (// (+ (size-atom $fconcs )  (size-atom $scons ) ) 2))
  ($paircoh (// $inter-len $avglen))
  )
  $paircoh
  
  )
)
)
[33m--> prolog clause -->
[32mcalcom([A, B], C, D, E) :-
    ==(A, B, F),
    (   F==true
    ->  empty(E)
    ;   G=H,
        findall(I,
                match(C, [D, A, I], I, I),
                H),
        J=K,
        findall(L,
                match(C, [D, B, L], L, L),
                K),
        M=N,
        'intersection-atom'(G, J, N),
        O=P,
        'size-atom'(M, P),
        Q=R,
        'size-atom'(G, S),
        'size-atom'(J, T),
        +(S, T, U),
        //(U, 2, R),
        E=V,
        //(O, Q, V)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(max-factor $coherence) (* 0.4 (// 1 $coherence)))
[33m--> prolog clause -->
[32m'max-factor'(A, B) :-
    //(1, A, C),
    *(0.4, C, B).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(min-factor $coherence )   (pow-math $coherence 2))
[33m--> prolog clause -->
[32m'min-factor'(A, B) :-
    'pow-math'(A, 2, B).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(add-the-coherence $pair-H ) (foldl-atom $pair-H 0 $acc $x (+ $acc $x)))
[33m--> prolog clause -->
[32m'add-the-coherence'(A, B) :-
    foldl([C, D, E]>>(+(D, C, F), (number(F)->E is F;E=F)),
          A,
          0,
          B).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(dst-from-interval-iisurp $emin $emax $emp) (
  if (< $emax $emp) (- $emp $emax) (if (< $emp $emin ) (- $emin $emp) 0.0)
))
[33m--> prolog clause -->
[32m'dst-from-interval-iisurp'(A, B, C, D) :-
    <(B, C, E),
    (   E==true
    ->  -(C, B, D)
    ;   <(C, A, F),
        (   F==true
        ->  -(A, C, D)
        ;   D=0.0
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(random-coherence) 0.5)
[33m--> prolog clause -->
[32m'random-coherence'(0.5).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (coherence $concept $db $link)
(let* (
  ($ins (collapse (match $db ($link $any $concept) $any)))
  ($n (size-atom $ins))
)
(if (<= $n 1) (random-coherence)

    (let* (($pairwise  (cart-helper-set 2 $ins ()))

    ($uniquePairWise (fun $pairwise ()))
  
  ($pair-H  (collapse (calcom (superpose $uniquePairWise) $db $link)))
  
 
 
    ($sum-pair-H (add-the-coherence $pair-H))
 
    ($H-joint-approx  (// (* $sum-pair-H 2) (* $n (- $n 1))))
    

     
    
    )
    $H-joint-approx
    )

)))
[33m--> prolog clause -->
[32mcoherence(A, B, C, D) :-
    E=F,
    findall(G,
            match(B, [C, G, A], G, G),
            F),
    H=I,
    'size-atom'(E, I),
    <=(H, 1, J),
    (   J==true
    ->  'random-coherence'(D)
    ;   K=L,
        'cart-helper-set'(2, E, [], L),
        M=N,
        fun(K, [], N),
        O=P,
        findall(Q,
                ( superpose(M, R),
                  calcom(R, B, C, Q)
                ),
                P),
        S=T,
        'add-the-coherence'(O, T),
        D=U,
        *(S, 2, V),
        -(H, 1, W),
        *(H, W, X),
        //(V, X, U)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m( = (fun $pairwise $acc) 
  (
    if (== () $pairwise)
      $acc
      (let*
        (
          ((($head1 $head2) $tail) (decons-atom $pairwise))
        
          
          ($intersection (intersection-atom (($head2 $head1)) $acc))

          ($newAcc (if (== (size-atom $intersection) 0)
          (cons-atom ($head1 $head2) $acc)
          $acc
        ))

        )
        (fun $tail $newAcc))
      
  )
)
[33m--> prolog clause -->
[32mfun(A, B, C) :-
    ==([], A, D),
    (   D==true
    ->  C=B
    ;   E=F,
        reduce([G, H], I),
        reduce([I, J], E),
        'decons-atom'(A, F),
        K=L,
        reduce([H, G], M),
        reduce([M], N),
        'intersection-atom'(N, B, L),
        O=P,
        'size-atom'(K, Q),
        ==(Q, 0, R),
        (   R==true
        ->  reduce([G, H], S),
            'cons-atom'(S, B, P)
        ;   P=B
        ),
        fun(J, O, C)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(n_conjuncts_new-iisurp $pattern) (
   let ($head $tail) (decons-atom $pattern) (
    if (== $head ,) (size-atom $tail) 1)
))
[33m--> prolog clause -->
[32m'n_conjuncts_new-iisurp'(A, B) :-
    C=D,
    reduce([E, F], C),
    'decons-atom'(A, D),
    ==(E, ',', G),
    (   G==true
    ->  'size-atom'(F, B)
    ;   B=1
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (prob-iisurp $pattern $db $total_count) (let $ff (sup-num-iisurp $db $pattern) (// $ff  $total_count)))
[33m--> prolog clause -->
[32m'prob-iisurp'(A, B, C, D) :-
    E=F,
    'sup-num-iisurp'(B, A, F),
    //(E, C, D).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (db_size-iisurp $db)
     (let $a (collapse (get-atoms $db)) (size-atom $a))
    
)
[33m--> prolog clause -->
[32m'db_size-iisurp'(A, B) :-
    C=D,
    findall(E, 'get-atoms'(A, E), D),
    'size-atom'(C, B).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (calculate_binomial-iisurp $n $k) (calculate_binomial_helper-iisurp (max-atom ($n)) (max-atom ($k)) 1))
[33m--> prolog clause -->
[32m'calculate_binomial-iisurp'(A, B, C) :-
    reduce([A], D),
    'max-atom'(D, E),
    reduce([B], F),
    'max-atom'(F, G),
    'calculate_binomial_helper-iisurp'(E, G, 1, C).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(cal_binomial-iisurp $n $k) (calculate_binomial-iisurp $n $k))
[33m--> prolog clause -->
[32m'cal_binomial-iisurp'(A, B, C) :-
    'calculate_binomial-iisurp'(A, B, C).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (return-supers ($type $concept))
(if (== $type Super) $concept (empty))

)
[33m--> prolog clause -->
[32m'return-supers'([A, B], C) :-
    ==(A, 'Super', D),
    (   D==true
    ->  C=B
    ;   empty(C)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (return-subs ($type $concept))
(if (== $type Sub) $concept (empty))

)
[33m--> prolog clause -->
[32m'return-subs'([A, B], C) :-
    ==(A, 'Sub', D),
    (   D==true
    ->  C=B
    ;   empty(C)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(super-helper $OriIns $concept $originalConcept $type $db)
(if (== $concept $originalConcept ) (empty) (let* (
  ($conIns (collapse (match $db ($link $any $concept) $any )))
  ($inter (intersection-atom $OriIns $conIns))
  
  
  ) 
 

    

         (if (== $type super) (if  (and (== (size-atom $OriIns) (size-atom $inter)) (>=(size-atom $conIns) (size-atom $OriIns)))  $concept (empty))

     ( if (== (size-atom $conIns ) (size-atom $inter  )) $concept (empty))
     
      )

    
    ))
)
[33m--> prolog clause -->
[32m'super-helper'(A, B, C, D, E, F) :-
    ==(B, C, G),
    (   G==true
    ->  empty(F)
    ;   H=I,
        findall(J,
                match(E, [_, J, B], J, J),
                I),
        K=L,
        'intersection-atom'(A, H, L),
        ==(D, super, M),
        (   M==true
        ->  'size-atom'(A, N),
            'size-atom'(K, O),
            ==(N, O, P),
            'size-atom'(H, Q),
            'size-atom'(A, R),
            >=(Q, R, S),
            and(P, S, T),
            (   T==true
            ->  F=B
            ;   empty(F)
            )
        ;   'size-atom'(H, U),
            'size-atom'(K, V),
            ==(U, V, W),
            (   W==true
            ->  F=B
            ;   empty(F)
            )
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(sub-super-concepts $OriginalInstances $concepts $originalConcept  $type $db  )
(let* (($superCons (collapse (super-helper $OriginalInstances (superpose $concepts) $originalConcept $type $db )))


)
$superCons

)



)
[33m--> prolog clause -->
[32m'sub-super-concepts'(A, B, C, D, E, F) :-
    F=G,
    findall(H,
            ( superpose(B, I),
              'super-helper'(A, I, C, D, E, H)
            ),
            G).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(= (get-instances ($_0 $_1 $_2) $_3) (let* (($_4 (collapse (match $_3 ($_0 $_1 $_2) $_1))))) $_4)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(get-concepts ($link $instance $concept) $db)
(let* (($concepts (collapse (match $db ($link $anyI $anyC) $anyC))))
$concepts
)

)
[33m--> prolog clause -->
[32m'get-concepts'([A, _, _], B, C) :-
    C=D,
    findall(E,
            match(B, [A, _, E], E, E),
            D).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (calculate_binomial_helper-iisurp $n $k $result)
    (if (or (> $k $n ) (< $k 0))
        0
        (if (or (== $k 0) (== $k $n))
            1
            (let*
                (
                    ($temp (/ $n (- $n $k)))
                    ($newResult  (* $temp (calculate_binomial_helper-iisurp (- $n 1) $k $temp)))
                )
                $newResult
            )
        )
    )
)
[33m--> prolog clause -->
[32m'calculate_binomial_helper-iisurp'(A, B, _, C) :-
    >(B, A, D),
    <(B, 0, E),
    or(D, E, F),
    (   F==true
    ->  C=0
    ;   ==(B, 0, G),
        ==(B, A, H),
        or(G, H, I),
        (   I==true
        ->  C=1
        ;   J=K,
            -(A, B, L),
            /(A, L, K),
            C=M,
            -(A, 1, N),
            'calculate_binomial_helper-iisurp'(N,
                                               B,
                                               J,
                                               O),
            *(J, O, M)
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(filter-subpatterns-w-subs $subpattern $db)
(let* ((($link $a $b) $subpattern)
($subcons  (get-sub-conc-only $subpattern $db)))
(if (== $subcons ()) (empty) ($subpattern $subcons))
)
)
[33m--> prolog clause -->
[32m'filter-subpatterns-w-subs'(A, B, C) :-
    D=A,
    reduce([_, _, _], D),
    E=F,
    'get-sub-conc-only'(A, B, F),
    ==(E, [], G),
    (   G==true
    ->  empty(C)
    ;   reduce([A, E], C)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(filter-subpatterns-w-subs $subpattern $db $conc_db)
(let* ((($link $a $b) $subpattern)


($subcons (collapse (match $conc_db (Inheritance $any $b ) $any))))
(if (== $subcons ()) (empty) ($subpattern $subcons))
)
)
[33m--> prolog clause -->
[32m'filter-subpatterns-w-subs'(A, _, B, C) :-
    D=A,
    reduce([_, _, E], D),
    F=G,
    findall(H,
            match(B, ['Inheritance', H, E], H, H),
            G),
    ==(F, [], I),
    (   I==true
    ->  empty(C)
    ;   reduce([A, F], C)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(get-sub-conc-only $head $db)
(let* ( (($link $per $conc) $head)
  ($orInst (collapse (match $db ($link $any $conc) $any)))
  ($concepts-raw (collapse (match $db ($link $anyI $anyC) $anyC)))
  
  ($concepts (unique-atom $concepts-raw))
  ( $subcons (sub-super-concepts $orInst $concepts $conc sub $db ))
  
  
  )
  $subcons
  
  )
)
[33m--> prolog clause -->
[32m'get-sub-conc-only'(A, B, C) :-
    D=A,
    reduce([E, _, F], D),
    G=H,
    findall(I,
            match(B, [E, I, F], I, I),
            H),
    J=K,
    findall(L,
            match(B, [E, _, L], L, L),
            K),
    M=N,
    'unique-atom'(J, N),
    C=O,
    'sub-super-concepts'(G, M, F, sub, B, O).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (filter-conjuncts $lstofconjuncts) (collapse (filter-common (superpose $lstofconjuncts))))
[33m--> prolog clause -->
[32m'filter-conjuncts'(A, B) :-
    findall(C,
            ( superpose(A, D),
              'filter-common'(D, C)
            ),
            B).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (filter-common $conjunct ) (let* (($lconjucnt (cdr-atom $conjunct))  ($instances (collapse (ret-instances (superpose $lconjucnt) ))) ($uniq (unique-atom $instances)) ($uniq-size (size-atom $uniq)) )

(if (== $uniq-size 1) $conjunct (empty))

))
[33m--> prolog clause -->
[32m'filter-common'(A, B) :-
    C=D,
    'cdr-atom'(A, D),
    E=F,
    findall(G,
            ( superpose(C, H),
              'ret-instances'(H, G)
            ),
            F),
    I=J,
    'unique-atom'(E, J),
    K=L,
    'size-atom'(I, L),
    ==(K, 1, M),
    (   M==true
    ->  B=A
    ;   empty(B)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(ret-instances $subpat) (let ($link $per $conc) $subpat $per) )
[33m--> prolog clause -->
[32m'ret-instances'(A, B) :-
    C=A,
    reduce([_, B, _], C).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(filter-subpatterns-wout-subs $subpattern $wsubs $db)
(let* (
  ($pats (collapse (return-only-pats (superpose $wsubs) )))
  ($intersec (intersection-atom ($subpattern) $pats))
  ($size (size-atom $intersec))
  
  (($link $a $b) $subpattern)
)
(if (== $size 0)  $subpattern (empty))
)
)
[33m--> prolog clause -->
[32m'filter-subpatterns-wout-subs'(A, B, _, C) :-
    D=E,
    findall(F,
            ( superpose(B, G),
              'return-only-pats'(G, F)
            ),
            E),
    H=I,
    reduce([A], J),
    'intersection-atom'(J, D, I),
    K=L,
    'size-atom'(H, L),
    M=A,
    reduce([_, _, _], M),
    ==(K, 0, N),
    (   N==true
    ->  C=A
    ;   empty(C)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(return-only-pats $wsub) (let ($pat $cons) $wsub $pat ) )
[33m--> prolog clause -->
[32m'return-only-pats'(A, B) :-
    C=A,
    reduce([B, _], C).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(dst_from_interval_lift_main $emin $emax $emp) (let* 

(
  ($lift (
  if (< $emax $emp) (// $emp $emax) (if (< $emp $emin ) (//  $emp $emin) 1.0)
))
($ans (abs-math (- 1 $lift )))
($norm-ans (// $ans $emp))
($capped-ans (min-atom (100.0  $norm-ans)))
)

$capped-ans

)

)
[33m--> prolog clause -->
[32mdst_from_interval_lift_main(A, B, C, D) :-
    E=F,
    <(B, C, G),
    (   G==true
    ->  //(C, B, F)
    ;   <(C, A, H),
        (   H==true
        ->  //(C, A, F)
        ;   F=1.0
        )
    ),
    I=J,
    -(1, E, K),
    'abs-math'(K, J),
    L=M,
    //(I, C, M),
    D=N,
    'min-atom'([100.0, L], N).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(iprob_iisurp $partition $db $total_count)(
    if (== $partition ()) () (
        let* (
           ( ($head $tail) (decons-atom $partition))
           ($prob (blk-prob-iisurp $head $db $total_count))
           ($dummy (iprob_iisurp $tail $db $total_count))
        ) 
             (cons-atom $prob $dummy)
    )
))
[33m--> prolog clause -->
[32miprob_iisurp(A, B, C, D) :-
    ==(A, [], E),
    (   E==true
    ->  D=[]
    ;   F=G,
        reduce([H, I], F),
        'decons-atom'(A, G),
        J=K,
        'blk-prob-iisurp'(H, B, C, K),
        L=M,
        iprob_iisurp(I, B, C, M),
        'cons-atom'(J, L, D)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(iprob-iisurp $partition $db $total_count) (
    let $products (iprob_iisurp $partition $db $total_count) (accumulator-x-iisurp $products)
))
[33m--> prolog clause -->
[32m'iprob-iisurp'(A, B, C, D) :-
    E=F,
    iprob_iisurp(A, B, C, F),
    'accumulator-x-iisurp'(E, D).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (isurp-old_iisurp $partitions $db $total_count) (
    if (== $partitions ()) () (
        let* (
            (($head $tail) (decons-atom $partitions))
             ($res (iprob-iisurp $head $db $total_count))
             ($dummy (isurp-old_iisurp $tail $db $total_count)))
        (cons-atom $res $dummy)
    )
))
[33m--> prolog clause -->
[32m'isurp-old_iisurp'(A, B, C, D) :-
    ==(A, [], E),
    (   E==true
    ->  D=[]
    ;   F=G,
        reduce([H, I], F),
        'decons-atom'(A, G),
        J=K,
        'iprob-iisurp'(H, B, C, K),
        L=M,
        'isurp-old_iisurp'(I, B, C, M),
        'cons-atom'(J, L, D)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (blk-prob-iisurp $blk $db $total_count) (
    let* (($pattern (cons-atom , $blk)) 
    ($sup (collapse (match $db $pattern $pattern)))
    ($count (size-atom $sup))
    ($prob (// $count $total_count))
    
    ) 
    
    $prob
  ))
[33m--> prolog clause -->
[32m'blk-prob-iisurp'(A, B, C, D) :-
    E=F,
    'cons-atom'(',', A, F),
    G=H,
    findall(E, match(B, E, E, E), H),
    I=J,
    'size-atom'(G, J),
    D=K,
    //(I, C, K).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(accumulator-x-iisurp $num_list) (accumulator-x-iisurp $num_list 1))
[33m--> prolog clause -->
[32m'accumulator-x-iisurp'(A, B) :-
    'accumulator-x-iisurp'(A, 1, B).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(accumulator-x-iisurp $num_list $prev_value)  (
   if (== $num_list ()) $prev_value (let ($head $tail) (decons-atom $num_list) (accumulator-x-iisurp $tail (* $head $prev_value)))
))
[33m--> prolog clause -->
[32m'accumulator-x-iisurp'(A, B, C) :-
    ==(A, [], D),
    (   D==true
    ->  C=B
    ;   E=F,
        reduce([G, H], E),
        'decons-atom'(A, F),
        *(G, B, I),
        'accumulator-x-iisurp'(H, I, C)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta runnable  -->
[36m!(import! &self ../../utils/sort)
[33m-->  prolog goal  -->[35m 
:- findall(A, 'import!'('&self', '../../utils/sort', A), _).
[33m^^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (pop $pattern) (pop () $pattern))
[33m--> prolog clause -->
[32mpop(A, B) :-
    pop([], A, B).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (pop $head $tail)(
   if (== $tail ()) (() ())
      ( let ($h $t) (decons-atom $tail)
            ( if (== $t ())
                 ($head ($h))
                 (pop (union-atom $head ($h)) $t)))))
[33m--> prolog clause -->
[32mpop(A, B, C) :-
    ==(B, [], D),
    (   D==true
    ->  C=[[], []]
    ;   E=F,
        reduce([G, H], E),
        'decons-atom'(B, F),
        ==(H, [], I),
        (   I==true
        ->  reduce([G], J),
            reduce([A, J], C)
        ;   reduce([G], K),
            'union-atom'(A, K, L),
            pop(L, H, C)
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (find_score $var)(
    let $res (collapse (match &scores ($var $score) ($var $score)))
        (if (== $res ()) Nil (let ($k $v) (car-atom $res) $v ))
))
[33m--> prolog clause -->
[32mfind_score(A, B) :-
    C=D,
    findall(E,
            ( match('&scores', [A, F], E, E),
              reduce([A, F], E)
            ),
            D),
    ==(C, [], G),
    (   G==true
    ->  B='Nil'
    ;   H=I,
        reduce([_, B], H),
        'car-atom'(C, I)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (find_max_index)(   
   let $scores (collapse (match &scores ($var $score) $score))
       (if (== $scores ()) 0 (max-atom $scores))
))
[33m--> prolog clause -->
[32mfind_max_index(A) :-
    B=C,
    findall(D, match('&scores', [_, D], D, D), C),
    ==(B, [], E),
    (   E==true
    ->  A=0
    ;   'max-atom'(B, A)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (get_space_store $space) (collapse (get-atoms $space)))
[33m--> prolog clause -->
[32mget_space_store(A, B) :-
    findall(C, 'get-atoms'(A, C), B).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (parse_elements $pat)( 
    let $res (collapse (parse_elements_helper $pat))
        (foldl-atom $res () $acc $x 
            (if (== (intersection-atom ($x) $acc) ()) (cons-atom $x $acc) $acc ))))
[33m--> prolog clause -->
[32mparse_elements(A, B) :-
    C=D,
    findall(E, parse_elements_helper(A, E), D),
    foldl([F, G, H]>>(((reduce([F], I), 'intersection-atom'(I, G, J), ==(J, [], K)), (K==true->'cons-atom'(F, G, L);L=G)), (number(L)->H is L;H=L)),
          C,
          [],
          B).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (parse_elements_helper $pat)(
    if (== (get-metatype $pat) Expression)
       (parse_elements_helper (superpose $pat))
       $pat))
[33m--> prolog clause -->
[32mparse_elements_helper(A, B) :-
    'get-metatype'(A, C),
    ==(C, 'Expression', D),
    (   D==true
    ->  superpose(A, E),
        parse_elements_helper(E, B)
    ;   B=A
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (set_score $pattern)(let $setres (collapse (set_score_helper $pattern)) (get_space_store &scores)))
[33m--> prolog clause -->
[32mset_score(A, B) :-
    true,
    findall(C, set_score_helper(A, C), _),
    get_space_store('&scores', B).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (set_score_helper $pattern)(
    let* (($elements (parse_elements $pattern))
         ($set (set_score_helper &scores (superpose $elements)))) ()
))
[33m--> prolog clause -->
[32mset_score_helper(A, []) :-
    B=C,
    parse_elements(A, C),
    true,
    superpose(B, D),
    set_score_helper('&scores', D, _).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (set_score_helper $store $element)(
    if (== Nil (find_score $element))
       (let $index (+ 1.0 (find_max_index)) (add-atom $store ($element $index))) ()
))
[33m--> prolog clause -->
[32mset_score_helper(A, B, C) :-
    find_score(B, D),
    ==('Nil', D, E),
    (   E==true
    ->  F=G,
        find_max_index(H),
        +(1.0, H, G),
        'add-atom'(A, [B, F], C)
    ;   C=[]
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (calc_score $pattern)(
    let $score_set (collapse (calc_score_helper ($pattern)))
        (foldl-atom $score_set 0 $acc $x (+ $acc $x))
))
[33m--> prolog clause -->
[32mcalc_score(A, B) :-
    C=D,
    findall(E,
            ( reduce([A], F),
              calc_score_helper(F, E)
            ),
            D),
    foldl([G, H, I]>>(+(H, G, J), (number(J)->I is J;I=J)),
          C,
          0,
          B).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (calc_score_helper $pattern)(
    let $pat (superpose $pattern)
        (if (== (get-metatype $pat) Expression)
            (calc_score_helper $pat)
            ( let $sc (find_score $pat) (if (== $sc Nil) 0 $sc)))
))
[33m--> prolog clause -->
[32mcalc_score_helper(A, B) :-
    C=D,
    superpose(A, D),
    'get-metatype'(C, E),
    ==(E, 'Expression', F),
    (   F==true
    ->  calc_score_helper(C, B)
    ;   G=H,
        find_score(C, H),
        ==(G, 'Nil', I),
        (   I==true
        ->  B=0
        ;   B=G
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (gt $p1 $p2)(
    if (== $p1 ()) False
       (if (== $p2 ()) True   
           (let* (
                    (($h1 $t1) (if (== (get-metatype $p1) Expression) (decons-atom $p1) ($p1 ())))
                    (($h2 $t2) (if (== (get-metatype $p2) Expression) (decons-atom $p2) ($p2 ())))
                    (($s1 $s2) ((calc_score $h1)(calc_score $h2)))
                ) (  if (== $s1 $s2) (gt $t1 $t2) (> $s1 $s2) )
            ))
))
[33m--> prolog clause -->
[32mgt(A, B, C) :-
    ==(A, [], D),
    (   D==true
    ->  C=false
    ;   ==(B, [], E),
        (   E==true
        ->  C=true
        ;   F=G,
            reduce([H, I], F),
            'get-metatype'(A, J),
            ==(J, 'Expression', K),
            (   K==true
            ->  'decons-atom'(A, G)
            ;   reduce([A, []], G)
            ),
            L=M,
            reduce([N, O], L),
            'get-metatype'(B, P),
            ==(P, 'Expression', Q),
            (   Q==true
            ->  'decons-atom'(B, M)
            ;   reduce([B, []], M)
            ),
            R=S,
            reduce([T, U], R),
            calc_score(H, V),
            calc_score(N, W),
            reduce([V, W], S),
            ==(T, U, X),
            (   X==true
            ->  gt(I, O, C)
            ;   >(T, U, C)
            )
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (sort_pass $pattern)(
    if (== $pattern ()) ()
       (let* (
                (($h $t) (decons-atom $pattern))
                (($h2 $t2) (if (== $t ()) (Nil ()) (decons-atom $t)))
            ) (
                if (== $h2 Nil) ($h)
                   ( if (gt $h $h2)
                        (let $tmp (sort_pass (cons-atom $h $t2)) (cons-atom $h2 $tmp))
                        (let $tmp (sort_pass $t) (cons-atom $h $tmp))
                    )
            )
       )
))
[33m--> prolog clause -->
[32msort_pass(A, B) :-
    ==(A, [], C),
    (   C==true
    ->  B=[]
    ;   D=E,
        reduce([F, G], D),
        'decons-atom'(A, E),
        H=I,
        reduce([J, K], H),
        ==(G, [], L),
        (   L==true
        ->  I=['Nil', []]
        ;   'decons-atom'(G, I)
        ),
        ==(J, 'Nil', M),
        (   M==true
        ->  reduce([F], B)
        ;   gt(F, J, N),
            (   N==true
            ->  O=P,
                'cons-atom'(F, K, Q),
                sort_pass(Q, P),
                'cons-atom'(J, O, B)
            ;   O=R,
                sort_pass(G, R),
                'cons-atom'(F, O, B)
            )
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (sort_conj $conjunct)
    (let* (
        ($pattern (get-conjuncts $conjunct))
        ($sorted (sort_conj_helper $pattern))
    )$sorted
    )
)
[33m--> prolog clause -->
[32msort_conj(A, B) :-
    C=D,
    'get-conjuncts'(A, D),
    B=E,
    sort_conj_helper(C, E).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (sort_conj_helper $pattern)(
    if (== $pattern ())
       ()
       (let* (
            ($score (set_score $pattern))
            ($passed (sort_pass $pattern))
            (($rest $last) (pop $passed))
            ($rem (sort_conj_helper $rest))
        )
        (union-atom $rem $last))
))
[33m--> prolog clause -->
[32msort_conj_helper(A, B) :-
    ==(A, [], C),
    (   C==true
    ->  B=[]
    ;   true,
        set_score(A, _),
        D=E,
        sort_pass(A, E),
        F=G,
        reduce([H, I], F),
        pop(D, G),
        J=K,
        sort_conj_helper(H, K),
        'union-atom'(J, I, B)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta runnable  -->
[36m!(import! &self ../../utils/variable-combinations)
[33m-->  prolog goal  -->[35m 
:- findall(A,
           'import!'('&self', '../../utils/variable-combinations', A),
           _).
[33m^^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (is-var-in-list $var $list) (if (== $list ()) False (let $head (car-atom $list) (if (== $var $head) True (is-var-in-list $var (cdr-atom $list))))))
[33m--> prolog clause -->
[32m'is-var-in-list'(A, B, C) :-
    ==(B, [], D),
    (   D==true
    ->  C=false
    ;   E=F,
        'car-atom'(B, F),
        ==(A, E, G),
        (   G==true
        ->  C=true
        ;   'cdr-atom'(B, H),
            'is-var-in-list'(A, H, C)
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (exist $list1 $list2) 
    (if (== $list1 ())
         False 
         (let $head (car-atom $list1) (if (is-var-in-list $head $list2) True (exist (cdr-atom $list1) $list2)))))
[33m--> prolog clause -->
[32mexist(A, B, C) :-
    ==(A, [], D),
    (   D==true
    ->  C=false
    ;   E=F,
        'car-atom'(A, F),
        'is-var-in-list'(E, B, G),
        (   G==true
        ->  C=true
        ;   'cdr-atom'(A, H),
            exist(H, B, C)
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (vars-exist $combinations $vars)
    (if (== $combinations ())
        ()
        (let* (
                ($head-comb (car-atom $combinations))
                ($tail-comb (cdr-atom $combinations))
                ($check (exist $head-comb $vars))
                ($res (if $check $head-comb Empty))
                ($rest (vars-exist $tail-comb $vars))
              )
            (cons-atom $res $rest)
        )
    )
)
[33m--> prolog clause -->
[32m'vars-exist'(A, B, C) :-
    ==(A, [], D),
    (   D==true
    ->  C=[]
    ;   E=F,
        'car-atom'(A, F),
        G=H,
        'cdr-atom'(A, H),
        I=J,
        exist(E, B, J),
        K=L,
        (   I==true
        ->  L=E
        ;   L='Empty'
        ),
        M=N,
        'vars-exist'(G, B, N),
        'cons-atom'(K, M, C)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (try-replace $vars-to-iterate $full-vars $rest-pat2 $current $results)
   (if (== $vars-to-iterate ())
       $results
       (let* (
              ($var       (car-atom $vars-to-iterate))
              ($rest-vars (cdr-atom $vars-to-iterate))
              ($so-far $results)

                            ($after-this-var
                   (combiner-all $full-vars $rest-pat2
                                 (union-atom $current ($var))
                                 $so-far)) 
              
                            ($final (try-replace $rest-vars $full-vars $rest-pat2 $current $after-this-var))
             )
         $final)))
[33m--> prolog clause -->
[32m'try-replace'(A, B, C, D, E, F) :-
    ==(A, [], G),
    (   G==true
    ->  F=E
    ;   H=I,
        'car-atom'(A, I),
        J=K,
        'cdr-atom'(A, K),
        L=E,
        M=N,
        reduce([H], O),
        'union-atom'(D, O, P),
        'combiner-all'(B, C, P, L, N),
        F=Q,
        'try-replace'(J, B, C, D, M, Q)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (combiner-all $vars $pat2 $current $results)
   (if (== $pat2 ())
       (cons-atom $current $results)
       (let* (
              ($slot      (car-atom $pat2))
              ($rest-pat2 (cdr-atom $pat2))

                            ($next_current (union-atom $current ($slot)))
              ($after-keep
                   (combiner-all $vars $rest-pat2
                                 $next_current
                                 $results))
              
                                                        ($final (try-replace $vars $vars $rest-pat2 $current $after-keep))
             )
         $final
         )))
[33m--> prolog clause -->
[32m'combiner-all'(A, B, C, D, E) :-
    ==(B, [], F),
    (   F==true
    ->  'cons-atom'(C, D, E)
    ;   G=H,
        'car-atom'(B, H),
        I=J,
        'cdr-atom'(B, J),
        K=L,
        reduce([G], M),
        'union-atom'(C, M, L),
        N=O,
        'combiner-all'(A, I, K, D, O),
        E=P,
        'try-replace'(A, A, I, C, N, P)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (combine_lists $vars1 $vars2) 
    (let* (
        ($combinations (combiner-all $vars1 $vars2 () ()))
        ($vars1-check (vars-exist $combinations $vars1))
    ) $vars1-check
    )
)
[33m--> prolog clause -->
[32mcombine_lists(A, B, C) :-
    D=E,
    'combiner-all'(A, B, [], [], E),
    C=F,
    'vars-exist'(D, A, F).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta runnable  -->
[36m!(import! &self ../../utils/surp-utils/blk-abstractness)
[33m-->  prolog goal  -->[35m 
:- findall(A,
           'import!'('&self', '../../utils/surp-utils/blk-abstractness', A),
           _).
[33m^^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (erase $pattern $var)
   (replace-var $pattern $var @eyob))
[33m--> prolog clause -->
[32merase(A, B, C) :-
    'replace-var'(A, B, '@eyob', C).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (replace-var $expr $var $replacement) 
   (collapse (replace-var-exp (superpose $expr) $var $replacement)))
[33m--> prolog clause -->
[32m'replace-var'(A, B, C, D) :-
    findall(E,
            ( superpose(A, F),
              'replace-var-exp'(F, B, C, E)
            ),
            D).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (replace-var-exp $exp $var $replacement )  
   (let* (
             (($link $tail) (decons-atom $exp))
       ($updated-tail (handle_tail $tail $var $replacement () ))
       ($ans (union-atom ($link) $updated-tail)) 
   )
   $ans ))
[33m--> prolog clause -->
[32m'replace-var-exp'(A, B, C, D) :-
    E=F,
    reduce([G, H], E),
    'decons-atom'(A, F),
    I=J,
    handle_tail(H, B, C, [], J),
    D=K,
    reduce([G], L),
    'union-atom'(L, I, K).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (handle_tail $tale $var $replacement $acc) (if (== $tale ()) $acc (let* ((($cur $nxt) (decons-atom $tale)) ($updated-cur (handle_predicate $cur $var $replacement  )) ($new-acc (union-atom $acc ($updated-cur)))) (handle_tail $nxt $var $replacement $new-acc) )) )
[33m--> prolog clause -->
[32mhandle_tail(A, B, C, D, E) :-
    ==(A, [], F),
    (   F==true
    ->  E=D
    ;   G=H,
        reduce([I, J], G),
        'decons-atom'(A, H),
        K=L,
        handle_predicate(I, B, C, L),
        M=N,
        reduce([K], O),
        'union-atom'(D, O, N),
        handle_tail(J, B, C, M, E)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(handle_predicate $predicate $var $replacement)
(let $invar (checkPat $predicate) (if $invar (replace-var-exp $predicate $var $replacement)  (if (== $predicate $var) $replacement $predicate))))
[33m--> prolog clause -->
[32mhandle_predicate(A, B, C, D) :-
    E=F,
    checkPat(A, F),
    (   E==true
    ->  'replace-var-exp'(A, B, C, D)
    ;   ==(A, B, G),
        (   G==true
        ->  D=C
        ;   D=A
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (is-var-exist $exp $var) 
   (if (== $exp ())
       False
       (let $che (var-exist-exp (car-atom $exp) $var) (if $che 
           True
           (is-var-exist (cdr-atom $exp) $var)))))
[33m--> prolog clause -->
[32m'is-var-exist'(A, B, C) :-
    ==(A, [], D),
    (   D==true
    ->  C=false
    ;   E=F,
        'car-atom'(A, G),
        'var-exist-exp'(G, B, F),
        (   E==true
        ->  C=true
        ;   'cdr-atom'(A, H),
            'is-var-exist'(H, B, C)
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (var-exist-exp $exp $var)  
   (if (checkPat $exp) 
      (let* (($tail (cdr-atom $exp)) ($ans (collapse (is-var-same (superpose $tail) $var) ) ) ($len (size-atom $ans)) ) (if (== $len 0) False True)) False))
[33m--> prolog clause -->
[32m'var-exist-exp'(A, B, C) :-
    checkPat(A, D),
    (   D==true
    ->  E=F,
        'cdr-atom'(A, F),
        G=H,
        findall(I,
                ( superpose(E, J),
                  'is-var-same'(J, B, I)
                ),
                H),
        K=L,
        'size-atom'(G, L),
        ==(K, 0, M),
        (   M==true
        ->  C=false
        ;   C=true
        )
    ;   C=false
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(is-var-same $predicate $var) (if (checkPat $predicate ) (let $tail (cdr-atom $predicate ) (is-var-same (superpose $tail) $var)) (if (== $predicate $var) True (empty))))
[33m--> prolog clause -->
[32m'is-var-same'(A, B, C) :-
    checkPat(A, D),
    (   D==true
    ->  E=F,
        'cdr-atom'(A, F),
        superpose(E, G),
        'is-var-same'(G, B, C)
    ;   ==(A, B, H),
        (   H==true
        ->  C=true
        ;   empty(C)
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (can-unify-expr $body1 $body2) 
   (let $out ( collapse (
        unify $body1 $body2 True False
    ))
    (car-atom $out))
 
 )
[33m--> prolog clause -->
[32m'can-unify-expr'(A, B, C) :-
    D=E,
    findall(F, unify(A, B, true, false, F), E),
    'car-atom'(D, C).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (validate-unification $left-body $right-body) 
   (let* 
   (
     ($indexed-right-body (replace $right-body)) 
   ) 
    (let* 
    (
        ($for (can-unify-expr $left-body $indexed-right-body)) 
        ) $for
    )
    )
)
[33m--> prolog clause -->
[32m'validate-unification'(A, B, C) :-
    D=E,
    replace(B, E),
    C=F,
    'can-unify-expr'(A, D, F).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (is-blk-syntax-more-abstract $l_pat $r_pat $var)
   (let* (
       
       ($l_has_var (is-var-exist $l_pat $var))
       ($r_has_var (is-var-exist $r_pat $var))
       
              ($both_have_var (and $l_has_var $r_has_var))
   )
   (if (not $both_have_var)
       False
       (let* (
                      ($l_body (erase $l_pat $var))
           ($r_body (erase $r_pat $var))
                     
       )
         
        (validate-unification $l_body $r_body) 
          
       )
    )
    )
)
[33m--> prolog clause -->
[32m'is-blk-syntax-more-abstract'(A, B, C, D) :-
    E=F,
    'is-var-exist'(A, C, F),
    G=H,
    'is-var-exist'(B, C, H),
    I=J,
    and(E, G, J),
    not(I, K),
    (   K==true
    ->  D=false
    ;   L=M,
        erase(A, C, M),
        N=O,
        erase(B, C, O),
        'validate-unification'(L, N, D)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (is-blk-more-abstract $l_blk $r_blk $var) 
   (let* (

            ($rps (powerset-without-empty $r_blk))  
            ($l_partitions (partitions $l_blk)) 

         
        )
         (check-partitions $l_partitions $rps $var)
))
[33m--> prolog clause -->
[32m'is-blk-more-abstract'(A, B, C, D) :-
    E=F,
    'powerset-without-empty'(B, F),
    G=H,
    partitions(A, H),
    'check-partitions'(G, E, C, D).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (check-partitions $partitions $rps $var) 
   (if (== $partitions ())
       False         (let $lp (car-atom $partitions)
         (if (check-subsets $lp $rps $var)
             True               (check-partitions (cdr-atom $partitions) $rps $var)))))
[33m--> prolog clause -->
[32m'check-partitions'(A, B, C, D) :-
    ==(A, [], E),
    (   E==true
    ->  D=false
    ;   F=G,
        'car-atom'(A, G),
        'check-subsets'(F, B, C, H),
        (   H==true
        ->  D=true
        ;   'cdr-atom'(A, I),
            'check-partitions'(I, B, C, D)
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (check-subsets $lp $subsets $var)
   (if (== $subsets ())
       False         (let $rs  (car-atom $subsets)
         (if (check-all-blocks $lp $rs $var)
             True               (check-subsets $lp (cdr-atom $subsets) $var)))))
[33m--> prolog clause -->
[32m'check-subsets'(A, B, C, D) :-
    ==(B, [], E),
    (   E==true
    ->  D=false
    ;   F=G,
        'car-atom'(B, G),
        'check-all-blocks'(A, F, C, H),
        (   H==true
        ->  D=true
        ;   'cdr-atom'(B, I),
            'check-subsets'(A, I, C, D)
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (check-all-blocks $blocks $rs $var)
   (if (== $blocks ())
       True          (let $lb (car-atom $blocks)
         (if (is-blk-syntax-more-abstract $lb $rs $var)
             (check-all-blocks (cdr-atom $blocks) $rs $var)               False))))
[33m--> prolog clause -->
[32m'check-all-blocks'(A, B, C, D) :-
    ==(A, [], E),
    (   E==true
    ->  D=true
    ;   F=G,
        'car-atom'(A, G),
        'is-blk-syntax-more-abstract'(F, B, C, H),
        (   H==true
        ->  'cdr-atom'(A, I),
            'check-all-blocks'(I, B, C, D)
        ;   D=false
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (is-membership $elem $list) (
    if (== $list ())
    False
    (let ($head $tail) (decons-atom $list)
        (if (== $head $elem)
            True
            (is-membership $elem $tail)
        ) 

    )
))
[33m--> prolog clause -->
[32m'is-membership'(A, B, C) :-
    ==(B, [], D),
    (   D==true
    ->  C=false
    ;   E=F,
        reduce([G, H], E),
        'decons-atom'(B, F),
        ==(G, A, I),
        (   I==true
        ->  C=true
        ;   'is-membership'(A, H, C)
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (merge-list $list1 $list2)  (unique-list (union-atom  $list1 $list2)))
[33m--> prolog clause -->
[32m'merge-list'(A, B, C) :-
    'union-atom'(A, B, D),
    'unique-list'(D, C).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (unique-list $list)
    (uniq $list ())
)
[33m--> prolog clause -->
[32m'unique-list'(A, B) :-
    uniq(A, [], B).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (uniq $list1  $acc)
    (if (== $list1 ())
        $acc
        (let* (
            (($head $tail) (decons-atom $list1))
        )
            (if (is-membership $head $acc)
                (uniq $tail $acc)
                (let $newAcc (union-atom  $acc ($head))
                    (uniq $tail $newAcc) 
                )
            )
        )
    )

)
[33m--> prolog clause -->
[32muniq(A, B, C) :-
    ==(A, [], D),
    (   D==true
    ->  C=B
    ;   E=F,
        reduce([G, H], E),
        'decons-atom'(A, F),
        'is-membership'(G, B, I),
        (   I==true
        ->  uniq(H, B, C)
        ;   J=K,
            reduce([G], L),
            'union-atom'(B, L, K),
            uniq(H, J, C)
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta runnable  -->
[36m!(import! &self ../../utils/remove_useless_clauses)
[33m-->  prolog goal  -->[35m 
:- findall(A,
           'import!'('&self', '../../utils/remove_useless_clauses', A),
           _).
[33m^^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (subtractions $list1 $list2)
    (if (== $list1 ())
        ()
        (let* (
                ($head1 (car-atom $list1))
                ($tail1 (cdr-atom $list1))
                ($rest (subtractions $tail1 $list2))
                )
            (if (does_exist $head1 $list2)
                $rest
                (cons-atom $head1 $rest))
        )
    )
)
[33m--> prolog clause -->
[32msubtractions(A, B, C) :-
    ==(A, [], D),
    (   D==true
    ->  C=[]
    ;   E=F,
        'car-atom'(A, F),
        G=H,
        'cdr-atom'(A, H),
        I=J,
        subtractions(G, B, J),
        does_exist(E, B, K),
        (   K==true
        ->  C=I
        ;   'cons-atom'(E, I, C)
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (filter_in_others $var $others)
   (if (== $others ())                                        ()
       (let* (

            ($head (car-atom $others)  )                             ($tail (cdr-atom $others) )                              ($filtered-head (if (== (get-metatype $head) Expression)
                                (filter_in_others $var $head)                                 (if (== (get-metatype $head) Variable)
                                    (if (== $head $var) 
                                        Pass                                           $head)
                                    $head
                                        )))                                ($filtered-tail (filter_in_others $var $tail))
       ) 
        (cons-atom $filtered-head $filtered-tail))))
[33m--> prolog clause -->
[32mfilter_in_others(A, B, C) :-
    ==(B, [], D),
    (   D==true
    ->  C=[]
    ;   E=F,
        'car-atom'(B, F),
        G=H,
        'cdr-atom'(B, H),
        I=J,
        'get-metatype'(E, K),
        ==(K, 'Expression', L),
        (   L==true
        ->  filter_in_others(A, E, J)
        ;   'get-metatype'(E, M),
            ==(M, 'Variable', N),
            (   N==true
            ->  ==(E, A, O),
                (   O==true
                ->  J='Pass'
                ;   J=E
                )
            ;   J=E
            )
        ),
        P=Q,
        filter_in_others(A, G, Q),
        'cons-atom'(I, P, C)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (filter_foreach_var $var $others)
    (if (== $others ())
        ()
        (let* (
        ($head (car-atom $others))
        ($tail (cdr-atom $others))
        (($filtered $pat) ((eval (filter_in_others $var $head)) $head))
        ($changed (replace ($filtered $pat)))
        ($uniq (unique-atom $changed))
        ($ov (if (== (size-atom $uniq) (size-atom ($filtered $pat))) $pat ()))
        ($rest (filter_foreach_var $var $tail))
    )
    (cons-atom $ov $rest)
    )
    )
)
[33m--> prolog clause -->
[32mfilter_foreach_var(A, B, C) :-
    ==(B, [], D),
    (   D==true
    ->  C=[]
    ;   E=F,
        'car-atom'(B, F),
        G=H,
        'cdr-atom'(B, H),
        I=J,
        reduce([K, L], I),
        eval([filter_in_others, A, E], M),
        reduce([M, E], J),
        N=O,
        reduce([K, L], P),
        replace(P, O),
        Q=R,
        'unique-atom'(N, R),
        S=T,
        'size-atom'(Q, U),
        reduce([K, L], V),
        'size-atom'(V, W),
        ==(U, W, X),
        (   X==true
        ->  T=L
        ;   T=[]
        ),
        Y=Z,
        filter_foreach_var(A, G, Z),
        'cons-atom'(S, Y, C)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (fold $unfiltered $acc)
    (if (== $unfiltered ())
        $acc
        (let*(
                ($head (car-atom $unfiltered))
                ($res (if (== $head ()) 
                            (fold (cdr-atom $unfiltered) $acc) 
                            (fold (cdr-atom $unfiltered) (union-atom $acc ($head)))))
                )
                $res
            )
    )
)
[33m--> prolog clause -->
[32mfold(A, B, C) :-
    ==(A, [], D),
    (   D==true
    ->  C=B
    ;   E=F,
        'car-atom'(A, F),
        C=G,
        ==(E, [], H),
        (   H==true
        ->  'cdr-atom'(A, I),
            fold(I, B, G)
        ;   'cdr-atom'(A, J),
            reduce([E], K),
            'union-atom'(B, K, L),
            fold(J, L, G)
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (remove_Abstract_clauses_helper $pattern $patternog)
    (if (== $pattern ())
        ()
        (let* (
        ($head (car-atom $pattern))
        ($tail (cdr-atom $pattern))
        ($checked_clause (check_others $head $patternog))
        ($rest (remove_Abstract_clauses_helper $tail $patternog))
        ($final (cons-atom $checked_clause $rest))
        )
        $final
        )
    )
)
[33m--> prolog clause -->
[32mremove_Abstract_clauses_helper(A, B, C) :-
    ==(A, [], D),
    (   D==true
    ->  C=[]
    ;   E=F,
        'car-atom'(A, F),
        G=H,
        'cdr-atom'(A, H),
        I=J,
        check_others(E, B, J),
        K=L,
        remove_Abstract_clauses_helper(G, B, L),
        C=M,
        'cons-atom'(I, K, M)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (remove_Abstract_clauses $pattern)
    (let*(
        ($unfolded (remove_Abstract_clauses_helper $pattern $pattern))
        ($final (fold $unfolded ()))
        )
        $final
    )
)
[33m--> prolog clause -->
[32mremove_Abstract_clauses(A, B) :-
    C=D,
    remove_Abstract_clauses_helper(A, A, D),
    B=E,
    fold(C, [], E).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (clause_others_check $clause $pattern)
    (let*(
        ($others (eval (subtractions $pattern ($clause))))
        ($res (is_more_abstract_for_each_var $clause $others))
        )
        $res
    )
)
[33m--> prolog clause -->
[32mclause_others_check(A, B, C) :-
    D=E,
    eval([subtractions, B, [A]], E),
    C=F,
    is_more_abstract_for_each_var(A, D, F).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (check_others $clause $pattern)
     (let $res (clause_others_check $clause $pattern) (if (== $res False) $clause ()))
)
[33m--> prolog clause -->
[32mcheck_others(A, B, C) :-
    D=E,
    clause_others_check(A, B, E),
    ==(D, false, F),
    (   F==true
    ->  C=A
    ;   C=[]
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (is_more_abstract_for_each_var $clause $others)
    (let*
        (
            ($vars (get_variables_for_tree $clause))
            ($result (is_more_abstractn $vars $others))
            ($trace (if (== $result False) Pass (collect_filtered_per_var $vars $others)))
            ($isAbstractForeachVar (checker $trace $clause))
        )
        $isAbstractForeachVar
    )
)
[33m--> prolog clause -->
[32mis_more_abstract_for_each_var(A, B, C) :-
    D=E,
    get_variables_for_tree(A, E),
    F=G,
    is_more_abstractn(D, B, G),
    H=I,
    ==(F, false, J),
    (   J==true
    ->  I='Pass'
    ;   collect_filtered_per_var(D, B, I)
    ),
    C=K,
    checker(H, A, K).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (checker $trace $clause)
    (if (== $trace ())
        True
        (if (== $trace Pass)
            False
            (let*(
                
                (($headvar $bool $headov) (car-atom $trace))
                
                (($tail) (cdr-atom $trace))
                ($fold (fold $headov ()))
                ($isAbstract (all_of $headvar $fold $clause))
                ($rem (if (== $isAbstract False) False (checker $tail $clause)))
            )$rem)
        )
    )
)
[33m--> prolog clause -->
[32mchecker(A, B, C) :-
    ==(A, [], D),
    (   D==true
    ->  C=true
    ;   ==(A, 'Pass', E),
        (   E==true
        ->  C=false
        ;   F=G,
            reduce([H, _, I], F),
            'car-atom'(A, G),
            J=K,
            reduce([L], J),
            'cdr-atom'(A, K),
            M=N,
            fold(I, [], N),
            O=P,
            all_of(H, M, B, P),
            C=Q,
            ==(O, false, R),
            (   R==true
            ->  Q=false
            ;   checker(L, B, Q)
            )
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (all_of $var $ov $clause)
    (if (== $ov ())
        True
        (let*(
            ($head (car-atom $ov))
            ($isAbstract (is-blk-syntax-more-abstract ($clause) ($head) $var))
            ($result (if (== $isAbstract False)
                        False
                        (all_of $var (cdr-atom $ov) $clause)
                        ))
        )$result
        )
    )
)
[33m--> prolog clause -->
[32mall_of(A, B, C, D) :-
    ==(B, [], E),
    (   E==true
    ->  D=true
    ;   F=G,
        'car-atom'(B, G),
        H=I,
        reduce([C], J),
        reduce([F], K),
        'is-blk-syntax-more-abstract'(J, K, A, I),
        D=L,
        ==(H, false, M),
        (   M==true
        ->  L=false
        ;   'cdr-atom'(B, N),
            all_of(A, N, C, L)
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (is_more_abstractn $vars $others)
      (if (== $vars ())
          True
          (let* (
              ($head (car-atom $vars))
              (($isMore $filtered $var) (is_more_abstract_for_var $head $others))
              ($next (if (== $isMore False)
                        False
                        (is_more_abstractn (cdr-atom $vars) $others)))
          )
          $next)))
[33m--> prolog clause -->
[32mis_more_abstractn(A, B, C) :-
    ==(A, [], D),
    (   D==true
    ->  C=true
    ;   E=F,
        'car-atom'(A, F),
        G=H,
        reduce([I, _, _], G),
        is_more_abstract_for_var(E, B, H),
        C=J,
        ==(I, false, K),
        (   K==true
        ->  J=false
        ;   'cdr-atom'(A, L),
            is_more_abstractn(L, B, J)
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (collect_filtered_per_var $vars $others)
  (if (== $vars ())
      ()
      (let* (
          ($head (car-atom $vars))
          (($isMore $filtered $var) (is_more_abstract_for_var $head $others))
          ($rest (collect_filtered_per_var (cdr-atom $vars) $others))
      )
      (($var $isMore $filtered) $rest))))
[33m--> prolog clause -->
[32mcollect_filtered_per_var(A, B, C) :-
    ==(A, [], D),
    (   D==true
    ->  C=[]
    ;   E=F,
        'car-atom'(A, F),
        G=H,
        reduce([I, J, K], G),
        is_more_abstract_for_var(E, B, H),
        L=M,
        'cdr-atom'(A, N),
        collect_filtered_per_var(N, B, M),
        reduce([K, I, J], O),
        reduce([O, L], C)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (is_more_abstract_for_var $var $others)
    (let* (
        ($filtered (if (== $others ()) (()) (filter_foreach_var $var $others)))
        ($isMoreAbstract (if (== (eval (unique-atom $filtered)) (())) False True))
    )
    ($isMoreAbstract $filtered $var)
    )
)
[33m--> prolog clause -->
[32mis_more_abstract_for_var(A, B, C) :-
    D=E,
    ==(B, [], F),
    (   F==true
    ->  E=[[]]
    ;   filter_foreach_var(A, B, E)
    ),
    G=H,
    eval(['unique-atom', D], I),
    ==(I, [[]], J),
    (   J==true
    ->  H=false
    ;   H=true
    ),
    reduce([G, D, A], C).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (constant_clause_check $clause)
     (let*(
        ($vars (get_variables_for_tree $clause))
        ($res (if (== $vars ()) () $clause))
        )$res )
)
[33m--> prolog clause -->
[32mconstant_clause_check(A, B) :-
    C=D,
    get_variables_for_tree(A, D),
    B=E,
    ==(C, [], F),
    (   F==true
    ->  E=[]
    ;   E=A
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (check_constant $pattern)
   (if (== $pattern ())
       ()
       (let* (
        ($clause (car-atom $pattern))
        ($tail (cdr-atom $pattern))
        ($res (constant_clause_check $clause))
        ($rest (check_constant $tail))
       )
        (cons-atom $res $rest)
       )
   )
)
[33m--> prolog clause -->
[32mcheck_constant(A, B) :-
    ==(A, [], C),
    (   C==true
    ->  B=[]
    ;   D=E,
        'car-atom'(A, E),
        F=G,
        'cdr-atom'(A, G),
        H=I,
        constant_clause_check(D, I),
        J=K,
        check_constant(F, K),
        'cons-atom'(H, J, B)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (remove_constant_clauses $pattern)
    (let* (
        ($unfolded (check_constant $pattern))
        ($final (fold $unfolded ()))
    )
    $final)
)
[33m--> prolog clause -->
[32mremove_constant_clauses(A, B) :-
    C=D,
    check_constant(A, D),
    B=E,
    fold(C, [], E).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (is_clause_in_pat $clause $pattern) 
    (if (== $pattern ())
        False
        (let* (
            ($head (car-atom $pattern))
            ($tail (cdr-atom $pattern))
            ($headCanContinue (== (get-metatype $head) Expression))
            ($weHaveGot (== $clause $head))
            )
            (if $weHaveGot
                True
                (if $headCanContinue
                    (or (is_clause_in_pat $clause $head) (is_clause_in_pat $clause $tail))
                    (is_clause_in_pat $clause $tail)
                )
            )
        )
    )
)
[33m--> prolog clause -->
[32mis_clause_in_pat(A, B, C) :-
    ==(B, [], D),
    (   D==true
    ->  C=false
    ;   E=F,
        'car-atom'(B, F),
        G=H,
        'cdr-atom'(B, H),
        I=J,
        'get-metatype'(E, K),
        ==(K, 'Expression', J),
        L=M,
        ==(A, E, M),
        (   L==true
        ->  C=true
        ;   I==true
        ->  is_clause_in_pat(A, E, N),
            is_clause_in_pat(A, G, O),
            or(N, O, C)
        ;   is_clause_in_pat(A, G, C)
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (is_pat_in_otherpat $clause $others) 
  (if (== $others ())
        False
        (let*(
            
            ($head (car-atom $others)) 
            ($isinpat (is_clause_in_pat $clause $head))
            ($result (if (== $isinpat True)
                True
                (is_pat_in_otherpat $clause (cdr-atom $others))
            ))
        )$result
        )
    )
)
[33m--> prolog clause -->
[32mis_pat_in_otherpat(A, B, C) :-
    ==(B, [], D),
    (   D==true
    ->  C=false
    ;   E=F,
        'car-atom'(B, F),
        G=H,
        is_clause_in_pat(A, E, H),
        C=I,
        ==(G, true, J),
        (   J==true
        ->  I=true
        ;   'cdr-atom'(B, K),
            is_pat_in_otherpat(A, K, I)
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (clause_others_check_for_subtree $clause $pattern)
    (let*(   
        ($others (eval (subtractions $pattern ($clause))))  
        ($res (is_pat_in_otherpat $clause $others))
        
        )
        (is_pat_in_otherpat $clause $others)
    )
)
[33m--> prolog clause -->
[32mclause_others_check_for_subtree(A, B, C) :-
    D=E,
    eval([subtractions, B, [A]], E),
    true,
    is_pat_in_otherpat(A, D, _),
    is_pat_in_otherpat(A, D, C).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (check_res $pattern $patternog)
   (if (== $pattern ())
       ()
       (let* (
        ($clause (car-atom $pattern))
        ($tail (cdr-atom $pattern))
        ($check (clause_others_check_for_subtree $clause $patternog))
        ($res (if (== $check False) $clause ()))
        ($rest (check_res $tail $patternog))
       )
        (cons-atom $res $rest)
       )
   )
)
[33m--> prolog clause -->
[32mcheck_res(A, B, C) :-
    ==(A, [], D),
    (   D==true
    ->  C=[]
    ;   E=F,
        'car-atom'(A, F),
        G=H,
        'cdr-atom'(A, H),
        I=J,
        clause_others_check_for_subtree(E, B, J),
        K=L,
        ==(I, false, M),
        (   M==true
        ->  L=E
        ;   L=[]
        ),
        N=O,
        check_res(G, B, O),
        'cons-atom'(K, N, C)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (remove_redundant_subclause $pattern)
    (let*(
        ($unfolded (check_res $pattern $pattern))
        ($final (fold $unfolded ()))
        )
        $final
    )
)
[33m--> prolog clause -->
[32mremove_redundant_subclause(A, B) :-
    C=D,
    check_res(A, A, D),
    B=E,
    fold(C, [], E).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (remove_useless_clauses $pattern)
    (let*(
        ($constant_removed (remove_constant_clauses $pattern))
        ($subtree_removed (remove_redundant_subclause $constant_removed))
        ($abstract_removed (remove_Abstract_clauses $subtree_removed))

    )
    $abstract_removed
    )
)
[33m--> prolog clause -->
[32mremove_useless_clauses(A, B) :-
    C=D,
    remove_constant_clauses(A, D),
    E=F,
    remove_redundant_subclause(C, F),
    B=G,
    remove_Abstract_clauses(E, G).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta runnable  -->
[36m!(import! &self ../../utils/surp-utils/eq-prob-petta)
[33m-->  prolog goal  -->[35m 
:- findall(A,
           'import!'('&self', '../../utils/surp-utils/eq-prob-petta', A),
           _).
[33m^^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(connected-subpatterns-with-var $partition $var)
    (rmvPar (process-patterns-recursive $partition $var))
)
[33m--> prolog clause -->
[32m'connected-subpatterns-with-var'(A, B, C) :-
    'process-patterns-recursive'(A, B, D),
    rmvPar(D, C).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(process-patterns-recursive $partition $var)
    (if (== $partition ())
        ()
        (if (== (get-metatype $partition) Expression)
            (let $head (car-atom $partition)
                (let $tail (cdr-atom $partition)
                    (let $head_result (process-pattern $head $var)
                        (let $tail_result (process-patterns-recursive $tail $var)
                            (if (== $head_result ())
                                $tail_result
                                (if (== $tail_result ())
                                    (cons-atom $head_result ())
                                    (cons-atom $head_result $tail_result)
                                )
                            )
                        )
                    )
                )
            )
            (let $result (process-pattern $partition $var)
                (if (== $result ())
                    ()
                    (cons-atom $result ())
                )
            )
        )
    )
)
[33m--> prolog clause -->
[32m'process-patterns-recursive'(A, B, C) :-
    ==(A, [], D),
    (   D==true
    ->  C=[]
    ;   'get-metatype'(A, E),
        ==(E, 'Expression', F),
        (   F==true
        ->  G=H,
            'car-atom'(A, H),
            I=J,
            'cdr-atom'(A, J),
            K=L,
            'process-pattern'(G, B, L),
            M=N,
            'process-patterns-recursive'(I, B, N),
            ==(K, [], O),
            (   O==true
            ->  C=M
            ;   ==(M, [], P),
                (   P==true
                ->  'cons-atom'(K, [], C)
                ;   'cons-atom'(K, M, C)
                )
            )
        ;   Q=R,
            'process-pattern'(A, B, R),
            ==(Q, [], S),
            (   S==true
            ->  C=[]
            ;   'cons-atom'(Q, [], C)
            )
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(process-pattern $pattern $var)
    (let $is_pat (checkPat $pattern)
        (if $is_pat
                        (let*
                (
                    ($exp (if (== (size-atom $pattern) 1) (car-atom $pattern) $pattern))
                    ($vars (cdr-atom $exp))
                    ($is_connected (has-common-element $var $vars))
                )
                (if $is_connected $pattern () )
            )
                        (let $result (check-pattern-recursive $pattern $var)
                (if $result $pattern () )
            )
        )
    )
)
[33m--> prolog clause -->
[32m'process-pattern'(A, B, C) :-
    D=E,
    checkPat(A, E),
    (   D==true
    ->  F=G,
        'size-atom'(A, H),
        ==(H, 1, I),
        (   I==true
        ->  'car-atom'(A, G)
        ;   G=A
        ),
        J=K,
        'cdr-atom'(F, K),
        L=M,
        'has-common-element'(B, J, M),
        (   L==true
        ->  C=A
        ;   C=[]
        )
    ;   N=O,
        'check-pattern-recursive'(A, B, O),
        (   N==true
        ->  C=A
        ;   C=[]
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(has-common-element $list1 $list2)
    (if (== $list1 ())
        False
        (if (== (get-metatype $list1) Expression)
            (let $head (car-atom $list1)
                (let $tail (cdr-atom $list1)
                    (if (element-in-list $head $list2)
                        True
                        (has-common-element $tail $list2)
                    )
                )
            )
            (element-in-list $list1 $list2)
        )
    )
)
[33m--> prolog clause -->
[32m'has-common-element'(A, B, C) :-
    ==(A, [], D),
    (   D==true
    ->  C=false
    ;   'get-metatype'(A, E),
        ==(E, 'Expression', F),
        (   F==true
        ->  G=H,
            'car-atom'(A, H),
            I=J,
            'cdr-atom'(A, J),
            'element-in-list'(G, B, K),
            (   K==true
            ->  C=true
            ;   'has-common-element'(I, B, C)
            )
        ;   'element-in-list'(A, B, C)
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(element-in-list $elem $list)
    (if (== $list ())
        False
        (if (== (get-metatype $list) Expression)
            (let* 
                (
                    (($head $tail) (decons-atom $list))
                    ($headType (get-metatype $head))
                    ($is_equal (if (== $headType Expression) (element-in-list $elem $head) (== $elem $head)))
                )
                (if (== $is_equal True)
                    True
                    (element-in-list $elem $tail)
                )
            )
            (== $elem $list)
        )
    )
)
[33m--> prolog clause -->
[32m'element-in-list'(A, B, C) :-
    ==(B, [], D),
    (   D==true
    ->  C=false
    ;   'get-metatype'(B, E),
        ==(E, 'Expression', F),
        (   F==true
        ->  G=H,
            reduce([I, J], G),
            'decons-atom'(B, H),
            K=L,
            'get-metatype'(I, L),
            M=N,
            ==(K, 'Expression', O),
            (   O==true
            ->  'element-in-list'(A, I, N)
            ;   ==(A, I, N)
            ),
            ==(M, true, P),
            (   P==true
            ->  C=true
            ;   'element-in-list'(A, J, C)
            )
        ;   ==(A, B, C)
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(check-pattern-recursive $pattern $var)
    (if (== $pattern ())
        False
        (if (== (get-metatype $pattern) Expression)
            (let $head (car-atom $pattern)
                (let $tail (cdr-atom $pattern)
                    (let $head_check (process-pattern $head $var)
                        (if (not (== $head_check ()))
                            True
                            (check-pattern-recursive $tail $var)
                        )
                    )
                )
            )
            False
        )
    )
)
[33m--> prolog clause -->
[32m'check-pattern-recursive'(A, B, C) :-
    ==(A, [], D),
    (   D==true
    ->  C=false
    ;   'get-metatype'(A, E),
        ==(E, 'Expression', F),
        (   F==true
        ->  G=H,
            'car-atom'(A, H),
            I=J,
            'cdr-atom'(A, J),
            K=L,
            'process-pattern'(G, B, L),
            ==(K, [], M),
            not(M, N),
            (   N==true
            ->  C=true
            ;   'check-pattern-recursive'(I, B, C)
            )
        ;   C=false
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(rmvPar $x) 
    (if (== $x ()) 
        (empty) 
        $x
    )
)
[33m--> prolog clause -->
[32mrmvPar(A, B) :-
    ==(A, [], C),
    (   C==true
    ->  empty(B)
    ;   B=A
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (extract $exp $var)  (let $che (var-exist-exp $exp $var)  (
    if $che 
    $exp
    (empty)
    
)))
[33m--> prolog clause -->
[32mextract(A, B, C) :-
    D=E,
    'var-exist-exp'(A, B, E),
    (   D==true
    ->  C=A
    ;   empty(C)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (sort-by-abstraction $patterns $var)
    (if (== $patterns ())
        ()
        (if (== (cdr-atom $patterns) ())
            $patterns              (let* (
                ($pivot (car-atom $patterns))
                ($rest (cdr-atom $patterns))

                ($more-abstract (filter-more-abstract $rest $pivot $var))
                ($less-abstract (filter-less-abstract $rest $pivot $var))
        

                ($sorted-less (sort-by-abstraction $less-abstract $var))
                ($sorted-more (sort-by-abstraction $more-abstract $var))
            )
            (concat-atom $sorted-more (cons-atom $pivot $sorted-less))))))
[33m--> prolog clause -->
[32m'sort-by-abstraction'(A, B, C) :-
    ==(A, [], D),
    (   D==true
    ->  C=[]
    ;   'cdr-atom'(A, E),
        ==(E, [], F),
        (   F==true
        ->  C=A
        ;   G=H,
            'car-atom'(A, H),
            I=J,
            'cdr-atom'(A, J),
            K=L,
            'filter-more-abstract'(I, G, B, L),
            M=N,
            'filter-less-abstract'(I, G, B, N),
            O=P,
            'sort-by-abstraction'(M, B, P),
            Q=R,
            'sort-by-abstraction'(K, B, R),
            'cons-atom'(G, O, S),
            'concat-atom'(Q, S, C)
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (filter-more-abstract $patterns $pivot $var)
    (if (== $patterns ())
        ()
        (let* (
            ($head (car-atom $patterns))
            ($is-head-abstract (is-blk-more-abstract $head $pivot $var))
            ($copyHead (car-atom $patterns))
            ($copyHead (car-atom $patterns))
            ($tail (cdr-atom $patterns))
            ($rest-filtered (filter-more-abstract $tail $pivot $var))
        )
        (if (is-blk-more-abstract $head $pivot $var)
            (cons-atom $copyHead $rest-filtered)
            $rest-filtered))))
[33m--> prolog clause -->
[32m'filter-more-abstract'(A, B, C, D) :-
    ==(A, [], E),
    (   E==true
    ->  D=[]
    ;   F=G,
        'car-atom'(A, G),
        true,
        'is-blk-more-abstract'(F, B, C, _),
        H=I,
        'car-atom'(A, I),
        H=J,
        'car-atom'(A, J),
        K=L,
        'cdr-atom'(A, L),
        M=N,
        'filter-more-abstract'(K, B, C, N),
        'is-blk-more-abstract'(F, B, C, O),
        (   O==true
        ->  'cons-atom'(H, M, D)
        ;   D=M
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (filter-less-abstract $patterns $pivot $var)
    (if (== $patterns ())
        ()
        (let* (

            ($head (car-atom $patterns))
            ($copyHead (car-atom $patterns))
            ($tail (cdr-atom $patterns))
            ($rest-filtered (filter-less-abstract $tail $pivot $var))
        )
        (if (is-blk-more-abstract $head $pivot $var)
            $rest-filtered
            (cons-atom $copyHead $rest-filtered)))))
[33m--> prolog clause -->
[32m'filter-less-abstract'(A, B, C, D) :-
    ==(A, [], E),
    (   E==true
    ->  D=[]
    ;   F=G,
        'car-atom'(A, G),
        H=I,
        'car-atom'(A, I),
        J=K,
        'cdr-atom'(A, K),
        L=M,
        'filter-less-abstract'(J, B, C, M),
        'is-blk-more-abstract'(F, B, C, N),
        (   N==true
        ->  D=L
        ;   'cons-atom'(H, L, D)
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (eq-prob $partition $pattern $db)
    (let $joint-vars (joint-variables $pattern $partition)
        (calculate-prob-for-vars $joint-vars $partition $db 1.0)))
[33m--> prolog clause -->
[32m'eq-prob'(A, B, C, D) :-
    E=F,
    'joint-variables'(B, A, F),
    'calculate-prob-for-vars'(E, A, C, 1.0, D).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (calculate-prob-for-vars $vars $partition $db $p)
    (if (== $vars ())
        $p
        (let* (
            ($top (car-atom $vars) )
            ($var-partition (connected-subpatterns-with-var $partition $top))
            ($sorted-partition (sort-by-abstraction $var-partition $top))
            ($new-p (process-blocks $sorted-partition $top $db $p 1))
            
        )
        (calculate-prob-for-vars (cdr-atom $vars) $partition $db $new-p))))
[33m--> prolog clause -->
[32m'calculate-prob-for-vars'(A, B, C, D, E) :-
    ==(A, [], F),
    (   F==true
    ->  E=D
    ;   G=H,
        'car-atom'(A, H),
        I=J,
        'connected-subpatterns-with-var'(B, G, J),
        K=L,
        'sort-by-abstraction'(I, G, L),
        M=N,
        'process-blocks'(K, G, C, D, 1, N),
        'cdr-atom'(A, O),
        'calculate-prob-for-vars'(O, B, C, M, E)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (process-blocks $sorted-partition $var $db $p $j)
    (let $partition-size (size-atom $sorted-partition)
        (if (>= $j $partition-size)
            $p
            (let* (
                ($j-blk (index-atom $sorted-partition $j))
                ($i (find-most-specialized-abstract $sorted-partition $j-blk $var (- $j 1)))
                
                ($c (if (>= $i 0)
                        (let $i-blk (index-atom $sorted-partition $i)
                            (value-count $i-blk $var $db))
                        (let $U (collapse (get-atoms $db)) (size-atom $U))))  
                ($j-blk-count (value-count $j-blk $var $db))
                
                ($new-p (/ $p $c))
            )
            (process-blocks $sorted-partition $var $db $new-p (+ $j 1))))))
[33m--> prolog clause -->
[32m'process-blocks'(A, B, C, D, E, F) :-
    G=H,
    'size-atom'(A, H),
    >=(E, G, I),
    (   I==true
    ->  F=D
    ;   J=K,
        'index-atom'(A, E, K),
        L=M,
        -(E, 1, N),
        'find-most-specialized-abstract'(A,
                                         J,
                                         B,
                                         N,
                                         M),
        O=P,
        >=(L, 0, Q),
        (   Q==true
        ->  R=S,
            'index-atom'(A, L, S),
            'value-count'(R, B, C, P)
        ;   T=U,
            findall(V, 'get-atoms'(C, V), U),
            'size-atom'(T, P)
        ),
        true,
        'value-count'(J, B, C, _),
        W=X,
        /(D, O, X),
        +(E, 1, Y),
        'process-blocks'(A, B, C, W, Y, F)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (value-count $blk $var $db) 
    (let $conj-blk (union-atom (,) $blk) (let*
     (
        
        ($match-values (collapse (match $db $conj-blk $var)) )
        
        ($ground-value (unique-atom $match-values))
     
     ) (size-atom $ground-value))))
[33m--> prolog clause -->
[32m'value-count'(A, B, C, D) :-
    E=F,
    'union-atom'([','], A, F),
    G=H,
    findall(B, match(C, E, B, B), H),
    I=J,
    'unique-atom'(G, J),
    'size-atom'(I, D).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (find-most-specialized-abstract $partition $j-blk $var $i)
    (if (< $i 0)
        -1          (let $i-blk (index-atom $partition $i)
            (if (is-blk-more-abstract $i-blk $j-blk $var)
                $i                  (find-most-specialized-abstract $partition $j-blk $var (- $i 1))))))
[33m--> prolog clause -->
[32m'find-most-specialized-abstract'(A, B, C, D, E) :-
    <(D, 0, F),
    (   F==true
    ->  E= -1
    ;   G=H,
        'index-atom'(A, D, H),
        'is-blk-more-abstract'(G, B, C, I),
        (   I==true
        ->  E=D
        ;   -(D, 1, J),
            'find-most-specialized-abstract'(A,
                                             B,
                                             C,
                                             J,
                                             E)
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m( = (variable-extractor $head $tail $answer) 
    (if (== $tail ()) 
        (if (== (get-metatype $head) Variable)
            (union-atom $answer ($head))
            (if (== (get-metatype $head) Expression)
                (variable-extractor (car-atom $head) (cdr-atom $head) $answer )    
                $answer
            ) 
        )
        (if (== (get-metatype $head) Variable)
            (variable-extractor (car-atom $tail) (cdr-atom $tail) ( union-atom $answer ($head) ) )
            (if (== (get-metatype $head) Expression)
                (let* 
                    (                        ($var1 (variable-extractor (car-atom $head) (cdr-atom $head) () ) )
                        ($var2 (variable-extractor (car-atom $tail) (cdr-atom $tail) () ) )
                    )
                                        (let $first_unity (union-atom $answer $var1) (union-atom $first_unity $var2) )
                )
                (variable-extractor (car-atom $tail) (cdr-atom $tail) $answer )          
            )
        )
    )
)
[33m--> prolog clause -->
[32m'variable-extractor'(A, B, C, D) :-
    ==(B, [], E),
    (   E==true
    ->  'get-metatype'(A, F),
        ==(F, 'Variable', G),
        (   G==true
        ->  reduce([A], H),
            'union-atom'(C, H, D)
        ;   'get-metatype'(A, I),
            ==(I, 'Expression', J),
            (   J==true
            ->  'car-atom'(A, K),
                'cdr-atom'(A, L),
                'variable-extractor'(K, L, C, D)
            ;   D=C
            )
        )
    ;   'get-metatype'(A, M),
        ==(M, 'Variable', N),
        (   N==true
        ->  'car-atom'(B, O),
            'cdr-atom'(B, P),
            reduce([A], Q),
            'union-atom'(C, Q, R),
            'variable-extractor'(O, P, R, D)
        ;   'get-metatype'(A, S),
            ==(S, 'Expression', T),
            (   T==true
            ->  U=V,
                'car-atom'(A, W),
                'cdr-atom'(A, X),
                'variable-extractor'(W, X, [], V),
                Y=Z,
                'car-atom'(B, A1),
                'cdr-atom'(B, B1),
                'variable-extractor'(A1, B1, [], Z),
                C1=D1,
                'union-atom'(C, U, D1),
                'union-atom'(C1, Y, D)
            ;   'car-atom'(B, E1),
                'cdr-atom'(B, F1),
                'variable-extractor'(E1, F1, C, D)
            )
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m( = (get-var $var) (unique-atom (variable-extractor (car-atom $var) (cdr-atom $var) () )) )
[33m--> prolog clause -->
[32m'get-var'(A, B) :-
    'car-atom'(A, C),
    'cdr-atom'(A, D),
    'variable-extractor'(C, D, [], E),
    'unique-atom'(E, B).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (joint-vars-helper $partition $uniqueVars)
   (if (== $uniqueVars ())
       ()
       (let* ( 
          ($joint-var-head (retJointvar $partition (car-atom $uniqueVars)))
          ($joint-vars-tail (joint-vars-helper $partition (cdr-atom $uniqueVars)))
        )
        (cons-atom 
           $joint-var-head 
           $joint-vars-tail)
       )
   )
)
[33m--> prolog clause -->
[32m'joint-vars-helper'(A, B, C) :-
    ==(B, [], D),
    (   D==true
    ->  C=[]
    ;   E=F,
        'car-atom'(B, G),
        retJointvar(A, G, F),
        H=I,
        'cdr-atom'(B, J),
        'joint-vars-helper'(A, J, I),
        'cons-atom'(E, H, C)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (retJointvar-helper $partition $var)
   (if (== $partition ())
       ()
       (let* (
              ($jointvar-head (retJointPat (car-atom $partition) $var))
              ($jointvar-tail (retJointvar-helper (cdr-atom $partition) $var))
            )
         (cons-atom
             $jointvar-head
             $jointvar-tail)
       )
   )
)
[33m--> prolog clause -->
[32m'retJointvar-helper'(A, B, C) :-
    ==(A, [], D),
    (   D==true
    ->  C=[]
    ;   E=F,
        'car-atom'(A, G),
        retJointPat(G, B, F),
        H=I,
        'cdr-atom'(A, J),
        'retJointvar-helper'(J, B, I),
        'cons-atom'(E, H, C)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (retJointvar $partition $var) 
   (let $retPats (retJointvar-helper $partition $var)
       (if (> (size-atom $retPats) 1)  
           $var 
           ()
       )
   )
)
[33m--> prolog clause -->
[32mretJointvar(A, B, C) :-
    D=E,
    'retJointvar-helper'(A, B, E),
    'size-atom'(D, F),
    >(F, 1, G),
    (   G==true
    ->  C=B
    ;   C=[]
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (retJointPat-helper $block $var)
   (if (== $block ())
       ()
       (let* (
              ($jointpat-head (retjointSubPat (car-atom $block) $var))
              ($jointpat-tail (retJointPat-helper (cdr-atom $block) $var))
            )
         (cons-atom
             $jointpat-head
             $jointpat-tail)
       )
   )
)
[33m--> prolog clause -->
[32m'retJointPat-helper'(A, B, C) :-
    ==(A, [], D),
    (   D==true
    ->  C=[]
    ;   E=F,
        'car-atom'(A, G),
        retjointSubPat(G, B, F),
        H=I,
        'cdr-atom'(A, J),
        'retJointPat-helper'(J, B, I),
        'cons-atom'(E, H, C)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (retJointPat $block $var)  
   (let $blo (retJointPat-helper $block $var)
       (if (> (size-atom $blo) 0) 
           $block 
           ()
       )
   )
)
[33m--> prolog clause -->
[32mretJointPat(A, B, C) :-
    D=E,
    'retJointPat-helper'(A, B, E),
    'size-atom'(D, F),
    >(F, 0, G),
    (   G==true
    ->  C=A
    ;   C=[]
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (retjointSubPat-helper $tail $var)
   (if (== $tail ())
       ()
       (let* (
              ($subpat-head (checkSubInter (car-atom $tail) $var))
              ($subpat-tail (retjointSubPat-helper (cdr-atom $tail) $var))
            )
         (cons-atom
             $subpat-head
             $subpat-tail)
       )
   )
)
[33m--> prolog clause -->
[32m'retjointSubPat-helper'(A, B, C) :-
    ==(A, [], D),
    (   D==true
    ->  C=[]
    ;   E=F,
        'car-atom'(A, G),
        checkSubInter(G, B, F),
        H=I,
        'cdr-atom'(A, J),
        'retjointSubPat-helper'(J, B, I),
        'cons-atom'(E, H, C)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (retjointSubPat $subpat $var) 
   (let* (
           ($tail (cdr-atom $subpat)) 
           ($JoinedVars (retjointSubPat-helper $tail $var))
         ) 
       (if (== (size-atom $JoinedVars) 0) 
           () 
           $subpat
       )
   )
)
[33m--> prolog clause -->
[32mretjointSubPat(A, B, C) :-
    D=E,
    'cdr-atom'(A, E),
    F=G,
    'retjointSubPat-helper'(D, B, G),
    'size-atom'(F, H),
    ==(H, 0, I),
    (   I==true
    ->  C=[]
    ;   C=A
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(checkSubInter $part $var) 
    (let $invar (checkPat $part) 
        (if $invar (retjointSubPat $part $var) 
            (if (and (== (get-metatype $part) Variable) (== $var $part)) 
                $part 
                ()
            ) 
        )
    )
)
[33m--> prolog clause -->
[32mcheckSubInter(A, B, C) :-
    D=E,
    checkPat(A, E),
    (   D==true
    ->  retjointSubPat(A, B, C)
    ;   'get-metatype'(A, F),
        ==(F, 'Variable', G),
        ==(B, A, H),
        and(G, H, I),
        (   I==true
        ->  C=A
        ;   C=[]
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(joint-variables  $pattern $partition) 
    (let $invar (get-var $pattern) 
        (joint-vars-helper $partition $invar)
    )
)
[33m--> prolog clause -->
[32m'joint-variables'(A, B, C) :-
    D=E,
    'get-var'(A, E),
    'joint-vars-helper'(B, D, C).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (get-all-partition-variables $partition)
    (if (== $partition ())
        ()
        (let* (
            ($block (car-atom $partition))
            ($remaining (cdr-atom $partition))
            ($block-vars (get-var $block))
            ($remaining-vars (get-all-partition-variables $remaining))
        )
        (merge-list $block-vars $remaining-vars))))
[33m--> prolog clause -->
[32m'get-all-partition-variables'(A, B) :-
    ==(A, [], C),
    (   C==true
    ->  B=[]
    ;   D=E,
        'car-atom'(A, E),
        F=G,
        'cdr-atom'(A, G),
        H=I,
        'get-var'(D, I),
        J=K,
        'get-all-partition-variables'(F, K),
        'merge-list'(H, J, B)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(: intersection-vars (-> Expression Expression Expression))
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (intersection-vars $vars1 $vars2)
    (if (== $vars1 ())
        ()
        (let* (
            ($var (car-atom $vars1))
            (($remaining) (cdr-atom $vars1))
            ($rest-intersection (intersection-vars $remaining $vars2))
        )
        (if (is-membership $var $vars2)
            (cons-atom $var $rest-intersection)
            $rest-intersection))))
[33m--> prolog clause -->
[32m'intersection-vars'(A, B, C) :-
    ==(A, [], D),
    (   D==true
    ->  C=[]
    ;   E=F,
        'car-atom'(A, F),
        G=H,
        reduce([I], G),
        'cdr-atom'(A, H),
        J=K,
        (   'get-type'(I, 'Expression')
        *-> true
        ;   'get-metatype'(I, 'Expression')
        ),
        (   'get-type'(B, 'Expression')
        *-> true
        ;   'get-metatype'(B, 'Expression')
        ),
        'intersection-vars'(I, B, K),
        (   'get-type'(K, 'Expression')
        *-> true
        ;   'get-metatype'(K, 'Expression')
        ),
        'is-membership'(E, B, L),
        (   L==true
        ->  'cons-atom'(E, J, C)
        ;   C=J
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta runnable  -->
[36m!(import! &self ../../utils/surp-utils/bs-utils)
[33m-->  prolog goal  -->[35m 
:- findall(A,
           'import!'('&self', '../../utils/surp-utils/bs-utils', A),
           _).
[33m^^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (subsample-py $db $subsize)
    (let* (
            ($random-selected (generet-random-subsample $db $subsize))
            ($space (copy-db &subsampled-db $random-selected))
            )

        &subsampled-db
    )
)
[33m--> prolog clause -->
[32m'subsample-py'(A, B, '&subsampled-db') :-
    C=D,
    'generet-random-subsample'(A, B, D),
    true,
    'copy-db'('&subsampled-db', C, _).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (avrg-tv-py $x) (mean-tv $x))
[33m--> prolog clause -->
[32m'avrg-tv-py'(A, ['mean-tv', A]).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (get-element-by-Index $list $index)
       (index-atom $list $index)
)
[33m--> prolog clause -->
[32m'get-element-by-Index'(A, B, C) :-
    'index-atom'(A, B, C).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (random-element $db)
   (let* (
           ($list (collapse (get-atoms $db)))
           
           ($length (length $list))
           ($index (random-int 0 (- $length 1)))       
           ($element (get-element-by-Index $list $index))
           ($_ (println! $element))
         )
         $element))
[33m--> prolog clause -->
[32m'random-element'(A, B) :-
    C=D,
    findall(E, 'get-atoms'(A, E), D),
    F=G,
    length(C, G),
    H=I,
    -(F, 1, J),
    'random-int'(0, J, I),
    B=K,
    'get-element-by-Index'(C, H, K),
    true,
    'println!'(B, _).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (generet-random-subsample $db $subsize)
   (if (< $subsize 0)
        ()
       (let* ( 
               ($elements (random-element $db))
               ($new-subsize (- $subsize 1))
               ($tail-elements (generet-random-subsample $db $new-subsize))
             )
             (cons-atom $elements $tail-elements)
       )
   )
)
[33m--> prolog clause -->
[32m'generet-random-subsample'(A, B, C) :-
    <(B, 0, D),
    (   D==true
    ->  C=[]
    ;   E=F,
        'random-element'(A, F),
        G=H,
        -(B, 1, H),
        I=J,
        'generet-random-subsample'(A, G, J),
        'cons-atom'(E, I, C)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (copy-db $db $old-db-content)
    (if (== $old-db-content ()) $db
        (let* (
                (($head $tail) (decons-atom $old-db-content))
                ($_ (add-atom $db $head) )
            )
        (copy-db $db $tail)
    )
))
[33m--> prolog clause -->
[32m'copy-db'(A, B, C) :-
    ==(B, [], D),
    (   D==true
    ->  C=A
    ;   E=F,
        reduce([G, H], E),
        'decons-atom'(B, F),
        true,
        'add-atom'(A, G, _),
        'copy-db'(A, H, C)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta runnable  -->
[36m!(import! &self ../../utils/surp-utils/jsd-helper)
[33m-->  prolog goal  -->[35m 
:- findall(A,
           'import!'('&self', '../../utils/surp-utils/jsd-helper', A),
           _).
[33m^^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(mk_distribution_jsd $tv) (
    let* (
         (($label $tv_mean $tv_conf) $tv)
         ($count (confidence->count $tv_conf))
         ($pos_count (* $tv_mean $count))
         ($alpha (+ (prior-alpha) $pos_count) )
         ($beta (+ (prior-beta) (- $count $pos_count))) 
    )
    (Beta $alpha $beta)       
))
[33m--> prolog clause -->
[32mmk_distribution_jsd(A, ['Beta', B, C]) :-
    D=A,
    reduce([_, E, F], D),
    G=H,
    (   'get-type'(F, 'Number')
    *-> true
    ;   'get-metatype'(F, 'Number')
    ),
    'confidence->count'(F, H),
    (   'get-type'(H, 'Number')
    *-> true
    ;   'get-metatype'(H, 'Number')
    ),
    I=J,
    *(E, G, J),
    B=K,
    'prior-alpha'(L),
    (   'get-type'(L, 'Number')
    *-> true
    ;   'get-metatype'(L, 'Number')
    ),
    +(L, I, K),
    C=M,
    'prior-beta'(N),
    (   'get-type'(N, 'Number')
    *-> true
    ;   'get-metatype'(N, 'Number')
    ),
    -(G, I, O),
    +(N, O, M).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(beta_cdf $beta_dist $bins)
    (beta_cdf_loop $beta_dist $bins 0 ())
)
[33m--> prolog clause -->
[32mbeta_cdf(A, B, C) :-
    beta_cdf_loop(A, B, 0, [], C).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(beta_cdf_loop $beta_dist $bins $x_idx $cdf_list)(
    if (>= $x_idx $bins) (reverse-list $cdf_list) (
        let* (

            ($x (/ (+ $x_idx 1.0) $bins))  
            ($x_clamped (min-atom (1.0 $x)))
            ($r (boost_math_cdf $beta_dist $x_clamped))             ($new_cdf_list (cons-atom $r $cdf_list))                ($next_idx (+ $x_idx 1))                           )
        (beta_cdf_loop $beta_dist $bins $next_idx $new_cdf_list)
    )
))
[33m--> prolog clause -->
[32mbeta_cdf_loop(A, B, C, D, E) :-
    >=(C, B, F),
    (   F==true
    ->  'reverse-list'(D, E)
    ;   G=H,
        +(C, 1.0, I),
        /(I, B, H),
        J=K,
        'min-atom'([1.0, G], K),
        L=M,
        boost_math_cdf(A, J, M),
        N=O,
        'cons-atom'(L, D, O),
        P=Q,
        +(C, 1, Q),
        beta_cdf_loop(A, B, P, N, E)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(boost_math_cdf $beta_dist $x)(
    let (Beta $alpha $beta) $beta_dist
    (boost-math-cdf $alpha $beta $x)  ))
[33m--> prolog clause -->
[32mboost_math_cdf(['Beta', A, B], C, D) :-
    'boost-math-cdf'(A, B, C, D).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (boost-math-cdf $alpha $beta $x)
    (py-call (boost_petta.boost_math_cdf $alpha $beta $x))
)
[33m--> prolog clause -->
[32m'boost-math-cdf'(A, B, C, D) :-
    'py-call'(['boost_petta.boost_math_cdf', A, B, C], D).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(kld $l_cdf $r_cdf)(
    let* (
        ($epsilon 1e-32)
        ($i 0)
        ($last_lv 0.0)          ($last_rv 0.0)          ($kldi 0.0)             ($l_size (size-atom $l_cdf))
        ($r_size (size-atom $r_cdf))
    )
    (if (== $l_size $r_size) 
        (kld_loop $l_cdf $r_cdf $epsilon $i $last_lv $last_rv $kldi)
        (error "CDF lists must have the same size")
    )
))
[33m--> prolog clause -->
[32mkld(A, B, C) :-
    D=1.0e-32,
    E=0,
    F=0.0,
    G=0.0,
    H=0.0,
    I=J,
    'size-atom'(A, J),
    K=L,
    'size-atom'(B, L),
    ==(I, K, M),
    (   M==true
    ->  kld_loop(A,
                 B,
                 D,
                 E,
                 F,
                 G,
                 H,
                 C)
    ;   C=[error, "CDF lists must have the same size"]
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(kld_loop $l_cdf $r_cdf $epsilon $i $last_lv $last_rv $kldi)(
    if (== $l_cdf ()) $kldi (          let* (
            ($l_head (car-atom $l_cdf))
            ($r_head (car-atom $r_cdf))
            ($l_tail (cdr-atom $l_cdf))
            ($r_tail (cdr-atom $r_cdf))
            ($lp (- $l_head $last_lv))                  ($rp (- $r_head $last_rv))                  ($e (if (and (> $rp $epsilon) (> $lp $epsilon))
                    (* $lp (log2 (/ $lp $rp)))                      0.0
                ))
            ($new_kldi (+ $kldi $e))                    ($new_last_lv $l_head)
            ($new_last_rv $r_head)
        )
        (kld_loop $l_tail $r_tail $epsilon (+ $i 1) $new_last_lv $new_last_rv $new_kldi)
    )
))
[33m--> prolog clause -->
[32mkld_loop(A, B, C, D, E, F, G, H) :-
    ==(A, [], I),
    (   I==true
    ->  H=G
    ;   J=K,
        'car-atom'(A, K),
        L=M,
        'car-atom'(B, M),
        N=O,
        'cdr-atom'(A, O),
        P=Q,
        'cdr-atom'(B, Q),
        R=S,
        -(J, E, S),
        T=U,
        -(L, F, U),
        V=W,
        >(T, C, X),
        >(R, C, Y),
        and(X, Y, Z),
        (   Z==true
        ->  /(R, T, A1),
            log2(A1, B1),
            *(R, B1, W)
        ;   W=0.0
        ),
        C1=D1,
        +(G, V, D1),
        E1=J,
        F1=L,
        +(D, 1, G1),
        kld_loop(N,
                 P,
                 C,
                 G1,
                 E1,
                 F1,
                 C1,
                 H)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(log2 $x)(
    log-math 2 $x
))
[33m--> prolog clause -->
[32mlog2(A, B) :-
    'log-math'(2, A, B).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(avrg_cdf $l_cdf $r_cdf)(
    avrg_cdf_loop $l_cdf $r_cdf ()
))
[33m--> prolog clause -->
[32mavrg_cdf(A, B, C) :-
    avrg_cdf_loop(A, B, [], C).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(avrg_cdf_loop $l_cdf $r_cdf $result)(
    if (== $l_cdf ()) (reverse-list $result) (
        let* (
            ($l_head (car-atom $l_cdf))
            ($r_head (car-atom $r_cdf))
            ($l_tail (cdr-atom $l_cdf))
            ($r_tail (cdr-atom $r_cdf))
            ($avg_val (/ (+ $l_head $r_head) 2.0))              ($new_result (cons-atom $avg_val $result))
        )
        (avrg_cdf_loop $l_tail $r_tail $new_result)
    )
))
[33m--> prolog clause -->
[32mavrg_cdf_loop(A, B, C, D) :-
    ==(A, [], E),
    (   E==true
    ->  'reverse-list'(C, D)
    ;   F=G,
        'car-atom'(A, G),
        H=I,
        'car-atom'(B, I),
        J=K,
        'cdr-atom'(A, K),
        L=M,
        'cdr-atom'(B, M),
        N=O,
        +(F, H, P),
        /(P, 2.0, O),
        Q=R,
        'cons-atom'(N, C, R),
        avrg_cdf_loop(J, L, Q, D)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(avrg $a $b)(
    / (+ $a $b) 2.0
))
[33m--> prolog clause -->
[32mavrg(A, B, C) :-
    +(A, B, D),
    /(D, 2.0, C).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta runnable  -->
[36m!(import! &self ../../truth-values/est-tv)
[33m-->  prolog goal  -->[35m 
:- findall(A, 'import!'('&self', '../../truth-values/est-tv', A), _).
[33m^^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(pro_prob_without_joint $db $subpatterns)(
    let* (
        ($tv (emp_tv_mem $subpatterns $db))          ($prod_etv (avrg_tv $tv))                 )
    $prod_etv    
))
[33m--> prolog clause -->
[32mpro_prob_without_joint(A, B, C) :-
    D=E,
    emp_tv_mem(B, A, E),
    C=F,
    avrg_tv(D, F).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(estimate_v_xi $db $pattern_i) (
    let $result (sup-num $db $pattern_i)             ((py-atom pow) $result 0.5)                  ))
[33m--> prolog clause -->
[32mestimate_v_xi(A, B, [['py-atom', pow], C, 0.5]) :-
    C=D,
    'sup-num'(A, B, D).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(inner_temp $db $original $compJ $i $var) (
    if (== $i 0) ()     (
        let* (
            ( ($head $tail) (decons-atom $original))             ($bool_value (is_more_abstract_init $head $compJ))             ($v_xi (if $bool_value (estimate_v_xi $db $head) -1))             ($dummy (inner_temp $db $tail $compJ (- $i 1) $var))         )
        (cons-atom $v_xi $dummy)     )
))
[33m--> prolog clause -->
[32minner_temp(A, B, C, D, E, F) :-
    ==(D, 0, G),
    (   G==true
    ->  F=[]
    ;   H=I,
        reduce([J, K], H),
        'decons-atom'(B, I),
        L=[is_more_abstract_init, J, C],
        M=N,
        (   L==true
        ->  estimate_v_xi(A, J, N)
        ;   N= -1
        ),
        O=P,
        -(D, 1, Q),
        inner_temp(A, K, C, Q, E, P),
        'cons-atom'(M, O, F)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(eq-prob $db $db_size $original $copy $i $count $var $prob) (
    if (> $count 1) (
          let* (($tail (cdr-atom $copy))
        ($compJ (car-atom $tail))
        ($most_spec  (let $result (inner_temp $db $original $compJ $i $var) (max $result) ))
       ($M_xj (if (<= $most_spec 0) $db_size $most_spec))
       ($inverse_M_xj (// 1 $M_xj))
        ($prob_j (* $prob $inverse_M_xj))          ($dummy (eq-prob $db $db_size $original $tail (+ $i 1) (- $count 1) $var $prob_j))) 
         $dummy)
           $prob
    ))
[33m--> prolog clause -->
[32m'eq-prob'(A,
               B,
               C,
               D,
               E,
               F,
               G,
               H,
               I) :-
    >(F, 1, J),
    (   J==true
    ->  K=L,
        'cdr-atom'(D, L),
        M=N,
        'car-atom'(K, N),
        O=P,
        Q=R,
        inner_temp(A, C, M, E, G, R),
        max(Q, P),
        S=T,
        <=(O, 0, U),
        (   U==true
        ->  T=B
        ;   T=O
        ),
        V=W,
        //(1, S, W),
        X=Y,
        *(H, V, Y),
        I=Z,
        +(E, 1, A1),
        -(F, 1, B1),
        'eq-prob'(A,
                  B,
                  C,
                  K,
                  A1,
                  B1,
                  G,
                  X,
                  Z)
    ;   I=H
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(prob-with-joint $db $db_size $partion $joint_vars $p)(
    if (== $joint_vars ()) $p
 (let* ((($head $tail) (decons-atom $joint_vars))
       ($patterns (connected-subpatterns-with-var $partion $head))
       ($prob (eq-prob $db $db_size $patterns $patterns 1 (tuple-count $patterns)  $head $p))
        )
       (prob-with-joint $db $db_size $partion  $tail $prob)
        )   
))
[33m--> prolog clause -->
[32m'prob-with-joint'(A, B, C, D, E, F) :-
    ==(D, [], G),
    (   G==true
    ->  F=E
    ;   H=I,
        reduce([J, K], H),
        'decons-atom'(D, I),
        L=M,
        'connected-subpatterns-with-var'(C, J, M),
        N=O,
        'tuple-count'(L, P),
        'eq-prob'(A,
                  B,
                  L,
                  L,
                  1,
                  P,
                  J,
                  E,
                  O),
        'prob-with-joint'(A, B, C, K, N, F)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (ji-est-tv $db $db_size $pattern $partitions)
 (   if (== $partitions ()) () (
         let* (
             
             (($head $tail) (decons-atom $partitions))
                ($prod_etv (pro_prob_without_joint $db $head))
                (($rp $rc) (decons-atom $prod_etv))
                           ($rp_est (eq-prob (remove-parenthesis $head)  $pattern $db))
              (($strength $confidence) ((* $rp $rp_est) (* 1e-1 (car-atom $rc))))
              ($old (ji-est-tv $db $db_size $pattern $tail))
               ) 
              (cons-atom (STV $strength $confidence)  $old)  
          ))
 )
[33m--> prolog clause -->
[32m'ji-est-tv'(A, B, C, D, E) :-
    ==(D, [], F),
    (   F==true
    ->  E=[]
    ;   G=H,
        reduce([I, J], G),
        'decons-atom'(D, H),
        K=L,
        pro_prob_without_joint(A, I, L),
        M=N,
        reduce([O, P], M),
        'decons-atom'(K, N),
        Q=R,
        'remove-parenthesis'(I, S),
        'eq-prob'(S, C, A, R),
        T=U,
        reduce([V, W], T),
        *(O, Q, X),
        'car-atom'(P, Y),
        *(0.1, Y, Z),
        reduce([X, Z], U),
        A1=B1,
        'ji-est-tv'(A, B, C, J, B1),
        'cons-atom'(['STV', V, W], A1, E)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (do-ji-tv-est $db $pattern) (
    let $prtns (partitions $pattern)  
          ( let* (
            ($_ (println! "======= Truth Value Estimation ======="))
            ($db_size (db_size $db))
            (($strength $confidence) (avrg_tv (ji-est-tv $db $db_size $pattern $prtns) )))
           (STV $strength $confidence))           
))
[33m--> prolog clause -->
[32m'do-ji-tv-est'(A, B, ['STV', C, D]) :-
    E=F,
    partitions(B, F),
    true,
    'println!'("======= Truth Value Estimation =======", _),
    G=H,
    db_size(A, H),
    I=J,
    reduce([C, D], I),
    'ji-est-tv'(A, G, B, E, K),
    avrg_tv(K, J).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta runnable  -->
[36m!(import! &self ../../truth-values/emp-tv)
[33m-->  prolog goal  -->[35m 
:- findall(A, 'import!'('&self', '../../truth-values/emp-tv', A), _).
[33m^^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (Default_k) 1)
[33m--> prolog clause -->
[32m'Default_k'(1).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (DEFAULT_K) 800.0)
[33m--> prolog clause -->
[32m'DEFAULT_K'(800.0).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (count_to_confidence $x) (// $x (+ $x (DEFAULT_K))))
[33m--> prolog clause -->
[32mcount_to_confidence(A, B) :-
    'DEFAULT_K'(C),
    +(A, C, D),
    //(A, D, B).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (emp-tv $pattern $db)
    (let*
        (  
             ($_ (println! "======= Emperical Truth Value ======="))
            ( $ucount  (universe-count $pattern $db))
            ( $ms $ucount)             ( $sup (sup-num $db $pattern))
            ( $conf (count_to_confidence $ucount))
            ($mean (// $sup $ucount))
            ($confidence   (* 1e-1 $conf))
        )
    (EMPTV $mean  $confidence)))
[33m--> prolog clause -->
[32m'emp-tv'(A, B, ['EMPTV', C, D]) :-
    true,
    'println!'("======= Emperical Truth Value =======", _),
    E=F,
    'universe-count'(A, B, F),
    true,
    G=H,
    'sup-num'(B, A, H),
    I=J,
    count_to_confidence(E, J),
    C=K,
    //(G, E, K),
    D=L,
    *(0.1, I, L).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (prob_to_support $pattern $db $prob)
    (let $che (universe-count $pattern $db) (* $prob $che))
)
[33m--> prolog clause -->
[32mprob_to_support(A, B, C, D) :-
    E=F,
    'universe-count'(A, B, F),
    *(C, E, D).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (sup $pattern $db)
    (tuple-count 
        (collapse 
            (match $db $x (let $pattern $x $pattern)))))
[33m--> prolog clause -->
[32msup(A, B, C) :-
    findall(A,
            ( match(B, D, A, A),
              A=D
            ),
            E),
    'tuple-count'(E, C).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (categorize_subsize $subsize $ts)
    (if (> $subsize (// $ts 2))
        2
        1)
)
[33m--> prolog clause -->
[32mcategorize_subsize(A, B, C) :-
    //(B, 2, D),
    >(A, D, E),
    (   E==true
    ->  C=2
    ;   C=1
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (add_n_atoms_to_db $db $n)
    (if (<= $n 0) $db
        (let* ( ($_ (add-atom $db Pattern))
            )
        (add_n_atoms_to_db $db (- $n 1))
    )
))
[33m--> prolog clause -->
[32madd_n_atoms_to_db(A, B, C) :-
    <=(B, 0, D),
    (   D==true
    ->  C=A
    ;   true,
        'add-atom'(A, 'Pattern', _),
        -(B, 1, E),
        add_n_atoms_to_db(A, E, C)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (copy-and-add-atom $db $n)
    (if (<= $n 0) $db
        (let* ( ($new-db (copy-db (new-space) ( (collapse (get-atoms $db)) ))))
        )
    (add_n_atoms_to_db $db $n)
))
[33m--> prolog clause -->
[32m'copy-and-add-atom'(A,
                         B,
                         [if, C, A, partial('let*', [D]), E]) :-
    <=(B, 0, C),
    findall(F, 'get-atoms'(A, F), G),
    reduce([G], H),
    'copy-db'(['new-space'], H, I),
    reduce([_, I], J),
    reduce([J], D),
    add_n_atoms_to_db(A, B, E).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (duplicate-and-expand-space $space $n)
    (let* (($che (collapse (get-atoms $space) ) ) ($new-db (copy-db  (new-space) $che )))
        (add_n_atoms_to_db $new-db $n)
    )
)
[33m--> prolog clause -->
[32m'duplicate-and-expand-space'(A, B, C) :-
    D=E,
    findall(F, 'get-atoms'(A, F), E),
    G=H,
    'copy-db'(['new-space'], D, H),
    add_n_atoms_to_db(G, B, C).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (copy-db-by-size $db $old-db-content $n $size)
    (
        let*
            (
                
                ($first_bool (== $old-db-content ()))
                ($second_bool (>= $n $size))
                ($third_bool (or $first_bool $second_bool))
                ($next_num (+ $n 1))
                
               
            )
            (
                if $third_bool
                    $db
                    (
                        let*
                            (
                                (($head $tail) (decons-atom $old-db-content))
                                ($_ (add-atom $db $head)) 
                                
                            )
                            (copy-db-by-size $db $tail $next_num $size)
                            
                    )
                
            )
    )
)
[33m--> prolog clause -->
[32m'copy-db-by-size'(A, B, C, D, E) :-
    F=G,
    ==(B, [], G),
    H=I,
    >=(C, D, I),
    J=K,
    or(F, H, K),
    L=M,
    +(C, 1, M),
    (   J==true
    ->  E=A
    ;   N=O,
        reduce([P, Q], N),
        'decons-atom'(B, O),
        true,
        'add-atom'(A, P, _),
        'copy-db-by-size'(A, Q, L, D, E)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (subsample $db $subsize)
    (if (<= (db_size $db) $subsize)
        $db
        (case (categorize_subsize  $subsize (db_size $db))
            (
                (1 (duplicate-and-expand-space $db (- (* $subsize 2) (db_size $db))))                 (2 (copy-db-by-size (new-space) (collapse (get-atoms $db ) ) 0 (- (* $subsize 2) (db_size $db))))
                ($_ (copy-db-by-size (new-space) (collapse (get-atoms $db ) ) 0 (- (* $subsize 2) (db_size $db))))
            )
        )
    )
)
[33m--> prolog clause -->
[32msubsample(A, B, C) :-
    db_size(A, D),
    <=(D, B, E),
    (   E==true
    ->  C=A
    ;   db_size(A, F),
        categorize_subsize(B, F, G),
        (   G=1
        ->  *(B, 2, H),
            db_size(A, I),
            -(H, I, J),
            'duplicate-and-expand-space'(A, J, C)
        ;   G=2
        ->  findall(K, 'get-atoms'(A, K), L),
            *(B, 2, M),
            db_size(A, N),
            -(M, N, O),
            'copy-db-by-size'(['new-space'], L, 0, O, C)
        ;   true
        ->  findall(P, 'get-atoms'(A, P), Q),
            *(B, 2, R),
            db_size(A, S),
            -(R, S, T),
            'copy-db-by-size'(['new-space'], Q, 0, T, C)
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (emp-tv-subsmp $pattern $db $subsize)
    (let $space (subsample-py $db $subsize)
        (emp-tv $pattern $space)
    )
)
[33m--> prolog clause -->
[32m'emp-tv-subsmp'(A, B, C, D) :-
    E=F,
    'subsample-py'(B, C, F),
    'emp-tv'(A, E, D).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (emp-tv-bs-helper $pattern $db $n-resample $subsize)
    (if (== $n-resample 0)
        ()         (let* (
                ($subsample-tv (emp-tv-subsmp $pattern $db $subsize))                 ($remaining-esstvs (emp-tv-bs-helper $pattern $db (- $n-resample 1) $subsize))             )
        (cons-atom $subsample-tv $remaining-esstvs))))
[33m--> prolog clause -->
[32m'emp-tv-bs-helper'(A, B, C, D, E) :-
    ==(C, 0, F),
    (   F==true
    ->  E=[]
    ;   G=H,
        'emp-tv-subsmp'(A, B, D, H),
        I=J,
        -(C, 1, K),
        'emp-tv-bs-helper'(A, B, K, D, J),
        'cons-atom'(G, I, E)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (subsmp-size $pattern $db-size $support-estimate)
    (let* ( ($nc (n_conjuncts $pattern))    
            (($min-size) (10))   
            ($alpha (// $support-estimate (pow-math $db-size $nc)))
            ($betterAlpha (+ $alpha 1e-10))             ($base (// $db-size (* 10 $betterAlpha)))
            ($power (// 1 $nc))
            ($res (pow-math $base $power)) 
    )
        (max $res (min $min-size $db-size))
    )
)
[33m--> prolog clause -->
[32m'subsmp-size'(A, B, C, D) :-
    E=F,
    n_conjuncts(A, F),
    G=[10],
    reduce([H], G),
    I=J,
    'pow-math'(B, E, K),
    //(C, K, J),
    L=M,
    +(I, 1.0e-10, M),
    N=O,
    *(10, L, P),
    //(B, P, O),
    Q=R,
    //(1, E, R),
    S=T,
    'pow-math'(N, Q, T),
    min(H, B, U),
    max(S, U, D).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (emp-tv-bs $pattern $db $n-resample $subsize)
    (if (< $subsize (db_size $db))
        (let* (
                ($esstvs (emp-tv-bs-helper $pattern $db $n-resample $subsize))
                (($mean $variance) (avrg_tv $esstvs))
                ($mk_stv_val (mk_stv $mean $variance))
                ($finalAnswer (cons-atom EMPTV $mk_stv_val))
            )
            $finalAnswer
        )     (emp-tv $pattern $db)))
[33m--> prolog clause -->
[32m'emp-tv-bs'(A, B, C, D, E) :-
    db_size(B, F),
    <(D, F, G),
    (   G==true
    ->  H=I,
        'emp-tv-bs-helper'(A, B, C, D, I),
        J=K,
        reduce([L, M], J),
        avrg_tv(H, K),
        N=O,
        mk_stv(L, M, O),
        E=P,
        'cons-atom'('EMPTV', N, P)
    ;   'emp-tv'(A, B, E)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (do_emp_tv $pattern $db $db_ratio)
    (let* ( 
            ($jte  (do-ji-tv-est $db $pattern))                     (($link $mean $confidence) $jte)
           
            )
           (emp_tv_pbs $pattern $db $mean $db_ratio))
)
[33m--> prolog clause -->
[32mdo_emp_tv(A, B, C, D) :-
    E=F,
    'do-ji-tv-est'(B, A, F),
    G=E,
    reduce([_, H, _], G),
    emp_tv_pbs(A, B, H, C, D).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (emp_tv_pbs $pattern $db $prob_estimate $db_ratio)  
     (let* (
        ($support_estimate (prob_to_support $pattern $db $prob_estimate))
        ($db-size (* (db_size $db) $db_ratio))
        ($subsize (subsmp-size $pattern $db-size $support_estimate))
        ($n-resample 10)
        )
        (if (> $support_estimate $db-size)
            (emp-tv-bs $pattern $db $n-resample $subsize)
            (emp-tv $pattern $db)
        )
     )
)
[33m--> prolog clause -->
[32memp_tv_pbs(A, B, C, D, E) :-
    F=G,
    prob_to_support(A, B, C, G),
    H=I,
    db_size(B, J),
    *(J, D, I),
    K=L,
    'subsmp-size'(A, H, F, L),
    M=10,
    >(F, H, N),
    (   N==true
    ->  'emp-tv-bs'(A, B, M, K, E)
    ;   'emp-tv'(A, B, E)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta runnable  -->
[36m!(import! &self ../../surprisingness/emp-prob)
[33m-->  prolog goal  -->[35m 
:- findall(A,
           'import!'('&self', '../../surprisingness/emp-prob', A),
           _).
[33m^^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (emp-prob $pattern $db)
    (let*
        (      
            ( $ucount (universe-count $pattern $db))     
            ( $sup (sup-num $db $pattern))
            
        ) 
        (// $sup  $ucount)      
))
[33m--> prolog clause -->
[32m'emp-prob'(A, B, C) :-
    D=E,
    'universe-count'(A, B, E),
    F=G,
    'sup-num'(B, A, G),
    //(F, D, C).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (emp_prob_subsmp $pattern $db $subsize)
   (let $interdb (db_size $db)
        (if (< $subsize $interdb)
        (let* (
                ($intvar (subsample-py $db $subsize))
                ($emp-rslt (emp-prob $pattern $intvar))
            ) $emp-rslt)
        (emp-prob $pattern $db)
    ))
)
[33m--> prolog clause -->
[32memp_prob_subsmp(A, B, C, D) :-
    E=F,
    db_size(B, F),
    <(C, E, G),
    (   G==true
    ->  H=I,
        'subsample-py'(B, C, I),
        D=J,
        'emp-prob'(A, H, J)
    ;   'emp-prob'(A, B, D)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (emp_prob_helper $pattern $db $n_resample $subsize) 

    (if (== $n_resample 0) 
        () 
        (let* (
             
            ($head-emp (emp_prob_subsmp $pattern $db $subsize))
             
            ($tail-emp (emp_prob_helper $pattern $db (- $n_resample 1) $subsize))
            

            )
        (cons-atom  $head-emp $tail-emp)
    )
    )
)
[33m--> prolog clause -->
[32memp_prob_helper(A, B, C, D, E) :-
    ==(C, 0, F),
    (   F==true
    ->  E=[]
    ;   G=H,
        emp_prob_subsmp(A, B, D, H),
        I=J,
        -(C, 1, K),
        emp_prob_helper(A, B, K, D, J),
        'cons-atom'(G, I, E)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m( = (emp_prob_bs $pattern $db $n_resample $subsize)
    (let* (($interdb  (db_size $db)) ) (if (< $subsize $interdb)
        (emp-prob $pattern $db)
                (emp-prob $pattern $db)
    ))

)
[33m--> prolog clause -->
[32memp_prob_bs(A, B, _, C, D) :-
    E=F,
    db_size(B, F),
    <(C, E, G),
    (   G==true
    ->  'emp-prob'(A, B, D)
    ;   'emp-prob'(A, B, D)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (emp-prob-pbs $pattern $db $db_ratio)
    (if (< 1 (n_conjuncts $pattern))
        (let ($emin $emax) (ji_prob_est_interval $pattern $db $db_ratio)

            (emp-prob-pbs $pattern $db $emax $db_ratio)
        )
    (emp-prob $pattern $db)
)
)
[33m--> prolog clause -->
[32m'emp-prob-pbs'(A, B, C, D) :-
    n_conjuncts(A, E),
    <(1, E, F),
    (   F==true
    ->  G=[ji_prob_est_interval, A, B, C],
        reduce([_, H], G),
        'emp-prob-pbs'(A, B, H, C, D)
    ;   'emp-prob'(A, B, D)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (emp-prob-pbs $pattern $db $prob-estimate $db-ratio)
    (let* ( 
            ($_ (println! ("Empirical Probability with PBS for Pattern: " (copy_term $pattern))))
            
             ($support-estimate (prob_to_support $pattern $db $prob-estimate))
             ($db-size-unorm (db_size $db))
             ($db-size (* $db-size-unorm $db-ratio))
             ($_ (println! ("Support Estimate: " $support-estimate ==== (< $db-size $support-estimate)) ))
         )
        (if (< $db-size $support-estimate)
            (let* ( 
                
                ($subsize (subsmp-size $pattern $db-size $support-estimate))
                
                    ($n-resample 10)
                    ($emp-prob (emp_prob_bs $pattern $db $n-resample $subsize))
                    
                    )
                    
                $emp-prob
            )
            (let* (
             ($real-prob (emp-prob $pattern $db))
             ) 
             $real-prob)
        )
    )
)
[33m--> prolog clause -->
[32m'emp-prob-pbs'(A, B, C, D, E) :-
    true,
    copy_term(A, F),
    'println!'(["Empirical Probability with PBS for Pattern: ", F], _),
    G=H,
    prob_to_support(A, B, C, H),
    I=J,
    db_size(B, J),
    K=L,
    *(I, D, L),
    true,
    <(K, G, M),
    'println!'(["Support Estimate: ", G, ====, M], _),
    <(K, G, N),
    (   N==true
    ->  O=P,
        'subsmp-size'(A, K, G, P),
        Q=10,
        E=R,
        emp_prob_bs(A, B, Q, O, R)
    ;   E=S,
        'emp-prob'(A, B, S)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta runnable  -->
[36m!(import! &self ../../surprisingness/isurp)
[33m-->  prolog goal  -->[35m 
:- findall(A, 'import!'('&self', '../../surprisingness/isurp', A), _).
[33m^^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(pro-prob-wout-joint $subpatterns $db $db_ratio $p) (
  if (== $subpatterns ()) $p (
    let* (
      (($subpattern $tail) (decons-atom $subpatterns))
      ($joined_comma (cons-atom , $subpattern) )
    ($empr (emp-prob $joined_comma   $db))
    ($new_prob (* $p $empr))
    
    )
       (pro-prob-wout-joint $tail $db $db_ratio $new_prob)
  )
))
[33m--> prolog clause -->
[32m'pro-prob-wout-joint'(A, B, C, D, E) :-
    ==(A, [], F),
    (   F==true
    ->  E=D
    ;   G=H,
        reduce([I, J], G),
        'decons-atom'(A, H),
        K=L,
        'cons-atom'(',', I, L),
        M=N,
        'emp-prob'(K, B, N),
        O=P,
        *(D, M, P),
        'pro-prob-wout-joint'(J, B, C, O, E)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (ji-prob-est $partition $pattern $db $db_ratio) (let* 
( 

  ($p (pro-prob-wout-joint $partition $db $db_ratio 1))
  ($db-size (db_size $db))

    
  ($eq_prob (eq-prob $partition $pattern $db))
  )
  (* $p $eq_prob)

)
)
[33m--> prolog clause -->
[32m'ji-prob-est'(A, B, C, D, E) :-
    F=G,
    'pro-prob-wout-joint'(A, C, D, 1, G),
    true,
    db_size(C, _),
    H=I,
    'eq-prob'(A, B, C, I),
    *(F, H, E).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(do-ji-prob $partitions $pattern $db $db_ratio) (
  if (== $partitions ()) () (
     let* ((($partition $tail) (decons-atom $partitions))
     
            ($jip (ji-prob-est $partition $pattern $db $db_ratio))
            
             ($dummy (do-ji-prob $tail $pattern $db $db_ratio)))
             (cons-atom $jip $dummy) ))
)
[33m--> prolog clause -->
[32m'do-ji-prob'(A, B, C, D, E) :-
    ==(A, [], F),
    (   F==true
    ->  E=[]
    ;   G=H,
        reduce([I, J], G),
        'decons-atom'(A, H),
        K=L,
        'ji-prob-est'(I, B, C, D, L),
        M=N,
        'do-ji-prob'(J, B, C, D, N),
        'cons-atom'(K, M, E)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(ji_prob_est_interval $pattern $db $db_ratio) 
   (let* (($gen-parts (partitions-wout-pattern $pattern))  
   ($comp-ji (do-ji-prob $gen-parts $pattern $db $db_ratio))
  ($emin (min-atom $comp-ji))
  ($emax (max-atom $comp-ji))

    
        )
        ($emin $emax))
)
[33m--> prolog clause -->
[32mji_prob_est_interval(A, B, C, D) :-
    E=F,
    'partitions-wout-pattern'(A, F),
    G=H,
    'do-ji-prob'(E, A, B, C, H),
    I=J,
    'min-atom'(G, J),
    K=L,
    'max-atom'(G, L),
    reduce([I, K], D).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(isurp $pattern $db $normalize $db_ratio) (
    let* (

      (($emin $emax) (ji_prob_est_interval $pattern $db $db_ratio))
      
           ($emp (emp-prob-pbs $pattern $db $emax $db_ratio))

            ($dst (dst_from_interval $emin $emax $emp))

             ($maxprb (max-atom ($emp $emax)))

             )
               (min-atom ((if $normalize (// $dst $maxprb) $dst) 1.0))
))
[33m--> prolog clause -->
[32misurp(A, B, C, D, E) :-
    F=G,
    reduce([H, I], F),
    ji_prob_est_interval(A, B, D, G),
    J=K,
    'emp-prob-pbs'(A, B, I, D, K),
    L=M,
    dst_from_interval(H, I, J, M),
    N=O,
    reduce([J, I], P),
    'max-atom'(P, O),
    (   C==true
    ->  //(L, N, Q)
    ;   Q=L
    ),
    reduce([Q, 1.0], R),
    'min-atom'(R, E).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta runnable  -->
[36m!(import! &self ../../surprisingness/isurp-old)
[33m-->  prolog goal  -->[35m 
:- findall(A,
           'import!'('&self', '../../surprisingness/isurp-old', A),
           _).
[33m^^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (total_counts $pattern $db) (cal_binomial (db_size $db) (n_conjuncts_new $pattern)))
[33m--> prolog clause -->
[32mtotal_counts(A, B, C) :-
    db_size(B, D),
    n_conjuncts_new(A, E),
    cal_binomial(D, E, C).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(accumulator-x $num_list) (accumulator-x $num_list 1))
[33m--> prolog clause -->
[32m'accumulator-x'(A, B) :-
    'accumulator-x'(A, 1, B).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(accumulator-x $num_list $prev_value)  (
   if (== $num_list ()) $prev_value (let ($head $tail) (decons-atom $num_list) (accumulator-x $tail (* $head $prev_value)))
))
[33m--> prolog clause -->
[32m'accumulator-x'(A, B, C) :-
    ==(A, [], D),
    (   D==true
    ->  C=B
    ;   E=F,
        reduce([G, H], E),
        'decons-atom'(A, F),
        *(G, B, I),
        'accumulator-x'(H, I, C)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(compute-component-support $cps $db)
(collapse (sup-num $db (superpose $cps)) )
)
[33m--> prolog clause -->
[32m'compute-component-support'(A, B, C) :-
    findall(D,
            ( superpose(A, E),
              'sup-num'(B, E, D)
            ),
            C).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(ptrn-support $pattern $db)(
    let $cps (get-cnj-clouses $pattern) 
           (accumulator-x (compute-component-support $cps $db))
))
[33m--> prolog clause -->
[32m'ptrn-support'(A, B, C) :-
    D=E,
    'get-cnj-clouses'(A, E),
    'compute-component-support'(D, B, F),
    'accumulator-x'(F, C).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (prob $pattern $db $total_count) (// (sup-num $db $pattern) $total_count))
[33m--> prolog clause -->
[32mprob(A, B, C, D) :-
    'sup-num'(B, A, E),
    //(E, C, D).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(add-pattern $blks $db) (
let* ( ($pattern (cons-atom , $blks)) ($dummy (add-atom $db $pattern))) $pattern
))
[33m--> prolog clause -->
[32m'add-pattern'(A, B, C) :-
    C=D,
    'cons-atom'(',', A, D),
    true,
    'add-atom'(B, C, _).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (blk-prob $blk $db $total_count) (
    let $pattern (cons-atom , $blk) (prob $pattern $db $total_count)
  ))
[33m--> prolog clause -->
[32m'blk-prob'(A, B, C, D) :-
    E=F,
    'cons-atom'(',', A, F),
    prob(E, B, C, D).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(iprob-old $partition $db) 
    (accumulator-x (collapse  (blk-prob  (superpose $partition) $db)))                              
)
[33m--> prolog clause -->
[32m'iprob-old'(A, B, C) :-
    findall(partial('blk-prob', [D, B]),
            superpose(A, D),
            E),
    'accumulator-x'(E, C).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(iprob_ $partition $db $total_count)(
    if (== $partition ()) () (
        let* (
           ( ($head $tail) (decons-atom $partition))
           ($prob (blk-prob $head $db $total_count))
           ($dummy (iprob_ $tail $db $total_count))
        ) 
             (cons-atom $prob $dummy)
    )
))
[33m--> prolog clause -->
[32miprob_(A, B, C, D) :-
    ==(A, [], E),
    (   E==true
    ->  D=[]
    ;   F=G,
        reduce([H, I], F),
        'decons-atom'(A, G),
        J=K,
        'blk-prob'(H, B, C, K),
        L=M,
        iprob_(I, B, C, M),
        'cons-atom'(J, L, D)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(iprob $partition $db $total_count) (
    let $products (iprob_ $partition $db $total_count) (accumulator-x $products)
))
[33m--> prolog clause -->
[32miprob(A, B, C, D) :-
    E=F,
    iprob_(A, B, C, F),
    'accumulator-x'(E, D).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (isurp-old_ $partitions $db $total_count) (
    if (== $partitions ()) () (
        let* (
            (($head $tail) (decons-atom $partitions))
             ($res (iprob $head $db $total_count))
             ($dummy (isurp-old_ $tail $db $total_count)))
        (cons-atom $res $dummy)
    )
))
[33m--> prolog clause -->
[32m'isurp-old_'(A, B, C, D) :-
    ==(A, [], E),
    (   E==true
    ->  D=[]
    ;   F=G,
        reduce([H, I], F),
        'decons-atom'(A, G),
        J=K,
        iprob(H, B, C, K),
        L=M,
        'isurp-old_'(I, B, C, M),
        'cons-atom'(J, L, D)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (isurp-old $pattern $db $normalize)   
   (let* (
          (true  (println! "==== isurp-old surprisingness =====")) 
          ($total_count (total_counts $pattern $db) )
          ($pattern_prob (prob $pattern $db $total_count))
          ($partitions (partitions-wout-pattern (cdr-atom $pattern)))
          ($results  (isurp-old_  $partitions $db $total_count))
          (($emin $emax) (min-max $results))
          ($dst (dst_from_interval $emin $emax $pattern_prob))
           )
              (min ((if (== True $normalize) (// $dst (max $emax $pattern_prob)) $dst) 1.0))       
            ))
[33m--> prolog clause -->
[32m'isurp-old'(A, B, C, D) :-
    E=true,
    'println!'("==== isurp-old surprisingness =====", E),
    F=G,
    total_counts(A, B, G),
    H=I,
    prob(A, B, F, I),
    J=K,
    'cdr-atom'(A, L),
    'partitions-wout-pattern'(L, K),
    M=N,
    'isurp-old_'(J, B, F, N),
    O=P,
    reduce([Q, R], O),
    'min-max'(M, P),
    S=T,
    dst_from_interval(Q, R, H, T),
    ==(true, C, U),
    (   U==true
    ->  max(R, H, V),
        //(S, V, W)
    ;   W=S
    ),
    reduce([W, 1.0], X),
    min(X, D).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta runnable  -->
[36m!(import! &self ../../surprisingness/jsd)
[33m-->  prolog goal  -->[35m 
:- findall(A, 'import!'('&self', '../../surprisingness/jsd', A), _).
[33m^^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(do-jsd $l_tv $r_tv)(
    let* (
        ($_ (println! "=========== JSD SURP =========="))
        ($bins 10)                                             ($l_bd (mk_distribution_jsd $l_tv))                         ($r_bd (mk_distribution_jsd $r_tv))                             ($l_cdf (beta_cdf $l_bd $bins))
        ($r_cdf (beta_cdf $r_bd $bins))
        ($m_cdf (avrg_cdf $l_cdf $r_cdf))                      ($ld (kld $l_cdf $m_cdf))                              ($rd (kld $r_cdf $m_cdf))                              ($avg (avrg $ld $rd))                                  ($sqr-avg (sqrt-math $avg))
    )
        (py-call (round $sqr-avg 13))                                   ))
[33m--> prolog clause -->
[32m'do-jsd'(A, B, C) :-
    true,
    'println!'("=========== JSD SURP ==========", _),
    D=10,
    E=F,
    mk_distribution_jsd(A, F),
    G=H,
    mk_distribution_jsd(B, H),
    I=J,
    beta_cdf(E, D, J),
    K=L,
    beta_cdf(G, D, L),
    M=N,
    avrg_cdf(I, K, N),
    O=P,
    kld(I, M, P),
    Q=R,
    kld(K, M, R),
    S=T,
    avrg(O, Q, T),
    U=V,
    'sqrt-math'(S, V),
    'py-call'([round, U, 13], C).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta runnable  -->
[36m!(import! &self ../../surprisingness/IIsurp-old)
[33m-->  prolog goal  -->[35m 
:- findall(A,
           'import!'('&self', '../../surprisingness/IIsurp-old', A),
           _).
[33m^^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (collect-symbols $subPat $acc $position)
 (if (== $subPat ()) $acc
  (let* ( (($head $tail) (decons-atom $subPat))
          ($newAcc (if (== (get-metatype $head) Symbol) (cons-atom ($head $position) $acc) $acc))
          ($sum (+ 1 $position)) )
   (collect-symbols $tail $newAcc $sum) )))
[33m--> prolog clause -->
[32m'collect-symbols'(A, B, C, D) :-
    ==(A, [], E),
    (   E==true
    ->  D=B
    ;   F=G,
        reduce([H, I], F),
        'decons-atom'(A, G),
        J=K,
        'get-metatype'(H, L),
        ==(L, 'Symbol', M),
        (   M==true
        ->  reduce([H, C], N),
            'cons-atom'(N, B, K)
        ;   K=B
        ),
        O=P,
        +(1, C, P),
        'collect-symbols'(I, J, O, D)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (total_counts-iisurp $pattern $db) (cal_binomial-iisurp (db_size-iisurp $db) (n_conjuncts_new-iisurp $pattern)))
[33m--> prolog clause -->
[32m'total_counts-iisurp'(A, B, C) :-
    'db_size-iisurp'(B, D),
    'n_conjuncts_new-iisurp'(A, E),
    'cal_binomial-iisurp'(D, E, C).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(handle-symbols ($symb $idx) $link $nodes $pos $acc $matches $kb)
 (if (> $pos $idx) $matches
  (let* ( (($head $tail) (decons-atom $nodes))
          ($bool (== $idx $pos))
          ($newAcc (if (== $bool False) (union-atom $acc ($head))
                     (let* (($construct (cons-atom $new-var $tail)) ($interCons (union-atom $acc $construct))) (cons-atom $link $interCons))))
          ($newMatch-mid (if (== $bool True) (collapse (match $kb $newAcc $new-var)) $matches))
          ($newMatch (unique-atom $newMatch-mid)) )
   (handle-symbols ($symb $idx) $link $tail (+ 1 $pos) $newAcc $newMatch $kb) )))
[33m--> prolog clause -->
[32m'handle-symbols'([A, B],
                      C,
                      D,
                      E,
                      F,
                      G,
                      H,
                      I) :-
    >(E, B, J),
    (   J==true
    ->  I=G
    ;   K=L,
        reduce([M, N], K),
        'decons-atom'(D, L),
        O=P,
        ==(B, E, P),
        Q=R,
        ==(O, false, S),
        (   S==true
        ->  reduce([M], T),
            'union-atom'(F, T, R)
        ;   U=V,
            'cons-atom'(W, N, V),
            X=Y,
            'union-atom'(F, U, Y),
            'cons-atom'(C, X, R)
        ),
        Z=A1,
        ==(O, true, B1),
        (   B1==true
        ->  findall(W,
                    match(H, Q, W, W),
                    A1)
        ;   A1=G
        ),
        C1=D1,
        'unique-atom'(Z, D1),
        reduce([A, B], E1),
        +(1, E, F1),
        'handle-symbols'(E1,
                         C,
                         N,
                         F1,
                         Q,
                         C1,
                         H,
                         I)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(handle-getting-subpat $subPat $acc $idx $pos $originalConcept $substituteConcept)
 (if (> $pos $idx) (union-atom $acc $subPat)
  (let* ( (($head1 $tail1) (decons-atom $subPat))
          ($newAcc (if (== $pos $idx) (union-atom $acc ($substituteConcept)) (union-atom $acc ($head1)))) )
   (handle-getting-subpat $tail1 $newAcc $idx (+ 1 $pos) $originalConcept $substituteConcept) )))
[33m--> prolog clause -->
[32m'handle-getting-subpat'(A,
                             B,
                             C,
                             D,
                             E,
                             F,
                             G) :-
    >(D, C, H),
    (   H==true
    ->  'union-atom'(B, A, G)
    ;   I=J,
        reduce([K, L], I),
        'decons-atom'(A, J),
        M=N,
        ==(D, C, O),
        (   O==true
        ->  reduce([F], P),
            'union-atom'(B, P, N)
        ;   reduce([K], Q),
            'union-atom'(B, Q, N)
        ),
        +(1, D, R),
        'handle-getting-subpat'(L,
                                M,
                                C,
                                R,
                                E,
                                F,
                                G)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(handle-individual-elements $el1 $el2) (if (=alpha $el1 $el2) $el1 False))
[33m--> prolog clause -->
[32m'handle-individual-elements'(A, B, C) :-
    '=alpha'(A, B, D),
    (   D==true
    ->  C=A
    ;   C=false
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (get-subPat $tar $list $idx $acc $originalConcept $substituteConcept)
 (if (== $list ()) $acc
  (let* ( (($head1 $tail1) (decons-atom $list))
          (($new-subPat $bool1) (handle-checking-subpat $head1 $head1 $tar))
          ($outSubpat (if (== $bool1 True) (handle-getting-subpat $head1 () $idx 0 $originalConcept $substituteConcept) $head1))
          ($newAcc (cons-atom $outSubpat $acc)) )
   (get-subPat $tar $tail1 $idx $newAcc $originalConcept $substituteConcept) )))
[33m--> prolog clause -->
[32m'get-subPat'(A, B, C, D, E, F, G) :-
    ==(B, [], H),
    (   H==true
    ->  G=D
    ;   I=J,
        reduce([K, L], I),
        'decons-atom'(B, J),
        M=N,
        reduce([_, O], M),
        'handle-checking-subpat'(K, K, A, N),
        P=Q,
        ==(O, true, R),
        (   R==true
        ->  'handle-getting-subpat'(K,
                                    [],
                                    C,
                                    0,
                                    E,
                                    F,
                                    Q)
        ;   Q=K
        ),
        S=T,
        'cons-atom'(P, D, T),
        'get-subPat'(A, L, C, S, E, F, G)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(handle-checking-subpat $subPat1 $subPat1-copy $subPat2)
 (if (== $subPat1 ()) ($subPat1-copy True)
  (let* ( (($head1 $tail1) (decons-atom $subPat1)) (($head2 $tail2) (decons-atom $subPat2)) )
   (if (not (=alpha $head1 $head2)) ($subPat1-copy False) (handle-checking-subpat $tail1 $subPat1-copy $tail2)) )))
[33m--> prolog clause -->
[32m'handle-checking-subpat'(A, B, C, D) :-
    ==(A, [], E),
    (   E==true
    ->  reduce([B, true], D)
    ;   F=G,
        reduce([H, I], F),
        'decons-atom'(A, G),
        J=K,
        reduce([L, M], J),
        'decons-atom'(C, K),
        '=alpha'(H, L, N),
        not(N, O),
        (   O==true
        ->  reduce([B, false], D)
        ;   'handle-checking-subpat'(I, B, M, D)
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(handle-rmvEl $subPat1 $subPat1-copy $subPat2)
 (if (== $subPat1 ()) (empty)
  (let* ( (($head1 $tail1) (decons-atom $subPat1)) (($head2 $tail2) (decons-atom $subPat2)) )
   (if (not (=alpha $head1 $head2)) $subPat1-copy (handle-rmvEl $tail1 $subPat1-copy $tail2)) )))
[33m--> prolog clause -->
[32m'handle-rmvEl'(A, B, C, D) :-
    ==(A, [], E),
    (   E==true
    ->  empty(D)
    ;   F=G,
        reduce([H, I], F),
        'decons-atom'(A, G),
        J=K,
        reduce([L, M], J),
        'decons-atom'(C, K),
        '=alpha'(H, L, N),
        not(N, O),
        (   O==true
        ->  D=B
        ;   'handle-rmvEl'(I, B, M, D)
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (handle-symbol-main $expr $subpat-sup $link $nodes $pos $acc $matches $db $full-conjunct $subPat $total-count)
 (let* ( (($symb $idx) $expr)
         ($main-count (size-atom $subpat-sup))
         ($filterd-sup-for-symb (collapse (filter-symbol-from-support (superpose $subpat-sup) $symb)))
         ($substituteSymbs-mid (handle-symbols $expr $link $nodes $pos $acc $matches $db))
         ($subsy-inter (unique-atom $substituteSymbs-mid))
         ($substituteSymbs (subtraction-atom $subsy-inter ($symb))) )
  (if (== $substituteSymbs ()) (empty)
   (let* ( ($superSubpattern (collapse (ret-supSize (superpose $substituteSymbs) $link $nodes $filterd-sup-for-symb $symb $idx $db))) )
    (if (== $superSubpattern ()) (empty)
     (let* ( ($max-probs (collapse (handle-super-symbols-conjunct (superpose $superSubpattern) $full-conjunct $subPat $db $main-count $total-count $idx $link $symb max)))
             ($upper-bound (max-atom $max-probs))
             ($min-probs (collapse (handle-super-symbols-conjunct (superpose $superSubpattern) $full-conjunct $subPat $db $main-count $total-count $idx $link $symb min)))
             ($lower-bound (min-atom $min-probs)) )
      ($upper-bound $lower-bound)))))))
[33m--> prolog clause -->
[32m'handle-symbol-main'(A,
                          B,
                          C,
                          D,
                          E,
                          F,
                          G,
                          H,
                          I,
                          J,
                          K,
                          L) :-
    M=A,
    reduce([N, O], M),
    P=Q,
    'size-atom'(B, Q),
    R=S,
    findall(T,
            ( superpose(B, U),
              'filter-symbol-from-support'(U, N, T)
            ),
            S),
    V=W,
    'handle-symbols'(A,
                     C,
                     D,
                     E,
                     F,
                     G,
                     H,
                     W),
    X=Y,
    'unique-atom'(V, Y),
    Z=A1,
    reduce([N], B1),
    'subtraction-atom'(X, B1, A1),
    ==(Z, [], C1),
    (   C1==true
    ->  empty(L)
    ;   D1=E1,
        findall(F1,
                ( superpose(Z, G1),
                  'ret-supSize'(G1,
                                C,
                                D,
                                R,
                                N,
                                O,
                                H,
                                F1)
                ),
                E1),
        ==(D1, [], H1),
        (   H1==true
        ->  empty(L)
        ;   I1=J1,
            findall(K1,
                    ( superpose(D1, L1),
                      'handle-super-symbols-conjunct'(L1,
                                                      I,
                                                      J,
                                                      H,
                                                      P,
                                                      K,
                                                      O,
                                                      C,
                                                      N,
                                                      max,
                                                      K1)
                    ),
                    J1),
            M1=N1,
            'max-atom'(I1, N1),
            O1=P1,
            findall(Q1,
                    ( superpose(D1, R1),
                      'handle-super-symbols-conjunct'(R1,
                                                      I,
                                                      J,
                                                      H,
                                                      P,
                                                      K,
                                                      O,
                                                      C,
                                                      N,
                                                      min,
                                                      Q1)
                    ),
                    P1),
            S1=T1,
            'min-atom'(O1, T1),
            reduce([M1, S1], L)
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(handle-super-symbols-conjunct ($sympat $potsymb $sup-size-for-changed-symb $actual-support) $full-conjunct $subPat $db $main-count-of-subpattern $total-count $idx $link $symb $maxormin)
 (let* ( ($completed-conjunct-mid (get-subPat $subPat $full-conjunct (+ 1 $idx) () $symb $potsymb))
         ($completed-conjunct (cons-atom , $completed-conjunct-mid))
         ($coherence (nary-coherence $potsymb $subPat $actual-support $idx $db $link))
         ($conjunct-sup (collapse (match $db $completed-conjunct $completed-conjunct)))
         ($msize (size-atom $conjunct-sup))
         ($prob (// $msize $total-count))
         ($down-weight (// $main-count-of-subpattern $sup-size-for-changed-symb))
         ($factor (if (== $maxormin max) (max-factor $coherence) (min-factor $coherence)))
         ($final-prob (* $factor (* $prob $down-weight))) )
  $final-prob))
[33m--> prolog clause -->
[32m'handle-super-symbols-conjunct'([_, A, B, C],
                                     D,
                                     E,
                                     F,
                                     G,
                                     H,
                                     I,
                                     J,
                                     K,
                                     L,
                                     M) :-
    N=O,
    +(1, I, P),
    'get-subPat'(E, D, P, [], K, A, O),
    Q=R,
    'cons-atom'(',', N, R),
    S=T,
    'nary-coherence'(A, E, C, I, F, J, T),
    U=V,
    findall(Q, match(F, Q, Q, Q), V),
    W=X,
    'size-atom'(U, X),
    Y=Z,
    //(W, H, Z),
    A1=B1,
    //(G, B, B1),
    C1=D1,
    ==(L, max, E1),
    (   E1==true
    ->  'max-factor'(S, D1)
    ;   'min-factor'(S, D1)
    ),
    M=F1,
    *(Y, A1, G1),
    *(C1, G1, F1).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(ret-supSize $potSymb $link $nodes $support $symb $idx $db)
 (let* ( ($substitutedPattern (change-symb $link $nodes $potSymb $idx 0 ()))
         ($substitutedSupport (collapse (match $db $substitutedPattern $substitutedPattern)))
         ($filter-potentital (collapse (filter-symbol-from-support (superpose $substitutedSupport) $potSymb)))
         ($common (intersection-atom $support $filter-potentital))
         ($support-of-subpat (size-atom $substitutedSupport))
         ($size-common (size-atom $common)) )
  (if (== (size-atom $support) $size-common) ($substitutedPattern $potSymb $support-of-subpat $substitutedSupport) (empty)) ))
[33m--> prolog clause -->
[32m'ret-supSize'(A,
                   B,
                   C,
                   D,
                   _,
                   E,
                   F,
                   G) :-
    H=I,
    'change-symb'(B, C, A, E, 0, [], I),
    J=K,
    findall(H, match(F, H, H, H), K),
    L=M,
    findall(N,
            ( superpose(J, O),
              'filter-symbol-from-support'(O, A, N)
            ),
            M),
    P=Q,
    'intersection-atom'(D, L, Q),
    R=S,
    'size-atom'(J, S),
    T=U,
    'size-atom'(P, U),
    'size-atom'(D, V),
    ==(V, T, W),
    (   W==true
    ->  reduce([H, A, R, J], G)
    ;   empty(G)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(change-symb $link $nodes $symb $idx $pos $acc)
 (if (> $pos $idx) $acc
  (let* ( (($head $tail) (decons-atom $nodes))
          ($bool (== $idx $pos))
          ($newAcc (if (== $bool False) (union-atom $acc ($head))
                     (let* (($construct (cons-atom $symb $tail)) ($interCons (union-atom $acc $construct))) (cons-atom $link $interCons)))) )
   (change-symb $link $tail $symb $idx (+ 1 $pos) $newAcc) )))
[33m--> prolog clause -->
[32m'change-symb'(A, B, C, D, E, F, G) :-
    >(E, D, H),
    (   H==true
    ->  G=F
    ;   I=J,
        reduce([K, L], I),
        'decons-atom'(B, J),
        M=N,
        ==(D, E, N),
        O=P,
        ==(M, false, Q),
        (   Q==true
        ->  reduce([K], R),
            'union-atom'(F, R, P)
        ;   S=T,
            'cons-atom'(C, L, T),
            U=V,
            'union-atom'(F, S, V),
            'cons-atom'(A, U, P)
        ),
        +(1, E, W),
        'change-symb'(A,
                      L,
                      C,
                      D,
                      W,
                      O,
                      G)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(recieve-candidate $subPat $db $full-conjunct $total-count)
 (let* ( ($subPat-sup (collapse (match $db $subPat $subPat)))
         ($link (car-atom $subPat))
         ($nodes (cdr-atom $subPat))
         ($symbs (collect-symbols $nodes () 0))
         ($out2 (collapse (handle-symbol-main (superpose $symbs) $subPat-sup $link $nodes 0 () () $db $full-conjunct $subPat $total-count))) )
  (if (== $out2 ()) (empty)
   (let* ( ($flattend (handle-list-interval $out2 ()))
           ($ret-max (if (== $flattend ()) () (max-atom $flattend)))
           ($ret-min (if (== $flattend ()) () (min-atom $flattend))) )
    ($ret-max $ret-min))))

)
[33m--> prolog clause -->
[32m'recieve-candidate'(A, B, C, D, E) :-
    F=G,
    findall(A, match(B, A, A, A), G),
    H=I,
    'car-atom'(A, I),
    J=K,
    'cdr-atom'(A, K),
    L=M,
    'collect-symbols'(J, [], 0, M),
    N=O,
    findall(P,
            ( superpose(L, Q),
              'handle-symbol-main'(Q,
                                   F,
                                   H,
                                   J,
                                   0,
                                   [],
                                   [],
                                   B,
                                   C,
                                   A,
                                   D,
                                   P)
            ),
            O),
    ==(N, [], R),
    (   R==true
    ->  empty(E)
    ;   S=T,
        'handle-list-interval'(N, [], T),
        U=V,
        ==(S, [], W),
        (   W==true
        ->  V=[]
        ;   'max-atom'(S, V)
        ),
        X=Y,
        ==(S, [], Z),
        (   Z==true
        ->  Y=[]
        ;   'min-atom'(S, Y)
        ),
        reduce([U, X], E)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(get-set-prob-intervals-nary $conjunct-w-comma $db $total_count)
 (let* ( ($conjunct (if (== (car-atom $conjunct-w-comma) ,) (cdr-atom $conjunct-w-comma) ($conjunct-w-comma)))
         ($interval-list (collapse (recieve-candidate (superpose $conjunct) $db $conjunct $total_count)))
         ($all-fn-sups (handle-list-interval $interval-list ()))
         ($retval-max (if (== $all-fn-sups ()) () (collapse(max-atom $all-fn-sups))))
         ($retval-min (if (== $all-fn-sups ()) () (collapse(min-atom $all-fn-sups)))) 
         ($out-ans (union-atom $retval-min $retval-max
         ))
         
         )
  $out-ans))
[33m--> prolog clause -->
[32m'get-set-prob-intervals-nary'(A, B, C, D) :-
    E=F,
    'car-atom'(A, G),
    ==(G, ',', H),
    (   H==true
    ->  'cdr-atom'(A, F)
    ;   reduce([A], F)
    ),
    I=J,
    findall(K,
            ( superpose(E, L),
              'recieve-candidate'(L, B, E, C, K)
            ),
            J),
    M=N,
    'handle-list-interval'(I, [], N),
    O=P,
    ==(M, [], Q),
    (   Q==true
    ->  P=[]
    ;   findall(R, 'max-atom'(M, R), P)
    ),
    S=T,
    ==(M, [], U),
    (   U==true
    ->  T=[]
    ;   findall(V, 'min-atom'(M, V), T)
    ),
    D=W,
    'union-atom'(S, O, W).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(filter-symbol-from-support $sup $symb) (subtraction-atom $sup ($symb)))
[33m--> prolog clause -->
[32m'filter-symbol-from-support'(A, B, C) :-
    reduce([B], D),
    'subtraction-atom'(A, D, C).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(random-coherence-nary) 0.5)
[33m--> prolog clause -->
[32m'random-coherence-nary'(0.5).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(nary-coherence $potsymb $subPat $actual-support $idx $db $link)
 (if (<= (size-atom $actual-support) 1) (random-coherence-nary)
  (let* ( ($pairwise (cart-helper-set 2 $actual-support ()))
          ($uniquePairWise (fun $pairwise ()))
          ($pair-H (collapse (calcom-nary (superpose $uniquePairWise) $db $idx $link $potsymb)))
          ($sum-pair-H (add-the-coherence $pair-H))
          ($H-joint-approx (// (* $sum-pair-H 2) (* (size-atom $actual-support) (- (size-atom $actual-support) 1)))) )
   $H-joint-approx)))
[33m--> prolog clause -->
[32m'nary-coherence'(A, _, B, C, D, E, F) :-
    'size-atom'(B, G),
    <=(G, 1, H),
    (   H==true
    ->  'random-coherence-nary'(F)
    ;   I=J,
        'cart-helper-set'(2, B, [], J),
        K=L,
        fun(I, [], L),
        M=N,
        findall(O,
                ( superpose(K, P),
                  'calcom-nary'(P,
                                D,
                                C,
                                E,
                                A,
                                O)
                ),
                N),
        Q=R,
        'add-the-coherence'(M, R),
        F=S,
        *(Q, 2, T),
        'size-atom'(B, U),
        'size-atom'(B, V),
        -(V, 1, W),
        *(U, W, X),
        //(T, X, S)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(=(calcom-nary ($first $second) $db $idx $link $potsymb)
 (if (== $first $second) (empty)
  (let* ( ($other-inherited-first (handle-symbols ($potsymb $idx) $link (cdr-atom $first) 0 () () $db))
          ($other-inherited-second (handle-symbols ($potsymb $idx) $link (cdr-atom $second) 0 () () $db))
          ($inter (intersection-atom $other-inherited-first $other-inherited-second))
          ($inter-len (size-atom $inter))
          ($avglen (// (+ (size-atom $other-inherited-first) (size-atom $other-inherited-second)) 2))
          ($paircoh (// $inter-len $avglen)) )
   $paircoh)))
[33m--> prolog clause -->
[32m'calcom-nary'([A, B], C, D, E, F, G) :-
    ==(A, B, H),
    (   H==true
    ->  empty(G)
    ;   I=J,
        reduce([F, D], K),
        'cdr-atom'(A, L),
        'handle-symbols'(K, E, L, 0, [], [], C, J),
        M=N,
        reduce([F, D], O),
        'cdr-atom'(B, P),
        'handle-symbols'(O, E, P, 0, [], [], C, N),
        Q=R,
        'intersection-atom'(I, M, R),
        S=T,
        'size-atom'(Q, T),
        U=V,
        'size-atom'(I, W),
        'size-atom'(M, X),
        +(W, X, Y),
        //(Y, 2, V),
        G=Z,
        //(S, U, Z)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (IIsurp-old-nary $pattern $db $normalize)
 (let* ( ($_ (println! "==== IIsurp-old-nary surprisingness ====="))
         ($total_count (total_counts-iisurp $pattern $db))
         ($psup (collapse (match $db $pattern $pattern)))
         ($pattern_prob (// (size-atom $psup) $total_count))
         ($partitions (partitions $pattern))
         ($results-inter (isurp-old_iisurp $partitions $db $total_count))
         ($subset-results (get-set-prob-intervals-nary $pattern $db $total_count))
         ($results (if (not (== $subset-results ())) (union-atom $results-inter $subset-results) $results-inter))
         ($emin (min-atom $results))
         ($emax (max-atom $results))
         ($dst (dst-from-interval-iisurp $emin $emax $pattern_prob))
         
          )
  (min-atom ((if (== True $normalize) (// $dst (max-atom ($emax $pattern_prob))) $dst) 1.0))

  
  ))
[33m--> prolog clause -->
[32m'IIsurp-old-nary'(A, B, C, D) :-
    true,
    'println!'("==== IIsurp-old-nary surprisingness =====", _),
    E=F,
    'total_counts-iisurp'(A, B, F),
    G=H,
    findall(A, match(B, A, A, A), H),
    I=J,
    'size-atom'(G, K),
    //(K, E, J),
    L=M,
    partitions(A, M),
    N=O,
    'isurp-old_iisurp'(L, B, E, O),
    P=Q,
    'get-set-prob-intervals-nary'(A, B, E, Q),
    R=S,
    ==(P, [], T),
    not(T, U),
    (   U==true
    ->  'union-atom'(N, P, S)
    ;   S=N
    ),
    V=W,
    'min-atom'(R, W),
    X=Y,
    'max-atom'(R, Y),
    Z=A1,
    'dst-from-interval-iisurp'(V, X, I, A1),
    ==(true, C, B1),
    (   B1==true
    ->  reduce([X, I], C1),
        'max-atom'(C1, D1),
        //(Z, D1, E1)
    ;   E1=Z
    ),
    reduce([E1, 1.0], F1),
    'min-atom'(F1, D).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (IIsurp-old-nary $pattern $db $isurp $normalize $db_ratio )
 (let* ( ($_ (println! "==== IIsurp-nary surprisingness ====="))
         ($total_count (total_counts-iisurp $pattern $db))
         
        ($results-inter (ji_prob_est_interval $pattern $db $db_ratio))
        (($emin_mid $emax_mid ) $results-inter)
        ($emp (emp-prob-pbs $pattern $db $emax_mid $db_ratio))
         ($subset-results (get-set-prob-intervals-nary $pattern $db $total_count))
         ($results (if (not (== $subset-results ())) (union-atom $results-inter $subset-results) $results-inter))
         ($emin (min-atom $results))
         ($emax (max-atom $results))
         ($dst (dst_from_interval $emin $emax $emp))
         ($maxprb (max-atom ($emp $emax)))
         )
        (min-atom ((if $normalize (// $dst $maxprb) $dst) 1.0))


  
  ))
[33m--> prolog clause -->
[32m'IIsurp-old-nary'(A, B, _, C, D, E) :-
    true,
    'println!'("==== IIsurp-nary surprisingness =====", _),
    F=G,
    'total_counts-iisurp'(A, B, G),
    H=I,
    ji_prob_est_interval(A, B, D, I),
    J=H,
    reduce([_, K], J),
    L=M,
    'emp-prob-pbs'(A, B, K, D, M),
    N=O,
    'get-set-prob-intervals-nary'(A, B, F, O),
    P=Q,
    ==(N, [], R),
    not(R, S),
    (   S==true
    ->  'union-atom'(H, N, Q)
    ;   Q=H
    ),
    T=U,
    'min-atom'(P, U),
    V=W,
    'max-atom'(P, W),
    X=Y,
    dst_from_interval(T, V, L, Y),
    Z=A1,
    reduce([L, V], B1),
    'max-atom'(B1, A1),
    (   C==true
    ->  //(X, Z, C1)
    ;   C1=X
    ),
    reduce([C1, 1.0], D1),
    'min-atom'(D1, E).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta runnable  -->
[36m!(import! &self ../../frequent-pattern-miner/valuation)
[33m-->  prolog goal  -->[35m 
:- findall(A,
           'import!'('&self', '../../frequent-pattern-miner/valuation', A),
           _).
[33m^^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (get_variables_with_index $queue $current_index $acc_vars)
    (if (== $queue ())
        ($acc_vars $current_index)
        (let* (
                ($front (car-atom $queue))
                ($rest (cdr-atom $queue))
                ($is_var (== (get-metatype $front) Variable))
                ($new_acc (if $is_var (union-atom $acc_vars (($front $current_index))) $acc_vars))
                ($components (if (== (get-metatype $front) Expression)
                                 $front
                                 ()))
                ($new_queue (union-atom $rest $components))
                ($new_index (+ $current_index 1))
            )
            (get_variables_with_index $new_queue $new_index $new_acc)
        )
    )
)
[33m--> prolog clause -->
[32mget_variables_with_index(A, B, C, D) :-
    ==(A, [], E),
    (   E==true
    ->  reduce([C, B], D)
    ;   F=G,
        'car-atom'(A, G),
        H=I,
        'cdr-atom'(A, I),
        J=K,
        'get-metatype'(F, L),
        ==(L, 'Variable', K),
        M=N,
        (   J==true
        ->  reduce([F, B], O),
            reduce([O], P),
            'union-atom'(C, P, N)
        ;   N=C
        ),
        Q=R,
        'get-metatype'(F, S),
        ==(S, 'Expression', T),
        (   T==true
        ->  R=F
        ;   R=[]
        ),
        U=V,
        'union-atom'(H, Q, V),
        W=X,
        +(B, 1, X),
        get_variables_with_index(U, W, M, D)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (get_variables_for_pattern $pattern)
    (let* (
            (($vars $_) (get_variables_with_index $pattern 0 ()))
        )
        (superpose $vars)
    )
)
[33m--> prolog clause -->
[32mget_variables_for_pattern(A, B) :-
    C=D,
    reduce([E, _], C),
    get_variables_with_index(A, 0, [], D),
    superpose(E, B).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (get_value_at_index $pattern $index)
    (let* (
            (($val $_) (get_value_at_index_helper $pattern $index 0))
        )
        $val
    )
)
[33m--> prolog clause -->
[32mget_value_at_index(A, B, C) :-
    D=E,
    reduce([C, _], D),
    get_value_at_index_helper(A, B, 0, E).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (get_value_at_index_helper $queue $target_index $current_index)
    (if (== $queue ())
        (() $current_index)
        (let* (
                ($front (car-atom $queue))
                ($rest (cdr-atom $queue))
            )
            (if (== $current_index $target_index)
                ($front $current_index)
                (let* (
                        ($components (if (== (get-metatype $front) Expression)
                                        $front
                                         ()))
                        ($new_queue (union-atom $rest $components))
                        ($new_index (+ $current_index 1))
                    )
                    (get_value_at_index_helper $new_queue $target_index $new_index)
                )
            )
        )
    )
)
[33m--> prolog clause -->
[32mget_value_at_index_helper(A, B, C, D) :-
    ==(A, [], E),
    (   E==true
    ->  D=[[], C]
    ;   F=G,
        'car-atom'(A, G),
        H=I,
        'cdr-atom'(A, I),
        ==(C, B, J),
        (   J==true
        ->  reduce([F, C], D)
        ;   K=L,
            'get-metatype'(F, M),
            ==(M, 'Expression', N),
            (   N==true
            ->  L=F
            ;   L=[]
            ),
            O=P,
            'union-atom'(H, K, P),
            Q=R,
            +(C, 1, R),
            get_value_at_index_helper(O, B, Q, D)
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (get_vals $list $index $vals)
    (if (== $list ())
        $vals
        (let* (
                ($head (car-atom $list))
                ($tail (cdr-atom $list))
                ($val (get_value_at_index $head $index))
            )
            (get_vals $tail $index (cons-atom $val $vals)))
            )
)
[33m--> prolog clause -->
[32mget_vals(A, B, C, D) :-
    ==(A, [], E),
    (   E==true
    ->  D=C
    ;   F=G,
        'car-atom'(A, G),
        H=I,
        'cdr-atom'(A, I),
        J=K,
        get_value_at_index(F, B, K),
        'cons-atom'(J, C, L),
        get_vals(H, B, L, D)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (valuation $pattern $dbspace)
    (if (== (get-metatype $pattern) Variable)
        (unique-atom (collapse (match $dbspace $pattern $pattern)))
        (let* (
            (($list_vars $index) (get_variables_for_pattern $pattern))
            ($satisfy (unique-atom (collapse (match $dbspace $pattern $pattern))))
            ($val (get_vals $satisfy $index ($list_vars)))
            ($final (unique-atom $val))
            )
            $final
        )
    )
    
)
[33m--> prolog clause -->
[32mvaluation(A, B, C) :-
    'get-metatype'(A, D),
    ==(D, 'Variable', E),
    (   E==true
    ->  findall(A, match(B, A, A, A), F),
        'unique-atom'(F, C)
    ;   G=H,
        reduce([I, J], G),
        get_variables_for_pattern(A, H),
        K=L,
        findall(A, match(B, A, A, A), M),
        'unique-atom'(M, L),
        N=O,
        reduce([I], P),
        get_vals(K, J, P, O),
        C=Q,
        'unique-atom'(N, Q)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta runnable  -->
[36m!(import! &self ../../frequent-pattern-miner/shallow-abstractions)
[33m-->  prolog goal  -->[35m 
:- findall(A,
           'import!'('&self',
                     '../../frequent-pattern-miner/shallow-abstractions',
                     A),
           _).
[33m^^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (shallow_abstractions $valuations $history $current_index)
    (if (== $valuations ())
        ()
        (let* (
            ($head (car-atom $valuations))
            ($tail (cdr-atom $valuations))
            (($vals $abstractions $index) (get_abstractions $head $history $current_index))
            ($newhistory (cons-atom ($vals $abstractions) $history))
            ($abstractions_tail (shallow_abstractions $tail $newhistory $index))
        )
            (cons-atom $abstractions $abstractions_tail)
        )
    )
)
[33m--> prolog clause -->
[32mshallow_abstractions(A, B, C, D) :-
    ==(A, [], E),
    (   E==true
    ->  D=[]
    ;   F=G,
        'car-atom'(A, G),
        H=I,
        'cdr-atom'(A, I),
        J=K,
        reduce([L, M, N], J),
        get_abstractions(F, B, C, K),
        O=P,
        reduce([L, M], Q),
        'cons-atom'(Q, B, P),
        R=S,
        shallow_abstractions(H, O, N, S),
        'cons-atom'(M, R, D)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (check_val $history $val)
    (if (== $history ())
        (False $val)
        (let* (
                (($head $abstraction) (car-atom $history))
                ($tail (cdr-atom $history))
            )
            (if (== $head $val)
                (True $abstraction)
                (check_val $tail $val)
            )
        )
    )
)
[33m--> prolog clause -->
[32mcheck_val(A, B, C) :-
    ==(A, [], D),
    (   D==true
    ->  C=[false, B]
    ;   E=F,
        reduce([G, H], E),
        'car-atom'(A, F),
        I=J,
        'cdr-atom'(A, J),
        ==(G, B, K),
        (   K==true
        ->  C=[true, H]
        ;   check_val(I, B, C)
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (get_abstractions $valuations $history $current_index)
    (if (== $valuations ())
        ()
        (let* (
            
            ($vals (superpose $valuations))
            (($found $res) (check_val $history $vals))
            (($abstraction $next_index) (if $found 
                                            ($res $current_index)
                                            (if (== (get-metatype $vals) Expression) 
                                            (let* (
                                                (($link $nodes) (decons-atom $vals))
                                                (($result $index) (get_abstraction $nodes $current_index () $current_index))
                                                ) ((cons-atom $link $result) $index))
                                            (if (== (get-metatype $vals) Variable)
                                                ((fromNumber $current_index) (+ $current_index 1)) 
                                                ($vals $current_index)
                                        )))
                                    )
        )
        ($vals $abstraction $next_index)
        )
    )
)
[33m--> prolog clause -->
[32mget_abstractions(A, B, C, D) :-
    ==(A, [], E),
    (   E==true
    ->  D=[]
    ;   F=G,
        superpose(A, G),
        H=I,
        reduce([J, K], H),
        check_val(B, F, I),
        L=M,
        reduce([N, O], L),
        (   J==true
        ->  reduce([K, C], M)
        ;   'get-metatype'(F, P),
            ==(P, 'Expression', Q),
            (   Q==true
            ->  R=S,
                reduce([T, U], R),
                'decons-atom'(F, S),
                V=W,
                reduce([X, Y], V),
                get_abstraction(U, C, [], C, W),
                'cons-atom'(T, X, Z),
                reduce([Z, Y], M)
            ;   'get-metatype'(F, A1),
                ==(A1, 'Variable', B1),
                (   B1==true
                ->  fromNumber(C, C1),
                    +(C, 1, D1),
                    reduce([C1, D1], M)
                ;   reduce([F, C], M)
                )
            )
        ),
        reduce([F, N, O], D)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (find_index_his $list $val $index)
    (if (== $list ())
        ()
        (let* (
                ($head (car-atom $list))
                ($tail (cdr-atom $list))
            )
            (if (== $head $val)
                (fromNumber $index)
                (find_index_his $tail $val (+ $index 1))
            )
        )
    )
)
[33m--> prolog clause -->
[32mfind_index_his(A, B, C, D) :-
    ==(A, [], E),
    (   E==true
    ->  D=[]
    ;   F=G,
        'car-atom'(A, G),
        H=I,
        'cdr-atom'(A, I),
        ==(F, B, J),
        (   J==true
        ->  fromNumber(C, D)
        ;   +(C, 1, K),
            find_index_his(H, B, K, D)
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (get_abstraction $valuation $var_index $history $current_index)
    (if (== $valuation ())
        (() $current_index)
        (let* (
                ($head (car-atom $valuation))
                ($tail (cdr-atom $valuation))
                (($abstraction $new_history $next_index) (if (== (intersection-atom ($head) $history) ())
                                                            ((fromNumber $current_index) (union-atom $history ($head)) (+ $current_index 1))
                                                            ((find_index_his $history $head $var_index) $history $current_index)
                                                          ))
                (($abstractions_tail $rest_index) (get_abstraction $tail $var_index $new_history $next_index))
            )
            ((union-atom ($abstraction) $abstractions_tail) $rest_index)
        )
    )
)
[33m--> prolog clause -->
[32mget_abstraction(A, B, C, D, E) :-
    ==(A, [], F),
    (   F==true
    ->  E=[[], D]
    ;   G=H,
        'car-atom'(A, H),
        I=J,
        'cdr-atom'(A, J),
        K=L,
        reduce([M, N, O], K),
        reduce([G], P),
        'intersection-atom'(P, C, Q),
        ==(Q, [], R),
        (   R==true
        ->  fromNumber(D, S),
            reduce([G], T),
            'union-atom'(C, T, U),
            +(D, 1, V),
            reduce([S, U, V], L)
        ;   find_index_his(C, G, B, W),
            reduce([W, C, D], L)
        ),
        X=Y,
        reduce([Z, A1], X),
        get_abstraction(I, B, N, O, Y),
        reduce([M], B1),
        'union-atom'(B1, Z, C1),
        reduce([C1, A1], E)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta runnable  -->
[36m!(import! &self ../../frequent-pattern-miner/specialization)
[33m-->  prolog goal  -->[35m 
:- findall(A,
           'import!'('&self', '../../frequent-pattern-miner/specialization', A),
           _).
[33m^^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (specialization $pattern $shallow_abstractions)
    (let* (
        ($spec (substitute $pattern $shallow_abstractions))
        ($res (if (== (get-metatype $pattern) Variable) (let $head (car-atom $spec) (car-atom $head)) (car-atom $spec)))
    )
    $res
    )
)
[33m--> prolog clause -->
[32mspecialization(A, B, C) :-
    D=E,
    substitute(A, B, E),
    C=F,
    'get-metatype'(A, G),
    ==(G, 'Variable', H),
    (   H==true
    ->  I=J,
        'car-atom'(D, J),
        'car-atom'(I, F)
    ;   'car-atom'(D, F)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta runnable  -->
[36m!(import! &self ../../frequent-pattern-miner/candidate)
[33m-->  prolog goal  -->[35m 
:- findall(A,
           'import!'('&self', '../../frequent-pattern-miner/candidate', A),
           _).
[33m^^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (candidatepattern $specializations $minsup $dbspace)
        (let* ( 
                (true (println! "==== Candidate Pattern started ====="))
                ($specializedvar (replacev $specializations))
                ($result (sup-num $dbspace $specializedvar))
                ($add (if (>= $result $minsup) ($specializedvar $specializations $result) ()))
            ) 
        $add
))
[33m--> prolog clause -->
[32mcandidatepattern(A, B, C, D) :-
    E=true,
    'println!'("==== Candidate Pattern started =====", E),
    F=G,
    replacev(A, G),
    H=I,
    'sup-num'(C, F, I),
    D=J,
    >=(H, B, K),
    (   K==true
    ->  reduce([F, A, H], J)
    ;   J=[]
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (miner $pattern $dbspace $minsup)
    (if (== $pattern ())
        ()
        (let*(
                ($vals (collapse (valuation $pattern $dbspace)))
                ($shallow_abstractions (unique-atom (collapse (shallow_abstractions $vals () 0))))
                ($specialized (specialization $pattern (superpose $shallow_abstractions)))
                ($candidates (candidatepattern $specialized $minsup $dbspace))
                (true (println! "==== Candidate Pattern ended ====="))
            )
            $candidates
        )
    )
)
[33m--> prolog clause -->
[32mminer(A, B, C, D) :-
    ==(A, [], E),
    (   E==true
    ->  D=[]
    ;   F=G,
        findall(H, valuation(A, B, H), G),
        I=J,
        findall(K, shallow_abstractions(F, [], 0, K), L),
        'unique-atom'(L, J),
        M=N,
        superpose(I, O),
        specialization(A, O, N),
        D=P,
        candidatepattern(M, C, B, P),
        Q=true,
        'println!'("==== Candidate Pattern ended =====", Q)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (has_nested_expression_with_respect_to $parent $candidate)
   (if (== $parent ())
       False
       (let* (
              ($headP (if (== (get-metatype $parent) Variable) (car-atom ($parent)) (car-atom $parent)))
              ($tailP (if (== (get-metatype $parent) Variable) (cdr-atom ($parent)) (cdr-atom $parent)))
              ($headC (if (== (get-metatype $parent) Variable) (car-atom ($candidate)) (car-atom $candidate)))
              ($tailC (if (== (get-metatype $parent) Variable) (cdr-atom ($candidate)) (cdr-atom $candidate)))
          )

          (if (== (get-metatype $headP) Variable)
                            (if (== (get-metatype $headC) Expression)
                  True
                  False)
                            (if (and (== (get-metatype $headP) Expression)
                       (== (get-metatype $headC) Expression))
                  (or (has_nested_expression_with_respect_to $headP $headC)
                      (has_nested_expression_with_respect_to $tailP $tailC))
                                    (has_nested_expression_with_respect_to $tailP $tailC)
              )
          )
       )
   )
)
[33m--> prolog clause -->
[32mhas_nested_expression_with_respect_to(A, B, C) :-
    ==(A, [], D),
    (   D==true
    ->  C=false
    ;   E=F,
        'get-metatype'(A, G),
        ==(G, 'Variable', H),
        (   H==true
        ->  reduce([A], I),
            'car-atom'(I, F)
        ;   'car-atom'(A, F)
        ),
        J=K,
        'get-metatype'(A, L),
        ==(L, 'Variable', M),
        (   M==true
        ->  reduce([A], N),
            'cdr-atom'(N, K)
        ;   'cdr-atom'(A, K)
        ),
        O=P,
        'get-metatype'(A, Q),
        ==(Q, 'Variable', R),
        (   R==true
        ->  reduce([B], S),
            'car-atom'(S, P)
        ;   'car-atom'(B, P)
        ),
        T=U,
        'get-metatype'(A, V),
        ==(V, 'Variable', W),
        (   W==true
        ->  reduce([B], X),
            'cdr-atom'(X, U)
        ;   'cdr-atom'(B, U)
        ),
        'get-metatype'(E, Y),
        ==(Y, 'Variable', Z),
        (   Z==true
        ->  'get-metatype'(O, A1),
            ==(A1, 'Expression', B1),
            (   B1==true
            ->  C=true
            ;   C=false
            )
        ;   'get-metatype'(E, C1),
            ==(C1, 'Expression', D1),
            'get-metatype'(O, E1),
            ==(E1, 'Expression', F1),
            and(D1, F1, G1),
            (   G1==true
            ->  has_nested_expression_with_respect_to(E,
                                                      O,
                                                      H1),
                has_nested_expression_with_respect_to(J,
                                                      T,
                                                      I1),
                or(H1, I1, C)
            ;   has_nested_expression_with_respect_to(J,
                                                      T,
                                                      C)
            )
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (candidate-pattern-miner $initpat $dbspace $minsup $cndpspace)
        (let* (
                (($candidates $indexed $cnt) (miner $initpat $dbspace $minsup))
                ($rem (if (== $indexed ()) () (remove-atom $cndpspace (CandidatePattern $indexed $cnt))))
                ($add (if (== $indexed ()) () (add-atom $cndpspace (CandidatePattern $indexed $cnt))))
                ($next (has_nested_expression_with_respect_to $initpat $candidates))
                ($rec (if $next (candidate-pattern-miner $candidates $dbspace $minsup $cndpspace) ()))
            )
            $rec
        )
)
[33m--> prolog clause -->
[32m'candidate-pattern-miner'(A, B, C, D, E) :-
    F=G,
    reduce([H, I, J], F),
    miner(A, B, C, G),
    true,
    ==(I, [], K),
    (   K==true
    ->  L=[]
    ;   'remove-atom'(D, ['CandidatePattern', I, J], L)
    ),
    true,
    ==(I, [], M),
    (   M==true
    ->  N=[]
    ;   'add-atom'(D, ['CandidatePattern', I, J], N)
    ),
    O=P,
    has_nested_expression_with_respect_to(A, H, P),
    E=Q,
    (   O==true
    ->  'candidate-pattern-miner'(H, B, C, D, Q)
    ;   Q=[]
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta runnable  -->
[36m!(import! &self ../../frequent-pattern-miner/conjunction-expansion)
[33m-->  prolog goal  -->[35m 
:- findall(A,
           'import!'('&self',
                     '../../frequent-pattern-miner/conjunction-expansion',
                     A),
           _).
[33m^^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (expand_conjunction $cnjtion $pattern $db $ms $mv $ac)
    (if $ac
        (let* (
            ($cnjtion_vars (get_variables_for_tree $cnjtion))
            (($apattern $pattern_vars) (alpha_convert $pattern $cnjtion_vars))
        )
        (expand_conjunction_rec $cnjtion $apattern $cnjtion_vars $pattern_vars $db $ms)
        )
        (expand_conjunction_rec $cnjtion $pattern (get_variables_for_tree $cnjtion) (get_variables_for_tree $pattern) $db $ms)
    )
)
[33m--> prolog clause -->
[32mexpand_conjunction(A,
                        B,
                        C,
                        D,
                        _,
                        E,
                        F) :-
    (   E==true
    ->  G=H,
        get_variables_for_tree(A, H),
        I=J,
        reduce([K, L], I),
        alpha_convert(B, G, J),
        expand_conjunction_rec(A,
                               K,
                               G,
                               L,
                               C,
                               D,
                               F)
    ;   get_variables_for_tree(A, M),
        get_variables_for_tree(B, N),
        expand_conjunction_rec(A,
                               B,
                               M,
                               N,
                               C,
                               D,
                               F)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (gen_vars)
   $x
)
[33m--> prolog clause -->
[32mgen_vars(_).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (find_value $keys $vals $var)
    (if (or (== $keys ()) (== $vals ()))
        ()
    (let* (
        ($key (car-atom $keys))
        ($val (car-atom $vals))
        ($keytail (cdr-atom $keys))
        ($valtail (cdr-atom $vals))
        ($res (if (== $key $var) $val (find_value $keytail $valtail $var)))
    )
    $res
    ))
)
[33m--> prolog clause -->
[32mfind_value(A, B, C, D) :-
    ==(A, [], E),
    ==(B, [], F),
    or(E, F, G),
    (   G==true
    ->  D=[]
    ;   H=I,
        'car-atom'(A, I),
        J=K,
        'car-atom'(B, K),
        L=M,
        'cdr-atom'(A, M),
        N=O,
        'cdr-atom'(B, O),
        D=P,
        ==(H, C, Q),
        (   Q==true
        ->  P=J
        ;   find_value(L, N, C, P)
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (address_conflict $pattern $cnjtion_vars $seen_keys $seen_vals $pattern_vars)
   (if (== $pattern ())
       (() $seen_keys $seen_vals $pattern_vars) 
       (let* (
           ($head (car-atom $pattern))
           ($tail (cdr-atom $pattern))
           (($val $mid_keys $mid_vals $mid_pattern_vars) 
                    (if (== (get-metatype $head) Expression)
                        (address_conflict $head $cnjtion_vars $seen_keys $seen_vals $pattern_vars)
                        (if (== (get-metatype $head) Variable)
                            (if (does_exist $head $cnjtion_vars)
                                (if (does_exist $head $seen_keys)
                                    (let $finvar (find_value $seen_keys $seen_vals $head) ($finvar $seen_keys $seen_vals (union-atom $pattern_vars ($finvar))))
                                    (let $ranvar (gen_vars) 
                                        ($ranvar (cons-atom $head $seen_keys) (cons-atom $ranvar $seen_vals) (union-atom $pattern_vars ($ranvar)))))
                                ($head $seen_keys $seen_vals (union-atom $pattern_vars ($head))))
                            ($head $seen_keys $seen_vals $pattern_vars))))    
           
           (($rest $final_keys $final_vals $final_pattern_vars) (address_conflict $tail $cnjtion_vars $mid_keys $mid_vals $mid_pattern_vars))
       )
       ((cons-atom $val $rest) $final_keys $final_vals $final_pattern_vars)
    )
))
[33m--> prolog clause -->
[32maddress_conflict(A, B, C, D, E, F) :-
    ==(A, [], G),
    (   G==true
    ->  F=[[], C, D, E]
    ;   H=I,
        'car-atom'(A, I),
        J=K,
        'cdr-atom'(A, K),
        L=M,
        reduce([N, O, P, Q], L),
        'get-metatype'(H, R),
        ==(R, 'Expression', S),
        (   S==true
        ->  address_conflict(H, B, C, D, E, M)
        ;   'get-metatype'(H, T),
            ==(T, 'Variable', U),
            (   U==true
            ->  does_exist(H, B, V),
                (   V==true
                ->  does_exist(H, C, W),
                    (   W==true
                    ->  X=Y,
                        find_value(C, D, H, Y),
                        reduce([X], Z),
                        'union-atom'(E, Z, A1),
                        reduce([X, C, D, A1], M)
                    ;   B1=C1,
                        gen_vars(C1),
                        'cons-atom'(H, C, D1),
                        'cons-atom'(B1, D, E1),
                        reduce([B1], F1),
                        'union-atom'(E, F1, G1),
                        reduce([B1, D1, E1, G1], M)
                    )
                ;   reduce([H], H1),
                    'union-atom'(E, H1, I1),
                    reduce([H, C, D, I1], M)
                )
            ;   reduce([H, C, D, E], M)
            )
        ),
        J1=K1,
        reduce([L1, M1, N1, O1], J1),
        address_conflict(J, B, O, P, Q, K1),
        'cons-atom'(N, L1, P1),
        reduce([P1, M1, N1, O1], F)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (alpha_convert $pattern $cnjtion_vars)
    (let ($converted $keys $vals $pat_vars) (address_conflict $pattern $cnjtion_vars () () ()) ($converted $pat_vars))
)
[33m--> prolog clause -->
[32malpha_convert(A, B, C) :-
    D=E,
    reduce([F, _, _, G], D),
    address_conflict(A, B, [], [], [], E),
    reduce([F, G], C).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (expand_conjunction_rec $cnjtion $apat $cnj_vars $pat_vars $db $ms)
    (let $npat (expand_conjunction_connect $cnjtion $apat $cnj_vars $pat_vars)
         (checker $db $npat $ms)
    )
)
[33m--> prolog clause -->
[32mexpand_conjunction_rec(A,
                            B,
                            C,
                            D,
                            E,
                            F,
                            G) :-
    H=I,
    expand_conjunction_connect(A, B, C, D, I),
    checker(E, H, F, G).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (expand_conjunction_connect $cnjtion $pattern $cv $pv)
    (let $list (replace_pattern $cnjtion $pattern (combine_lists $cv $pv))
        $list
    )
)
[33m--> prolog clause -->
[32mexpand_conjunction_connect(A, B, C, D, E) :-
    E=F,
    combine_lists(C, D, G),
    replace_pattern(A, B, G, F).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (replace_pattern $cnjtion $pattern $pv2cv)
    (if (== $pv2cv ())
        ()
        (let* (
            ($sup (superpose $pv2cv))
            ($exp (substitute $pattern $sup))
            ($new_cnjtion (, $cnjtion (car-atom $exp))))
            
            $new_cnjtion
        )
    )
)
[33m--> prolog clause -->
[32mreplace_pattern(A, B, C, D) :-
    ==(C, [], E),
    (   E==true
    ->  D=[]
    ;   F=G,
        superpose(C, G),
        H=I,
        substitute(B, F, I),
        D=[',', A, J],
        'car-atom'(H, J)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (checker $db $pattern $ms) 
    (let*
    (    
        ($conjuncts (get-conjuncts $pattern))
        ($flat (cons-atom , $conjuncts))
        ($result (sup-eval $db $flat $ms))
        ($final (if $result $pattern ()))
    )
   $final
    )
)
[33m--> prolog clause -->
[32mchecker(A, B, C, D) :-
    E=F,
    'get-conjuncts'(B, F),
    G=H,
    'cons-atom'(',', E, H),
    I=J,
    'sup-eval'(A, G, C, J),
    D=K,
    (   I==true
    ->  K=B
    ;   K=[]
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (remove_conjuncts_with_redundant_clauses $conjunction)
    (if (== $conjunction ())
        ()
    (let* (
        ($conjuncts (get-conjuncts $conjunction))
        ($uselessrem (remove_useless_clauses $conjuncts))
        ($unique_conjuncts (unique-atom $uselessrem))
        )
    (if (== (size-atom $conjuncts) (size-atom $unique_conjuncts))
        $conjunction
        ()
    )
    ))
)
[33m--> prolog clause -->
[32mremove_conjuncts_with_redundant_clauses(A, B) :-
    ==(A, [], C),
    (   C==true
    ->  B=[]
    ;   D=E,
        'get-conjuncts'(A, E),
        F=G,
        remove_useless_clauses(D, G),
        H=I,
        'unique-atom'(F, I),
        'size-atom'(D, J),
        'size-atom'(H, K),
        ==(J, K, L),
        (   L==true
        ->  B=A
        ;   B=[]
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= ( expand_conjunction_disconnect $cnjtion $pattern ) (
        let* (
            ($cnjtion_vars (get_variables_for_tree $cnjtion))
            ($pat_vars  (get_variables_for_tree $pattern))
            ($acvar (alpha_convert $pat_vars $cnjtion_vars))
            ($acpat (let $pat (substitute $pattern $acvar) (car-atom $pat)))
            ($npat (append_pat $cnjtion $acpat))
            ($nclause (remove_redundant_subclauses $npat))
        ) $acvar
))
[33m--> prolog clause -->
[32mexpand_conjunction_disconnect(A, B, C) :-
    D=E,
    get_variables_for_tree(A, E),
    F=G,
    get_variables_for_tree(B, G),
    C=H,
    alpha_convert(F, D, H),
    I=J,
    K=L,
    substitute(B, C, L),
    'car-atom'(K, J),
    M=N,
    append_pat(A, I, N),
    true,
    remove_redundant_subclauses(M, _).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= ( append_pat $pat $conj) ( , $pat $conj))
[33m--> prolog clause -->
[32mappend_pat(A, B, [',', A, B]).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (do-conjunct $db $cndb $conjunct $matches $ms Z)
    (if (== $conjunct ())
        ()
    (let* (
        (true (println! ("==== Build conjunction with depth 0 ====" $conjunct)))
        ($listconj (expand_conjunction $conjunct (superpose $matches) $db $ms 2 True))
        ($fitlered (remove_conjuncts_with_redundant_clauses $listconj))
        ($final (replace $fitlered))
    )
    $final
    ))
)
[33m--> prolog clause -->
[32m'do-conjunct'(A, _, B, C, D, 'Z', E) :-
    ==(B, [], F),
    (   F==true
    ->  E=[]
    ;   G=true,
        'println!'(["==== Build conjunction with depth 0 ====", B], G),
        H=I,
        superpose(C, J),
        expand_conjunction(B, J, A, D, 2, true, I),
        K=L,
        remove_conjuncts_with_redundant_clauses(H, L),
        E=M,
        replace(K, M)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (do-conjunct $db $cndb $conjunct $matches $ms (S $K))
    (if (== $conjunct ())
        ()
    (let* (
        (true (println! ("==== Build conjunction with depth greater than 0 =====" $conjunct)))
        ($listconj (expand_conjunction $conjunct (superpose $matches) $db $ms 2 True))
        ($fitlered (remove_conjuncts_with_redundant_clauses $listconj))
        ($conj (do-conjunct $db $cndb $fitlered $matches $ms $K))
    )
    $conj
    ))
)
[33m--> prolog clause -->
[32m'do-conjunct'(A, B, C, D, E, ['S', F], G) :-
    ==(C, [], H),
    (   H==true
    ->  G=[]
    ;   I=true,
        'println!'([ "==== Build conjunction with depth greater than 0 =====",
                     C
                   ],
                   I),
        J=K,
        superpose(D, L),
        expand_conjunction(C, L, A, E, 2, true, K),
        M=N,
        remove_conjuncts_with_redundant_clauses(J, N),
        G=O,
        'do-conjunct'(A, B, M, D, E, F, O)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (formatter $conjspace $cndpspace $dbspace $cnj) 
    (if $cnj
        (let* (
            (true (println! "==== Formating  started ====="))
            ($sortedlist (unique-atom (collapse (match $conjspace $pattern (sort_conj $pattern)))))
            ($sorted (superpose $sortedlist))
            ($res (cons-atom , $sorted))
            ($var (replacev $res))
            ($sup (sup-num $dbspace $var))
            ($final (supportOf $var $sup))
        )
        $final
        )
        (let* (
            (true (println! "==== Formating  started ====="))
            ($final (match $cndpspace (CandidatePattern $pattern $cnt) (replacev (supportOf $pattern $cnt))))
        )
        $final
        )

    )
)
[33m--> prolog clause -->
[32mformatter(A, B, C, D, E) :-
    (   D==true
    ->  F=true,
        'println!'("==== Formating  started =====", F),
        G=H,
        findall(I,
                ( match(A, J, I, I),
                  sort_conj(J, I)
                ),
                K),
        'unique-atom'(K, H),
        L=M,
        superpose(G, M),
        N=O,
        'cons-atom'(',', L, O),
        P=Q,
        replacev(N, Q),
        R=S,
        'sup-num'(C, P, S),
        E=[supportOf, P, R]
    ;   T=true,
        'println!'("==== Formating  started =====", T),
        E=U,
        match(B, ['CandidatePattern', J, V], U, U),
        replacev([supportOf, J, V], U)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (conjunct $dbspace $cndpspace $conjspace $minsup $depth)   
                   (let* (
                        ($pattern (collapse (match $cndpspace (CandidatePattern $patterns $cnt) (replacev $patterns))))
                        (true (println! ("==== Conjuntion expansion started" $pattern)))
                        ($conj  (do-conjunct $dbspace $cndpspace (superpose $pattern) $pattern $minsup (fromNumber $depth)))
                        ($reduct (if (== $conj ()) () (add-atom $conjspace $conj)))
                        )
                        $reduct
                    )
        )
[33m--> prolog clause -->
[32mconjunct(A, B, C, D, E, F) :-
    G=H,
    findall(I,
            ( match(B,
                    ['CandidatePattern', J, _],
                    I,
                    I),
              replacev(J, I)
            ),
            H),
    K=true,
    'println!'(["==== Conjuntion expansion started", G], K),
    L=M,
    superpose(G, N),
    fromNumber(E, O),
    'do-conjunct'(A, B, N, G, D, O, M),
    F=P,
    ==(L, [], Q),
    (   Q==true
    ->  P=[]
    ;   'add-atom'(C, L, P)
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta runnable  -->
[36m!(import! &self ../../frequent-pattern-miner/frequent-pattern-miner-generic)
[33m-->  prolog goal  -->[35m 
:- findall(A,
           'import!'('&self',
                     '../../frequent-pattern-miner/frequent-pattern-miner-generic',
                     A),
           _).
[33m^^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (frequency-pattern-miner $dbspace $initpat $cndpspace $conjspace $minsup $depth $cnj_exp)
   (let*(
        (true (println! "==== Frequent miner started ====="))
        ($temp2  (collapse (candidate-pattern-miner $initpat $dbspace $minsup $cndpspace)))
        ($temp3  (if $cnj_exp (collapse (conjunct $dbspace $cndpspace $conjspace $minsup $depth)) $temp2))
        ($temp4  (formatter $conjspace $cndpspace $dbspace $cnj_exp))  
        )  
        $temp4
        )
)
[33m--> prolog clause -->
[32m'frequency-pattern-miner'(A,
                               B,
                               C,
                               D,
                               E,
                               F,
                               G,
                               H) :-
    I=true,
    'println!'("==== Frequent miner started =====", I),
    J=K,
    findall(L,
            'candidate-pattern-miner'(B, A, E, C, L),
            K),
    true,
    (   G==true
    ->  findall(M,
                conjunct(A, C, D, E, F, M),
                N)
    ;   N=J
    ),
    H=O,
    formatter(D, C, A, G, O).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta runnable  -->
[36m!(import! &self ../pattern-miner)
[33m-->  prolog goal  -->[35m 
:- findall(A, 'import!'('&self', '../pattern-miner', A), _).
[33m^^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (do-jsd-surp $kb $db (supportOf $pattern $support))(
( let* (
     ($val (collapse (superpose ((emp-tv $pattern $db) (do-ji-tv-est $db $pattern))) ) )
     (((EMPTV $strength $confidence) (STV $str $conf)) $val)
     ($jsd (do-jsd (EMPTV $strength $confidence) (STV $str $conf)))
     )
     (add-atom-nodup $kb   (surprisingnessOf $pattern $jsd))
   )
)
)
[33m--> prolog clause -->
[32m'do-jsd-surp'(A, B, [supportOf, C, _], D) :-
    E=F,
    findall(G,
            (   'emp-tv'(C, B, G)
            ;   'do-ji-tv-est'(B, C, G)
            ),
            F),
    E=[['EMPTV', H, I], ['STV', J, K]],
    L=M,
    'do-jsd'(['EMPTV', H, I], ['STV', J, K], M),
    'add-atom-nodup'(A, [surprisingnessOf, C, L], N),
    reduce([N], D).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (do-surp $kb $db $surp-mode (supportOf $pattern $support) $normalization $db-ratio) 
      (let $surp  (
         case $surp-mode 
            (
               (isurp  (isurp $pattern $db $normalization $db-ratio))
               (isurp-old (isurp-old $pattern $db $normalization)) 
            )
         )
      (add-atom-nodup $kb  (surprisingnessOf $pattern $surp) )
      )         
)
[33m--> prolog clause -->
[32m'do-surp'(A,
               B,
               C,
               [supportOf, D, _],
               E,
               F,
               G) :-
    H=I,
    (   C=isurp
    ->  isurp(D, B, E, F, I)
    ;   C='isurp-old'
    ->  'isurp-old'(D, B, E, I)
    ),
    'add-atom-nodup'(A, [surprisingnessOf, D, H], G).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (do-IIsurp $kb $db (supportOf $pattern $support) $norm $choice $db-ratio)
( let* ( 
     ($surp (if (== $choice isurp)
                (IIsurp-old-nary $pattern $db isurp $norm $db-ratio)
                (IIsurp-old-nary $pattern $db $norm)))  )
      (add-atom-nodup $kb   (surprisingnessOf $pattern $surp))
     )   
)
[33m--> prolog clause -->
[32m'do-IIsurp'(A,
                 B,
                 [supportOf, C, _],
                 D,
                 E,
                 F,
                 G) :-
    H=I,
    ==(E, isurp, J),
    (   J==true
    ->  'IIsurp-old-nary'(C, B, isurp, D, F, I)
    ;   'IIsurp-old-nary'(C, B, D, I)
    ),
    'add-atom-nodup'(A, [surprisingnessOf, C, H], G).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0mNot specialized do-IIsurp_Spec_[isurp]/7
[33m--> metta function -->
[36m(= (call-surprisingness $kb $db $pattern $surp-mode $normalization $db-ratio )
  (if (== $surp-mode none)
         (add-atom $kb $pattern)
      (if (== $surp-mode jsd)
           (do-jsd-surp $kb $db $pattern) 
            ( if (== $surp-mode IIsurp-old)
               (do-IIsurp $kb $db $pattern $normalization  isurp_old  1.0)
                (if (== $surp-mode IIsurp-new)
                   (do-IIsurp $kb $db $pattern $normalization isurp $db-ratio)
                   (do-surp $kb $db $surp-mode $pattern $normalization $db-ratio))  
               )
      )
   )
)
[33m--> prolog clause -->
[32m'call-surprisingness'(A,
                           B,
                           C,
                           D,
                           E,
                           F,
                           G) :-
    ==(D, none, H),
    (   H==true
    ->  'add-atom'(A, C, G)
    ;   ==(D, jsd, I),
        (   I==true
        ->  'do-jsd-surp'(A, B, C, G)
        ;   ==(D, 'IIsurp-old', J),
            (   J==true
            ->  'do-IIsurp'(A,
                            B,
                            C,
                            E,
                            isurp_old,
                            1.0,
                            G)
            ;   ==(D, 'IIsurp-new', K),
                (   K==true
                ->  'do-IIsurp'(A,
                                B,
                                C,
                                E,
                                isurp,
                                F,
                                G)
                ;   'do-surp'(A,
                              B,
                              D,
                              C,
                              E,
                              F,
                              G)
                )
            )
        )
    ).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta function -->
[36m(= (pattern-miner $kb $db $initpat $minsup $depth $surp-mode $normalization $db-ratio $conj_exp) ( 
    let*
    (    (true (println! "==== Pattern Miner Started ====="))
         ($frequent-pattern  (frequency-pattern-miner &db $initpat &cndpspace &conjspace $minsup $depth $conj_exp))
         ($dummy3  (call-surprisingness $kb &db $frequent-pattern $surp-mode $normalization $db-ratio))
          )  ()))
[33m--> prolog clause -->
[32m'pattern-miner'(A,
                     _,
                     B,
                     C,
                     D,
                     E,
                     F,
                     G,
                     H,
                     []) :-
    I=true,
    'println!'("==== Pattern Miner Started =====", I),
    J=K,
    'frequency-pattern-miner'('&db',
                              B,
                              '&cndpspace',
                              '&conjspace',
                              C,
                              D,
                              H,
                              K),
    true,
    'call-surprisingness'(A, '&db', J, E, F, G, _).
[33m^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta runnable  -->
[36m!(import! &db ../../data/MIND_behaviors_1k)
[33m-->  prolog goal  -->[35m 
:- findall(A, 'import!'('&db', '../../data/MIND_behaviors_1k', A), _).
[33m^^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U13740 N55189)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U13740 N42782)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U13740 N34694)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U13740 N45794)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U13740 N18445)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U13740 N63302)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U13740 N10414)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U13740 N19347)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U13740 N31801)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U13740 N13907)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U13740 N8509)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U13740 N47061)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U13740 N51048)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U13740 N22417)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U13740 N35273)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U13740 N33831)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U13740 N64252)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U13740 N18862)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U13740 N58133)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U13740 N56214)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U13740 N37437)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U13740 N38215)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U13740 N4510)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U13740 N14029)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U13740 N17117)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U13740 N51287)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U13740 N24767)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U13740 N21420)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U13740 N41612)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U13740 N62894)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U13740 N34048)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U13740 N36261)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U13740 N36016)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U13740 N21128)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U13740 N4642)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N31739)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N6072)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N63045)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N23979)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N35656)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N43353)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N8129)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N1569)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N17686)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N13008)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N21623)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N6233)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N14340)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N48031)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N62285)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N44383)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N23061)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N16290)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N6244)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N45099)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N58715)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N59049)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N7023)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N50528)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N42704)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N46082)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N8275)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N15710)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N59026)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N8429)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N30867)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N56514)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N19709)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N31402)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N31741)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N54889)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N9798)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N62612)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N2663)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N16617)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N6087)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N13231)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N63317)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N61388)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N59359)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N51163)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N30698)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N34567)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N54225)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N32852)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N55833)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N64467)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N3142)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N13912)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N29802)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N44462)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N29948)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N4486)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N5398)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N14761)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N47020)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N65112)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N31699)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N37159)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N61101)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N3433)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N10438)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N61355)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N21164)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N22976)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N2511)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N48390)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N58224)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N48742)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N35458)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N24611)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N37509)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N21773)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N41011)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N19041)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N25785)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U91836 N14029)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U91836 N4404)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U91836 N51048)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U91836 N49712)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U91836 N36261)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U91836 N3031)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U91836 N42457)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U91836 N1405)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U91836 N48064)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U91836 N4642)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U91836 N13094)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U73700 N10732)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U73700 N25792)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U73700 N7563)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U73700 N21087)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U73700 N41087)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U73700 N5445)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U73700 N60384)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U73700 N46616)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U73700 N52500)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U73700 N33164)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U73700 N47289)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U73700 N24233)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U73700 N62058)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U73700 N26378)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U73700 N49475)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U73700 N18870)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U73700 N50014)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U73700 N23877)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U73700 N35389)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U73700 N49712)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U73700 N16844)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U73700 N59685)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U73700 N23814)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U73700 N23446)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U73700 N64174)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U73700 N11817)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U73700 N60550)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U73700 N48225)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U73700 N45509)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U73700 N56711)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U73700 N46821)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U73700 N48017)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U73700 N8015)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U73700 N5364)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U73700 N48722)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U73700 N55555)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U73700 N37348)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U73700 N40109)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U73700 N59495)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U73700 N36226)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U73700 N38779)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U73700 N47346)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U73700 N48875)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U73700 N10960)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U73700 N29739)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U73700 N50872)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U73700 N50592)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U73700 N13131)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U73700 N3839)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U73700 N12330)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U73700 N47098)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U73700 N51570)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U34670 N45729)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U34670 N2203)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U34670 N871)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U34670 N53880)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U34670 N41375)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U34670 N43142)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U34670 N33013)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U34670 N29757)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U34670 N31825)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U34670 N51891)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U34670 N45551)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U34670 N40839)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U34670 N17069)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U34670 N38490)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U34670 N49180)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U34670 N35131)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U34670 N62386)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U34670 N7319)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U34670 N3123)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U34670 N64734)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U34670 N39949)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U34670 N16096)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U34670 N33619)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U34670 N24111)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U34670 N3344)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U34670 N32544)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U34670 N32182)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U34670 N18423)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U34670 N31947)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U34670 N62360)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U34670 N42634)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U34670 N63970)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U8125 N10078)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U8125 N56514)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U8125 N14904)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U8125 N33740)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8125 N39985)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8125 N36050)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8125 N16096)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U8125 N8400)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8125 N22407)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8125 N60408)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8125 N61497)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8125 N47412)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8125 N41220)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8125 N1940)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8125 N724)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8125 N11363)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8125 N261)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8125 N33883)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8125 N36807)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8125 N11967)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8125 N17896)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8125 N13486)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8125 N10413)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8125 N54274)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8125 N4247)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8125 N27497)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8125 N38512)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8125 N30253)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8125 N45389)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8125 N20015)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8125 N20678)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8125 N54003)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8125 N35850)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8125 N33261)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8125 N32010)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8125 N57426)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8125 N7419)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8125 N50023)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8125 N36446)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8125 N26940)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8125 N28495)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8125 N19318)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8125 N4936)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8125 N28414)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8125 N25108)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8125 N32791)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8125 N23563)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8125 N39317)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8125 N16166)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8125 N37058)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8125 N64851)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8125 N46992)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8125 N57327)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8125 N12995)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8125 N58363)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8125 N53084)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8125 N11094)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8125 N36436)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8125 N305)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8125 N58241)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8125 N33212)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8125 N6975)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8125 N58114)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8125 N3344)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8125 N25406)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8125 N4741)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8125 N33885)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8125 N20915)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8125 N44941)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8125 N57319)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8125 N36532)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8125 N61822)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8125 N20527)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U19739 N39074)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U19739 N14343)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U19739 N32607)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U19739 N32320)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U19739 N22007)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U19739 N442)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U19739 N19001)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U19739 N24294)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U19739 N51188)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U19739 N22772)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U19739 N12603)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U19739 N8275)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U19739 N19741)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U19739 N6695)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U19739 N35820)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U19739 N30531)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U19739 N15545)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U19739 N27529)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U19739 N62703)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U19739 N59426)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U19739 N15414)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U19739 N54827)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U19739 N21395)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U19739 N39941)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U19739 N10824)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U19739 N42512)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U19739 N58521)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U19739 N62846)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U19739 N14385)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U19739 N47020)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U19739 N2142)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U19739 N17099)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U19739 N11804)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U19739 N52121)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U19739 N51951)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U19739 N12446)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U19739 N40109)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U19739 N46736)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U19739 N36725)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U19739 N8242)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U19739 N32641)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U19739 N13094)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U19739 N7901)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U19739 N25165)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U19739 N16419)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U19739 N10552)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U19739 N20394)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U19739 N51489)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U19739 N23877)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U19739 N999)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U19739 N34600)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U19739 N48302)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U19739 N55712)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U19739 N13005)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U19739 N38869)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U19739 N25160)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U19739 N61296)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U19739 N49712)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U19739 N51133)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U19739 N706)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U19739 N6388)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U19739 N64721)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U8355 N8419)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U8355 N15771)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U8355 N1431)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U8355 N5888)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U8355 N18663)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U8355 N24123)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U8355 N22130)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U8355 N20286)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U8355 N32095)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U8355 N46868)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U8355 N55310)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U8355 N31931)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U8355 N34399)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U8355 N42526)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U8355 N64562)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U8355 N12194)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U8355 N23887)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U8355 N56541)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U8355 N59704)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U8355 N30531)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U8355 N60388)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U8355 N8569)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U8355 N38562)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U8355 N47791)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U8355 N157)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U8355 N306)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U8355 N30160)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U8355 N41797)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U8355 N47482)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U8355 N2606)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U8355 N20886)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U8355 N47054)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U8355 N64631)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U8355 N3933)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U8355 N40509)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N51346)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N33848)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N15132)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N10688)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N6342)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N61359)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N7809)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N64397)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N27079)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N47149)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N39844)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N52585)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N58572)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N15830)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N41774)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N3697)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N33964)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N54988)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N47229)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N9271)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N63550)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N40530)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N14652)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N51896)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N57385)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N49375)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N21882)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N14780)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N58030)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N30108)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N26286)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N9139)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N21707)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N45456)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N21119)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N45616)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N47747)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N36712)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N26331)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N46882)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N21428)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N41881)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N43432)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N57987)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N26130)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N3541)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N18708)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N12800)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N44818)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N6379)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N49777)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N2952)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N61549)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N63273)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N42144)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N3474)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N35671)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N58710)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N24180)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N6099)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N35738)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U8355 N55204)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N46845)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N41172)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N5370)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N63319)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N39587)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N13816)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N13259)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N8061)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N51241)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N20811)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N51587)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N35737)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N22664)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N12028)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N64482)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N20018)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N4936)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N22442)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N53237)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N15260)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N53054)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N41578)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N58499)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N29715)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N40431)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N23254)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N23174)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N1914)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N10464)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N154)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N5075)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N36621)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N28983)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N56598)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N60826)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N40065)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N36933)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N40725)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N29128)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N38155)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N15855)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N21519)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N18698)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N24176)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N42961)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N53044)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N60272)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N61623)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N57713)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N14713)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N47067)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N29001)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N46751)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N32087)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N2)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N56517)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N32387)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N9240)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N7754)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N54482)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N26376)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N8957)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N53214)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N60858)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N3894)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N35272)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N48890)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N43299)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N59436)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N62688)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N63538)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N57368)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N555)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N47981)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N58410)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N25587)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N20954)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N59343)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N45723)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N43789)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N52622)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N46878)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N39461)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N12280)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N15761)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N30172)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N43502)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N6926)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N23081)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N24686)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N24550)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N45660)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N25437)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N22457)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N45270)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N43415)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N36545)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N7474)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N60872)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N36741)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N3506)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N46029)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N7128)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N59981)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N10754)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N23784)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N64542)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N55689)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N21840)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N43338)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U8355 N62212)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U46596 N47438)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U46596 N20950)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U46596 N21317)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U46596 N5469)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N9047)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N45734)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N39683)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N59142)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N52867)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N4404)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N28918)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N49872)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N26811)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N56211)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N32015)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N52312)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N6051)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N19661)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N38442)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N29212)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N52424)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N15574)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N62750)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N41165)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N30648)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N59267)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N31053)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N3415)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N62992)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N33828)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N5044)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N12446)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N18409)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N3380)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N55275)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N58848)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N47652)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N4754)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N55322)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N45428)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N14056)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N22978)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N20793)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N39015)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N34185)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N42515)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N58264)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N36332)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N48487)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N49955)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N20387)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N19019)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N55712)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N20236)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N20394)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N38311)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N6471)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N41787)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N9284)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U46596 N55949)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N61595)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N5695)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N44698)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N62318)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N34668)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N25605)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N6477)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N18529)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N6388)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N4021)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N55281)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N27737)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N60539)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N38869)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N25491)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N31289)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N10960)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N41717)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N23446)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N45523)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N3726)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N16117)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N22257)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N38779)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N57032)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N35773)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N16120)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N37204)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N57081)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N36612)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N42698)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N34436)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N23547)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N14478)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N38306)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N59501)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N62894)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N61233)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N23089)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N48613)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N61740)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N17231)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N41934)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N32567)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U46596 N54321)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N42457)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N27318)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N47612)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N43277)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U46596 N28072)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U79199 N37083)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U79199 N459)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U79199 N29499)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U79199 N38118)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U79199 N37378)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U79199 N24691)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U79199 N27235)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U79199 N34694)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U79199 N13137)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U79199 N35022)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U79199 N16617)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U79199 N39762)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U79199 N35452)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U79199 N58580)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U79199 N1258)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U79199 N24492)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U79199 N31801)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U79199 N43142)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U79199 N14761)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U79199 N25639)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U79199 N46917)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U79199 N63913)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U79199 N61233)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U79199 N27737)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U79199 N21571)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U53231 N58936)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U53231 N15919)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U53231 N11917)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U53231 N2153)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U53231 N55312)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U53231 N13008)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U53231 N41420)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U53231 N24889)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U53231 N719)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U53231 N47485)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U53231 N35259)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U53231 N34124)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U53231 N37720)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U53231 N29924)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U53231 N39498)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U53231 N64049)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U53231 N45794)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U53231 N16715)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U53231 N26122)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U53231 N45535)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U53231 N20091)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U53231 N391)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U53231 N12576)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U53231 N53436)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U53231 N41244)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U53231 N5887)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U53231 N49179)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U53231 N55897)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N21701)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N40387)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N19592)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N41172)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N33361)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N53470)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N4913)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N36638)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N8012)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N9720)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N20428)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N31948)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N21420)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N55147)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N29468)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N1046)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N59088)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N4642)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N50381)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N15719)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N33501)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N5364)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N47149)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N61623)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N26795)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U53231 N24376)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N9009)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N50007)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N50415)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N56227)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N4754)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U53231 N35233)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N11769)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N43386)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N10913)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U53231 N28523)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N24509)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N8673)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U53231 N26262)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N41511)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N55132)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N13907)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N59385)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N36660)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N26415)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N51853)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N59673)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N7121)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N34876)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N14592)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N19647)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N35389)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N38138)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N57426)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N22417)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N37753)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N8643)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N23162)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N14523)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N287)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N18887)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N58114)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N45742)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N51048)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N24457)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N22145)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N42117)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N64094)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N63656)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N47061)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N42143)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N23129)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N45266)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N3123)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N9623)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N62920)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N8687)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N4807)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N28413)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U53231 N39010)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N24422)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N25287)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N39121)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N41777)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N58226)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N119)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N29197)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N33727)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N45189)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N13480)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N14167)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N53494)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N26040)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N18094)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N51458)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N48222)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N3812)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N22561)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N58264)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N59289)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N16541)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N35488)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N55141)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N7534)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N48423)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N45794)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N18939)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N57967)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N41832)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N55051)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N63411)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N2533)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N50748)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N52631)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N58090)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N5092)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N49689)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N12349)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N13057)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N56638)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N4885)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N58997)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N23554)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N25604)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N13286)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N61342)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N8448)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N24578)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N10417)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N4693)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N57528)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N28149)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N12215)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N52145)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N7132)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N306)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N8331)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N11405)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N28088)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N49526)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N42620)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N55556)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N25885)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N38105)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N43608)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N62058)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N8629)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N22260)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N27023)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N8959)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N63658)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N16710)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N55911)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N10888)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N2735)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N53428)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N8519)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N4654)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U89744 N1228)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U89744 N57032)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U89744 N63060)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U89744 N19661)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U10045 N52865)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U10045 N22570)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U10045 N37481)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U10045 N55189)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U10045 N16158)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U10045 N63276)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U10045 N15087)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U10045 N10270)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U10045 N54807)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U10045 N56447)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U10045 N53209)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U10045 N32670)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U10045 N62055)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U10045 N62396)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U10045 N45824)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U10045 N21851)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U10045 N62283)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U10045 N37835)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U10045 N23163)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U10045 N54305)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U10045 N51180)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U10045 N34380)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U10045 N61005)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U10045 N44442)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U10045 N56175)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U10045 N53033)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U10045 N1406)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U10045 N4408)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U10045 N57364)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U10045 N14437)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U10045 N32027)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U10045 N63306)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U10045 N23554)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U10045 N64395)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U10045 N26606)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U10045 N10679)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U10045 N5211)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U10045 N27164)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U10045 N9441)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U10045 N52196)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U10045 N35685)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U10045 N36068)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U10045 N64456)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U10045 N17463)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U10045 N52227)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U10045 N4745)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U10045 N22929)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U10045 N3933)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U10045 N4607)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U10045 N5019)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U10045 N49990)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U10045 N14137)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U10045 N21428)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U10045 N12446)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U10045 N21128)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U10045 N42670)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(Clicked U10045 N23002)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U10045 N22257)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U10045 N32641)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U10045 N61787)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U10045 N26453)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U10045 N28072)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U10045 N56300)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U10045 N19019)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U10045 N50601)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U10045 N61296)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U10045 N51489)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U10045 N50004)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U10045 N42698)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U10045 N45509)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U10045 N43277)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U10045 N34869)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U10045 N28203)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U10045 N51570)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U10045 N55555)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U10045 N17231)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U10045 N9621)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U10045 N9135)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U10045 N38779)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U10045 N38080)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U10045 N57081)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U10045 N48613)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U10045 N30172)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U10045 N32015)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U10045 N2787)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U10045 N50872)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U10045 N60231)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U10045 N54752)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U10045 N6477)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U10045 N47098)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U10045 N11817)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U10045 N32567)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U10045 N14436)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U10045 N5652)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U10045 N41387)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U10045 N51553)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U10045 N58086)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U10045 N10960)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U10045 N36226)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U10045 N18529)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U10045 N23877)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U10045 N55488)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U10045 N48017)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U10045 N25163)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U10045 N42860)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U10045 N58660)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U10045 N23446)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U10045 N7670)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U10045 N55712)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U10045 N4021)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U10045 N44698)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U10045 N43445)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U10045 N25165)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U10045 N27476)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U10045 N12627)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U10045 N10552)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U10045 N16589)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U10045 N36251)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U10045 N8538)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U10045 N823)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta sexpr -->
[36m(NotClicked U10045 N40109)
[33m^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta runnable  -->
[36m!(bind! &res (new-space))
[33m-->  prolog goal  -->[35m 
:- findall(A, 'bind!'('&res', ['new-space'], A), _).
[33m^^^^^^^^^^^^^^^^^^^^^^^
[0m[33m--> metta runnable  -->
[36m!(pattern-miner &res &db (, (Clicked $user-1 $article) (Clicked $user-2 $article)) 2 0 none none none True)
[33m-->  prolog goal  -->[35m 
:- findall(A,
           'pattern-miner'('&res',
                           '&db',
                           [ ',',
                             ['Clicked', _, B],
                             ['Clicked', _, B]
                           ],
                           2,
                           0,
                           none,
                           none,
                           none,
                           true,
                           A),
           _).
[33m^^^^^^^^^^^^^^^^^^^^^^^
[0m"==== Pattern Miner Started ====="
"==== Frequent miner started ====="
