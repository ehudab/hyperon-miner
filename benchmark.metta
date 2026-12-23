; !(import! &05 results/0.5k_2)
; !(import! &1 results/1k_2)
; !(import! &5 results/5k_2)
; !(import! &10 results/10k_5)
; !(import! &main_05 experiments/data/MIND_behaviors_0.5k)
; !(import! &main_1 experiments/data/MIND_behaviors_1k)
; !(import! &main_5 experiments/data/MIND_behaviors_5k)

!(import! &10 results/1k_2)
!(import! &main experiments/data/MIND_behaviors_1k)
!(import! &news experiments/data/raw/news.metta)


(= (filter-recommendation-patterns $pattern-space $filtered-space)
    (match $pattern-space
        (supportOf (, (Clicked $user $article1) (Clicked $user $article2)) $support)
        (if (and 
                (== (get-metatype $user) Variable) 
                (not (or 
                    (== (get-metatype $article1) Variable)
                    (== (get-metatype $article2) Variable)
                )) 
            )
        (add-atom $filtered-space (proper-format $pattern-space (, (Clicked $user $article1) (Clicked $user $article2)) $support)))
    )
)


!(filter-recommendation-patterns &10 &self)


(= (value-count $blk $var $db) 
    (let $conj-blk (union-atom (,) $blk) (let*
     (
        
        ($match-values (collapse (match $db $conj-blk $var)) )
        
        ($ground-value (unique-atom $match-values))
     
     ) (size-atom $ground-value))))




(= (cal_conf $db_space $miner_space $lambda)
   (match &self
     (proper-format $miner_space
                    (, ($b1 $user $a1) ($b2 $user $a2))
                    $miner-support)
     (if (not (== $a1 $a2))                                   ; drop self-pairs
         (let* (($c1 (value-count (($b1 $user $a1)) $user $db_space))
                ($c2 (value-count (($b2 $user $a2)) $user $db_space))
                ($s  (value-count (($b1 $user $a1) ($b2 $user $a2)) $user $db_space)))
           (if (> $s 0)
               (let* (($conf1 (/ $s (+ $c1 $lambda)))          ; P(a2 | a1), smoothed
                      ($conf2 (/ $s (+ $c2 $lambda)))          ; P(a1 | a2), smoothed
                      ($jac   (/ $s (- (+ $c1 $c2) $s)))
                    ($out (superpose
                   ((recommendation-score (($b1 $a1) -> ($b2 $a2)) $conf1 $jac)
                    (recommendation-score (($b2 $a2) -> ($b1 $a1)) $conf2 $jac)))))      ; symmetric, in [0,1]
                 (add-atom &self $out))
               (empty))))))

(= (to-cat $news $space)
    (let*
        (
            (((($bhvr1 $artcl1) -> ($bhvr2 $artcl2)) $conf-score) (match &self (recommendation-score (($b1 $a1) -> ($b2 $a2)) $conf1 $jac) ((($b1 $a1) -> ($b2 $a2)) $conf1)))
            ($cat-1 (match $news (Catagory $artcl1 $cat1) $cat1))
            ($cat-2 (match $news (Catagory $artcl2 $cat2) $cat2))
            
            (true (add-atom $space (score-by-category ($cat-1 -> $cat-2) $conf-score)))
        )
        ()
    )
)

(= (sum $list) (foldl-atom $list 0 $acc $x (+ $acc $x)))

(= (avrg-tuple $tuple)
    ; (// (sum $tuple) (tuple-count $tuple))
    (/ (sum $tuple) (size-atom $tuple))
)


(= (to-cat-2 $space)
    (let*
        (
            ($list (eval (unique-atom (collapse (match $space (score-by-category ($category-1 -> $category-2) $score) ($category-1 -> $category-2))))))
            (($cat-1 -> $cat-2) (superpose $list))
            ($avrg-score (avrg-tuple (collapse (match $space (score-by-category ($cat-1 -> $cat-2) $score) $score))))
            
        )
        (add-atom $space (average-score-by-category ($cat-1 -> $cat-2) $avrg-score))
    )
)


!(cal_conf &main &10 10)      ; lambda = 10
!(to-cat &news &self)
!(to-cat-2 &self)

(History (Clicked U123 (N16617 N14761 N14761)))
(Candidate (U123 N14761))



(= (score $space $news-space $person $history_list $cnd-artcl $score)
    (if (== $history_list ()) (Main-score $person $cnd-artcl $score)
        (let*
            (
                ($seen-artcl (car-atom $history_list))
                ($conf-score (collapse (match $space (recommendation-score ((Clicked $seen-artcl) -> (Clicked $cnd-artcl)) $conf-score $jnc) $conf-score)))
                ($n-score (if (== $conf-score ()) 0 (car-atom $conf-score)))
                ($seen-cat (match $news-space (Catagory $seen-artcl $seen-cat) $seen-cat))
                ($cnd-cat (match $news-space (Catagory $cnd-artcl $cnd-cat) $cnd-cat))
                ($avrg-cat-score (collapse (match $space (average-score-by-category ($seen-cat -> $cnd-cat) $avrg-score) $avrg-score)))
                ($cat-score (if (== $avrg-cat-score ()) 0 (car-atom $avrg-cat-score)))
                ($new-score (+ $score (+ (* 0.7 $n-score) (* 0.3 $cat-score))))
                ($reduced (cdr-atom $history_list))
                
            )
            (score $space $news-space $person $reduced $cnd-artcl $new-score)
        )
    )
)


(= (main-score $space $news-space $person $history $cnds)
    (if (== $cnds ()) ($person)
        (let*
            (
                ($cnd-artcl (car-atom $cnds))
                ((Main-score $person $cnd-artcl $score) (score $space $news-space $person $history $cnd-artcl 0))
                ($reduced (cdr-atom $cnds))
                ($prev (main-score $space $news-space $person $history $reduced))
                (true (add-atom &self (Candidate_score $person ($cnd-artcl $score))))
                ($out (union-atom $prev (($cnd-artcl $score))))
            )
            $out
        )
    )
)

;!(score &self &news U123 (N16617 N14761 N14761) N14761 0)
!(main-score &self &news U123 (N16617 N14761 N14761) (N8275 N14761))
; ($person $clicked_list $not-clicked_list)
; (U123 (N14761) (N8275))

(= (evaluate $person $clicked_list $not-clicked_list)
    (let*
        (
            ($total (foldl-atom $clicked_list 0 $acc $x (let $count (evaluate-helper $user $x $not-clicked_list) (+ $count $acc))))
            ($comb (* (size-atom $clicked_list) (size-atom $not-clicked_list)))
            ($auc (/ $total $comb))
        )
        (AUC-SCORE $auc)
    )
)


(= (evaluate-helper $user $article $article-list)
    (let*
        (
            ($article-score (match &self (Candidate_score $person ($article $score)) $score))
            ($list (collapse (foldl-atom $article-list () $acc $x (match &self (Candidate_score $person ($x $s)) $s))))
            ($is-gt-list (foldl-atom $list 0 $acc $x (if (> $article-score $x) (+ $acc 1) $acc)))
        )
        $is-gt-list
    )
)

!(evaluate U123 (N8275) (N14761))
!(get-atoms &self)