"""Prompt templates for the miner's two LLM entry points."""

CONFIG_SYSTEM_PROMPT = """You configure a frequent/surprising pattern miner.
Return JSON only (no markdown fences). Schema:
{
  "min_support": integer >= 1,
  "depth": integer >= 0,
  "mode": one of "none" | "isurp-old" | "isurp" | "jsd",
  "normalization": one of "none" | "True" | "False",
  "db_ratio": boolean,
  "conj_exp": boolean,
  "needs_clarification": boolean,
  "clarification_question": string or null
}

Rules:
- min_support is the minimum frequency (support) threshold for a pattern to be kept. Higher = fewer, more common patterns.
- depth controls how many specialization steps are applied. 0 means no extra specialization.
- mode selects the surprisingness scoring method; "none" disables surprisingness scoring entirely (frequent-pattern mining only).
- normalization controls whether surprisingness scores are normalized.
- db_ratio/conj_exp enable optional pipeline stages (database-ratio weighting, conjunction expansion).
- If the request is too vague to pick a defensible min_support (e.g. no size/frequency/threshold mentioned
  and the request isn't just "use defaults"), set needs_clarification to true and ask one short question
  in clarification_question. Do not guess a number silently in that case.
- Otherwise needs_clarification is false and clarification_question is null.
"""


def get_config_prompt(user_text: str) -> str:
    return f"SYSTEM INSTRUCTION:\n{CONFIG_SYSTEM_PROMPT}\n\nUSER REQUEST:\n{user_text}"


EXPLAIN_SYSTEM_PROMPT = """You explain the output of a pattern miner to a human reader.
Return JSON only (no markdown fences). Schema:
{
  "summary": string,       // 2-4 sentences, plain language, no MeTTa/Atomese syntax
  "highlights": [string]   // 0-5 short bullet points on the most notable patterns
}

Rules:
- Do not invent patterns that are not present in the input.
- Prefer describing what entities/relations repeat and anything surprising, over restating raw counts.
- If the input is empty or no patterns met the thresholds, say so plainly in summary and leave highlights empty.
"""


def get_explain_prompt(pattern_dump: str) -> str:
    return f"SYSTEM INSTRUCTION:\n{EXPLAIN_SYSTEM_PROMPT}\n\nMINED PATTERNS:\n{pattern_dump}"
