import argparse
import json
import os
from pathlib import Path

from faster_whisper import WhisperModel


def timestamp(seconds: float) -> str:
    total_seconds = max(0, int(round(seconds)))
    hours, remainder = divmod(total_seconds, 3600)
    minutes, seconds = divmod(remainder, 60)
    return f"{hours:02d}:{minutes:02d}:{seconds:02d}"


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("audio")
    parser.add_argument("output_directory")
    parser.add_argument("--model", default="large-v3-turbo")
    parser.add_argument("--language", default="ru")
    args = parser.parse_args()

    output_directory = Path(args.output_directory)
    output_directory.mkdir(parents=True, exist_ok=True)

    model = WhisperModel(
        args.model,
        device="cpu",
        compute_type="int8",
        download_root=os.environ.get("WHISPER_MODEL_CACHE"),
    )
    segments, info = model.transcribe(
        args.audio,
        language=args.language,
        beam_size=5,
        vad_filter=True,
        condition_on_previous_text=True,
        word_timestamps=True,
    )

    transcript_segments = []
    markdown_lines = [
        "# Interview transcript: Yosif Merman",
        "",
        f"- Source: `{Path(args.audio).name}`",
        f"- Model: `{args.model}`",
        f"- Detected language: `{info.language}`",
        f"- Language probability: `{info.language_probability:.4f}`",
        "- Speaker labels: pending editorial diarization",
        "",
    ]

    for segment in segments:
        text = segment.text.strip()
        if not text:
            continue
        words = []
        for word in segment.words or []:
            words.append(
                {
                    "start": word.start,
                    "end": word.end,
                    "word": word.word,
                    "probability": word.probability,
                }
            )
        item = {
            "id": segment.id,
            "start": segment.start,
            "end": segment.end,
            "text": text,
            "avg_logprob": segment.avg_logprob,
            "no_speech_prob": segment.no_speech_prob,
            "words": words,
        }
        transcript_segments.append(item)
        markdown_lines.append(
            f"**[{timestamp(segment.start)}–{timestamp(segment.end)}] Speaker TBD:** {text}"
        )
        markdown_lines.append("")

    metadata = {
        "source": str(Path(args.audio).resolve()),
        "model": args.model,
        "language": info.language,
        "language_probability": info.language_probability,
        "duration": info.duration,
        "duration_after_vad": info.duration_after_vad,
        "segments": transcript_segments,
    }

    (output_directory / "transcript-raw.json").write_text(
        json.dumps(metadata, ensure_ascii=False, indent=2), encoding="utf-8"
    )
    (output_directory / "transcript-raw.md").write_text(
        "\n".join(markdown_lines), encoding="utf-8"
    )


if __name__ == "__main__":
    main()
