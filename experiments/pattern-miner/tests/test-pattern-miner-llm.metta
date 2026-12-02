!(import! &self "../../utils/surp-utils/boost_petta.py")
!(import! &self "../../llm/metta_bridge.py")
!(import! &self ../../llm/miner_llm)
!(import! &self ../../utils/common-utils)
!(import! &self ../../utils/index_to_var)
!(import! &self  ../../utils/constants)
!(import! &self  ../../utils/TruthValue)
!(import! &self ../../utils/surp-utils/partition-metta)



;;import surp components
!(import! &self  ../../utils/surp-utils/binomialMetta)
!(import! &self ../../utils/surp-utils/beta-dist)
!(import! &self  ../../utils/surp-utils/surp-utils)
!(import! &self ../../utils/surp-utils/IIsurp_utils)



!(import! &self ../../utils/sort)
!(import! &self ../../utils/variable-combinations)
!(import! &self ../../utils/surp-utils/blk-abstractness)
!(import! &self ../../utils/remove_useless_clauses)
!(import! &self ../../utils/surp-utils/eq-prob-petta)
!(import! &self ../../utils/surp-utils/bs-utils)
!(import! &self ../../utils/surp-utils/jsd-helper)

!(import! &self ../../truth-values/est-tv)
!(import! &self ../../truth-values/emp-tv)
!(import! &self ../../surprisingness/emp-prob)
!(import! &self ../../surprisingness/isurp)
!(import! &self ../../surprisingness/isurp-old)
!(import! &self ../../surprisingness/jsd)
!(import! &self ../../surprisingness/IIsurp-old)

!(import! &self ../../frequent-pattern-miner/valuation)
!(import! &self ../../frequent-pattern-miner/shallow-abstractions)
!(import! &self ../../frequent-pattern-miner/specialization)
!(import! &self ../../frequent-pattern-miner/candidate)
!(import! &self ../../frequent-pattern-miner/conjunction-expansion)
!(import! &self ../../frequent-pattern-miner/frequent-pattern-miner-generic)
!(import! &self ../pattern-miner)


;; import kb
!(import! &db ../../data/ugly_man_sodaDrinker)






!(runMinerFromText &res &db "mine with support 5 with none surp scoring ")
!(pattern-miner &expected &db $x 5 0 none none True False)

!(assertEqual (collapse (get-atoms &res))
             (collapse (get-atoms &expected)))

!(get-atoms &res)