# NeuroBuddy Coach

A single-screen Flutter prototype for a speech-to-speech routine coach guiding children through the Brush Teeth routine. It combines on-device speech recognition, ElevenLabs / Flutter TTS, OpenAI-powered reasoning, lightweight RAG over a seeded doc, and persisted short-term memory via Drift/SQLite.

## Current status
- ✅ Phase-1 flow scaffolded end-to-end (mic → STT → agent loop → TTS).
- ✅ Routine progress + short-term memory persisted via Drift/SQLite.
- ✅ Local RAG store seeded with Brush Teeth hints and reinforcement notes.
- ✅ Widget/unit tests covering vector similarity, memory persistence, prompt assembly, and UI state changes.
- ⏳ Integrations still rely on API keys supplied via `.env`; verify on-device audio/Speech-to-Text permissions when testing.

## Prerequisites
- Flutter SDK (stable channel recommended)
- Dart 3.11+ (bundled with Flutter)
- iOS or Android simulator/emulator for runtime testing

## Setup
1. Install dependencies:
   ```bash
   flutter pub get
   ```
2. Copy env vars:
   ```bash
   cp .env.sample .env
   ```
   Fill in `OPENAI_API_KEY`, `ELEVENLABS_API_KEY`, `ELEVENLABS_VOICE_ID`, and optional feature flags (`USE_ELEVENLABS`, `MODEL_NAME`, `EMBEDDING_MODEL`).
3. Run code generation after editing Drift tables or JSON models:
   ```bash
   flutter pub run build_runner build --delete-conflicting-outputs
   ```

## Running the app
```bash
flutter run
```
The UI exposes a large mic button, waveform, captions, progress dots, and repeat button. Speech input is handled by the `speech_to_text` plugin, audio capture (for waveform + VAD) uses the `record` package, and TTS is routed through ElevenLabs via REST or falls back to `flutter_tts`.

## Testing & CI
- Unit and widget tests:
  ```bash
  flutter test
  ```
- GitHub Actions workflow (`.github/workflows/ci.yaml`) enforces `flutter format`, `flutter analyze`, and `flutter test` on pushes/PRs targeting `main`.

## Project structure
```
lib/
  app/                 # App root, router, theme
  common/              # Shared widgets and logger
  core/                # Audio, STT/TTS abstractions, env, LLM, RAG, memory
  features/
    routine_coach/     # Presentation, application, and data layers for the routine flow
assets/routines/       # Sample Brush Teeth routine JSON
```

### Key components
- `RoutineController`: Riverpod `StateNotifier` orchestrating STT ↔ LLM ↔ TTS loops, short-term memory, and step progression.
- `RagService` & `VectorStore`: local embeddings store with cosine similarity search seeded from `rag_documents.dart`.
- `MemoryStore`: Drift-backed storage for message history and routine progress so sessions resume where the child left off.

## Notes
- ElevenLabs usage can be toggled via `USE_ELEVENLABS`. When disabled or misconfigured, the app speaks via `flutter_tts`.
- Sample routine data lives in `assets/routines/brush_teeth.json`; future phases can ingest JSON dynamically.
- The current build targets a single “Brush Teeth” flow but the architecture is ready for multi-routine expansion.
