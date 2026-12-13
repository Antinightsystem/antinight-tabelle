# Freie Stimme und Weckwort: Herkunft und Lizenzen

Die Dateien in diesem Ordner sind fremde, frei verfügbare Bausteine. Neu holen mit `stimme-holen.sh` (eine Ebene höher).

| Datei | Was | Herkunft | Lizenz |
|---|---|---|---|
| `de_DE-thorsten-medium.onnx`, `.onnx.json` | deutsche Stimme „Thorsten“ (Piper, mittlere Qualität) | Piper-Stimmen von rhasspy, Kopie aus den sherpa-onnx-Veröffentlichungen (github.com/k2-fsa/sherpa-onnx, tts-models) | Sprachaufnahmen: Thorsten-Voice, CC0. Das Modell wurde aus der englischen Piper-Stimme „lessac“ weitertrainiert, deren Aufnahmen unter der Lizenz des Blizzard Challenge 2011 stehen; daher nur für private, nicht kommerzielle Nutzung gedacht. |
| `piper_phonemize.js`, `.wasm`, `.data` | wandelt Text in Laute um | npm-Paket @diffusionstudio/piper-wasm 1.0.0 | MIT; enthält espeak-ng (GPL-3.0, Quelle: github.com/espeak-ng/espeak-ng) |
| `ort.wasm.min.mjs`, `ort-wasm-simd-threaded.mjs`, `.wasm` | führt das Stimm-Modell im Browser aus | npm-Paket onnxruntime-web 1.31.1 (Microsoft) | MIT |
| `weckwort-mel.onnx`, `weckwort-einbettung.onnx` | Merkmale fürs Weckwort (Mel-Spektrum und Sprach-Einbettung, je 80 ms) | openWakeWord v0.5.1 (github.com/dscripka/openWakeWord, Veröffentlichungen); die Einbettung ist Googles „speech_embedding“ | Code Apache-2.0; Googles speech_embedding Apache-2.0. Nur privat genutzt. |
| `weckwort-nero-1.json` | eigenes kleines Netz, das „Nero“ erkennt | selbst trainiert (`Gesicht/weckwort/`), aus künstlichen Stimmen (Piper) und echten Wortaufnahmen und Geräuschen aus Googles Speech Commands (CC BY 4.0) | eigenes Werk, privat |
