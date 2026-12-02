"""Python <-> MeTTa boundary for the miner's LLM layer.

Mirrors MetaMo's llm/metta_bridge.py: every function here takes/returns
only plain Python values (str, int, float, bool, list) so MeTTa's
py-call can consume the result directly as an s-expression-friendly list.
"""

import os
import sys

if __package__ in (None, ""):
    repo_root = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
    if repo_root not in sys.path:
        sys.path.insert(0, repo_root)

from llm.client import configure_from_text, explain_results


def _as_metta_bool(value: bool) -> str:
    """A raw Python bool crosses py-call as a grounded foreign value,
    which this PeTTa setup prints as (@ True)/(@ False) rather than the
    plain True/False symbol pattern-miner expects (see run_miner.metta's
    own `... none True` call). Sending the symbol name as a string
    instead gets a bare True/False atom on the MeTTa side."""
    return "True" if value else "False"


def configure_from_text_as_list(user_text: str) -> list:
    """Returns: (min_support depth mode normalization db_ratio conj_exp needs_clarification clarification_question)"""
    cfg = configure_from_text(user_text)
    return [
        cfg.min_support,
        cfg.depth,
        cfg.mode,
        cfg.normalization,
        _as_metta_bool(cfg.db_ratio),
        _as_metta_bool(cfg.conj_exp),
        _as_metta_bool(cfg.needs_clarification),
        cfg.clarification_question or "",
    ]


def explain_results_as_list(pattern_dump: str) -> list:
    """Returns: (summary (highlight1 highlight2 ...))"""
    result = explain_results(pattern_dump)
    return [result.summary, result.highlights]