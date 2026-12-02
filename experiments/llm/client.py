"""AI client for the miner's LLM layer.

Provider-agnostic: targets the OpenAI chat-completions API shape,
which covers OpenAI itself, Gemini's OpenAI-compatible endpoint, Groq,
Together, OpenRouter, a local Ollama/vLLM server, and most other
hosted or self-hosted models. Switching providers is a .env change
only (AI_API_BASE_URL / AI_API_KEY / AI_MODEL) - no code change.
"""

import os
import time
from pathlib import Path

from dotenv import load_dotenv
from openai import OpenAI

from llm.prompts import get_config_prompt, get_explain_prompt
from llm.parser import parse_config, parse_explanation
from llm.type import MinerConfig, ExplanationResult

load_dotenv(Path(__file__).resolve().parents[2] / ".env")

_client = None
RETRYABLE_MARKERS = ("429", "RATE LIMIT", "503", "UNAVAILABLE", "OVERLOADED", "TIMEOUT")


def _is_retryable(error: Exception) -> bool:
    message = str(error).upper()
    return any(marker in message for marker in RETRYABLE_MARKERS)


def _get_client() -> OpenAI:
    global _client
    if _client is None:
        base_url = os.getenv("AI_API_BASE_URL") or None  # None -> OpenAI's own default
        api_key = os.getenv("AI_API_KEY", "not-needed")  # some local servers ignore this
        _client = OpenAI(base_url=base_url, api_key=api_key)
    return _client


def _get_model() -> str:
    model = os.getenv("AI_MODEL")
    if not model:
        raise RuntimeError(
            "AI_MODEL is not set. Add AI_MODEL=<model-name> to your .env file "
            "(same place as AI_API_BASE_URL / AI_API_KEY)."
        )
    return model


def _supports_json_mode() -> bool:
    """Not every OpenAI-compatible server honors response_format, so this
    is opt-in per provider. The prompts already force JSON-only output in
    plain text, and parser.py strips markdown fences regardless, so this
    is a nicety rather than a requirement."""
    return os.getenv("AI_JSON_MODE", "false").strip().lower() in ("1", "true", "yes")


def _query_llm_for_json(prompt: str) -> str:
    last_error = None
    extra_kwargs = {}
    if _supports_json_mode():
        extra_kwargs["response_format"] = {"type": "json_object"}

    for attempt in range(3):
        try:
            response = _get_client().chat.completions.create(
                model=_get_model(),
                messages=[{"role": "user", "content": prompt}],
                temperature=0.0,
                **extra_kwargs,
            )
            return response.choices[0].message.content
        except Exception as error:
            last_error = error
            if attempt == 2 or not _is_retryable(error):
                raise
            time.sleep(1.5 * (attempt + 1))
    raise last_error


def configure_from_text(user_text: str) -> MinerConfig:
    """Text -> Prompt -> LLM -> Parser -> MinerConfig."""
    try:
        raw = _query_llm_for_json(get_config_prompt(user_text))
        return parse_config(raw)
    except Exception as error:
        print(f"[LLM fallback] miner config is using defaults: {error}")
        return MinerConfig(
            needs_clarification=True,
            clarification_question=(
                "I couldn't reach the model to parse that - what min-support, "
                "depth and surprisingness mode should I use?"
            ),
        )


def explain_results(pattern_dump: str) -> ExplanationResult:
    """Pattern dump (MeTTa s-expressions as text) -> Prompt -> LLM -> Parser -> ExplanationResult."""
    try:
        raw = _query_llm_for_json(get_explain_prompt(pattern_dump))
        return parse_explanation(raw)
    except Exception as error:
        print(f"[LLM fallback] result explanation unavailable: {error}")
        return ExplanationResult(
            summary="Mining finished, but the explanation step failed; see the raw pattern space output.",
            highlights=[],
        )
