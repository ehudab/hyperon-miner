;; configureFromText
;; Text -> LLM -> miner-config tuple.
;; Example: (configureFromText "mine with support 5, look for surprising patterns")
;; Returns: (miner-config 5 0 isurp none True True False "")
(= (configureFromText $text)
    (let* (
        ($values (py-call (metta_bridge.configure_from_text_as_list $text)))
        ($minSupport (index-atom $values 0))
        ($depth (index-atom $values 1))
        ($mode (index-atom $values 2))
        ($normalization (index-atom $values 3))
        ($dbRatio (index-atom $values 4))
        ($conjExp (index-atom $values 5))
        ($needsClarification (index-atom $values 6))
        ($clarificationQuestion (index-atom $values 7))
    )
        (miner-config $minSupport $depth $mode $normalization $dbRatio $conjExp $needsClarification $clarificationQuestion)
    )
)

;; explainResults
;; Pattern dump (as text) -> LLM -> (explanation summary (highlight ...))
;; Example: (explainResults (dump-patterns &res))
(= (explainResults $patternDumpText)
    (let* (
        ($values (py-call (metta_bridge.explain_results_as_list $patternDumpText)))
        ($summary (index-atom $values 0))
        ($highlights (index-atom $values 1))
    )
        (explanation $summary $highlights)
    )
)

;; runMinerFromText
;; Convenience wrapper: parses $text into a config, then either runs
;; pattern-miner or surfaces a clarification request instead of
;; guessing when the LLM flagged the request as too vague.
;; Example: (runMinerFromText &res &db "mine with support 5")
(= (runMinerFromText $output $input $text)
    (chain-config-or-clarify $output $input (configureFromText $text))
)

(= (chain-config-or-clarify $output $input (miner-config $minSupport $depth $mode $normalization $dbRatio $conjExp $needsClarification $clarificationQuestion))
    (if (== $needsClarification True)
        (need-clarification $clarificationQuestion)
        (eval (pattern-miner $output $input $x $minSupport $depth $mode $normalization $dbRatio $conjExp))
    )
)
