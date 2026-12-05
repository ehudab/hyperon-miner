!(import! &self mind_recommender)

!(import! &self ../../utils/common-utils)
!(import! &self ../../utils/surp-utils/partition-metta)
!(import! &self ../../utils/surp-utils/binomialMetta)
!(import! &self ../../utils/surp-utils/surp-utils)
!(import! &self ../../utils/surp-utils/beta-dist)
!(import! &self ../../utils/surp-utils/blk-abstractness)
!(import! &self ../../utils/surp-utils/eq-prob-petta)
!(import! &self ../../utils/surp-utils/bs-utils)
!(import! &self ../../utils/TruthValue)
!(import! &self ../../utils/constants)
!(import! &self ../../truth-values/emp-tv)
!(import! &self ../../truth-values/est-tv)
!(import! &self ../../utils/index_to_var)
!(import! &self ../../utils/surp-utils/IIsurp_utils)
!(import! &self ../../utils/surp-utils/jsd-helper)
!(import! &self ../../utils/surp-utils/IIsurp_avrg)
!(import! &self ../../utils/surp-utils/boost_petta.py)
!(import! &self ../../surprisingness/emp-prob)
!(import! &self ../../surprisingness/isurp)
!(import! &self ../../surprisingness/IIsurp-old)
!(import! &self ../../surprisingness/jsd)
!(import! &self ../../surprisingness/IIsurp-jsd)

(= (cfg w-surprise) 0.35)

(= (experiment-surprise-value isurp $pattern $db $ratio)
   (isurp $pattern $db True $ratio))

(= (experiment-surprise-value iisurp-old-nary $pattern $db $ratio)
   (IIsurp-old-nary $pattern $db True))

(= (experiment-surprise-value iisurp-old-isurp $pattern $db $ratio)
   (IIsurp-old-nary $pattern $db isurp True $ratio))

(= (experiment-surprise-value iisurp-pln $pattern $db $ratio)
   (IIsurp-pln $pattern $db))

(= (experiment-surprise-score $cache $model $db $method $seen $candidate)
   (let $found (collapse (match $cache
                           (Surprise_score $method $seen $candidate $score)
                           $score))
        (if (== $found ())
         (let* (($pattern (, (Clicked $user $seen)
                        (Clicked $user $candidate)))
               ($score (if (== (item-conf $model $seen $candidate) 0)
                        0
                        (experiment-surprise-value $method $pattern $db 0.2)))
               ($stored (add-atom $cache
                             (Surprise_score $method $seen $candidate $score))))
           $score)
            (car-atom $found))))

(= (surprise-pair-count $cache $method)
   (size-atom (collapse (match $cache
                    (Surprise_score $method $seen $candidate $score)
                    ($seen $candidate)))))

(= (surprise-positive-pair-count $cache $method)
   (size-atom (collapse (match $cache
                    (Surprise_score $method $seen $candidate $score)
                    (if (> $score 0) ($seen $candidate) ())))))

(= (experiment-pair-score $model $cache $db $news $method $mode $seen $candidate)
   (if (== $mode baseline)
       (pair-score $model $news $seen $candidate)
       (if (== $mode item-only)
           (item-conf $model $seen $candidate)
           (if (== $mode category-only)
               (cat-conf $model
                         (category-of $news $seen)
                         (category-of $news $candidate))
               (let* (($base (pair-score $model $news $seen $candidate))
                      ($surprise (experiment-surprise-score $cache $model $db $method $seen $candidate))
                      ($category (cat-conf $model
                                           (category-of $news $seen)
                                           (category-of $news $candidate))))
                 (if (== $mode blend)
                     (+ (* (- 1 (cfg w-surprise)) $base)
                        (* (cfg w-surprise) $surprise))
                     (+ (* (cfg w-item) $surprise)
                        (* (cfg w-cat) $category))))))))

(= (experiment-candidate-score $model $cache $db $news $method $mode $history $candidate)
   (if (== $history ())
       0
       (/ (foldl-atom $history 0 $acc $seen
                      (+ $acc (experiment-pair-score $model $cache $db $news
                                                     $method $mode $seen $candidate)))
          (size-atom $history))))

(= (experiment-score-impression $model $cache $db $news $out $imp $history $candidates $method $mode)
   (let* (($candidate (superpose $candidates))
          ($score (experiment-candidate-score $model $cache $db $news
                                              $method $mode $history $candidate))
          ($stored (add-atom $out (Candidate_score $imp $candidate $score))))
     ()))

(= (experiment-process-impressions $imps $model $cache $db $news $out $method $mode)
   (match $imps
     (Impression $imp $user $history $clicked $skipped)
     (let* (($candidates (union-atom $clicked $skipped))
            ($scored (collapse (experiment-score-impression $model $cache $db $news
                                                            $out $imp $history $candidates
                                                            $method $mode)))
            ($auc (impression-auc $out $imp $clicked $skipped))
            ($stored (add-atom $out (Impression-auc $imp $auc))))
       ())))

(= (run-surprise-arm $imps $model $cache $db $news $out $method $mode)
   (let* (($processed (collapse (experiment-process-impressions
                                 $imps $model $cache $db $news $out $method $mode)))
         ($result (mean-auc $imps $out))
         ($total-pairs (surprise-pair-count $cache $method))
         ($positive-pairs (surprise-positive-pair-count $cache $method))
         ($coverage (if (== $total-pairs 0)
                  0
                  (/ $positive-pairs $total-pairs))))
      (println! (SURPRISE-EXPERIMENT $method $mode
                         (surprise-weight (cfg w-surprise))
                         (pair-coverage $positive-pairs $total-pairs $coverage)
                         $result))))

!(bind! &surprise-cache (new-space))
!(bind! &out-isurp-blend (new-space))
!(bind! &out-isurp-replace (new-space))
!(bind! &out-iisurp-old-blend (new-space))
!(bind! &out-iisurp-old-replace (new-space))
!(bind! &out-iisurp-old-isurp-blend (new-space))
!(bind! &out-iisurp-old-isurp-replace (new-space))
!(bind! &out-baseline (new-space))
!(bind! &out-item-only (new-space))
!(bind! &out-category-only (new-space))

!(run-surprise-arm &self &self &surprise-cache &behaviors &news &out-isurp-blend isurp blend)
!(run-surprise-arm &self &self &surprise-cache &behaviors &news &out-isurp-replace isurp replace)
!(run-surprise-arm &self &self &surprise-cache &behaviors &news &out-iisurp-old-blend iisurp-old-nary blend)
!(run-surprise-arm &self &self &surprise-cache &behaviors &news &out-iisurp-old-replace iisurp-old-nary replace)
!(run-surprise-arm &self &self &surprise-cache &behaviors &news &out-iisurp-old-isurp-blend iisurp-old-isurp blend)
!(run-surprise-arm &self &self &surprise-cache &behaviors &news &out-iisurp-old-isurp-replace iisurp-old-isurp replace)
!(run-surprise-arm &self &self &surprise-cache &behaviors &news &out-baseline baseline baseline)
!(run-surprise-arm &self &self &surprise-cache &behaviors &news &out-item-only item-only item-only)
!(run-surprise-arm &self &self &surprise-cache &behaviors &news &out-category-only category-only category-only)
!(println! (SURPRISE-EXPERIMENT-SKIPPED iisurp-pln
            "existing IIsurp-JSD assertion fails and recommender-shaped invocation errors"))