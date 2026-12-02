"""Turn raw (hopefully-JSON) LLM text into validated MinerConfig / ExplanationResult."""

import json
import re

from llm.type import MinerConfig, ExplanationResult, VALID_MODES, VALID_NORMALIZATIONS


def _extract_json(text: str) -> dict:
    if not isinstance(text, str):
        return {}
    text = text.strip()
    text = re.sub(r"^```json\s*", "", text, flags=re.IGNORECASE)
    text = re.sub(r"^```\s*", "", text)
    text = re.sub(r"\s*```$", "", text)
    try:
        return json.loads(text)
    except Exception:
        pass
    decoder = json.JSONDecoder()
    for i, ch in enumerate(text):
        if ch != "{":
            continue
        try:
            obj, _ = decoder.raw_decode(text[i:])
            if isinstance(obj, dict):
                return obj
        except Exception:
            continue
    return {}


def parse_config(raw_text: str) -> MinerConfig:
    data = _extract_json(raw_text)

    mode = str(data.get("mode", "none")).strip()
    if mode not in VALID_MODES:
        mode = "none"

    normalization = str(data.get("normalization", "none")).strip()
    if normalization not in VALID_NORMALIZATIONS:
        normalization = "none"

    try:
        min_support = max(1, int(data.get("min_support", 3)))
    except (TypeError, ValueError):
        min_support = 3

    try:
        depth = max(0, int(data.get("depth", 0)))
    except (TypeError, ValueError):
        depth = 0

    needs_clarification = bool(data.get("needs_clarification", False))
    clarification_question = data.get("clarification_question")
    if not needs_clarification:
        clarification_question = None

    return MinerConfig(
        min_support=min_support,
        depth=depth,
        mode=mode,
        normalization=normalization,
        db_ratio=bool(data.get("db_ratio", True)),
        conj_exp=bool(data.get("conj_exp", True)),
        needs_clarification=needs_clarification,
        clarification_question=clarification_question,
    )


def parse_explanation(raw_text: str) -> ExplanationResult:
    data = _extract_json(raw_text)
    summary = str(data.get("summary", "")).strip() or "No summary was produced."
    highlights_raw = data.get("highlights", [])
    highlights = [str(h) for h in highlights_raw][:5] if isinstance(highlights_raw, list) else []
    return ExplanationResult(summary=summary, highlights=highlights)
