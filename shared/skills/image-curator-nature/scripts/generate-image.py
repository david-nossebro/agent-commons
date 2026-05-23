#!/usr/bin/env -S uv run --script
# /// script
# requires-python = ">=3.11"
# dependencies = ["requests>=2.32.0"]
# ///

from __future__ import annotations

import argparse
import base64
import json
import mimetypes
import os
from datetime import datetime
from pathlib import Path
from typing import Any

import requests

DEFAULT_MODEL = "imagen-4.0-ultra-generate-001"
PREDICT_URL_TEMPLATE = "https://generativelanguage.googleapis.com/v1beta/models/{model}:predict"
GENERATE_CONTENT_URL_TEMPLATE = "https://generativelanguage.googleapis.com/v1beta/models/{model}:generateContent"
CONFIG_LOCATIONS = [
    Path.cwd() / ".gemini-config",
    Path.home() / ".config" / "gemini" / "config",
    Path.home() / ".gemini-config",
]
IMAGEN_MODELS = {
    "imagen-4.0-ultra-generate-001",
    "imagen-4.0-generate-001",
    "imagen-4.0-fast-generate-001",
}
NANO_BANANA_MODELS = {
    "gemini-3-pro-image-preview",
    "gemini-3.1-flash-image-preview",
}
ASPECT_RATIOS = ["1:1", "1:4", "1:8", "2:3", "3:2", "3:4", "4:1", "4:3", "4:5", "5:4", "8:1", "9:16", "16:9", "21:9"]
IMAGE_SIZES = ["512", "1K", "2K", "4K"]
PERSON_GENERATION_OPTIONS = ["dont_allow", "allow_adult", "allow_all"]

STATE_HOME = Path(os.environ.get("XDG_STATE_HOME", Path.home() / ".local" / "state"))
OUTPUT_DIR = STATE_HOME / "image-curator-nature" / "output"


def parse_config_file(path: Path) -> dict[str, str]:
    config: dict[str, str] = {}
    for raw_line in path.read_text().splitlines():
        line = raw_line.strip()
        if not line or line.startswith("#") or "=" not in line:
            continue
        key, value = line.split("=", 1)
        config[key.strip()] = value.strip()
    return config


def load_config() -> dict[str, str]:
    env = dict(os.environ)
    for path in CONFIG_LOCATIONS:
        if path.exists():
            config = parse_config_file(path)
            config.update(env)
            return config
    return env


def require_api_key(config: dict[str, str]) -> str:
    api_key = config.get("GOOGLE_API_KEY") or config.get("GEMINI_API_KEY")
    if api_key:
        return api_key

    locations = "\n".join(f"- {path}" for path in CONFIG_LOCATIONS)
    raise SystemExit(
        "No Gemini API key was found.\n"
        "Set GOOGLE_API_KEY or GEMINI_API_KEY, or place one in:\n"
        f"{locations}"
    )


def read_prompt(args: argparse.Namespace) -> str:
    if args.prompt_file:
        return Path(args.prompt_file).read_text().strip()
    if args.prompt:
        return args.prompt.strip()
    raise SystemExit("Provide a prompt argument or --prompt-file.")


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description="Generate images with Gemini image models through Google AI Studio / Gemini API.")
    parser.add_argument("prompt", nargs="?", help="Prompt text.")
    parser.add_argument("--prompt-file", help="Read the prompt from a file.")
    parser.add_argument("-m", "--model", default=DEFAULT_MODEL, help="Gemini image model ID.")
    parser.add_argument("-a", "--aspect-ratio", choices=ASPECT_RATIOS, help="Image aspect ratio.")
    parser.add_argument("-s", "--image-size", choices=IMAGE_SIZES, help="Image size for supported models.")
    parser.add_argument(
        "-n",
        "--number-of-images",
        type=int,
        default=1,
        help="Number of images to generate. Ultra should be used with 1.",
    )
    parser.add_argument(
        "--person-generation",
        choices=PERSON_GENERATION_OPTIONS,
        help="Allow or block people in generated Imagen images.",
    )
    parser.add_argument(
        "--reference-image",
        action="append",
        default=[],
        help="Reference image path. Repeat for multiple images. Supported for Nano Banana models.",
    )
    parser.add_argument("-o", "--output", help="Output file path.")
    parser.add_argument(
        "--list-models",
        action="store_true",
        help="Print the documented supported model IDs and exit.",
    )
    return parser.parse_args()


def model_family(model: str) -> str:
    if model in IMAGEN_MODELS:
        return "imagen"
    if model in NANO_BANANA_MODELS:
        return "nano_banana"
    raise SystemExit(
        "Unsupported model.\n"
        "Use --list-models to see the documented models supported by this helper."
    )


def validate_args(args: argparse.Namespace) -> None:
    if args.number_of_images < 1 or args.number_of_images > 4:
        raise SystemExit("--number-of-images must be between 1 and 4.")
    family = model_family(args.model)
    if family == "imagen" and args.image_size == "512":
        raise SystemExit("Imagen models support 1K and 2K image sizes in this helper.")
    if family == "imagen" and args.aspect_ratio and args.aspect_ratio not in {"1:1", "3:4", "4:3", "16:9", "9:16"}:
        raise SystemExit("Imagen models support aspect ratios 1:1, 3:4, 4:3, 16:9, and 9:16 in this helper.")
    if family == "imagen" and args.number_of_images != 1 and "ultra" in args.model:
        raise SystemExit("Imagen 4 Ultra should be used with --number-of-images 1.")
    if family == "nano_banana" and args.number_of_images != 1:
        raise SystemExit("Nano Banana models currently use --number-of-images 1 in this helper.")
    if family == "nano_banana" and args.person_generation:
        raise SystemExit("--person-generation is only supported for Imagen models.")
    for path in args.reference_image:
        if not Path(path).expanduser().exists():
            raise SystemExit(f"Reference image not found: {path}")


def encode_reference_image(path: str) -> dict[str, Any]:
    file_path = Path(path).expanduser().resolve()
    mime_type, _ = mimetypes.guess_type(file_path.name)
    if not mime_type:
        raise SystemExit(f"Could not infer MIME type for reference image: {file_path}")

    return {
        "inline_data": {
            "mime_type": mime_type,
            "data": base64.b64encode(file_path.read_bytes()).decode("ascii"),
        }
    }


def build_imagen_request_body(args: argparse.Namespace, prompt: str) -> dict[str, Any]:
    parameters: dict[str, Any] = {
        "sampleCount": args.number_of_images,
    }
    if args.aspect_ratio:
        parameters["aspectRatio"] = args.aspect_ratio
    if args.image_size:
        parameters["imageSize"] = args.image_size
    if args.person_generation:
        parameters["personGeneration"] = args.person_generation

    return {
        "instances": [{"prompt": prompt}],
        "parameters": parameters,
    }


def build_nano_banana_request_body(args: argparse.Namespace, prompt: str) -> dict[str, Any]:
    parts: list[dict[str, Any]] = [{"text": prompt}]
    parts.extend(encode_reference_image(path) for path in args.reference_image)

    generation_config: dict[str, Any] = {
        "responseModalities": ["TEXT", "IMAGE"],
    }
    image_config: dict[str, Any] = {}
    if args.aspect_ratio:
        image_config["aspectRatio"] = args.aspect_ratio
    if args.image_size:
        image_config["imageSize"] = args.image_size
    if image_config:
        generation_config["imageConfig"] = image_config

    return {
        "contents": [
            {
                "role": "user",
                "parts": parts,
            }
        ],
        "generationConfig": generation_config,
    }


def call_json_api(*, api_key: str, url: str, body: dict[str, Any]) -> dict[str, Any]:
    response = requests.post(
        url,
        headers={
            "x-goog-api-key": api_key,
            "Content-Type": "application/json",
        },
        json=body,
        timeout=240,
    )
    response.raise_for_status()
    return response.json()


def detect_suffix(mime_type: str | None) -> str:
    if not mime_type:
        return ".png"
    guessed = mimetypes.guess_extension(mime_type)
    if guessed:
        return guessed
    return ".png"


def output_path_for(args: argparse.Namespace, index: int, total: int, suffix: str) -> Path:
    if args.output:
        output = Path(args.output).expanduser().resolve()
        output.parent.mkdir(parents=True, exist_ok=True)
        if total == 1:
            if output.suffix:
                return output
            return output.with_suffix(suffix)
        stem = output.stem
        final_suffix = output.suffix or suffix
        return output.parent / f"{stem}-{index + 1}{final_suffix}"

    OUTPUT_DIR.mkdir(parents=True, exist_ok=True)
    timestamp = datetime.now().strftime("%Y%m%d-%H%M%S")
    if total == 1:
        return OUTPUT_DIR / f"image-{timestamp}{suffix}"
    return OUTPUT_DIR / f"image-{timestamp}-{index + 1}{suffix}"


def write_imagen_predictions(args: argparse.Namespace, payload: dict[str, Any]) -> list[Path]:
    predictions = payload.get("predictions", [])
    if not predictions:
        raise SystemExit("Imagen response did not contain any predictions.")

    written_paths: list[Path] = []
    for index, prediction in enumerate(predictions):
        filtered_reason = prediction.get("raiFilteredReason")
        if filtered_reason and "bytesBase64Encoded" not in prediction:
            raise SystemExit(f"Image generation was filtered: {filtered_reason}")

        encoded = prediction.get("bytesBase64Encoded")
        if not encoded:
            raise SystemExit("Prediction did not contain image bytes.")

        mime_type = prediction.get("mimeType")
        suffix = detect_suffix(mime_type)
        destination = output_path_for(args, index, len(predictions), suffix)
        destination.write_bytes(base64.b64decode(encoded))
        written_paths.append(destination)

    return written_paths


def write_nano_banana_images(args: argparse.Namespace, payload: dict[str, Any]) -> tuple[list[Path], list[str]]:
    candidates = payload.get("candidates", [])
    if not candidates:
        raise SystemExit("Nano Banana response did not contain any candidates.")

    parts = ((candidates[0].get("content") or {}).get("parts")) or []
    if not parts:
        raise SystemExit("Nano Banana response did not contain any parts.")

    written_paths: list[Path] = []
    text_parts: list[str] = []
    total_images = sum(1 for part in parts if part.get("inlineData") or part.get("inline_data"))

    image_index = 0
    for part in parts:
        text = part.get("text")
        if text:
            text_parts.append(text)
            continue

        inline_data = part.get("inlineData") or part.get("inline_data")
        if not inline_data:
            continue

        encoded = inline_data.get("data")
        if not encoded:
            continue

        mime_type = inline_data.get("mimeType") or inline_data.get("mime_type")
        suffix = detect_suffix(mime_type)
        destination = output_path_for(args, image_index, total_images or 1, suffix)
        destination.write_bytes(base64.b64decode(encoded))
        written_paths.append(destination)
        image_index += 1

    if not written_paths:
        extra = f" Text output: {' '.join(text_parts)}" if text_parts else ""
        raise SystemExit(f"Nano Banana response did not contain any image bytes.{extra}")

    return written_paths, text_parts


def list_models() -> None:
    print("imagen-4.0-ultra-generate-001")
    print("imagen-4.0-generate-001")
    print("imagen-4.0-fast-generate-001")
    print("gemini-3-pro-image-preview")
    print("gemini-3.1-flash-image-preview")


def main() -> None:
    args = parse_args()
    if args.list_models:
        list_models()
        return

    validate_args(args)
    config = load_config()
    api_key = require_api_key(config)
    prompt = read_prompt(args)
    family = model_family(args.model)

    try:
        if family == "imagen":
            body = build_imagen_request_body(args, prompt)
            url = PREDICT_URL_TEMPLATE.format(model=args.model)
            result = call_json_api(api_key=api_key, url=url, body=body)
            written_paths = write_imagen_predictions(args, result)
            text_parts: list[str] = []
        else:
            body = build_nano_banana_request_body(args, prompt)
            url = GENERATE_CONTENT_URL_TEMPLATE.format(model=args.model)
            result = call_json_api(api_key=api_key, url=url, body=body)
            written_paths, text_parts = write_nano_banana_images(args, result)
    except requests.RequestException as exc:
        raise SystemExit(f"Gemini API request failed: {exc}") from exc

    print(json.dumps({"model": args.model, "family": family, "count": len(written_paths)}, indent=2))
    for text in text_parts:
        print(text)
    for path in written_paths:
        print(path)


if __name__ == "__main__":
    main()
