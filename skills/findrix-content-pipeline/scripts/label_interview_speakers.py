import argparse
import json
import re
from pathlib import Path


YOSIF_RANGES = [
    (31, 33),
    (41, 45),
    (66, 104),
    (127, 272),
    (281, 308),
    (340, 347),
    (386, 683),
    (736, 845),
    (865, 1179),
    (1221, 1270),
    (1292, 1378),
    (1400, 1402),
    (1412, 1509),
    (1545, 1610),
    (1642, 1653),
    (1674, 1699),
]


CORRECTIONS = [
    (r"\bYosef\b", "Yosif"),
    (r"\bFinder of Findrix\b", "founder of Findrix"),
    (r"\bFindrix AI\b", "Findrix"),
    (r"\bfind find risks\b", "Findrix"),
    (r"\bfind risks\b", "Findrix"),
    (r"\bJio\b", "GEO"),
    (r"\bjio\b", "GEO"),
    (r"\bCIO\b", "SEO"),
    (r"\bCloud Assistant\b", "Claude"),
    (r"\bcloud through MCP\b", "Claude through MCP"),
    (r"\bLM assistants\b", "LLM assistants"),
    (r"\bcontent pricing\b", "content writing"),
    (r"\bcontent rising\b", "content writing"),
]


def timestamp(seconds: float) -> str:
    total_seconds = max(0, int(round(seconds)))
    hours, remainder = divmod(total_seconds, 3600)
    minutes, seconds = divmod(remainder, 60)
    return f"{hours:02d}:{minutes:02d}:{seconds:02d}"


def speaker_for(start: float) -> str:
    for range_start, range_end in YOSIF_RANGES:
        if range_start <= start < range_end:
            return "Yosif"
    return "Interviewer"


def correct_entities(text: str) -> str:
    corrected = text
    for pattern, replacement in CORRECTIONS:
        corrected = re.sub(pattern, replacement, corrected, flags=re.IGNORECASE)
    return corrected


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("raw_json")
    parser.add_argument("output_markdown")
    args = parser.parse_args()

    source = json.loads(Path(args.raw_json).read_text(encoding="utf-8"))
    lines = [
        "# Interview transcript: Yosif Merman",
        "",
        "Status: machine transcript with editorial speaker labels and corrected product/entity names.",
        "",
        "The source audio is a mixed mono-equivalent Zoom track. Speaker labels were reconstructed from the interview structure and must be checked against audio before publishing a verbatim quote.",
        "",
        "The interview ends at approximately 00:23:20. Material after that point is private aftertalk: it may inform speech-pattern analysis but must not supply public stories, opinions or quotations.",
        "",
        "## Recorded interview",
        "",
    ]

    private_heading_added = False
    for segment in source["segments"]:
        start = float(segment["start"])
        end = float(segment["end"])
        if start >= 1400 and not private_heading_added:
            lines.extend(["## Private aftertalk — not for publication", ""])
            private_heading_added = True
        speaker = speaker_for(start)
        text = correct_entities(segment["text"])
        lines.append(f"**[{timestamp(start)}–{timestamp(end)}] {speaker}:** {text}")
        lines.append("")

    Path(args.output_markdown).write_text("\n".join(lines), encoding="utf-8")


if __name__ == "__main__":
    main()
