"""Kouri patch: write the real cause of "An internal error occurred" to the logs.

Unsloth shows a generic message for model-server errors it does not recognise and
logs nothing. This adds one warning line with the actual error, so it shows up in
the container logs. Idempotent; keeps a backup of the original file.
"""
import shutil
import sys
from pathlib import Path

MARK = "# kouri-patch: log-unrecognised"
TARGET = '    return "An internal error occurred"\n'
LINE = (
    '    logger.warning("kouri: unrecognised model error: %s: %s", '
    'type(exc).__name__, str(exc)[:2000])  ' + MARK + "\n"
)


def main(path: str) -> int:
    p = Path(path)
    if not p.is_file():
        print(f"[kouri] patch skipped, not found: {p}")
        return 0
    text = p.read_text(encoding="utf-8")
    if MARK in text:
        print("[kouri] error-logging patch already applied")
        return 0
    # Only the catch-all inside _friendly_error, which ends with this exact line.
    head, sep, _ = text.partition("def _friendly_error(")
    if not sep or TARGET not in text[len(head):]:
        print("[kouri] error-logging patch skipped: code differs from the pinned version")
        return 0
    start = len(head)
    idx = text.index(TARGET, start)
    backup = p.with_name(p.name + ".unsloth-original")
    if not backup.exists():
        shutil.copy2(p, backup)
    p.write_text(text[:idx] + LINE + text[idx:], encoding="utf-8")
    print("[kouri] error-logging patch applied")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1]))
