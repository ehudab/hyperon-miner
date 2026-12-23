
;; import utils 
!(import! &self "../../utils/surp-utils/boost_petta.py")
!(import! &self ../../utils/common-utils)
!(import! &self ../../utils/constants)
!(import! &self ../../utils/TruthValue)
!(import! &self ../../utils/surp-utils/partition-metta)
!(import! &self ../../utils/surp-utils/binomialMetta)
!(import! &self ../../utils/surp-utils/beta-dist)
!(import! &self ../../utils/surp-utils/surp-utils)
!(import! &self ../../utils/surp-utils/blk-abstractness)
!(import! &self ../../utils/surp-utils/eq-prob-petta)
!(import! &self ../../utils/surp-utils/bs-utils)
!(import! &self ../../utils/surp-utils/jsd-helper)

; import truth value computing components
!(import! &self ../../truth-values/emp-tv)
!(import! &self ../../truth-values/est-tv)
!(import! &self ../../utils/index_to_var)


; import surprisingness scoring functions 
!(import! &self ../../surprisingness/emp-prob)
!(import! &self ../../surprisingness/isurp)
!(import! &self ../../surprisingness/jsd)


;; load the db space 
!(import! &db ../../data/ugly_man_sodaDrinker)
!(import! &db2 ../../data/dataset_for_n_arry_format)





;; load rules , system-proofs and miner-utils ...
!(import! (superpose (&kbNarry &kb &kbNarry1 &kb1 &kbNarry2 &kb2 &kbNarry3 &kb3 &kbNarry4 &kb4))    ../surp-rules)
!(import! &self  ../system-proofs)
!(import! &self ../miner-utils)



;; mocking the frequent pattern miner results 
(= (mock-frequent-miner $kb) (superpose (
   (add-atom $kb  (: FACT1  (hasSupport (, (Inheritance $x human) (Inheritance $x ugly) (Inheritance $x woman)) 1))) 
   (add-atom $kb     (: FACT2 (hasSupport (, (Inheritance $x sodaDrinker) (Inheritance $x human) (Inheritance $x woman)) 1)))
   (add-atom $kb (: FACT3 (hasSupport (,  (Inheritance $x human) (Inheritance $x sodaDrinker) (Inheritance $x ugly)) 1)))
   (add-atom $kb(: FACT4 (hasSupport (, (Inheritance $x man) (Inheritance $x ugly) (Inheritance $x sodaDrinker)) 8)))
                     )))
                     

;; mocking the frequent pattern miner results for n-arry dataset
( = (mock-frequent-miner-n-arry $kb) (superpose (
   (add-atom $kb (: FACT1 (hasSupport (, (Inheritance $_411962 Pizza-Lover The-Slice-Shop) (Inheritance $_411962 Pizza-Lover $_412004)) 6)))
   (add-atom $kb (: FACT2 (hasSupport (, (Inheritance $_410882 $_410888 The-Slice-Shop) (Inheritance $_410882 $_410888 $_410924)) 6)))
   (add-atom $kb (: FACT3 (hasSupport (, (Inheritance $_410792 $_410798 The-Slice-Shop) (Inheritance $_410792 $_410828 $_410834)) 21)))
   (add-atom $kb (: FACT4 (hasSupport (, (Inheritance $_410702 $_410708 The-Slice-Shop) (Inheritance $_410732 $_410708 $_410744)) 36)))
)))




;; Initialize hyperparameters            
(= (init-params $kb $db $min-sup $surp-mode $db-ratio $normalization )
(superpose
(
(mock-frequent-miner $kb) 
(add-atom $kb (: msT (ms-threshold $min-sup)))
(add-atom $kb (: dbref (db-ref $db)))
(add-atom $kb (: dbr (db-ratio $db-ratio)))
(add-atom $kb (surp-mod $surp-mode))
(add-atom $kb (db-ratio $db-ratio))
(add-atom $kb (db-size (db_size $db)))
(add-atom $kb (db-ref $db))
(add-atom $kb (: surpMode (surp-mode $surp-mode)))
(let $size (db_size $db)  (add-atom $kb (: dbsize (db-size $size))) )
(add-atom $kb (: normalize (normalized $normalization))  
                                    ))))

;; Initialize hyperparameters for n-arry dataset
(= (init-params-n-arry $kb $db $min-sup $surp-mode $db-ratio $normalization )
(superpose
(
(mock-frequent-miner-n-arry $kb) 
(add-atom $kb (: msT (ms-threshold $min-sup)))
(add-atom $kb (: dbref (db-ref $db)))
(add-atom $kb (: dbr (db-ratio $db-ratio)))
(add-atom $kb (surp-mod $surp-mode))
(add-atom $kb (db-ratio $db-ratio))
(add-atom $kb (db-size (db_size $db)))
(add-atom $kb (db-ref $db))
(add-atom $kb (: surpMode (surp-mode $surp-mode)))
(let $size (db_size $db)  (add-atom $kb (: dbsize (db-size $size))) )

(add-atom $kb (: normalize (normalized $normalization))  
                                    ))))
!(let $r (syn &kb3 (fromNumber 19) (: $prf (Isurp $pat $surp)))
   (let (: $p (Isurp $q $v)) $r
      (println! ("VALUE:" $v
                 "EQUAL:" (== $v 0.8333333333333334)
                 "DIFF:" (- $v 0.8333333333333334)
                 "TYPE:" (get-type $v)))))