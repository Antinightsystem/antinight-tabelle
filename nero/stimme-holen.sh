#!/bin/sh
# Holt die Dateien der freien Stimme in den Ordner stimme/ neben index.html.
# Quellen: Stimme „Thorsten“ (Piper, CC0-Daten) aus den sherpa-onnx-Veröffentlichungen auf GitHub,
# Laut-Baustein piper_phonemize (MIT, enthält espeak-ng, GPL-3.0) und onnxruntime-web (MIT) von npm.
set -e
cd "$(dirname "$0")"
mkdir -p stimme
tmp=$(mktemp -d)
curl -sSL -o "$tmp/t.tar.bz2" https://github.com/k2-fsa/sherpa-onnx/releases/download/tts-models/vits-piper-de_DE-thorsten-medium.tar.bz2
tar -xjf "$tmp/t.tar.bz2" -C "$tmp" --wildcards '*/de_DE-thorsten-medium.onnx' '*/de_DE-thorsten-medium.onnx.json'
cp "$tmp"/vits-piper-de_DE-thorsten-medium/de_DE-thorsten-medium.onnx* stimme/
(cd "$tmp" && npm pack --silent onnxruntime-web@1.31.1 @diffusionstudio/piper-wasm@1.0.0 >/dev/null && for f in *.tgz; do tar -xzf "$f" && mv package "${f%.tgz}"; done)
cp "$tmp"/onnxruntime-web-1.31.1/dist/ort.wasm.min.mjs "$tmp"/onnxruntime-web-1.31.1/dist/ort-wasm-simd-threaded.mjs "$tmp"/onnxruntime-web-1.31.1/dist/ort-wasm-simd-threaded.wasm stimme/
cp "$tmp"/diffusionstudio-piper-wasm-1.0.0/build/piper_phonemize.js "$tmp"/diffusionstudio-piper-wasm-1.0.0/build/piper_phonemize.wasm "$tmp"/diffusionstudio-piper-wasm-1.0.0/build/piper_phonemize.data stimme/
# Weckwort „Nero“: Merkmal-Modelle von openWakeWord v0.5.1 (Apache-2.0), dazu das eigene Netz aus ../weckwort/
curl -sSL -o stimme/weckwort-mel.onnx https://github.com/dscripka/openWakeWord/releases/download/v0.5.1/melspectrogram.onnx
curl -sSL -o stimme/weckwort-einbettung.onnx https://github.com/dscripka/openWakeWord/releases/download/v0.5.1/embedding_model.onnx
if [ -f ../weckwort/weckwort-nero-1.json ]; then cp ../weckwort/weckwort-nero-1.json stimme/; fi
rm -rf "$tmp"
ls -la stimme
