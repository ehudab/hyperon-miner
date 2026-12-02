"""Typed schema for miner configuration + explanation results.

Keeps the LLM boundary narrow: the model only ever has to produce
these shapes, and everything downstream (miner_llm.metta, run_miner.metta)
only ever consumes them.
"""

from dataclasses import dataclass, field
from typing import Optional

VALID_MODES = ("none", "isurp-old", "isurp", "jsd")
VALID_NORMALIZATIONS = ("none", "True", "False")  # mirrors run_miner.metta's normalization arg


@dataclass
class MinerConfig:
    min_support: int = 3
    depth: int = 0
    mode: str = "none"
    normalization: str = "none"
    db_ratio: bool = True
    conj_exp: bool = True
    needs_clarification: bool = False
    clarification_question: Optional[str] = None

    def as_metta_args(self) -> list:
        """Order matches run_miner.metta's
        (pattern-miner output input min-support depth mode normalization db-ratio conj-exp)."""
        return [
            self.min_support,
            self.depth,
            self.mode,
            self.normalization,
            self.db_ratio,
            self.conj_exp,
        ]


@dataclass
class ExplanationResult:
    summary: str
    highlights: list = field(default_factory=list)
